import 'package:material_ui/material_ui.dart';

import '../../../core/utils/fecha_visualizacion.dart';
import '../../../core/utils/mensaje_error.dart';
import '../../../core/version/tema_arranque.dart';
import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../splash/splash_page.dart' show SplashMedidas;
import '../../splash/splash_visual.dart';
import '../../splash/temas/saludo_tema.dart';
import '../models/tema_app_model.dart';
import '../services/temas_app_service.dart';

/// El tema con el que se solapa [tema] (otro con días en común, que no sea él mismo), o null. No impide guardar: solo
/// avisa de que esos días se verá el que empieza más tarde.
TemaAppModel? temaSolapado({
  required List<TemaAppModel> otros,
  required int? idPropio,
  required DateTime inicio,
  required DateTime fin,
}) {
  for (final o in otros) {
    if (idPropio != null && o.id == idPropio) continue;

    if (!o.fechaInicio.isAfter(fin) && !o.fechaFin.isBefore(inicio)) return o;
  }

  return null;
}

/// Los temas de la app por fecha (Área Club → Administración → Temas, solo ADMIN_APP). Lista, alta, edición, borrado y
/// vista previa de la pantalla de arranque con cada tema.
class TemasAppPage extends StatefulWidget {
  const TemasAppPage({super.key, this.servicio = const TemasAppService()});

  final TemasAppService servicio;

  @override
  State<TemasAppPage> createState() => _TemasAppPageState();
}

