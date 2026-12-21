import '../../../core/version/tema_arranque.dart';
import '../../../l10n/gen/app_localizations.dart';
import 'tema_arranque_capa.dart';

/// El saludo corto de cada tema en el idioma activo, o null sin tema. En Año Nuevo, el año que empieza.
String? saludoDeTema(AppLocalizations t, TemaArranque tema, DateTime hoy) =>
    switch (tema) {
      TemaArranque.navidad => t.bootGreetingChristmas,
      TemaArranque.anoNuevo => t.bootGreetingNewYear('${anioQueEmpieza(hoy)}'),
      TemaArranque.reyes => t.bootGreetingKings,
      TemaArranque.pascua => t.bootGreetingEaster,
      TemaArranque.hogueras => t.bootGreetingBonfires,
      TemaArranque.verano => t.bootGreetingSummer,
      TemaArranque.diaComunitat => t.bootGreetingValencianDay,
      TemaArranque.morosCristianos => t.bootGreetingMoorsChristians,
      TemaArranque.cancerMama => t.bootGreetingBreastCancer,
      TemaArranque.ninguno => null,
    };

/// El nombre del tema en el panel de festivos (desplegable y lista).
String nombreDeTema(AppLocalizations t, TemaArranque tema) => switch (tema) {
  TemaArranque.navidad => t.holidayThemeChristmas,
  TemaArranque.anoNuevo => t.holidayThemeNewYear,
  TemaArranque.reyes => t.holidayThemeKings,
  TemaArranque.pascua => t.holidayThemeEaster,
  TemaArranque.hogueras => t.holidayThemeBonfires,
  TemaArranque.verano => t.holidayThemeSummer,
  TemaArranque.diaComunitat => t.holidayThemeValencianDay,
  TemaArranque.morosCristianos => t.holidayThemeMoorsChristians,
  TemaArranque.cancerMama => t.holidayThemeBreastCancer,
  TemaArranque.ninguno => t.holidayThemeNone,
};
