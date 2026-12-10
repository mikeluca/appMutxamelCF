import 'package:material_ui/material_ui.dart';

/// El avatar del club (su escudo, recortado en círculo): lo que se enseña en lugar de las iniciales o del avatar de una
/// persona cuando un aviso lo firma el club ("Mutxamel CF"), sin autor.
class AvatarClub extends StatelessWidget {
  const AvatarClub({super.key, this.tamano = 46});

  final double tamano;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('avatar-club'),
      width: tamano,
      height: tamano,
      padding: EdgeInsets.all(tamano * 0.12),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Image.asset(
        'assets/images/escudo.png',
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        errorBuilder: (context, error, stackTrace) =>
            Icon(Icons.shield_outlined, size: tamano * 0.6),
      ),
    );
  }
}
