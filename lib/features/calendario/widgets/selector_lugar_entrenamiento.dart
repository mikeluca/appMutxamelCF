import 'package:flutter/services.dart' show MaxLengthEnforcement;
import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../model/lugares_entrenamiento_model.dart';
import '../services/calendario_service.dart';

const int maximoObservaciones = 500;

const String _valorOtro = '__otro__';
const String _valorSinLugar = '__sin_lugar__';

/// El desplegable del lugar de un entrenamiento: «Sin lugar», las opciones predefinidas y «Otro…» (texto libre, con
/// sugerencias de los lugares que ya se usan). Un lugar guardado que no es de la lista se abre como «Otro…» con su texto.
/// Avisa con [onChanged] del lugar elegido (null si no hay).
class SelectorLugarEntrenamiento extends StatefulWidget {
  const SelectorLugarEntrenamiento({
    super.key,
    required this.calendarioService,
    required this.onChanged,
    this.lugarInicial,
    this.sugerencias = const [],
    this.enabled = true,
    this.onConfig,
  });

  final CalendarioService calendarioService;
  final String? lugarInicial;

  /// Lugares ya usados en Coordinación → Horarios, para «Otro…».
  final List<String> sugerencias;
  final bool enabled;
  final ValueChanged<String?> onChanged;

  /// Avisa de lo que manda el servidor (lugares y zonas) en cuanto llega, para que el formulario sepa qué lugares tienen zonas.
  final ValueChanged<LugaresEntrenamientoModel>? onConfig;

  @override
  State<SelectorLugarEntrenamiento> createState() =>
      _SelectorLugarEntrenamientoState();
}

class _SelectorLugarEntrenamientoState
    extends State<SelectorLugarEntrenamiento> {
  List<String> _predefinidos = LugaresEntrenamientoModel.porDefecto.predefinidos;
  late final TextEditingController _otroController;
  final FocusNode _otroFocus = FocusNode();
  late String _seleccion;

  @override
  void initState() {
    super.initState();

    final inicial = widget.lugarInicial?.trim() ?? '';

    _otroController = TextEditingController();

    if (inicial.isEmpty) {
      _seleccion = _valorSinLugar;
    } else if (_predefinidos.contains(inicial)) {
      _seleccion = inicial;
    } else {
      _seleccion = _valorOtro;
      _otroController.text = inicial;
    }

    _cargarPredefinidos();
  }

  Future<void> _cargarPredefinidos() async {
    final config = await widget.calendarioService.obtenerLugaresEntrenamiento();
    final lista = config.predefinidos;

    if (!mounted || lista.isEmpty) return;

    widget.onConfig?.call(config);

    final inicial = widget.lugarInicial?.trim() ?? '';

    setState(() {
      _predefinidos = lista;

      // Un lugar que el servidor sí tiene como opción deja de ser «Otro…»
      if (_seleccion == _valorOtro && lista.contains(inicial)) {
        _seleccion = inicial;
        _otroController.clear();
      }
    });
  }

  @override
  void dispose() {
    _otroController.dispose();
    _otroFocus.dispose();
    super.dispose();
  }

  void _avisar() {
    if (_seleccion == _valorSinLugar) {
      widget.onChanged(null);
    } else if (_seleccion == _valorOtro) {
      final texto = _otroController.text.trim();

      widget.onChanged(texto.isEmpty ? null : texto);
    } else {
      widget.onChanged(_seleccion);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final opciones = _predefinidos;
    final valor =
        _seleccion == _valorOtro ||
            _seleccion == _valorSinLugar ||
            opciones.contains(_seleccion)
        ? _seleccion
        : _valorOtro;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<String>(
          key: const ValueKey('selector-lugar'),
          initialValue: valor,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: t.weeklySchedulePlaceLabel,
            border: const OutlineInputBorder(),
          ),
          items: [
            DropdownMenuItem(
              value: _valorSinLugar,
              child: Text(t.trainingPlaceNone),
            ),
            for (final l in opciones)
              DropdownMenuItem(
                value: l,
                child: Text(l, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
            DropdownMenuItem(
              value: _valorOtro,
              child: Text(t.trainingPlaceOther),
            ),
          ],
          selectedItemBuilder: (context) => [
            Text(t.trainingPlaceNone),
            for (final l in opciones)
              Text(l, maxLines: 2, overflow: TextOverflow.ellipsis),
            Text(t.trainingPlaceOther),
          ],
          onChanged: widget.enabled
              ? (v) {
                  if (v == null) return;

                  setState(() => _seleccion = v);
                  _avisar();
                }
              : null,
        ),
        if (valor == _valorOtro) ...[
          const SizedBox(height: 10),
          RawAutocomplete<String>(
            textEditingController: _otroController,
            focusNode: _otroFocus,
            optionsBuilder: (v) {
              final texto = v.text.trim().toLowerCase();

              return widget.sugerencias
                  .where((l) => !opciones.contains(l))
                  .where(
                    (l) =>
                        l.toLowerCase().contains(texto) &&
                        l.toLowerCase() != texto,
                  );
            },
            onSelected: (_) => _avisar(),
            fieldViewBuilder: (context, controller, focus, onSubmitted) =>
                TextField(
                  key: const ValueKey('campo-lugar'),
                  controller: controller,
                  focusNode: focus,
                  enabled: widget.enabled,
                  maxLength: 150,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  buildCounter:
                      (
                        context, {
                        required currentLength,
                        required isFocused,
                        maxLength,
                      }) => null,
                  decoration: InputDecoration(
                    labelText: t.trainingPlaceOtherHint,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) => _avisar(),
                ),
            optionsViewBuilder: (context, onSelected, options) => Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 200,
                    maxWidth: 260,
                  ),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    children: [
                      for (final o in options)
                        ListTile(
                          key: ValueKey('sugerencia-lugar-$o'),
                          dense: true,
                          title: Text(o),
                          onTap: () => onSelected(o),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// El campo de Observaciones de un entrenamiento (varias líneas, hasta 500 caracteres con contador). [ayuda] es el texto
/// de debajo (para el horario semanal, que se copia a las sesiones).
class CampoObservacionesEntrenamiento extends StatelessWidget {
  const CampoObservacionesEntrenamiento({
    super.key,
    required this.controller,
    required this.ayuda,
    this.enabled = true,
  });

  final TextEditingController controller;
  final String ayuda;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return TextField(
      key: const ValueKey('campo-observaciones'),
      controller: controller,
      enabled: enabled,
      minLines: 2,
      maxLines: 5,
      maxLength: maximoObservaciones,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(
        labelText: t.trainingNotesLabel,
        helperText: ayuda,
        helperMaxLines: 3,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

/// Las observaciones listas para enviar: sin espacios sobrantes; null si están vacías (en un PUT, null las borra).
String? observacionesParaEnviar(String texto) {
  final limpio = texto.trim();

  return limpio.isEmpty ? null : limpio;
}

/// «📝 texto» de las observaciones de un entrenamiento. No pinta nada si no hay: el servidor solo las manda al cuerpo
/// técnico y a coordinación, así que la app no decide quién las ve.
class ObservacionesEntrenamientoTexto extends StatelessWidget {
  const ObservacionesEntrenamientoTexto(this.texto, {super.key});

  final String? texto;

  @override
  Widget build(BuildContext context) {
    final contenido = texto?.trim() ?? '';

    if (contenido.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text(
        '📝 $contenido',
        key: const ValueKey('observaciones-entrenamiento'),
        style: TextStyle(
          fontSize: 13,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
