import 'package:material_ui/material_ui.dart';

import '../../../core/utils/fecha_visualizacion.dart';
import '../../../core/utils/mensaje_error.dart';
import '../../../core/version/tema_arranque.dart';
import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../calendario/model/festivo_model.dart';
import '../../splash/temas/saludo_tema.dart';
import '../services/festivos_service.dart';

/// "Se han quitado 34 entrenamientos (2 cancelados porque tenían asistencia). Se ha avisado a 5 equipos." Lo que ha hecho
/// crear, editar o borrar un festivo, con el resumen del servidor.
String textoResumenFestivo(AppLocalizations t, ResumenFestivoModel r) {
  // Un periodo "solo tema" no toca entrenamientos: el resumen no habla de ellos.
  if (r.sinCambios) {
    return r.soloTema ? t.holidayOnlyThemeSaved : t.holidaySummaryNothing;
  }

  final partes = <String>[];

  if (r.quitados > 0) {
    final cancelados = r.sesionesCanceladas > 0
        ? ' ${t.holidaySummaryCancelled(r.sesionesCanceladas)}'
        : '';

    partes.add('${t.holidaySummaryRemoved(r.quitados)}$cancelados.');
  }

  if (r.sesionesRegeneradas > 0) {
    partes.add(t.holidaySummaryRegenerated(r.sesionesRegeneradas));
  }

  if (r.equiposAvisados > 0) {
    partes.add(t.holidaySummaryNotified(r.equiposAvisados));
  }

  return partes.join(' ');
}

/// El diálogo con el resumen de una operación sobre un festivo.
Future<void> mostrarResumenFestivo(
  BuildContext context,
  ResumenFestivoModel resumen,
) {
  final t = AppLocalizations.of(context);

  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      key: const ValueKey('dialogo-resumen-festivo'),
      title: Text(t.holidaySummaryTitle),
      content: Text(textoResumenFestivo(t, resumen)),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.close),
        ),
      ],
    ),
  );
}

/// Los periodos festivos de la temporada activa (Área Club → Festivos, solo coordinador y ADMIN_APP): en esas fechas el
/// horario semanal no genera entrenamientos. Lista, alta, edición y borrado; tras cada cambio, el resumen del servidor.
class FestivosPage extends StatefulWidget {
  const FestivosPage({super.key, this.servicio = const FestivosService()});

  final FestivosService servicio;

  @override
  State<FestivosPage> createState() => _FestivosPageState();
}