class _TemasAppPageState extends State<TemasAppPage> {
  late Future<TemasAppModel> _futuro;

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
    await _futuro.catchError((_) => const TemasAppModel());
  }

  Future<void> _abrirFormulario(
    List<TemaAppModel> todos, {
    TemaAppModel? existente,
  }) async {
    final guardado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => TemaAppFormPage(
          servicio: widget.servicio,
          todos: todos,
          existente: existente,
        ),
      ),
    );

    if (guardado != true || !mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(_t.themeSaved)));

    await _recargar();
  }

  Future<void> _borrar(TemaAppModel tema) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_t.themeDeleteConfirmTitle),
        content: Text(_t.themeDeleteConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_t.cancel),
          ),
          FilledButton(
            key: const ValueKey('confirmar-borrar-tema'),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(context, true),
            child: Text(_t.delete),
          ),
        ],
      ),
    );

    if (confirmado != true || tema.id == null || !mounted) return;

    try {
      await widget.servicio.eliminar(tema.id!);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(mensajeDeAdmin(_t, e))));

      return;
    }

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(_t.themeDeleted)));

    await _recargar();
  }

  String _fechas(TemaAppModel p) =>
      '${formatearFechaConDiaSemana(p.fechaInicio, _t)} – '
      '${formatearFechaConDiaSemana(p.fechaFin, _t)}';

  String _textoEstado(EstadoTemaApp estado) => switch (estado) {
    EstadoTemaApp.activo => _t.themeStateActive,
    EstadoTemaApp.proximo => _t.themeStateNext,
    EstadoTemaApp.pasado => _t.themeStatePast,
  };

  @override
  Widget build(BuildContext context) {
    final t = _t;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: ClubAppBarTitle(titulo: t.themesTitle)),
      floatingActionButton: FutureBuilder<TemasAppModel>(
        future: _futuro,
        builder: (context, snapshot) => FloatingActionButton.extended(
          key: const ValueKey('anadir-tema'),
          onPressed: () => _abrirFormulario(snapshot.data?.temas ?? const []),
          icon: const Icon(Icons.add),
          label: Text(t.themesAdd),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _recargar,
        child: FutureBuilder<TemasAppModel>(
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
                    key: const ValueKey('error-temas'),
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

            final datos = snapshot.data!;
            final activo = datos.activoHoy;

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                Text(
                  activo == null
                      ? t.themesTodayNone
                      : t.themesTodayActive(
                          activo.nombre.isEmpty
                              ? nombreDeTema(t, activo.tema)
                              : activo.nombre,
                        ),
                  key: const ValueKey('tema-hoy'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                if (datos.temas.isEmpty)
                  Text(
                    t.themesEmpty,
                    key: const ValueKey('temas-vacio'),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                for (final p in datos.temas) ...[
                  Card(
                    key: ValueKey('tema-${p.id}'),
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      leading: Icon(
                        Icons.palette_outlined,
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
                            '${nombreDeTema(t, p.tema)}\n'
                            '${_fechas(p)}\n'
                            '${t.holidayDaysCount(p.dias)}',
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                Chip(
                                  key: ValueKey('estado-tema-${p.id}'),
                                  label: Text(_textoEstado(p.estado)),
                                  visualDensity: VisualDensity.compact,
                                ),
                                if (p.ganaHoy)
                                  Chip(
                                    key: ValueKey('gana-hoy-${p.id}'),
                                    label: Text(t.themeWinsToday),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                if (p.oculto)
                                  Chip(
                                    key: ValueKey('oculto-${p.id}'),
                                    label: Text(t.themeHiddenBadge),
                                    visualDensity: VisualDensity.compact,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      isThreeLine: true,
                      onTap: () => _abrirFormulario(datos.temas, existente: p),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            tooltip: t.themeEditTooltip,
                            onPressed: () =>
                                _abrirFormulario(datos.temas, existente: p),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.redAccent,
                            ),
                            tooltip: t.themeDeleteTooltip,
                            onPressed: () => _borrar(p),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Alta y edición de un tema: nombre, tema (los siete con adornos), inicio y fin. Al elegir el tema se propone su
/// nombre si el campo está vacío. Si se solapa con otro, lo dice sin impedir guardar. Con "Vista previa" se ve la pantalla
/// de arranque con ese tema. Al guardar, devuelve true.
class TemaAppFormPage extends StatefulWidget {
  const TemaAppFormPage({
    super.key,
    this.servicio = const TemasAppService(),
    this.todos = const [],
    this.existente,
  });

  final TemasAppService servicio;

  /// Todos los temas de la lista, para avisar de los solapes.
  final List<TemaAppModel> todos;
  final TemaAppModel? existente;

  @override
  State<TemaAppFormPage> createState() => _TemaAppFormPageState();
}

class _TemaAppFormPageState extends State<TemaAppFormPage> {
  late final TextEditingController _nombre = TextEditingController(
    text: widget.existente?.nombre ?? '',
  );
  late TemaArranque _tema = widget.existente?.tema ?? TemaArranque.ninguno;
  late DateTime? _inicio = widget.existente?.fechaInicio;
  late DateTime? _fin = widget.existente?.fechaFin;

  String? _error;
  bool _guardando = false;

  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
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
        if (_fin != null && _fin!.isBefore(fecha)) _fin = fecha;
      } else {
        _fin = fecha;
      }
    });
  }

  String? _validar() {
    final t = _t;

    if (_nombre.text.trim().isEmpty) return t.themeNameRequired;

    if (_tema == TemaArranque.ninguno) return t.themeSelectRequired;

    if (_inicio == null || _fin == null || _fin!.isBefore(_inicio!)) {
      return t.holidayEndBeforeStart;
    }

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

    try {
      final existente = widget.existente;

      if (existente?.id == null) {
        await widget.servicio.crear(
          nombre: _nombre.text,
          tema: _tema,
          inicio: _inicio!,
          fin: _fin!,
        );
      } else {
        await widget.servicio.actualizar(
          id: existente!.id!,
          nombre: _nombre.text,
          tema: _tema,
          inicio: _inicio!,
          fin: _fin!,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _guardando = false;
        _error = mensajeDeAdmin(_t, e);
      });
    }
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

    final solapado = _inicio != null && _fin != null
        ? temaSolapado(
            otros: widget.todos,
            idPropio: widget.existente?.id,
            inicio: _inicio!,
            fin: _fin!,
          )
        : null;

    return Scaffold(
      appBar: AppBar(
        title: ClubAppBarTitle(
          titulo: editando ? t.themeFormTitleEdit : t.themeFormTitleNew,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<TemaArranque>(
            key: const ValueKey('tema-selector'),
            isExpanded: true,
            initialValue: _tema == TemaArranque.ninguno ? null : _tema,
            decoration: InputDecoration(
              labelText: t.themeSelectLabel,
              border: const OutlineInputBorder(),
            ),
            items: [
              for (final tema in TemaArranque.conAdornos)
                DropdownMenuItem(
                  value: tema,
                  child: Text(nombreDeTema(t, tema)),
                ),
            ],
            onChanged: _guardando
                ? null
                : (v) => setState(() {
                    _tema = v ?? TemaArranque.ninguno;

                    // Con el nombre vacío, se propone el del tema.
                    if (_nombre.text.trim().isEmpty && v != null) {
                      _nombre.text = nombreDeTema(t, v);
                    }
                  }),
          ),
          const SizedBox(height: 14),
          TextField(
            key: const ValueKey('tema-nombre'),
            controller: _nombre,
            enabled: !_guardando,
            maxLength: 100,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: t.themeNameLabel,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          _campoFecha(
            clave: const ValueKey('tema-inicio'),
            etiqueta: t.holidayStartLabel,
            valor: _inicio,
            inicio: true,
          ),
          const SizedBox(height: 14),
          _campoFecha(
            clave: const ValueKey('tema-fin'),
            etiqueta: t.holidayEndLabel,
            valor: _fin,
            inicio: false,
          ),
          if (solapado != null) ...[
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.themeOverlap(solapado.nombre),
                    key: const ValueKey('aviso-solape'),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          OutlinedButton.icon(
            key: const ValueKey('vista-previa-tema'),
            onPressed: _tema == TemaArranque.ninguno
                ? null
                : () => Navigator.push<void>(
                    context,
                    PageRouteBuilder<void>(
                      opaque: true,
                      pageBuilder: (_, _, _) =>
                          VistaPreviaTemaPage(tema: _tema),
                    ),
                  ),
            icon: const Icon(Icons.visibility_outlined),
            label: Text(t.themePreview),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              key: const ValueKey('error-tema'),
              style: const TextStyle(color: Colors.redAccent),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton(
            key: const ValueKey('guardar-tema'),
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

/// La pantalla de arranque a pantalla completa con [tema], tal como la verá la gente (escudo, saludo, adornos y
/// patrocinadores). Se cierra al tocar o con atrás. No toca la red ni guarda nada.
class VistaPreviaTemaPage extends StatefulWidget {
  const VistaPreviaTemaPage({super.key, required this.tema, this.hoy});

  final TemaArranque tema;

  /// Solo para tests: el día de hoy.
  final DateTime? hoy;

  @override
  State<VistaPreviaTemaPage> createState() => _VistaPreviaTemaPageState();
}

class _VistaPreviaTemaPageState extends State<VistaPreviaTemaPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animacion = AnimationController(
    vsync: this,
    duration: SplashMedidas.animacion,
  );

  bool _iniciada = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_iniciada) return;
    _iniciada = true;

    // "Reducir movimiento": todo a la vista, sin escritura ni latido (igual que el arranque).
    if (MediaQuery.disableAnimationsOf(context)) {
      _animacion.value = 1;
    } else {
      _animacion.forward();
    }
  }

  @override
  void dispose() {
    _animacion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: const ValueKey('vista-previa-tema-pantalla'),
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.maybePop(context),
      child: SplashVisual(
        tema: widget.tema,
        hoy: widget.hoy ?? DateTime.now(),
        animacion: _animacion,
      ),
    );
  }
}
