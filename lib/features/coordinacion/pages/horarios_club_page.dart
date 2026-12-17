import 'package:material_ui/material_ui.dart';

import '../../../core/utils/mensaje_error.dart';
import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../calendario/model/horario_club_model.dart';
import '../../calendario/model/horario_entrenamiento_model.dart';
import '../../calendario/model/lugares_entrenamiento_model.dart';
import '../../calendario/services/calendario_service.dart';
import '../../calendario/widgets/horario_form_dialog.dart';
import '../../calendario/widgets/selector_lugar_entrenamiento.dart';
import '../../calendario/widgets/selector_horas.dart';
import '../widgets/horarios_dia_widgets.dart';

/// Colores de las categorías (la misma paleta en toda la pantalla, en el orden del club).
const List<Color> paletaCategorias = [
  Color(0xFF1E88E5),
  Color(0xFF43A047),
  Color(0xFFE53935),
  Color(0xFFFB8C00),
  Color(0xFF8E24AA),
  Color(0xFF00ACC1),
  Color(0xFF6D4C41),
  Color(0xFFD81B60),
  Color(0xFF7CB342),
  Color(0xFF3949AB),
];

/// Coordinación → Horarios (solo coordinador y ADMIN_APP): el horario semanal de entrenamientos de todos los equipos de la
/// temporada activa, por día. Tocar un horario lo edita; «Añadir horario» y los equipos sin horario lo crean. Nada se guarda
/// en el móvil.
class HorariosClubPage extends StatefulWidget {
  const HorariosClubPage({super.key, this.servicio});

  /// Solo para los tests; sin él, el servicio de siempre.
  final CalendarioService? servicio;

  @override
  State<HorariosClubPage> createState() => _HorariosClubPageState();
}

class _HorariosClubPageState extends State<HorariosClubPage> {
  late final CalendarioService _servicio =
      widget.servicio ?? CalendarioService();

  late Future<CuadranteClubModel> _futuro;

  int? _dia;
  String? _categoria;
  bool _verInactivos = false;
  bool _verCuadrante = false;