class _FestivosPageState extends State<FestivosPage> {
  late Future<List<PeriodoFestivoModel>> _futuro;

  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _futuro = widget.servicio.listar();
  }

  Future<void> _recargar() async {
    setState(() {
      _futuro = widget.servicio.listar();
    });
    await _futuro.catchError((_) => <PeriodoFestivoModel>[]);
  }

  Future<void> _abrirFormulario({PeriodoFestivoModel? existente}) async {
    final resumen = await Navigator.push<ResumenFestivoModel>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            FestivoFormPage(servicio: widget.servicio, existente: existente),
      ),
    );

    if (resumen == null || !mounted) return;

    await _recargar();

    if (!mounted) return;

    await mostrarResumenFestivo(context, resumen);
  }

  Future<void> _borrar(PeriodoFestivoModel periodo) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_t.holidayDeleteConfirmTitle),
        content: Text(_t.holidayDeleteConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_t.cancel),
          ),
          FilledButton(
            key: const ValueKey('confirmar-borrar-festivo'),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(context, true),
            child: Text(_t.delete),
          ),
        ],
      ),
    );

    if (confirmado != true || periodo.id == null || !mounted) return;

    ResumenFestivoModel resumen;

    try {
      resumen = await widget.servicio.eliminar(periodo.id!);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(mensajeDeAdmin(_t, e))));

      return;
    }

    if (!mounted) return;

    await _recargar();

    if (!mounted) return;

    await mostrarResumenFestivo(context, resumen);
  }

  String _fechas(PeriodoFestivoModel p) {
    final t = _t;

    return '${formatearFechaConDiaSemana(p.fechaInicio, t)} – '
        '${formatearFechaConDiaSemana(p.fechaFin, t)}';
  }

  @override
  Widget build(BuildContext context) {
    final t = _t;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: ClubAppBarTitle(titulo: t.holidaysTitle)),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('anadir-festivo'),
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: Text(t.holidaysAdd),
      ),
      body: RefreshIndicator(
        onRefresh: _recargar,
        child: FutureBuilder<List<PeriodoFestivoModel>>(
          future: _futuro,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                children: [
                  const SizedBox(height: 40),
                  const Icon(
                    Icons.error_outline,
                    size: 56,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    mensajeDeAdmin(t, snapshot.error),
                    key: const ValueKey('error-festivos'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: FilledButton(
                      onPressed: _recargar,
                      child: Text(t.retry),
                    ),
                  ),
                ],
              );
            }

            final periodos = snapshot.data!;

            if (periodos.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                children: [
                  const SizedBox(height: 40),
                  Text(
                    t.holidaysEmpty,
                    key: const ValueKey('festivos-vacio'),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                ],
              );
            }

            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              itemCount: periodos.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final p = periodos[i];

                return Card(
                  key: ValueKey('festivo-${p.id}'),
                  margin: EdgeInsets.zero,
                  child: ListTile(
                    leading: Icon(
                      Icons.event_available,
                      color: colors.tertiary,
                    ),
                    title: Text(
                      p.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_fechas(p)}\n'
                          '${t.holidayDaysCount(p.dias)} · '
                          '${p.todoElClub ? t.holidayAllClub : p.categorias.join(', ')}',
                        ),
                        if (p.temaArranque != TemaArranque.ninguno ||
                            p.soloTema)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                if (p.temaArranque != TemaArranque.ninguno)
                                  Chip(
                                    key: ValueKey('tema-festivo-${p.id}'),
                                    avatar: const Icon(
                                      Icons.auto_awesome,
                                      size: 16,
                                    ),
                                    label: Text(
                                      nombreDeTema(t, p.temaArranque),
                                    ),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                if (p.soloTema)
                                  Chip(
                                    key: ValueKey('solo-tema-festivo-${p.id}'),
                                    label: Text(t.holidayOnlyThemeBadge),
                                    visualDensity: VisualDensity.compact,
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () => _abrirFormulario(existente: p),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: t.holidayEditTooltip,
                          onPressed: () => _abrirFormulario(existente: p),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          tooltip: t.holidayDeleteTooltip,
                          onPressed: () => _borrar(p),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// Alta y edición de un festivo: nombre, inicio y fin con selector de fecha, "Todo el club" y, si no, las categorías en el
/// orden del club. Las mismas validaciones que el servidor (fin ≥ inicio, 90 días como mucho, al menos una categoría); los
/// errores del servidor se muestran tal cual. Al guardar, devuelve el resumen de la operación.
class FestivoFormPage extends StatefulWidget {
  const FestivoFormPage({
    super.key,
    this.servicio = const FestivosService(),
    this.existente,
  });

  final FestivosService servicio;
  final PeriodoFestivoModel? existente;

  @override
  State<FestivoFormPage> createState() => _FestivoFormPageState();
}

class _FestivoFormPageState extends State<FestivoFormPage> {
  late final TextEditingController _nombre = TextEditingController(
    text: widget.existente?.nombre ?? '',
  );
  late DateTime? _inicio = widget.existente?.fechaInicio;
  late DateTime? _fin = widget.existente?.fechaFin;
  late bool _todoElClub = widget.existente?.todoElClub ?? true;
  late final Set<String> _elegidas = {...?widget.existente?.categorias};
  late TemaArranque _tema =
      widget.existente?.temaArranque ?? TemaArranque.ninguno;
  late bool _soloTema = widget.existente?.soloTema ?? false;

  List<String>? _categorias;
  String? _errorCategorias;
  String? _error;
  bool _guardando = false;

  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _cargarCategorias();
  }

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  Future<void> _cargarCategorias() async {
    setState(() => _errorCategorias = null);

    try {
      final categorias = await widget.servicio.categorias();

      if (!mounted) return;

      setState(() => _categorias = categorias);
    } catch (e) {
      if (!mounted) return;

      setState(() => _errorCategorias = mensajeDeAdmin(_t, e));
    }
  }

  Future<void> _elegirFecha({required bool inicio}) async {
    final hoy = DateTime.now();
    final actual = (inicio ? _inicio : _fin) ?? _inicio ?? hoy;

    final fecha = await showDatePicker(
      context: context,
      initialDate: actual,
      firstDate: DateTime(hoy.year - 1),
      lastDate: DateTime(hoy.year + 3),
    );

    if (fecha == null) return;

    setState(() {
      if (inicio) {
        _inicio = fecha;
        // Un fin anterior al nuevo inicio no tiene sentido: se alinea
        if (_fin != null && _fin!.isBefore(fecha)) _fin = fecha;
      } else {
        _fin = fecha;
      }
    });
  }

  /// El primer problema del formulario, o null si se puede enviar (las mismas reglas que el servidor).
  String? _validar() {
    final t = _t;

    if (_nombre.text.trim().isEmpty) return t.holidayNameRequired;

    if (_inicio == null || _fin == null) return t.holidayEndBeforeStart;

    if (_fin!.isBefore(_inicio!)) return t.holidayEndBeforeStart;

    final dias =
        DateTime.utc(_fin!.year, _fin!.month, _fin!.day)
            .difference(
              DateTime.utc(_inicio!.year, _inicio!.month, _inicio!.day),
            )
            .inDays +
        1;

    if (dias > 90) return t.holidayTooLong;

    if (!_todoElClub && _elegidas.isEmpty) return t.holidayNeedsCategory;

    return null;
  }

  Future<void> _guardar() async {
    final problema = _validar();

    if (problema != null) {
      setState(() => _error = problema);
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    // Las categorías, en el orden del club
    final categorias = [
      for (final c in _categorias ?? <String>[])
        if (_elegidas.contains(c)) c,
      for (final c in _elegidas)
        if (!(_categorias ?? <String>[]).contains(c)) c,
    ];

    try {
      final existente = widget.existente;

      final resumen = existente?.id == null
          ? await widget.servicio.crear(
              nombre: _nombre.text.trim(),
              inicio: _inicio!,
              fin: _fin!,
              todoElClub: _todoElClub,
              categorias: categorias,
              temaArranque: _tema,
              soloTema: _soloTema,
            )
          : await widget.servicio.actualizar(
              id: existente!.id!,
              nombre: _nombre.text.trim(),
              inicio: _inicio!,
              fin: _fin!,
              todoElClub: _todoElClub,
              categorias: categorias,
              temaArranque: _tema,
              soloTema: _soloTema,
            );

      if (!mounted) return;

      Navigator.pop(context, resumen.conSoloTema(_soloTema));
    } catch (e) {
      if (!mounted) return;

      // El mensaje del servidor, tal cual (también en un 403)
      setState(() {
        _error = mensajeDeAdmin(_t, e);
        _guardando = false;
      });
    }
  }

  /// "Tema de la app" (solo con Todo el club), "Solo tema" (solo con tema) y la ayuda.
  Widget _selectorTema(AppLocalizations t) {
    final conTema = _todoElClub;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        DropdownButtonFormField<TemaArranque>(
          key: const ValueKey('festivo-tema'),
          initialValue: _tema,
          enabled: conTema && !_guardando,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: t.holidayThemeLabel,
            border: const OutlineInputBorder(),
          ),
          items: [
            for (final tema in [
              TemaArranque.ninguno,
              ...TemaArranque.conAdornos,
            ])
              DropdownMenuItem(value: tema, child: Text(nombreDeTema(t, tema))),
          ],
          // Sin "Todo el club" o guardando, el desplegable no se puede cambiar.
          onChanged: conTema && !_guardando
              ? (v) => setState(() {
                  _tema = v ?? TemaArranque.ninguno;
                  if (_tema == TemaArranque.ninguno) _soloTema = false;
                })
              : null,
        ),
        SwitchListTile(
          key: const ValueKey('festivo-solo-tema'),
          contentPadding: EdgeInsets.zero,
          title: Text(t.holidayOnlyThemeLabel),
          value: _soloTema,
          onChanged: conTema && _tema != TemaArranque.ninguno && !_guardando
              ? (v) => setState(() => _soloTema = v)
              : null,
        ),
        Text(
          t.holidayThemeHelp,
          key: const ValueKey('festivo-tema-ayuda'),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _campoFecha({
    required Key clave,
    required String etiqueta,
    required DateTime? valor,
    required bool inicio,
  }) {
    return InkWell(
      key: clave,
      borderRadius: BorderRadius.circular(4),
      onTap: _guardando ? null : () => _elegirFecha(inicio: inicio),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: etiqueta,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(valor == null ? '' : formatearFechaConDiaSemana(valor, _t)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = _t;
    final editando = widget.existente != null;

    return Scaffold(
      appBar: AppBar(
        title: ClubAppBarTitle(
          titulo: editando ? t.holidayFormTitleEdit : t.holidayFormTitleNew,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const ValueKey('festivo-nombre'),
            controller: _nombre,
            enabled: !_guardando,
            maxLength: 100,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: t.holidayNameLabel,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          _campoFecha(
            clave: const ValueKey('festivo-inicio'),
            etiqueta: t.holidayStartLabel,
            valor: _inicio,
            inicio: true,
          ),
          const SizedBox(height: 14),
          _campoFecha(
            clave: const ValueKey('festivo-fin'),
            etiqueta: t.holidayEndLabel,
            valor: _fin,
            inicio: false,
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            key: const ValueKey('festivo-todo-el-club'),
            contentPadding: EdgeInsets.zero,
            title: Text(t.holidayAllClub),
            value: _todoElClub,
            onChanged: _guardando
                ? null
                : (v) => setState(() {
                    _todoElClub = v;
                    // El tema solo existe con "Todo el club": con categorías concretas vuelve a Ninguno.
                    if (!v) {
                      _tema = TemaArranque.ninguno;
                      _soloTema = false;
                    }
                  }),
          ),
          _selectorTema(t),
          if (!_todoElClub) ...[
            Text(
              t.holidayCategoriesLabel,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (_errorCategorias != null) ...[
              const SizedBox(height: 8),
              Text(_errorCategorias!, key: const ValueKey('error-categorias')),
              TextButton(onPressed: _cargarCategorias, child: Text(t.retry)),
            ] else if (_categorias == null)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              for (final categoria in _categorias!)
                CheckboxListTile(
                  key: ValueKey('categoria-$categoria'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(categoria),
                  value: _elegidas.contains(categoria),
                  onChanged: _guardando
                      ? null
                      : (v) => setState(() {
                          if (v == true) {
                            _elegidas.add(categoria);
                          } else {
                            _elegidas.remove(categoria);
                          }
                        }),
                ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              key: const ValueKey('error-festivo'),
              style: const TextStyle(color: Colors.redAccent),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton(
            key: const ValueKey('guardar-festivo'),
            onPressed: _guardando ? null : _guardar,
            child: _guardando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(t.save),
          ),
        ],
      ),
    );
  }
}
