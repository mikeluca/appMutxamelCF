import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';

/// Ámbar oscuro de "Suspendido": distinto del rojo de "Cancelado" y legible sobre claro y oscuro.
const Color colorSuspendido = Color(0xFFB26A00);

/// La etiqueta «Suspendido» en ámbar.
class EtiquetaSuspendido extends StatelessWidget {
  const EtiquetaSuspendido({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Container(
      key: const ValueKey('etiqueta-suspendido'),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorSuspendido.withValues(alpha: 0.15),
        border: Border.all(color: colorSuspendido),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        t.matchStatusSuspended,
        style: const TextStyle(
          color: colorSuspendido,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// «Suspendido» con su motivo debajo si lo hay y, con [conNotaFecha], «Pendiente de nueva fecha».
class BloqueSuspendido extends StatelessWidget {
  final String? motivo;
  final bool conNotaFecha;
  final CrossAxisAlignment alineacion;

  const BloqueSuspendido({
    super.key,
    this.motivo,
    this.conNotaFecha = false,
    this.alineacion = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final texto = motivo?.trim();
    final colores = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: alineacion,
      mainAxisSize: MainAxisSize.min,
      children: [
        const EtiquetaSuspendido(),
        if (texto != null && texto.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              texto,
              key: const ValueKey('motivo-suspension'),
              textAlign: alineacion == CrossAxisAlignment.center
                  ? TextAlign.center
                  : TextAlign.start,
              style: TextStyle(fontSize: 12, color: colores.onSurfaceVariant),
            ),
          ),
        if (conNotaFecha)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              t.matchSuspendedPendingDate,
              key: const ValueKey('pendiente-nueva-fecha'),
              style: TextStyle(
                fontSize: 12,
                fontStyle: FontStyle.italic,
                color: colores.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
