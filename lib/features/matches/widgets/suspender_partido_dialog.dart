import 'package:material_ui/material_ui.dart';

import '../../../l10n/gen/app_localizations.dart';
import '../models/match_model.dart';
import '../services/match_service.dart';

/// El motivo y si se avisa al equipo que se eligen al suspender un partido.
class DatosSuspension {
  final String? motivo;
  final bool avisar;

  const DatosSuspension({this.motivo, this.avisar = false});
}

/// Pide el motivo (opcional, máx. 200) y si se avisa al equipo («Avisar» apagado por defecto). Null si se cancela.
Future<DatosSuspension?> pedirDatosSuspension(BuildContext context) {
  return showDialog<DatosSuspension>(
    context: context,
    builder: (_) => const _DialogoSuspension(),
  );
}

class _DialogoSuspension extends StatefulWidget {
  const _DialogoSuspension();

  @override
  State<_DialogoSuspension> createState() => _DialogoSuspensionState();
}

class _DialogoSuspensionState extends State<_DialogoSuspension> {
  final TextEditingController _motivo = TextEditingController();
  bool _avisar = false;

  @override
  void dispose() {
    _motivo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(t.matchSuspendDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              key: const ValueKey('suspension-motivo'),
              controller: _motivo,
              maxLength: 200,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(
                labelText: t.matchSuspendReasonLabel,
                helperText: t.matchSuspendReasonHelp,
                helperMaxLines: 3,
                border: const OutlineInputBorder(),
              ),
            ),
            SwitchListTile(
              key: const ValueKey('suspension-avisar'),
              contentPadding: EdgeInsets.zero,
              value: _avisar,
              title: Text(t.matchSuspendNotifyLabel),
              subtitle: Text(t.matchSuspendNotifyHelp),
              onChanged: (v) => setState(() => _avisar = v),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.cancel),
        ),
        FilledButton(
          key: const ValueKey('suspension-confirmar'),
          onPressed: () => Navigator.pop(
            context,
            DatosSuspension(motivo: _motivo.text, avisar: _avisar),
          ),
          child: Text(t.matchSuspendButton),
        ),
      ],
    );
  }
}

/// La acción completa desde un menú: si el partido no está suspendido, pide el motivo y lo suspende; si ya lo está, le
/// quita la suspensión. Enseña el resultado (o el mensaje del servidor si responde 400 o 403) y devuelve true si algo
/// cambió, para que la pantalla se recargue.
Future<bool> suspenderOQuitarSuspension(
  BuildContext context,
  MatchModel partido, {
  MatchService? servicio,
}) async {
  final t = AppLocalizations.of(context);
  final mensajero = ScaffoldMessenger.of(context);
  final matchService = servicio ?? MatchService();
  final id = partido.id;

  if (id == null) return false;

  try {
    if (partido.suspendido) {
      // Un solo toque borra el motivo: antes se pide confirmación.
      final seguir = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(t.matchSuspendRemoveConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(t.cancel),
            ),
            FilledButton(
              key: const ValueKey('confirmar-quitar-suspension'),
              onPressed: () => Navigator.pop(context, true),
              child: Text(t.matchSuspendRemoveButton),
            ),
          ],
        ),
      );

      if (seguir != true) return false;

      await matchService.quitarSuspension(id);
      mensajero.showSnackBar(SnackBar(content: Text(t.matchSuspendRemoved)));

      return true;
    }

    final datos = await pedirDatosSuspension(context);

    if (datos == null) return false;

    await matchService.suspenderPartido(
      partidoId: id,
      motivo: datos.motivo,
      avisar: datos.avisar,
    );
    mensajero.showSnackBar(SnackBar(content: Text(t.matchSuspendedSaved)));

    return true;
  } catch (e) {
    // El mensaje del servidor (400/403) tal cual
    mensajero.showSnackBar(SnackBar(content: Text(e.toString())));

    return false;
  }
}

/// Si el icono de suspender (o de quitar la suspensión) se ofrece para [partido]: no si está cancelado, el rival se ha
/// retirado o ya tiene resultado (el servidor lo rechaza siempre). Un suspendido sí, aunque su fecha haya pasado.
bool admiteSuspension(MatchModel partido) =>
    !partido.cancelado &&
    !partido.rivalRetirado &&
    (partido.suspendido || (!partido.estaJugado && partido.golesFavor == null));