  AppLocalizations get _t => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _futuro = _servicio.obtenerCuadranteClub();
  }

  Future<void> _recargar() async {
    setState(() {
      _futuro = _servicio.obtenerCuadranteClub();
    });
    await _futuro.catchError((_) => const CuadranteClubModel());
  }

  List<HorarioClubModel> _visibles(CuadranteClubModel c) => [
    for (final h in c.horarios)
      if (_verInactivos || h.activo) h,
  ];

  /// Los días con chip: de lunes a viernes siempre; sábado y domingo solo si tienen algún horario.
  List<int> _dias(CuadranteClubModel c) {
    final conHorario = {for (final h in _visibles(c)) h.diaSemana};

    return [
      for (var d = 1; d <= 7; d++)
        if (d <= 5 || conHorario.contains(d)) d,
    ];
  }

  /// Al abrir: hoy si es un día con chip y tiene horarios; si no, el lunes. Después, el elegido mientras siga siendo válido.
  int _diaActual(CuadranteClubModel c) {
    final dias = _dias(c);
    final elegido = _dia;

    if (elegido != null && dias.contains(elegido)) return elegido;

    final hoy = DateTime.now().weekday;
    final visibles = _visibles(c);

    if (elegido == null &&
        dias.contains(hoy) &&
        visibles.any((h) => h.diaSemana == hoy)) {
      return hoy;
    }

    return 1;
  }

  Color _color(CuadranteClubModel c, String categoria) {
    final i = c.categorias.indexOf(categoria);

    return paletaCategorias[(i < 0 ? 0 : i) % paletaCategorias.length];
  }

  String _diaCorto(int d) {
    final t = _t;

    return switch (d) {
      1 => t.schedulesDayShort1,
      2 => t.schedulesDayShort2,
      3 => t.schedulesDayShort3,
      4 => t.schedulesDayShort4,
      5 => t.schedulesDayShort5,
      6 => t.schedulesDayShort6,
      _ => t.schedulesDayShort7,
    };
  }

  String _diaLargo(int d) {
    final t = _t;

    return switch (d) {
      1 => t.weekdayMonday,
      2 => t.weekdayTuesday,
      3 => t.weekdayWednesday,
      4 => t.weekdayThursday,
      5 => t.weekdayFriday,
      6 => t.weekdaySaturday,
      _ => t.weekdaySunday,
    };
  }

  Future<void> _abrir(
    CuadranteClubModel c, {
    HorarioClubModel? existente,
    int? equipoId,
    required int dia,
  }) async {
    final resultado = await showDialog<ResultadoHorarioForm>(
      context: context,
      builder: (_) => HorarioFormDialog(
        calendarioService: _servicio,
        equipoId: existente?.equipoId ?? equipoId,
        equipos: existente == null ? c.equipos : null,
        mostrarEquipo: existente != null,
        horarioExistente: existente == null
            ? null
            : HorarioEntrenamientoModel(
                id: existente.id,
                equipoId: existente.equipoId,
                equipo: existente.equipoNombre,
                diaSemana: existente.diaSemana,
                hora: existente.hora,
                horaFin: existente.horaFin,
                lugar: existente.lugar,
                observaciones: existente.observaciones,
                zona: existente.zona,
                activo: existente.activo,
              ),
        diaInicial: existente?.diaSemana ?? dia,
        lugares: c.lugares,
        permitirBorrar: true,
      ),
    );

    if (resultado == null || !mounted) return;

    await _recargar();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          resultado == ResultadoHorarioForm.borrado
              ? _t.schedulesDeleted
              : _t.schedulesSaved,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = _t;

    return FutureBuilder<CuadranteClubModel>(
      future: _futuro,
      builder: (context, snapshot) {
        final listo = snapshot.connectionState == ConnectionState.done;
        final datos = snapshot.hasData ? snapshot.data : null;

        return Scaffold(
          appBar: AppBar(title: ClubAppBarTitle(titulo: t.schedulesTitle)),
          floatingActionButton: datos == null
              ? null
              : FloatingActionButton.extended(
                  key: const ValueKey('anadir-horario'),
                  onPressed: () => _abrir(datos, dia: _diaActual(datos)),
                  icon: const Icon(Icons.add),
                  label: Text(t.schedulesAdd),
                ),
          body: !listo
              ? const Center(child: CircularProgressIndicator())
              : snapshot.hasError
              ? _error(snapshot.error)
              : _contenido(datos!),
        );
      },
    );
  }

  Widget _error(Object? error) {
    final t = _t;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 40),
        const Icon(Icons.error_outline, size: 56, color: Colors.redAccent),
        const SizedBox(height: 12),
        Text(
          mensajeDeAdmin(t, error),
          key: const ValueKey('error-horarios'),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Center(
          child: FilledButton(
            key: const ValueKey('reintentar-horarios'),
            onPressed: _recargar,
            child: Text(t.retry),
          ),
        ),
      ],
    );
  }

  Widget _contenido(CuadranteClubModel c) {
    final t = _t;
    final colors = Theme.of(context).colorScheme;

    if (c.horarios.isEmpty && c.equiposSinHorario.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 40),
          Text(
            t.schedulesEmpty,
            key: const ValueKey('horarios-vacio'),
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.onSurfaceVariant),
          ),
        ],
      );
    }

    final dias = _dias(c);
    final dia = _diaActual(c);
    final categorias = c.categorias;

    final delDia =
        [
          for (final h in _visibles(c))
            if (h.diaSemana == dia &&
                (_categoria == null || h.categoria == _categoria))
              h,
        ]..sort((a, b) {
          final porHora = a.hora.compareTo(b.hora);

          return porHora != 0
              ? porHora
              : a.ordenEquipo.compareTo(b.ordenEquipo);
        });

    return RefreshIndicator(
      onRefresh: _recargar,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          Wrap(
            spacing: 8,
            children: [
              for (final d in dias)
                ChoiceChip(
                  key: ValueKey('dia-$d'),
                  label: Text(_diaCorto(d)),
                  tooltip: _diaLargo(d),
                  selected: d == dia,
                  onSelected: (_) => setState(() => _dia = d),
                ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String?>(
            key: const ValueKey('filtro-categoria'),
            initialValue: _categoria,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: t.schedulesCategoryLabel,
              border: const OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem<String?>(
                value: null,
                child: Text(t.schedulesAllCategories),
              ),
              for (final cat in categorias)
                DropdownMenuItem<String?>(value: cat, child: Text(cat)),
            ],
            onChanged: (v) => setState(() => _categoria = v),
          ),
          SwitchListTile(
            key: const ValueKey('ver-inactivos'),
            contentPadding: EdgeInsets.zero,
            title: Text(t.schedulesShowInactive),
            value: _verInactivos,
            onChanged: (v) => setState(() => _verInactivos = v),
          ),
          const SizedBox(height: 4),
          if (delDia.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                t.schedulesNoneThatDay,
                key: const ValueKey('sin-horarios-dia'),
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            ),
          SwitchListTile(
            key: const ValueKey('ver-cuadrante'),
            contentPadding: EdgeInsets.zero,
            title: Text(t.scheduleViewAsGrid),
            value: _verCuadrante,
            onChanged: (v) => setState(() => _verCuadrante = v),
          ),
          if (_verCuadrante && delDia.isNotEmpty)
            CuadranteDia(
              horarios: delDia,
              colorDe: (h) => _color(c, h.categoria),
              onTap: (h) => _abrir(c, existente: h, dia: dia),
            )
          else
            for (final g in ordenGruposLista) ...[
              if (delDia.any((h) => grupoDe(h) == g)) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 6),
                  child: Text(
                    tituloGrupo(t, g),
                    key: ValueKey('grupo-${g.name}'),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                ),
                for (final h in delDia)
                  if (grupoDe(h) == g) _fila(c, h, dia),
              ],
            ],
          if (c.equiposSinHorario.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              key: const ValueKey('equipos-sin-horario'),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.schedulesTeamsWithout,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final e in c.equiposSinHorario)
                          ActionChip(
                            key: ValueKey('sin-horario-${e.id}'),
                            label: Text(e.nombre),
                            onPressed: () =>
                                _abrir(c, equipoId: e.id, dia: dia),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _fila(CuadranteClubModel c, HorarioClubModel h, int dia) {
    final t = _t;
    final colors = Theme.of(context).colorScheme;
    final color = h.activo ? _color(c, h.categoria) : Colors.grey;
    final textoColor = h.activo ? colors.onSurface : colors.onSurfaceVariant;

    return Card(
      key: ValueKey('horario-${h.id}'),
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _abrir(c, existente: h, dia: dia),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 6, color: color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              h.equipoNombre,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: textoColor,
                              ),
                            ),
                          ),
                          if (!h.activo)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                t.schedulesInactive,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Semantics(
                        label: textoFranjaAccesible(t, h.hora, h.horaFin),
                        excludeSemantics: true,
                        child: Text(
                          h.franja,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: textoColor,
                          ),
                        ),
                      ),
                      if (duracionTexto(t, h.hora, h.horaFin).isNotEmpty)
                        Text(
                          duracionTexto(t, h.hora, h.horaFin),
                          key: ValueKey('duracion-${h.id}'),
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      if (lugarConZona(t, h.lugar, h.zona) != null)
                        Text(
                          lugarConZona(t, h.lugar, h.zona)!,
                          style: TextStyle(color: colors.onSurfaceVariant),
                        ),
                      ObservacionesEntrenamientoTexto(h.observaciones),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
