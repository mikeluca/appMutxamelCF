import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @navHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navHome;

  /// No description provided for @navMatches.
  ///
  /// In es, this message translates to:
  /// **'Partidos'**
  String get navMatches;

  /// No description provided for @navStore.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get navStore;

  /// No description provided for @navClub.
  ///
  /// In es, this message translates to:
  /// **'Club'**
  String get navClub;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @linkOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido abrir el enlace'**
  String get linkOpenError;

  /// No description provided for @homeNotificationsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get homeNotificationsTooltip;

  /// No description provided for @homeAreaClub.
  ///
  /// In es, this message translates to:
  /// **'Área Club'**
  String get homeAreaClub;

  /// No description provided for @homeLatestNews.
  ///
  /// In es, this message translates to:
  /// **'Últimas noticias'**
  String get homeLatestNews;

  /// No description provided for @homeOurSponsors.
  ///
  /// In es, this message translates to:
  /// **'Nuestros patrocinadores'**
  String get homeOurSponsors;

  /// No description provided for @homeSponsorsHint.
  ///
  /// In es, this message translates to:
  /// **'Pulsa en un patrocinador para conocer más acerca de él.'**
  String get homeSponsorsHint;

  /// No description provided for @homeNewsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las noticias.'**
  String get homeNewsLoadError;

  /// No description provided for @homeNoNewsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay noticias disponibles.'**
  String get homeNoNewsAvailable;

  /// No description provided for @homeMatchLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar el partido.'**
  String get homeMatchLoadError;

  /// No description provided for @matchUpcoming.
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMO PARTIDO'**
  String get matchUpcoming;

  /// No description provided for @matchUpcomingFirstTeam.
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMO PARTIDO PRIMER EQUIPO'**
  String get matchUpcomingFirstTeam;

  /// No description provided for @matchLastResult.
  ///
  /// In es, this message translates to:
  /// **'ÚLTIMO RESULTADO'**
  String get matchLastResult;

  /// No description provided for @matchLastResultFirstTeam.
  ///
  /// In es, this message translates to:
  /// **'ÚLTIMO RESULTADO PRIMER EQUIPO'**
  String get matchLastResultFirstTeam;

  /// No description provided for @matchVs.
  ///
  /// In es, this message translates to:
  /// **'VS'**
  String get matchVs;

  /// No description provided for @matchNoMatch.
  ///
  /// In es, this message translates to:
  /// **'SIN PARTIDO'**
  String get matchNoMatch;

  /// No description provided for @matchNoMatchFirstTeam.
  ///
  /// In es, this message translates to:
  /// **'SIN PARTIDO PRIMER EQUIPO'**
  String get matchNoMatchFirstTeam;

  /// No description provided for @matchNoMatchThisRound.
  ///
  /// In es, this message translates to:
  /// **'No hay partido esta jornada'**
  String get matchNoMatchThisRound;

  /// No description provided for @matchTeamHasNoMatch.
  ///
  /// In es, this message translates to:
  /// **'No tiene partido'**
  String get matchTeamHasNoMatch;

  /// No description provided for @matchTeamRests.
  ///
  /// In es, this message translates to:
  /// **'Descansa'**
  String get matchTeamRests;

  /// No description provided for @matchesCalendarTitle.
  ///
  /// In es, this message translates to:
  /// **'CALENDARIO'**
  String get matchesCalendarTitle;

  /// No description provided for @matchesCalendarSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Partidos y resultados de nuestros equipos'**
  String get matchesCalendarSubtitle;

  /// No description provided for @matchesNoMatchesAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay partidos disponibles.'**
  String get matchesNoMatchesAvailable;

  /// No description provided for @matchesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los partidos.'**
  String get matchesLoadError;

  /// No description provided for @matchesNoCategory.
  ///
  /// In es, this message translates to:
  /// **'Sin categoría'**
  String get matchesNoCategory;

  /// No description provided for @matchesResult.
  ///
  /// In es, this message translates to:
  /// **'RESULTADO'**
  String get matchesResult;

  /// No description provided for @matchesRestsThisRound.
  ///
  /// In es, this message translates to:
  /// **'Descansa esta jornada'**
  String get matchesRestsThisRound;

  /// No description provided for @newsTitle.
  ///
  /// In es, this message translates to:
  /// **'Noticias'**
  String get newsTitle;

  /// No description provided for @newsDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Noticia'**
  String get newsDetailTitle;

  /// No description provided for @newsLoadMore.
  ///
  /// In es, this message translates to:
  /// **'Cargar más noticias'**
  String get newsLoadMore;

  /// No description provided for @newsLoadMoreError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar más noticias.'**
  String get newsLoadMoreError;

  /// No description provided for @storeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get storeTitle;

  /// No description provided for @storeHeroKicker.
  ///
  /// In es, this message translates to:
  /// **'MUTXAMEL C.F.'**
  String get storeHeroKicker;

  /// No description provided for @storeHeroTitle.
  ///
  /// In es, this message translates to:
  /// **'Viste los colores'**
  String get storeHeroTitle;

  /// No description provided for @storeHeroSubtitle.
  ///
  /// In es, this message translates to:
  /// **'La nueva colección del club ya está aquí. Elige tu prenda, selecciona tus tallas y haznos llegar tu pedido.'**
  String get storeHeroSubtitle;

  /// No description provided for @storeProductShirtTitle.
  ///
  /// In es, this message translates to:
  /// **'Camiseta oficial'**
  String get storeProductShirtTitle;

  /// No description provided for @storeProductShirtDescription.
  ///
  /// In es, this message translates to:
  /// **'La esencia del Mutxamel C.F., un año más, vestida de azul. Nuestra primera equipación combina la tradición y la identidad del club con un diseño moderno.'**
  String get storeProductShirtDescription;

  /// No description provided for @storeProductSecondKitTitle.
  ///
  /// In es, this message translates to:
  /// **'Segunda equipación'**
  String get storeProductSecondKitTitle;

  /// No description provided for @storeProductSecondKitDescription.
  ///
  /// In es, this message translates to:
  /// **'Mucho más que una camiseta. Nuestra segunda equipación, de color rosa, nace de una colaboración muy especial con la Asociación Española Contra el Cáncer, uniendo deporte, compromiso y solidaridad.'**
  String get storeProductSecondKitDescription;

  /// No description provided for @storeProductSecondKitNote.
  ///
  /// In es, this message translates to:
  /// **'Colaboración con la Asociación Española Contra el Cáncer'**
  String get storeProductSecondKitNote;

  /// No description provided for @storeUnits.
  ///
  /// In es, this message translates to:
  /// **'Unidades'**
  String get storeUnits;

  /// No description provided for @storeSizeUnitLabel.
  ///
  /// In es, this message translates to:
  /// **'Talla unidad {n}'**
  String storeSizeUnitLabel(int n);

  /// No description provided for @storeSizeGuideTitle.
  ///
  /// In es, this message translates to:
  /// **'Guía de tallas'**
  String get storeSizeGuideTitle;

  /// No description provided for @storeSizeGuideHint.
  ///
  /// In es, this message translates to:
  /// **'Mide una prenda que te quede bien y compara con estas medidas aproximadas.'**
  String get storeSizeGuideHint;

  /// No description provided for @storeSizeGuideSize.
  ///
  /// In es, this message translates to:
  /// **'Talla'**
  String get storeSizeGuideSize;

  /// No description provided for @storeSizeGuideChest.
  ///
  /// In es, this message translates to:
  /// **'Pecho (cm)'**
  String get storeSizeGuideChest;

  /// No description provided for @storeSizeGuideLength.
  ///
  /// In es, this message translates to:
  /// **'Largo (cm)'**
  String get storeSizeGuideLength;

  /// No description provided for @storeCustomerDataTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get storeCustomerDataTitle;

  /// No description provided for @storeCustomerDataHint.
  ///
  /// In es, this message translates to:
  /// **'Te escribiremos para confirmar disponibilidad y forma de pago.'**
  String get storeCustomerDataHint;

  /// No description provided for @storeFullNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre y apellidos'**
  String get storeFullNameLabel;

  /// No description provided for @storePhoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono (opcional)'**
  String get storePhoneLabel;

  /// No description provided for @storeEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get storeEmailLabel;

  /// No description provided for @storePrivacyAcceptPrefix.
  ///
  /// In es, this message translates to:
  /// **'Acepto el tratamiento de mis datos según la '**
  String get storePrivacyAcceptPrefix;

  /// No description provided for @storePrivacyPolicyLink.
  ///
  /// In es, this message translates to:
  /// **'política de privacidad'**
  String get storePrivacyPolicyLink;

  /// No description provided for @storeCreateOrderButton.
  ///
  /// In es, this message translates to:
  /// **'CREAR PEDIDO'**
  String get storeCreateOrderButton;

  /// No description provided for @storeSendingButton.
  ///
  /// In es, this message translates to:
  /// **'Enviando...'**
  String get storeSendingButton;

  /// No description provided for @storeErrorEnterName.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu nombre y apellidos.'**
  String get storeErrorEnterName;

  /// No description provided for @storeErrorInvalidEmail.
  ///
  /// In es, this message translates to:
  /// **'Introduce un email válido.'**
  String get storeErrorInvalidEmail;

  /// No description provided for @storeErrorAcceptPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar la política de privacidad.'**
  String get storeErrorAcceptPrivacy;

  /// No description provided for @storeErrorSelectSizeForProduct.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la talla de cada unidad de \"{producto}\".'**
  String storeErrorSelectSizeForProduct(String producto);

  /// No description provided for @storeErrorSelectAtLeastOne.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos una prenda y sus unidades.'**
  String get storeErrorSelectAtLeastOne;

  /// No description provided for @storeOrderSentMessage.
  ///
  /// In es, this message translates to:
  /// **'Pedido enviado. Nos pondremos en contacto contigo para confirmar el pago y la recogida/envío.'**
  String get storeOrderSentMessage;

  /// No description provided for @clubTitle.
  ///
  /// In es, this message translates to:
  /// **'Club'**
  String get clubTitle;

  /// No description provided for @clubFullName.
  ///
  /// In es, this message translates to:
  /// **'Mutxamel Club de Fútbol'**
  String get clubFullName;

  /// No description provided for @clubTagline.
  ///
  /// In es, this message translates to:
  /// **'Dónde estamos y cómo contactar con el club'**
  String get clubTagline;

  /// No description provided for @clubSettingsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get clubSettingsTooltip;

  /// No description provided for @clubWhereWeAre.
  ///
  /// In es, this message translates to:
  /// **'Dónde estamos'**
  String get clubWhereWeAre;

  /// No description provided for @clubAddress.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get clubAddress;

  /// No description provided for @clubWebsite.
  ///
  /// In es, this message translates to:
  /// **'Página web'**
  String get clubWebsite;

  /// No description provided for @clubPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get clubPhone;

  /// No description provided for @clubEmail.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get clubEmail;

  /// No description provided for @clubFollowUs.
  ///
  /// In es, this message translates to:
  /// **'Síguenos'**
  String get clubFollowUs;

  /// No description provided for @clubViewOnGoogleMaps.
  ///
  /// In es, this message translates to:
  /// **'Ver en Google Maps'**
  String get clubViewOnGoogleMaps;

  /// No description provided for @clubCopyright.
  ///
  /// In es, this message translates to:
  /// **'© {year} Mutxamel Club de Fútbol'**
  String clubCopyright(int year);

  /// No description provided for @settingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsSectionApplication.
  ///
  /// In es, this message translates to:
  /// **'Aplicación'**
  String get settingsSectionApplication;

  /// No description provided for @settingsNotifAnonymousHint.
  ///
  /// In es, this message translates to:
  /// **'Actívalas aunque no tengas una cuenta en el club.'**
  String get settingsNotifAnonymousHint;

  /// No description provided for @settingsNotifNewsAnon.
  ///
  /// In es, this message translates to:
  /// **'Noticias'**
  String get settingsNotifNewsAnon;

  /// No description provided for @settingsNotifNewsAnonSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibir avisos de nuevas noticias'**
  String get settingsNotifNewsAnonSubtitle;

  /// No description provided for @settingsNotifTopicsError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido activar los avisos ahora. Se volverá a intentar al abrir la app.'**
  String get settingsNotifTopicsError;

  /// No description provided for @settingsNotifResultsFirstTeam.
  ///
  /// In es, this message translates to:
  /// **'Resultados en directo del primer equipo'**
  String get settingsNotifResultsFirstTeam;

  /// No description provided for @settingsNotifResultsFirstTeamSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos de goles y resultados en directo'**
  String get settingsNotifResultsFirstTeamSubtitle;

  /// No description provided for @settingsPreferencesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las preferencias'**
  String get settingsPreferencesLoadError;

  /// No description provided for @settingsPreferenceSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar la preferencia'**
  String get settingsPreferenceSaveError;

  /// No description provided for @settingsNotifGeneral.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get settingsNotifGeneral;

  /// No description provided for @settingsNotifGeneralSubtitleOn.
  ///
  /// In es, this message translates to:
  /// **'Recibir notificaciones del club'**
  String get settingsNotifGeneralSubtitleOn;

  /// No description provided for @settingsNotifGeneralSubtitleOff.
  ///
  /// In es, this message translates to:
  /// **'No recibir notificaciones'**
  String get settingsNotifGeneralSubtitleOff;

  /// No description provided for @settingsNotifNews.
  ///
  /// In es, this message translates to:
  /// **'Noticias'**
  String get settingsNotifNews;

  /// No description provided for @settingsNotifNewsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibir avisos sobre nuevas noticias'**
  String get settingsNotifNewsSubtitle;

  /// No description provided for @settingsNotifMessages.
  ///
  /// In es, this message translates to:
  /// **'Mensajes'**
  String get settingsNotifMessages;

  /// No description provided for @settingsNotifMessagesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibir avisos de nuevos mensajes'**
  String get settingsNotifMessagesSubtitle;

  /// No description provided for @settingsNotifResults.
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get settingsNotifResults;

  /// No description provided for @settingsNotifResultsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibir avisos sobre resultados'**
  String get settingsNotifResultsSubtitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get settingsAppearance;

  /// No description provided for @settingsAppearanceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige cómo quieres ver la aplicación'**
  String get settingsAppearanceSubtitle;

  /// No description provided for @settingsThemeAuto.
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get settingsThemeAuto;

  /// No description provided for @settingsThemeLight.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige el idioma de la aplicación'**
  String get settingsLanguageSubtitle;

  /// No description provided for @settingsLanguageSpanish.
  ///
  /// In es, this message translates to:
  /// **'Castellano'**
  String get settingsLanguageSpanish;

  /// No description provided for @settingsLanguageValencian.
  ///
  /// In es, this message translates to:
  /// **'Valencià'**
  String get settingsLanguageValencian;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsAboutApp.
  ///
  /// In es, this message translates to:
  /// **'Acerca de Mutxamel C.F.'**
  String get settingsAboutApp;

  /// No description provided for @settingsAboutAppSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Información de la aplicación'**
  String get settingsAboutAppSubtitle;

  /// No description provided for @loginHeading.
  ///
  /// In es, this message translates to:
  /// **'Acceso al Área Club'**
  String get loginHeading;

  /// No description provided for @loginSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Introduce tus datos para acceder'**
  String get loginSubtitle;

  /// No description provided for @loginEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu email'**
  String get loginEmailRequired;

  /// No description provided for @loginEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Introduce un email válido'**
  String get loginEmailInvalid;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu contraseña'**
  String get loginPasswordRequired;

  /// No description provided for @loginButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get loginButton;

  /// No description provided for @activateAccountButton.
  ///
  /// In es, this message translates to:
  /// **'Activar cuenta'**
  String get activateAccountButton;

  /// No description provided for @clubPageDefaultMember.
  ///
  /// In es, this message translates to:
  /// **'Miembro del club'**
  String get clubPageDefaultMember;

  /// No description provided for @clubPageSectionClub.
  ///
  /// In es, this message translates to:
  /// **'Club'**
  String get clubPageSectionClub;

  /// No description provided for @clubPageMyPlayers.
  ///
  /// In es, this message translates to:
  /// **'Mis jugadores'**
  String get clubPageMyPlayers;

  /// No description provided for @clubPageMyPlayersDesc.
  ///
  /// In es, this message translates to:
  /// **'Jugadores vinculados a tu cuenta'**
  String get clubPageMyPlayersDesc;

  /// No description provided for @clubPageFees.
  ///
  /// In es, this message translates to:
  /// **'Cuotas'**
  String get clubPageFees;

  /// No description provided for @clubPageFeesDesc.
  ///
  /// In es, this message translates to:
  /// **'Cuotas de tus jugadores y su estado'**
  String get clubPageFeesDesc;

  /// No description provided for @clubPageFeesComingSoonDesc.
  ///
  /// In es, this message translates to:
  /// **'Próximamente disponible'**
  String get clubPageFeesComingSoonDesc;

  /// No description provided for @clubPageFeesComingSoonMessage.
  ///
  /// In es, this message translates to:
  /// **'Estamos trabajando en esta funcionalidad. Estará operativa próximamente.'**
  String get clubPageFeesComingSoonMessage;

  /// No description provided for @clubPageMyTeams.
  ///
  /// In es, this message translates to:
  /// **'Mis equipos'**
  String get clubPageMyTeams;

  /// No description provided for @clubPageMyTeamsDesc.
  ///
  /// In es, this message translates to:
  /// **'Equipos vinculados a tu actividad en el club'**
  String get clubPageMyTeamsDesc;

  /// No description provided for @clubPageMyMatches.
  ///
  /// In es, this message translates to:
  /// **'Mis partidos'**
  String get clubPageMyMatches;

  /// No description provided for @clubPageMyMatchesDesc.
  ///
  /// In es, this message translates to:
  /// **'Próximos partidos y resultados'**
  String get clubPageMyMatchesDesc;

  /// No description provided for @clubPageCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get clubPageCalendar;

  /// No description provided for @clubPageCalendarDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu agenda: entrenamientos y partidos de tus equipos'**
  String get clubPageCalendarDesc;

  /// No description provided for @clubPageLiveMatch.
  ///
  /// In es, this message translates to:
  /// **'Partido en directo'**
  String get clubPageLiveMatch;

  /// No description provided for @clubPageLiveMatchDesc.
  ///
  /// In es, this message translates to:
  /// **'Avisos en directo del primer equipo'**
  String get clubPageLiveMatchDesc;

  /// No description provided for @clubPageSocialImages.
  ///
  /// In es, this message translates to:
  /// **'Imágenes para redes'**
  String get clubPageSocialImages;

  /// No description provided for @clubPageSocialImagesDesc.
  ///
  /// In es, this message translates to:
  /// **'Previa, resultados y carteles del Primer Equipo y del Filial'**
  String get clubPageSocialImagesDesc;

  /// No description provided for @clubPageCommunications.
  ///
  /// In es, this message translates to:
  /// **'Comunicaciones'**
  String get clubPageCommunications;

  /// No description provided for @clubPageCommunicationsDesc.
  ///
  /// In es, this message translates to:
  /// **'Avisos y comunicaciones del club'**
  String get clubPageCommunicationsDesc;

  /// No description provided for @clubPageSectionAccount.
  ///
  /// In es, this message translates to:
  /// **'Mi cuenta'**
  String get clubPageSectionAccount;

  /// No description provided for @clubSectionPlayer.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get clubSectionPlayer;

  /// No description provided for @clubSectionFamily.
  ///
  /// In es, this message translates to:
  /// **'Familia'**
  String get clubSectionFamily;

  /// No description provided for @clubSectionCoach.
  ///
  /// In es, this message translates to:
  /// **'Entrenador'**
  String get clubSectionCoach;

  /// No description provided for @clubSectionCoordination.
  ///
  /// In es, this message translates to:
  /// **'Coordinación'**
  String get clubSectionCoordination;

  /// No description provided for @clubSectionAdministration.
  ///
  /// In es, this message translates to:
  /// **'Administración'**
  String get clubSectionAdministration;

  /// No description provided for @clubSectionBroadcast.
  ///
  /// In es, this message translates to:
  /// **'Directo y RRSS'**
  String get clubSectionBroadcast;

  /// No description provided for @clubPageMyProfile.
  ///
  /// In es, this message translates to:
  /// **'Mi perfil'**
  String get clubPageMyProfile;

  /// No description provided for @clubPageMyProfileDesc.
  ///
  /// In es, this message translates to:
  /// **'Tus datos personales y configuración'**
  String get clubPageMyProfileDesc;

  /// No description provided for @clubPageLogout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get clubPageLogout;

  /// No description provided for @aboutVersionText.
  ///
  /// In es, this message translates to:
  /// **'Versión {version}'**
  String aboutVersionText(String version);

  /// No description provided for @aboutVersionTextWithBuild.
  ///
  /// In es, this message translates to:
  /// **'Versión {version} ({build})'**
  String aboutVersionTextWithBuild(String version, String build);

  /// No description provided for @aboutSectionClub.
  ///
  /// In es, this message translates to:
  /// **'El club'**
  String get aboutSectionClub;

  /// No description provided for @aboutClubDescription.
  ///
  /// In es, this message translates to:
  /// **'La aplicación oficial del Mutxamel Club de Fútbol te mantiene al día de convocatorias, entrenamientos, resultados y comunicaciones del club, estés donde estés.'**
  String get aboutClubDescription;

  /// No description provided for @aboutSectionContact.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get aboutSectionContact;

  /// No description provided for @aboutSectionLegal.
  ///
  /// In es, this message translates to:
  /// **'Legal'**
  String get aboutSectionLegal;

  /// No description provided for @aboutPrivacyPolicy.
  ///
  /// In es, this message translates to:
  /// **'Política de privacidad'**
  String get aboutPrivacyPolicy;

  /// No description provided for @aboutPrivacyPolicySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo tratamos tus datos'**
  String get aboutPrivacyPolicySubtitle;

  /// No description provided for @aboutThirdPartyLicenses.
  ///
  /// In es, this message translates to:
  /// **'Licencias de terceros'**
  String get aboutThirdPartyLicenses;

  /// No description provided for @aboutThirdPartyLicensesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Software libre utilizado en la aplicación'**
  String get aboutThirdPartyLicensesSubtitle;

  /// No description provided for @aboutAppTagline.
  ///
  /// In es, this message translates to:
  /// **'Aplicación oficial del Mutxamel Club de Fútbol'**
  String get aboutAppTagline;

  /// No description provided for @mailAppOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se puede abrir la aplicación de correo'**
  String get mailAppOpenError;

  /// No description provided for @profileLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar el perfil.'**
  String get profileLoadError;

  /// No description provided for @defaultUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get defaultUser;

  /// No description provided for @profileSectionMyData.
  ///
  /// In es, this message translates to:
  /// **'Mis datos'**
  String get profileSectionMyData;

  /// No description provided for @profileSectionSettings.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get profileSectionSettings;

  /// No description provided for @profileSettingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones, apariencia y aplicación'**
  String get profileSettingsSubtitle;

  /// No description provided for @profileRole.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get profileRole;

  /// No description provided for @roleFamiliar.
  ///
  /// In es, this message translates to:
  /// **'Familiar'**
  String get roleFamiliar;

  /// No description provided for @roleJugador.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get roleJugador;

  /// No description provided for @roleEntrenador.
  ///
  /// In es, this message translates to:
  /// **'Entrenador'**
  String get roleEntrenador;

  /// No description provided for @roleCoordinador.
  ///
  /// In es, this message translates to:
  /// **'Coordinador'**
  String get roleCoordinador;

  /// No description provided for @roleRetransmision.
  ///
  /// In es, this message translates to:
  /// **'Retransmisión'**
  String get roleRetransmision;

  /// No description provided for @roleRrss.
  ///
  /// In es, this message translates to:
  /// **'Redes sociales'**
  String get roleRrss;

  /// No description provided for @roleAdministrador.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get roleAdministrador;

  /// No description provided for @roleSocio.
  ///
  /// In es, this message translates to:
  /// **'Socio'**
  String get roleSocio;

  /// No description provided for @noPlayersLinked.
  ///
  /// In es, this message translates to:
  /// **'No tienes jugadores vinculados a tu cuenta.'**
  String get noPlayersLinked;

  /// No description provided for @playersLinkedCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} jugador vinculado} other{{count} jugadores vinculados}}'**
  String playersLinkedCount(int count);

  /// No description provided for @fieldTeam.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get fieldTeam;

  /// No description provided for @playerNoTeamThisSeason.
  ///
  /// In es, this message translates to:
  /// **'Sin equipo esta temporada'**
  String get playerNoTeamThisSeason;

  /// No description provided for @fieldSport.
  ///
  /// In es, this message translates to:
  /// **'Deporte'**
  String get fieldSport;

  /// No description provided for @sportFootball.
  ///
  /// In es, this message translates to:
  /// **'Fútbol'**
  String get sportFootball;

  /// No description provided for @fieldDorsal.
  ///
  /// In es, this message translates to:
  /// **'Dorsal'**
  String get fieldDorsal;

  /// No description provided for @fieldPosition.
  ///
  /// In es, this message translates to:
  /// **'Posición'**
  String get fieldPosition;

  /// No description provided for @playerEditTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar dorsal y posición'**
  String get playerEditTooltip;

  /// No description provided for @playerDorsalInvalid.
  ///
  /// In es, this message translates to:
  /// **'El dorsal debe estar entre 1 y 99'**
  String get playerDorsalInvalid;

  /// No description provided for @playerDataUpdated.
  ///
  /// In es, this message translates to:
  /// **'Datos del jugador actualizados'**
  String get playerDataUpdated;

  /// No description provided for @playerPositionNone.
  ///
  /// In es, this message translates to:
  /// **'Sin posición'**
  String get playerPositionNone;

  /// No description provided for @settingsCrashReports.
  ///
  /// In es, this message translates to:
  /// **'Enviar informes de errores'**
  String get settingsCrashReports;

  /// No description provided for @settingsCrashReportsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Si la app se cierra de forma inesperada, se envía un informe técnico sin datos personales para poder corregirlo.'**
  String get settingsCrashReportsSubtitle;

  /// No description provided for @notifPromptTitle.
  ///
  /// In es, this message translates to:
  /// **'No te pierdas nada del Mutxamel C.F.'**
  String get notifPromptTitle;

  /// No description provided for @notifPromptBenefitGoals.
  ///
  /// In es, this message translates to:
  /// **'Goles y resultados al momento'**
  String get notifPromptBenefitGoals;

  /// No description provided for @notifPromptBenefitCallups.
  ///
  /// In es, this message translates to:
  /// **'Convocatorias y cambios de horario'**
  String get notifPromptBenefitCallups;

  /// No description provided for @notifPromptBenefitNews.
  ///
  /// In es, this message translates to:
  /// **'Noticias y avisos del club'**
  String get notifPromptBenefitNews;

  /// No description provided for @notifPromptEnable.
  ///
  /// In es, this message translates to:
  /// **'Activar notificaciones'**
  String get notifPromptEnable;

  /// No description provided for @notifPromptNotNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get notifPromptNotNow;

  /// No description provided for @notifDeniedTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones desactivadas'**
  String get notifDeniedTitle;

  /// No description provided for @notifDeniedBody.
  ///
  /// In es, this message translates to:
  /// **'Para recibir los avisos del club, actívalas en los ajustes de tu dispositivo.'**
  String get notifDeniedBody;

  /// No description provided for @openSettingsAction.
  ///
  /// In es, this message translates to:
  /// **'Abrir ajustes'**
  String get openSettingsAction;

  /// No description provided for @welcomeLanguageTitle.
  ///
  /// In es, this message translates to:
  /// **'Elige tu idioma'**
  String get welcomeLanguageTitle;

  /// No description provided for @welcomeLanguageSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Podrás cambiarlo después en Ajustes.'**
  String get welcomeLanguageSubtitle;

  /// No description provided for @welcomeContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get welcomeContinue;

  /// No description provided for @welcomeSkip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get welcomeSkip;

  /// No description provided for @welcomeStepOf.
  ///
  /// In es, this message translates to:
  /// **'Paso {current} de {total}'**
  String welcomeStepOf(int current, int total);

  /// No description provided for @welcomeSwitchResults.
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get welcomeSwitchResults;

  /// No description provided for @welcomeSwitchNews.
  ///
  /// In es, this message translates to:
  /// **'Noticias'**
  String get welcomeSwitchNews;

  /// No description provided for @calendarAddButton.
  ///
  /// In es, this message translates to:
  /// **'Añadir a mi calendario'**
  String get calendarAddButton;

  /// No description provided for @calendarAddDenied.
  ///
  /// In es, this message translates to:
  /// **'No se ha añadido el evento. Si no diste permiso al calendario, puedes activarlo en los ajustes.'**
  String get calendarAddDenied;

  /// No description provided for @calendarAddError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido añadir el partido al calendario.'**
  String get calendarAddError;

  /// No description provided for @calendarNoteRound.
  ///
  /// In es, this message translates to:
  /// **'Jornada {round}'**
  String calendarNoteRound(int round);

  /// No description provided for @calendarNoteMeetTime.
  ///
  /// In es, this message translates to:
  /// **'Hora de citación: {time}'**
  String calendarNoteMeetTime(String time);

  /// No description provided for @calendarNoteMeetPlace.
  ///
  /// In es, this message translates to:
  /// **'Lugar de citación: {place}'**
  String calendarNoteMeetPlace(String place);

  /// No description provided for @calendarNoteKit.
  ///
  /// In es, this message translates to:
  /// **'Equipaje: {kit}'**
  String calendarNoteKit(String kit);

  /// No description provided for @playerPositionLegacyHint.
  ///
  /// In es, this message translates to:
  /// **'Este texto no es de la lista: al guardar se quitará si no eliges una posición.'**
  String get playerPositionLegacyHint;

  /// No description provided for @playerPositionCurrent.
  ///
  /// In es, this message translates to:
  /// **'{text} (actual)'**
  String playerPositionCurrent(String text);

  /// No description provided for @positionPORTERO.
  ///
  /// In es, this message translates to:
  /// **'Portero'**
  String get positionPORTERO;

  /// No description provided for @positionDEFENSA.
  ///
  /// In es, this message translates to:
  /// **'Defensa'**
  String get positionDEFENSA;

  /// No description provided for @positionCENTROCAMPISTA.
  ///
  /// In es, this message translates to:
  /// **'Centrocampista'**
  String get positionCENTROCAMPISTA;

  /// No description provided for @positionEXTREMO.
  ///
  /// In es, this message translates to:
  /// **'Extremo'**
  String get positionEXTREMO;

  /// No description provided for @positionDELANTERO.
  ///
  /// In es, this message translates to:
  /// **'Delantero'**
  String get positionDELANTERO;

  /// No description provided for @allTeamsTitle.
  ///
  /// In es, this message translates to:
  /// **'Todos los equipos'**
  String get allTeamsTitle;

  /// No description provided for @noTeamsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay equipos disponibles.'**
  String get noTeamsAvailable;

  /// No description provided for @noTeamsAssociated.
  ///
  /// In es, this message translates to:
  /// **'No tienes equipos asociados.'**
  String get noTeamsAssociated;

  /// No description provided for @playerCountLabel.
  ///
  /// In es, this message translates to:
  /// **'Número de jugadores'**
  String get playerCountLabel;

  /// No description provided for @teamsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los equipos.'**
  String get teamsLoadError;

  /// No description provided for @markAllReadTooltip.
  ///
  /// In es, this message translates to:
  /// **'Marcar todas como leídas'**
  String get markAllReadTooltip;

  /// No description provided for @notificationsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las notificaciones.'**
  String get notificationsLoadError;

  /// No description provided for @noNotifications.
  ///
  /// In es, this message translates to:
  /// **'No tienes notificaciones.'**
  String get noNotifications;

  /// No description provided for @notificationsSignedOutMessage.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión en el Área Club para ver tus avisos personales (convocatorias, mensajes…)'**
  String get notificationsSignedOutMessage;

  /// No description provided for @notificationsPublicHint.
  ///
  /// In es, this message translates to:
  /// **'Los avisos de noticias y resultados se activan en Club → Ajustes'**
  String get notificationsPublicHint;

  /// No description provided for @notificationsOpenSettings.
  ///
  /// In es, this message translates to:
  /// **'Ir a Ajustes'**
  String get notificationsOpenSettings;

  /// No description provided for @loginForgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Has olvidado tu contraseña?'**
  String get loginForgotPassword;

  /// No description provided for @recoverTitle.
  ///
  /// In es, this message translates to:
  /// **'Recuperar contraseña'**
  String get recoverTitle;

  /// No description provided for @recoverSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Te enviaremos un código por email para que elijas una contraseña nueva.'**
  String get recoverSubtitle;

  /// No description provided for @recoverSendCode.
  ///
  /// In es, this message translates to:
  /// **'Enviar código'**
  String get recoverSendCode;

  /// No description provided for @recoverCodeSent.
  ///
  /// In es, this message translates to:
  /// **'Si el email tiene una cuenta en el club, recibirás un código en unos minutos. Revisa también la carpeta de spam.'**
  String get recoverCodeSent;

  /// No description provided for @recoverResetHeading.
  ///
  /// In es, this message translates to:
  /// **'Elige tu nueva contraseña'**
  String get recoverResetHeading;

  /// No description provided for @recoverChangePassword.
  ///
  /// In es, this message translates to:
  /// **'Cambiar contraseña'**
  String get recoverChangePassword;

  /// No description provided for @recoverResend.
  ///
  /// In es, this message translates to:
  /// **'Reenviar código'**
  String get recoverResend;

  /// No description provided for @recoverResendIn.
  ///
  /// In es, this message translates to:
  /// **'Reenviar código ({time})'**
  String recoverResendIn(String time);

  /// No description provided for @recoverPasswordChanged.
  ///
  /// In es, this message translates to:
  /// **'Contraseña cambiada'**
  String get recoverPasswordChanged;

  /// No description provided for @recoverCodeInvalid.
  ///
  /// In es, this message translates to:
  /// **'Código incorrecto o caducado'**
  String get recoverCodeInvalid;

  /// No description provided for @recoverTooManyAttempts.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Espera unos minutos y vuelve a probar.'**
  String get recoverTooManyAttempts;

  /// No description provided for @recoverChangedLoginHint.
  ///
  /// In es, this message translates to:
  /// **'Tu contraseña se ha cambiado. Entra con la nueva contraseña.'**
  String get recoverChangedLoginHint;

  /// No description provided for @recoverNotActivated.
  ///
  /// In es, this message translates to:
  /// **'¿Aún no has activado tu cuenta? Usa el código en'**
  String get recoverNotActivated;

  /// No description provided for @markAllReadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron marcar las notificaciones como leídas.'**
  String get markAllReadError;

  /// No description provided for @todayAt.
  ///
  /// In es, this message translates to:
  /// **'Hoy, {time}'**
  String todayAt(String time);

  /// No description provided for @yesterdayAt.
  ///
  /// In es, this message translates to:
  /// **'Ayer, {time}'**
  String yesterdayAt(String time);

  /// No description provided for @noFeesRegistered.
  ///
  /// In es, this message translates to:
  /// **'No hay cuotas registradas para tus jugadores.'**
  String get noFeesRegistered;

  /// No description provided for @playersCountSimple.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} jugador} other{{count} jugadores}}'**
  String playersCountSimple(int count);

  /// No description provided for @feesCountLabel.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} cuota} other{{count} cuotas}}'**
  String feesCountLabel(int count);

  /// No description provided for @feesAllPaidSuffix.
  ///
  /// In es, this message translates to:
  /// **' · todas pagadas'**
  String get feesAllPaidSuffix;

  /// No description provided for @feesPendingSuffix.
  ///
  /// In es, this message translates to:
  /// **' · {pending} por pagar'**
  String feesPendingSuffix(int pending);

  /// No description provided for @noPaymentRegistered.
  ///
  /// In es, this message translates to:
  /// **'Esta cuota todavía no tiene ningún pago registrado.'**
  String get noPaymentRegistered;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @noDateRegistered.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha registrada'**
  String get noDateRegistered;

  /// No description provided for @methodNotIndicated.
  ///
  /// In es, this message translates to:
  /// **'Método no indicado'**
  String get methodNotIndicated;

  /// No description provided for @feeStatusOverdue.
  ///
  /// In es, this message translates to:
  /// **'Vencida'**
  String get feeStatusOverdue;

  /// No description provided for @feeStatusPaid.
  ///
  /// In es, this message translates to:
  /// **'Pagada'**
  String get feeStatusPaid;

  /// No description provided for @feeStatusPartial.
  ///
  /// In es, this message translates to:
  /// **'Pago parcial'**
  String get feeStatusPartial;

  /// No description provided for @feeStatusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get feeStatusPending;

  /// No description provided for @chatDefaultTitle.
  ///
  /// In es, this message translates to:
  /// **'Chat'**
  String get chatDefaultTitle;

  /// No description provided for @chatNoMessages.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay mensajes. Escribe el primero.'**
  String get chatNoMessages;

  /// No description provided for @chatMessageHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe un mensaje...'**
  String get chatMessageHint;

  /// No description provided for @tabConversations.
  ///
  /// In es, this message translates to:
  /// **'Conversaciones'**
  String get tabConversations;

  /// No description provided for @tabReceived.
  ///
  /// In es, this message translates to:
  /// **'Recibidas'**
  String get tabReceived;

  /// No description provided for @tabSent.
  ///
  /// In es, this message translates to:
  /// **'Enviadas'**
  String get tabSent;

  /// No description provided for @newButton.
  ///
  /// In es, this message translates to:
  /// **'Nueva'**
  String get newButton;

  /// No description provided for @noConversations.
  ///
  /// In es, this message translates to:
  /// **'No tienes conversaciones'**
  String get noConversations;

  /// No description provided for @noConversationsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecerán tus chats privados.'**
  String get noConversationsSubtitle;

  /// No description provided for @noCommunicationsReceived.
  ///
  /// In es, this message translates to:
  /// **'No tienes comunicaciones'**
  String get noCommunicationsReceived;

  /// No description provided for @noCommunicationsReceivedSubtitleGlobal.
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecerán las comunicaciones del club.'**
  String get noCommunicationsReceivedSubtitleGlobal;

  /// No description provided for @noCommunicationsReceivedSubtitleTeam.
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecerán las comunicaciones de tus equipos.'**
  String get noCommunicationsReceivedSubtitleTeam;

  /// No description provided for @noCommunicationsSent.
  ///
  /// In es, this message translates to:
  /// **'No has enviado comunicaciones'**
  String get noCommunicationsSent;

  /// No description provided for @noCommunicationsSentSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecerán las comunicaciones que hayas enviado.'**
  String get noCommunicationsSentSubtitle;

  /// No description provided for @splashTagline.
  ///
  /// In es, this message translates to:
  /// **'La app oficial del club'**
  String get splashTagline;

  /// No description provided for @activateHeading.
  ///
  /// In es, this message translates to:
  /// **'Activa tu cuenta'**
  String get activateHeading;

  /// No description provided for @activateSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu email y el código de 6 dígitos que te ha enviado el club por correo, y elige tu contraseña de acceso.'**
  String get activateSubtitle;

  /// No description provided for @codeLabel.
  ///
  /// In es, this message translates to:
  /// **'Código de 6 dígitos'**
  String get codeLabel;

  /// No description provided for @codeRequired.
  ///
  /// In es, this message translates to:
  /// **'Introduce el código que te enviamos por email'**
  String get codeRequired;

  /// No description provided for @codeLength.
  ///
  /// In es, this message translates to:
  /// **'El código debe tener 6 dígitos'**
  String get codeLength;

  /// No description provided for @newPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Nueva contraseña'**
  String get newPasswordLabel;

  /// No description provided for @passwordChooseRequired.
  ///
  /// In es, this message translates to:
  /// **'Elige una contraseña'**
  String get passwordChooseRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In es, this message translates to:
  /// **'Debe tener al menos 8 caracteres'**
  String get passwordMinLength;

  /// No description provided for @repeatPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Repite la contraseña'**
  String get repeatPasswordLabel;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get passwordsDontMatch;

  /// No description provided for @activateAndEnterButton.
  ///
  /// In es, this message translates to:
  /// **'Activar y entrar'**
  String get activateAndEnterButton;

  /// No description provided for @commDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Comunicación'**
  String get commDetailTitle;

  /// No description provided for @commLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar la comunicación.'**
  String get commLoadError;

  /// No description provided for @commNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva comunicación'**
  String get commNewTitle;

  /// No description provided for @commSelectRecipientError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona a quién quieres escribir.'**
  String get commSelectRecipientError;

  /// No description provided for @commSelectTeamError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos un equipo.'**
  String get commSelectTeamError;

  /// No description provided for @commSelectCategoryError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos una categoría.'**
  String get commSelectCategoryError;

  /// No description provided for @commSelectRecipientPersonError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un destinatario.'**
  String get commSelectRecipientPersonError;

  /// No description provided for @commSelectAll.
  ///
  /// In es, this message translates to:
  /// **'Marcar todas'**
  String get commSelectAll;

  /// No description provided for @commDeselectAll.
  ///
  /// In es, this message translates to:
  /// **'Desmarcar todas'**
  String get commDeselectAll;

  /// No description provided for @commImagesTitle.
  ///
  /// In es, this message translates to:
  /// **'Imágenes'**
  String get commImagesTitle;

  /// No description provided for @commAddImage.
  ///
  /// In es, this message translates to:
  /// **'Añadir imagen'**
  String get commAddImage;

  /// No description provided for @commMaxImages.
  ///
  /// In es, this message translates to:
  /// **'Máximo 3 imágenes'**
  String get commMaxImages;

  /// No description provided for @commImagesHint.
  ///
  /// In es, this message translates to:
  /// **'Hasta 3 imágenes. Mantén pulsada una y arrástrala para cambiar el orden.'**
  String get commImagesHint;

  /// No description provided for @commRemoveImage.
  ///
  /// In es, this message translates to:
  /// **'Quitar imagen'**
  String get commRemoveImage;

  /// No description provided for @commImageUnreadable.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido leer {nombre}: se ha quitado.'**
  String commImageUnreadable(String nombre);

  /// No description provided for @commImageTooLarge.
  ///
  /// In es, this message translates to:
  /// **'{nombre} pesa más de 8 MB incluso reducida: no se añade.'**
  String commImageTooLarge(String nombre);

  /// No description provided for @commImageClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get commImageClose;

  /// No description provided for @commPreparingImages.
  ///
  /// In es, this message translates to:
  /// **'Preparando imágenes…'**
  String get commPreparingImages;

  /// No description provided for @commCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Comunicación creada correctamente.'**
  String get commCreatedSuccess;

  /// No description provided for @commCreateError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido crear la comunicación: {error}'**
  String commCreateError(String error);

  /// No description provided for @titleLabel.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get titleLabel;

  /// No description provided for @titleHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el título'**
  String get titleHint;

  /// No description provided for @titleRequired.
  ///
  /// In es, this message translates to:
  /// **'El título es obligatorio.'**
  String get titleRequired;

  /// No description provided for @messageLabel.
  ///
  /// In es, this message translates to:
  /// **'Mensaje'**
  String get messageLabel;

  /// No description provided for @messageHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el contenido de la comunicación'**
  String get messageHint;

  /// No description provided for @messageRequired.
  ///
  /// In es, this message translates to:
  /// **'El mensaje es obligatorio.'**
  String get messageRequired;

  /// No description provided for @recipientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Destinatarios'**
  String get recipientsTitle;

  /// No description provided for @teamsSegment.
  ///
  /// In es, this message translates to:
  /// **'Equipos'**
  String get teamsSegment;

  /// No description provided for @categoriesSegment.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get categoriesSegment;

  /// No description provided for @privateSegment.
  ///
  /// In es, this message translates to:
  /// **'Privado'**
  String get privateSegment;

  /// No description provided for @noRecipientsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No tienes ningún destinatario disponible para escribir una comunicación.'**
  String get noRecipientsAvailable;

  /// No description provided for @chooseTeamsHint.
  ///
  /// In es, this message translates to:
  /// **'Elige uno o varios equipos.'**
  String get chooseTeamsHint;

  /// No description provided for @chooseCategoriesHint.
  ///
  /// In es, this message translates to:
  /// **'Elige una o varias categorías.'**
  String get chooseCategoriesHint;

  /// No description provided for @choosePrivateRecipientHint.
  ///
  /// In es, this message translates to:
  /// **'Elige una única persona; el mensaje será privado solo para ella.'**
  String get choosePrivateRecipientHint;

  /// No description provided for @searchRecipientLabel.
  ///
  /// In es, this message translates to:
  /// **'Buscar destinatario'**
  String get searchRecipientLabel;

  /// No description provided for @searchRecipientHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre o apellidos'**
  String get searchRecipientHint;

  /// No description provided for @noRecipientsFound.
  ///
  /// In es, this message translates to:
  /// **'No se han encontrado destinatarios.'**
  String get noRecipientsFound;

  /// No description provided for @savingButton.
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get savingButton;

  /// No description provided for @saveCommunicationButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar comunicación'**
  String get saveCommunicationButton;

  /// No description provided for @recipientsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los destinatarios.'**
  String get recipientsLoadError;

  /// No description provided for @liveMatchTitle.
  ///
  /// In es, this message translates to:
  /// **'Partido en directo'**
  String get liveMatchTitle;

  /// No description provided for @liveMatchWarning.
  ///
  /// In es, this message translates to:
  /// **'Cada botón manda un aviso en directo a todos los usuarios de la app. Puedes deshacer el último aviso durante 2 minutos; pasado ese tiempo ya no se puede.'**
  String get liveMatchWarning;

  /// No description provided for @liveEventKickoff.
  ///
  /// In es, this message translates to:
  /// **'Inicio de partido'**
  String get liveEventKickoff;

  /// No description provided for @liveConfirmKickoff.
  ///
  /// In es, this message translates to:
  /// **'¿Avisar de que empieza el partido?'**
  String get liveConfirmKickoff;

  /// No description provided for @liveEventGoalAgainst.
  ///
  /// In es, this message translates to:
  /// **'Gol en contra'**
  String get liveEventGoalAgainst;

  /// No description provided for @liveConfirmGoalAgainst.
  ///
  /// In es, this message translates to:
  /// **'¿Avisar de un gol en contra?'**
  String get liveConfirmGoalAgainst;

  /// No description provided for @liveEventHalftime.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get liveEventHalftime;

  /// No description provided for @liveConfirmHalftime.
  ///
  /// In es, this message translates to:
  /// **'¿Avisar del descanso?'**
  String get liveConfirmHalftime;

  /// No description provided for @liveEventSecondHalf.
  ///
  /// In es, this message translates to:
  /// **'Segunda parte'**
  String get liveEventSecondHalf;

  /// No description provided for @liveConfirmSecondHalf.
  ///
  /// In es, this message translates to:
  /// **'¿Avisar del inicio de la segunda parte?'**
  String get liveConfirmSecondHalf;

  /// No description provided for @liveEventFulltime.
  ///
  /// In es, this message translates to:
  /// **'Final de partido'**
  String get liveEventFulltime;

  /// No description provided for @liveConfirmFulltime.
  ///
  /// In es, this message translates to:
  /// **'¿Avisar de que ha finalizado el partido?'**
  String get liveConfirmFulltime;

  /// No description provided for @liveLineupButton.
  ///
  /// In es, this message translates to:
  /// **'Alineación'**
  String get liveLineupButton;

  /// No description provided for @liveGoalForButton.
  ///
  /// In es, this message translates to:
  /// **'Gol a favor'**
  String get liveGoalForButton;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @send.
  ///
  /// In es, this message translates to:
  /// **'Enviar'**
  String get send;

  /// No description provided for @liveStartingLineupLabel.
  ///
  /// In es, this message translates to:
  /// **'Once inicial'**
  String get liveStartingLineupLabel;

  /// No description provided for @liveSubstitutesLabel.
  ///
  /// In es, this message translates to:
  /// **'Suplentes'**
  String get liveSubstitutesLabel;

  /// No description provided for @liveLineupSentMessage.
  ///
  /// In es, this message translates to:
  /// **'Alineación enviada.'**
  String get liveLineupSentMessage;

  /// No description provided for @liveEnterGoalAuthorError.
  ///
  /// In es, this message translates to:
  /// **'Escribe el autor del gol.'**
  String get liveEnterGoalAuthorError;

  /// No description provided for @liveGoalSentMessage.
  ///
  /// In es, this message translates to:
  /// **'Gol enviado.'**
  String get liveGoalSentMessage;

  /// No description provided for @liveNoMatchesToday.
  ///
  /// In es, this message translates to:
  /// **'No hay ningún partido del Primer Equipo hoy'**
  String get liveNoMatchesToday;

  /// No description provided for @liveChooseMatch.
  ///
  /// In es, this message translates to:
  /// **'Elige el partido que vas a retransmitir'**
  String get liveChooseMatch;

  /// No description provided for @liveMatchHome.
  ///
  /// In es, this message translates to:
  /// **'Local'**
  String get liveMatchHome;

  /// No description provided for @liveMatchAway.
  ///
  /// In es, this message translates to:
  /// **'Visitante'**
  String get liveMatchAway;

  /// No description provided for @liveChangeMatch.
  ///
  /// In es, this message translates to:
  /// **'Cambiar de partido'**
  String get liveChangeMatch;

  /// No description provided for @liveLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los partidos de hoy.'**
  String get liveLoadError;

  /// No description provided for @livePhaseNotStarted.
  ///
  /// In es, this message translates to:
  /// **'Sin empezar'**
  String get livePhaseNotStarted;

  /// No description provided for @livePhaseFirstHalf.
  ///
  /// In es, this message translates to:
  /// **'1ª parte'**
  String get livePhaseFirstHalf;

  /// No description provided for @livePhaseHalftime.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get livePhaseHalftime;

  /// No description provided for @livePhaseSecondHalf.
  ///
  /// In es, this message translates to:
  /// **'2ª parte'**
  String get livePhaseSecondHalf;

  /// No description provided for @livePhaseFinished.
  ///
  /// In es, this message translates to:
  /// **'Final'**
  String get livePhaseFinished;

  /// No description provided for @liveScorers.
  ///
  /// In es, this message translates to:
  /// **'Goleadores'**
  String get liveScorers;

  /// No description provided for @liveNoScorersYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay goles a favor'**
  String get liveNoScorersYet;

  /// No description provided for @liveOwnGoalShort.
  ///
  /// In es, this message translates to:
  /// **'p.p. (propia puerta del rival)'**
  String get liveOwnGoalShort;

  /// No description provided for @liveGoalAuthorTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quién ha marcado?'**
  String get liveGoalAuthorTitle;

  /// No description provided for @liveGoalOther.
  ///
  /// In es, this message translates to:
  /// **'Otro…'**
  String get liveGoalOther;

  /// No description provided for @liveGoalOtherLabel.
  ///
  /// In es, this message translates to:
  /// **'Autor del gol (máx. 60 caracteres)'**
  String get liveGoalOtherLabel;

  /// No description provided for @liveGoalOwnGoal.
  ///
  /// In es, this message translates to:
  /// **'Propia puerta (rival)'**
  String get liveGoalOwnGoal;

  /// No description provided for @liveNoPlayersToPick.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores en la lista: elige \"Otro\" o \"Propia puerta\".'**
  String get liveNoPlayersToPick;

  /// No description provided for @liveUndoButton.
  ///
  /// In es, this message translates to:
  /// **'Deshacer ({time})'**
  String liveUndoButton(String time);

  /// No description provided for @liveUndoLast.
  ///
  /// In es, this message translates to:
  /// **'Último aviso: {event}'**
  String liveUndoLast(String event);

  /// No description provided for @liveUndoFulltimeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Deshacer el final?'**
  String get liveUndoFulltimeTitle;

  /// No description provided for @liveUndoFulltimeMessage.
  ///
  /// In es, this message translates to:
  /// **'Se anulará el final del partido y se devolverá a como estaba el resultado guardado.'**
  String get liveUndoFulltimeMessage;

  /// No description provided for @liveUndoneMessage.
  ///
  /// In es, this message translates to:
  /// **'Aviso deshecho.'**
  String get liveUndoneMessage;

  /// No description provided for @liveUndoConfirm.
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get liveUndoConfirm;

  /// No description provided for @liveEventAlert.
  ///
  /// In es, this message translates to:
  /// **'Aviso'**
  String get liveEventAlert;

  /// No description provided for @liveNotificationSentMessage.
  ///
  /// In es, this message translates to:
  /// **'Aviso de \"{titulo}\" enviado.'**
  String liveNotificationSentMessage(String titulo);

  /// No description provided for @liveSendError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido enviar el aviso: {error}'**
  String liveSendError(String error);

  /// No description provided for @weekdayMonday.
  ///
  /// In es, this message translates to:
  /// **'Lunes'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In es, this message translates to:
  /// **'Martes'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In es, this message translates to:
  /// **'Miércoles'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In es, this message translates to:
  /// **'Jueves'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In es, this message translates to:
  /// **'Viernes'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In es, this message translates to:
  /// **'Sábado'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In es, this message translates to:
  /// **'Domingo'**
  String get weekdaySunday;

  /// No description provided for @trainingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Entrenamientos'**
  String get trainingsTitle;

  /// No description provided for @newMasculineButton.
  ///
  /// In es, this message translates to:
  /// **'Nuevo'**
  String get newMasculineButton;

  /// No description provided for @trainingsNextBadge.
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMO ENTRENAMIENTO'**
  String get trainingsNextBadge;

  /// No description provided for @noUpcomingTrainings.
  ///
  /// In es, this message translates to:
  /// **'No hay entrenamientos en las próximas dos semanas.'**
  String get noUpcomingTrainings;

  /// No description provided for @pastTrainingsButton.
  ///
  /// In es, this message translates to:
  /// **'Entrenamientos pasados'**
  String get pastTrainingsButton;

  /// No description provided for @pastTrainingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Entrenamientos pasados'**
  String get pastTrainingsTitle;

  /// No description provided for @noPastTrainings.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay entrenamientos anteriores.'**
  String get noPastTrainings;

  /// No description provided for @trainingsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los entrenamientos.'**
  String get trainingsLoadError;

  /// No description provided for @editTrainingTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar entrenamiento'**
  String get editTrainingTitle;

  /// No description provided for @newTrainingTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo entrenamiento'**
  String get newTrainingTitle;

  /// No description provided for @noPlayersForTraining.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores para registrar el entrenamiento.'**
  String get noPlayersForTraining;

  /// No description provided for @trainingDateFutureError.
  ///
  /// In es, this message translates to:
  /// **'La fecha del entrenamiento no puede ser posterior a hoy.'**
  String get trainingDateFutureError;

  /// No description provided for @trainingUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento actualizado correctamente.'**
  String get trainingUpdatedSuccess;

  /// No description provided for @trainingSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento guardado correctamente.'**
  String get trainingSavedSuccess;

  /// No description provided for @trainingSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar: {error}'**
  String trainingSaveError(String error);

  /// No description provided for @trainingDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha del entrenamiento'**
  String get trainingDateLabel;

  /// No description provided for @attendanceTitle.
  ///
  /// In es, this message translates to:
  /// **'Asistencia'**
  String get attendanceTitle;

  /// No description provided for @attendanceHint.
  ///
  /// In es, this message translates to:
  /// **'Marca el estado de cada jugador'**
  String get attendanceHint;

  /// No description provided for @attendanceStatusPresent.
  ///
  /// In es, this message translates to:
  /// **'Presente'**
  String get attendanceStatusPresent;

  /// No description provided for @attendanceStatusAbsent.
  ///
  /// In es, this message translates to:
  /// **'Falta'**
  String get attendanceStatusAbsent;

  /// No description provided for @attendanceStatusLate.
  ///
  /// In es, this message translates to:
  /// **'Retraso'**
  String get attendanceStatusLate;

  /// No description provided for @attendanceStatusJustifiedAbsence.
  ///
  /// In es, this message translates to:
  /// **'Falta justificada'**
  String get attendanceStatusJustifiedAbsence;

  /// No description provided for @attendanceStatusMisconduct.
  ///
  /// In es, this message translates to:
  /// **'Mal comportamiento'**
  String get attendanceStatusMisconduct;

  /// No description provided for @saveChangesButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get saveChangesButton;

  /// No description provided for @saveTrainingButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar entrenamiento'**
  String get saveTrainingButton;

  /// No description provided for @noPlayersAvailableForTeam.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores disponibles para este equipo.'**
  String get noPlayersAvailableForTeam;

  /// No description provided for @playersLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los jugadores.'**
  String get playersLoadError;

  /// No description provided for @callupsTitle.
  ///
  /// In es, this message translates to:
  /// **'Convocatorias'**
  String get callupsTitle;

  /// No description provided for @noCallupsYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay convocatorias.'**
  String get noCallupsYet;

  /// No description provided for @createFirstCallupHint.
  ///
  /// In es, this message translates to:
  /// **'Crea la primera pulsando el botón Nueva.'**
  String get createFirstCallupHint;

  /// No description provided for @callupsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las convocatorias.'**
  String get callupsLoadError;

  /// No description provided for @editCallupTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar convocatoria'**
  String get editCallupTitle;

  /// No description provided for @newCallupTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva convocatoria'**
  String get newCallupTitle;

  /// No description provided for @rivalLabel.
  ///
  /// In es, this message translates to:
  /// **'Rival'**
  String get rivalLabel;

  /// No description provided for @fieldLabelCampo.
  ///
  /// In es, this message translates to:
  /// **'Campo'**
  String get fieldLabelCampo;

  /// No description provided for @matchTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Hora del partido'**
  String get matchTimeLabel;

  /// No description provided for @callupTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Hora de convocatoria'**
  String get callupTimeLabel;

  /// No description provided for @callupMeetingPlaceLabel.
  ///
  /// In es, this message translates to:
  /// **'Lugar de citación'**
  String get callupMeetingPlaceLabel;

  /// No description provided for @callupMeetingPlaceOther.
  ///
  /// In es, this message translates to:
  /// **'Otro…'**
  String get callupMeetingPlaceOther;

  /// No description provided for @callupMeetingPlaceOtherHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el lugar de citación'**
  String get callupMeetingPlaceOtherHint;

  /// No description provided for @matchDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha del partido'**
  String get matchDateLabel;

  /// No description provided for @selectMatchLabel.
  ///
  /// In es, this message translates to:
  /// **'Partido'**
  String get selectMatchLabel;

  /// No description provided for @selectMatchHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un partido'**
  String get selectMatchHint;

  /// No description provided for @selectMatchError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un partido.'**
  String get selectMatchError;

  /// No description provided for @noMatchesAvailableForCallup.
  ///
  /// In es, this message translates to:
  /// **'No hay partidos disponibles para crear una convocatoria. Crea primero un partido.'**
  String get noMatchesAvailableForCallup;

  /// No description provided for @callupPlayersTitle.
  ///
  /// In es, this message translates to:
  /// **'Jugadores convocados'**
  String get callupPlayersTitle;

  /// No description provided for @selectedCountLabel.
  ///
  /// In es, this message translates to:
  /// **'{count} seleccionados'**
  String selectedCountLabel(int count);

  /// No description provided for @saveCallupButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar convocatoria'**
  String get saveCallupButton;

  /// No description provided for @selectAtLeastOnePlayerError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos un jugador.'**
  String get selectAtLeastOnePlayerError;

  /// No description provided for @callupUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria actualizada correctamente.'**
  String get callupUpdatedSuccess;

  /// No description provided for @callupCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria creada correctamente.'**
  String get callupCreatedSuccess;

  /// No description provided for @callupUpdateError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido actualizar la convocatoria: {error}'**
  String callupUpdateError(String error);

  /// No description provided for @callupCreateError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido crear la convocatoria: {error}'**
  String callupCreateError(String error);

  /// No description provided for @teamManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión del equipo'**
  String get teamManagementTitle;

  /// No description provided for @trainingsDesc.
  ///
  /// In es, this message translates to:
  /// **'Crear y consultar entrenamientos y asistencia'**
  String get trainingsDesc;

  /// No description provided for @callupsDesc.
  ///
  /// In es, this message translates to:
  /// **'Crear y consultar convocatorias de partidos'**
  String get callupsDesc;

  /// No description provided for @playersMenuLabel.
  ///
  /// In es, this message translates to:
  /// **'Jugadores'**
  String get playersMenuLabel;

  /// No description provided for @playersMenuDesc.
  ///
  /// In es, this message translates to:
  /// **'Consultar los jugadores del equipo'**
  String get playersMenuDesc;

  /// No description provided for @noPlayersInTeam.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores en este equipo.'**
  String get noPlayersInTeam;

  /// No description provided for @matchResultPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de resultado'**
  String get matchResultPending;

  /// No description provided for @seasonTitle.
  ///
  /// In es, this message translates to:
  /// **'Temporada {name}'**
  String seasonTitle(String name);

  /// No description provided for @seasonTitleNoName.
  ///
  /// In es, this message translates to:
  /// **'Temporada'**
  String get seasonTitleNoName;

  /// No description provided for @seasonNoData.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay datos de esta temporada'**
  String get seasonNoData;

  /// No description provided for @seasonGoals.
  ///
  /// In es, this message translates to:
  /// **'Goles'**
  String get seasonGoals;

  /// No description provided for @seasonAssists.
  ///
  /// In es, this message translates to:
  /// **'Asistencias'**
  String get seasonAssists;

  /// No description provided for @seasonYellows.
  ///
  /// In es, this message translates to:
  /// **'Amarillas'**
  String get seasonYellows;

  /// No description provided for @seasonReds.
  ///
  /// In es, this message translates to:
  /// **'Rojas'**
  String get seasonReds;

  /// No description provided for @seasonCallupsCard.
  ///
  /// In es, this message translates to:
  /// **'Convocatorias'**
  String get seasonCallupsCard;

  /// No description provided for @seasonTrainingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Entrenamientos'**
  String get seasonTrainingsTitle;

  /// No description provided for @seasonTrainingsLine.
  ///
  /// In es, this message translates to:
  /// **'{attended} de {total} ({percent} %)'**
  String seasonTrainingsLine(int attended, int total, int percent);

  /// No description provided for @seasonTrainingsNone.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay entrenamientos'**
  String get seasonTrainingsNone;

  /// No description provided for @seasonAbsences.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 falta} other{{count} faltas}}'**
  String seasonAbsences(int count);

  /// No description provided for @seasonExcused.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 justificada} other{{count} justificadas}}'**
  String seasonExcused(int count);

  /// No description provided for @seasonShortTrainings.
  ///
  /// In es, this message translates to:
  /// **'Entrenamientos {attended}/{total}'**
  String seasonShortTrainings(int attended, int total);

  /// No description provided for @seasonShortGoals.
  ///
  /// In es, this message translates to:
  /// **'{goals, plural, =1{1 gol} other{{goals} goles}}'**
  String seasonShortGoals(int goals);

  /// No description provided for @clubPageMyCard.
  ///
  /// In es, this message translates to:
  /// **'Mi ficha'**
  String get clubPageMyCard;

  /// No description provided for @clubPageMyCardDesc.
  ///
  /// In es, this message translates to:
  /// **'Tus datos de jugador'**
  String get clubPageMyCardDesc;

  /// No description provided for @callupMatchLine.
  ///
  /// In es, this message translates to:
  /// **'Partido: {date}'**
  String callupMatchLine(String date);

  /// No description provided for @callupMeetingLine.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria: {time} · {place}'**
  String callupMeetingLine(String time, String place);

  /// No description provided for @callupReasonShown.
  ///
  /// In es, this message translates to:
  /// **'Motivo: {reason}'**
  String callupReasonShown(String reason);

  /// No description provided for @clubPageMyStandings.
  ///
  /// In es, this message translates to:
  /// **'Mis clasificaciones'**
  String get clubPageMyStandings;

  /// No description provided for @clubPageMyStandingsDesc.
  ///
  /// In es, this message translates to:
  /// **'Clasificación de tus equipos'**
  String get clubPageMyStandingsDesc;

  /// No description provided for @allStandingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Clasificaciones'**
  String get allStandingsTitle;

  /// No description provided for @clubPageAllStandingsDesc.
  ///
  /// In es, this message translates to:
  /// **'Clasificación de todos los equipos'**
  String get clubPageAllStandingsDesc;

  /// No description provided for @standingsNone.
  ///
  /// In es, this message translates to:
  /// **'Sin clasificación todavía'**
  String get standingsNone;

  /// No description provided for @standingsSummary.
  ///
  /// In es, this message translates to:
  /// **'{pos}º · {pts} pts · J{round}'**
  String standingsSummary(int pos, int pts, int round);

  /// No description provided for @standingsSummaryNoRound.
  ///
  /// In es, this message translates to:
  /// **'{pos}º · {pts} pts'**
  String standingsSummaryNoRound(int pos, int pts);

  /// No description provided for @standingsUpdated.
  ///
  /// In es, this message translates to:
  /// **'Jornada {round} · actualizado el {date}'**
  String standingsUpdated(int round, String date);

  /// No description provided for @standingsUpdatedNoRound.
  ///
  /// In es, this message translates to:
  /// **'Actualizado el {date}'**
  String standingsUpdatedNoRound(String date);

  /// No description provided for @standingsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Clasificación no disponible todavía'**
  String get standingsEmpty;

  /// No description provided for @standingsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar la clasificación.'**
  String get standingsLoadError;

  /// No description provided for @standingsColPos.
  ///
  /// In es, this message translates to:
  /// **'Pos'**
  String get standingsColPos;

  /// No description provided for @standingsColTeam.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get standingsColTeam;

  /// No description provided for @standingsColPlayed.
  ///
  /// In es, this message translates to:
  /// **'PJ'**
  String get standingsColPlayed;

  /// No description provided for @standingsColPoints.
  ///
  /// In es, this message translates to:
  /// **'Pts'**
  String get standingsColPoints;

  /// No description provided for @standingsColWon.
  ///
  /// In es, this message translates to:
  /// **'G'**
  String get standingsColWon;

  /// No description provided for @standingsColDrawn.
  ///
  /// In es, this message translates to:
  /// **'E'**
  String get standingsColDrawn;

  /// No description provided for @standingsColLost.
  ///
  /// In es, this message translates to:
  /// **'P'**
  String get standingsColLost;

  /// No description provided for @standingsColGoalsFor.
  ///
  /// In es, this message translates to:
  /// **'GF'**
  String get standingsColGoalsFor;

  /// No description provided for @standingsColGoalsAgainst.
  ///
  /// In es, this message translates to:
  /// **'GC'**
  String get standingsColGoalsAgainst;

  /// No description provided for @familiesTitle.
  ///
  /// In es, this message translates to:
  /// **'Familiares'**
  String get familiesTitle;

  /// No description provided for @phoneAppOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se puede abrir la aplicación de teléfono'**
  String get phoneAppOpenError;

  /// No description provided for @whatsappOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se puede abrir WhatsApp'**
  String get whatsappOpenError;

  /// No description provided for @noFamiliesRegistered.
  ///
  /// In es, this message translates to:
  /// **'Este jugador no tiene familiares registrados'**
  String get noFamiliesRegistered;

  /// No description provided for @callButton.
  ///
  /// In es, this message translates to:
  /// **'Llamar'**
  String get callButton;

  /// No description provided for @emailButton.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get emailButton;

  /// No description provided for @whatsappButton.
  ///
  /// In es, this message translates to:
  /// **'WhatsApp'**
  String get whatsappButton;

  /// No description provided for @allMatchesTitle.
  ///
  /// In es, this message translates to:
  /// **'Todos los partidos'**
  String get allMatchesTitle;

  /// No description provided for @matchDeletedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Partido eliminado correctamente.'**
  String get matchDeletedSuccess;

  /// No description provided for @matchCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Partido creado correctamente.'**
  String get matchCreatedSuccess;

  /// No description provided for @matchUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Partido actualizado correctamente.'**
  String get matchUpdatedSuccess;

  /// No description provided for @teamMatchesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los partidos de este equipo.'**
  String get teamMatchesLoadError;

  /// No description provided for @addMatchButton.
  ///
  /// In es, this message translates to:
  /// **'Añadir partido'**
  String get addMatchButton;

  /// No description provided for @teamNoMatchesAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay partidos disponibles para este equipo.'**
  String get teamNoMatchesAvailable;

  /// No description provided for @editMatchTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar partido'**
  String get editMatchTooltip;

  /// No description provided for @matchTypeLiga.
  ///
  /// In es, this message translates to:
  /// **'Liga'**
  String get matchTypeLiga;

  /// No description provided for @matchTypeAmistoso.
  ///
  /// In es, this message translates to:
  /// **'Amistoso'**
  String get matchTypeAmistoso;

  /// No description provided for @matchTypeCopa.
  ///
  /// In es, this message translates to:
  /// **'Copa'**
  String get matchTypeCopa;

  /// No description provided for @matchTypeTorneo.
  ///
  /// In es, this message translates to:
  /// **'Torneo'**
  String get matchTypeTorneo;

  /// No description provided for @rivalRequiredError.
  ///
  /// In es, this message translates to:
  /// **'El rival es obligatorio.'**
  String get rivalRequiredError;

  /// No description provided for @deleteMatchTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar partido'**
  String get deleteMatchTitle;

  /// No description provided for @deleteMatchConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar este partido? Esta acción no se puede deshacer.'**
  String get deleteMatchConfirm;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @editMatchTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar partido'**
  String get editMatchTitle;

  /// No description provided for @newMatchTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo partido'**
  String get newMatchTitle;

  /// No description provided for @matchTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de partido'**
  String get matchTypeLabel;

  /// No description provided for @noDateSelected.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha'**
  String get noDateSelected;

  /// No description provided for @dateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get dateLabel;

  /// No description provided for @hourLabelHint.
  ///
  /// In es, this message translates to:
  /// **'Hora (ej. 18:00)'**
  String get hourLabelHint;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @calendarAllTeamsTitle.
  ///
  /// In es, this message translates to:
  /// **'Calendario de equipos'**
  String get calendarAllTeamsTitle;

  /// No description provided for @calendarLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar el calendario.'**
  String get calendarLoadError;

  /// No description provided for @calendarNoItems.
  ///
  /// In es, this message translates to:
  /// **'No hay entrenamientos ni partidos programados.'**
  String get calendarNoItems;

  /// No description provided for @calendarSessionLabel.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento'**
  String get calendarSessionLabel;

  /// No description provided for @calendarMatchLabel.
  ///
  /// In es, this message translates to:
  /// **'Partido'**
  String get calendarMatchLabel;

  /// No description provided for @calendarCancelledBadge.
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get calendarCancelledBadge;

  /// No description provided for @calendarJustifiedBadge.
  ///
  /// In es, this message translates to:
  /// **'Justificada'**
  String get calendarJustifiedBadge;

  /// No description provided for @calendarCalledUpBadge.
  ///
  /// In es, this message translates to:
  /// **'Convocado'**
  String get calendarCalledUpBadge;

  /// No description provided for @calendarNotCalledUpBadge.
  ///
  /// In es, this message translates to:
  /// **'No convocado'**
  String get calendarNotCalledUpBadge;

  /// No description provided for @matchResultLabel.
  ///
  /// In es, this message translates to:
  /// **'Resultado'**
  String get matchResultLabel;

  /// No description provided for @calendarJustifyAbsenceButton.
  ///
  /// In es, this message translates to:
  /// **'Justificar falta'**
  String get calendarJustifyAbsenceButton;

  /// No description provided for @calendarEditJustificationButton.
  ///
  /// In es, this message translates to:
  /// **'Editar justificación'**
  String get calendarEditJustificationButton;

  /// No description provided for @calendarJustifyAbsenceTitle.
  ///
  /// In es, this message translates to:
  /// **'Justificar falta a entrenamiento'**
  String get calendarJustifyAbsenceTitle;

  /// No description provided for @calendarEditJustificationTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar justificación de falta'**
  String get calendarEditJustificationTitle;

  /// No description provided for @calendarJustifyAbsenceHint.
  ///
  /// In es, this message translates to:
  /// **'Indica el motivo de la falta (opcional). Si ya habías justificado esta sesión, se actualizará el motivo.'**
  String get calendarJustifyAbsenceHint;

  /// No description provided for @calendarEditJustificationHint.
  ///
  /// In es, this message translates to:
  /// **'Ya has justificado esta falta. Puedes editar el motivo si quieres.'**
  String get calendarEditJustificationHint;

  /// No description provided for @calendarJustifyAbsenceReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivo'**
  String get calendarJustifyAbsenceReasonLabel;

  /// No description provided for @calendarJustifyAbsenceSubmit.
  ///
  /// In es, this message translates to:
  /// **'Enviar'**
  String get calendarJustifyAbsenceSubmit;

  /// No description provided for @calendarJustifyAbsenceSuccess.
  ///
  /// In es, this message translates to:
  /// **'Falta justificada correctamente.'**
  String get calendarJustifyAbsenceSuccess;

  /// No description provided for @calendarManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión del calendario'**
  String get calendarManagementTitle;

  /// No description provided for @calendarManagementDesc.
  ///
  /// In es, this message translates to:
  /// **'Sesiones, entrenamientos sueltos, cancelaciones y resultados del equipo'**
  String get calendarManagementDesc;

  /// No description provided for @calendarManagementLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar el calendario del equipo.'**
  String get calendarManagementLoadError;

  /// No description provided for @weeklyScheduleTitle.
  ///
  /// In es, this message translates to:
  /// **'Horario semanal de entrenamientos'**
  String get weeklyScheduleTitle;

  /// No description provided for @weeklyScheduleEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no se ha configurado ningún horario semanal para este equipo.'**
  String get weeklyScheduleEmpty;

  /// No description provided for @weeklyScheduleAddButton.
  ///
  /// In es, this message translates to:
  /// **'Añadir horario'**
  String get weeklyScheduleAddButton;

  /// No description provided for @weeklyScheduleEditTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar horario'**
  String get weeklyScheduleEditTooltip;

  /// No description provided for @weeklyScheduleDeactivateTooltip.
  ///
  /// In es, this message translates to:
  /// **'Desactivar horario'**
  String get weeklyScheduleDeactivateTooltip;

  /// No description provided for @weeklyScheduleDeactivateConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Desactivar horario'**
  String get weeklyScheduleDeactivateConfirmTitle;

  /// No description provided for @weeklyScheduleDeactivateConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Se desactivará este horario y se cancelarán sus sesiones futuras todavía programadas. ¿Continuar?'**
  String get weeklyScheduleDeactivateConfirmMessage;

  /// No description provided for @weeklyScheduleDeactivatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Horario desactivado.'**
  String get weeklyScheduleDeactivatedSuccess;

  /// No description provided for @weeklyScheduleDeactivateError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido desactivar el horario: {error}'**
  String weeklyScheduleDeactivateError(String error);

  /// No description provided for @weeklyScheduleSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Horario guardado correctamente.'**
  String get weeklyScheduleSavedSuccess;

  /// No description provided for @weeklyScheduleFormTitleNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo horario'**
  String get weeklyScheduleFormTitleNew;

  /// No description provided for @weeklyScheduleFormTitleEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar horario'**
  String get weeklyScheduleFormTitleEdit;

  /// No description provided for @weeklyScheduleDayLabel.
  ///
  /// In es, this message translates to:
  /// **'Día de la semana'**
  String get weeklyScheduleDayLabel;

  /// No description provided for @weeklyScheduleTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get weeklyScheduleTimeLabel;

  /// No description provided for @weeklySchedulePlaceLabel.
  ///
  /// In es, this message translates to:
  /// **'Lugar'**
  String get weeklySchedulePlaceLabel;

  /// No description provided for @weeklyScheduleActiveLabel.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get weeklyScheduleActiveLabel;

  /// No description provided for @weeklyScheduleInactiveBadge.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get weeklyScheduleInactiveBadge;

  /// No description provided for @upcomingItemsTitle.
  ///
  /// In es, this message translates to:
  /// **'Próximas sesiones y partidos'**
  String get upcomingItemsTitle;

  /// No description provided for @upcomingItemsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay entrenamientos ni partidos programados en las próximas semanas.'**
  String get upcomingItemsEmpty;

  /// No description provided for @sessionEditTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar sesión'**
  String get sessionEditTooltip;

  /// No description provided for @sessionEditFormTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar sesión de entrenamiento'**
  String get sessionEditFormTitle;

  /// No description provided for @sessionEditSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Sesión actualizada correctamente.'**
  String get sessionEditSavedSuccess;

  /// No description provided for @sessionCancelTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cancelar sesión'**
  String get sessionCancelTooltip;

  /// No description provided for @sessionCancelConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Cancelar sesión'**
  String get sessionCancelConfirmTitle;

  /// No description provided for @sessionCancelConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Se avisará a los jugadores y familiares. Esta acción no se puede deshacer. Indica el motivo de la cancelación:'**
  String get sessionCancelConfirmMessage;

  /// No description provided for @cancelReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivo'**
  String get cancelReasonLabel;

  /// No description provided for @cancelReasonRequiredError.
  ///
  /// In es, this message translates to:
  /// **'El motivo es obligatorio'**
  String get cancelReasonRequiredError;

  /// No description provided for @sessionCancelledSuccess.
  ///
  /// In es, this message translates to:
  /// **'Sesión cancelada.'**
  String get sessionCancelledSuccess;

  /// No description provided for @sessionCancelError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cancelar la sesión: {error}'**
  String sessionCancelError(String error);

  /// No description provided for @matchCancelTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cancelar partido'**
  String get matchCancelTooltip;

  /// No description provided for @matchCancelConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Cancelar partido'**
  String get matchCancelConfirmTitle;

  /// No description provided for @matchCancelConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Se cancelará este partido. Esta acción no se puede deshacer. ¿Continuar?'**
  String get matchCancelConfirmMessage;

  /// No description provided for @matchCancelledSuccess.
  ///
  /// In es, this message translates to:
  /// **'Partido cancelado.'**
  String get matchCancelledSuccess;

  /// No description provided for @matchCancelError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cancelar el partido: {error}'**
  String matchCancelError(String error);

  /// No description provided for @viewJustificationsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ver justificaciones'**
  String get viewJustificationsTooltip;

  /// No description provided for @viewJustificationsTitle.
  ///
  /// In es, this message translates to:
  /// **'Justificaciones de falta'**
  String get viewJustificationsTitle;

  /// No description provided for @viewJustificationsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay ninguna justificación para esta sesión.'**
  String get viewJustificationsEmpty;

  /// No description provided for @viewJustificationsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las justificaciones.'**
  String get viewJustificationsLoadError;

  /// No description provided for @justificationNoReasonGiven.
  ///
  /// In es, this message translates to:
  /// **'Sin motivo indicado'**
  String get justificationNoReasonGiven;

  /// No description provided for @matchResultFormTitle.
  ///
  /// In es, this message translates to:
  /// **'Resultado del partido'**
  String get matchResultFormTitle;

  /// No description provided for @matchResultGoalsForLabel.
  ///
  /// In es, this message translates to:
  /// **'Goles a favor'**
  String get matchResultGoalsForLabel;

  /// No description provided for @matchResultGoalsAgainstLabel.
  ///
  /// In es, this message translates to:
  /// **'Goles en contra'**
  String get matchResultGoalsAgainstLabel;

  /// No description provided for @matchResultGoalsHelp.
  ///
  /// In es, this message translates to:
  /// **'Goles del Mutxamel – goles del rival'**
  String get matchResultGoalsHelp;

  /// No description provided for @matchResultOnlyScoreNote.
  ///
  /// In es, this message translates to:
  /// **'En este equipo solo se registra el resultado del partido'**
  String get matchResultOnlyScoreNote;

  /// No description provided for @matchResultPlayersTitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas por jugador'**
  String get matchResultPlayersTitle;

  /// No description provided for @matchResultGoalsShort.
  ///
  /// In es, this message translates to:
  /// **'Goles'**
  String get matchResultGoalsShort;

  /// No description provided for @matchResultAssistsShort.
  ///
  /// In es, this message translates to:
  /// **'Asist.'**
  String get matchResultAssistsShort;

  /// No description provided for @matchResultYellowCardsShort.
  ///
  /// In es, this message translates to:
  /// **'T. amarillas'**
  String get matchResultYellowCardsShort;

  /// No description provided for @matchResultRedCardShort.
  ///
  /// In es, this message translates to:
  /// **'T. roja'**
  String get matchResultRedCardShort;

  /// No description provided for @matchResultCardsHelp.
  ///
  /// In es, this message translates to:
  /// **'Una expulsión por doble amarilla se anota como 1 roja (sin amarillas): las dos amarillas que la causan no cuentan para la acumulación.'**
  String get matchResultCardsHelp;

  /// No description provided for @matchResultSaveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar resultado'**
  String get matchResultSaveButton;

  /// No description provided for @matchResultSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Resultado guardado correctamente.'**
  String get matchResultSavedSuccess;

  /// No description provided for @matchResultSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar el resultado: {error}'**
  String matchResultSaveError(String error);

  /// No description provided for @matchResultLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los datos del partido.'**
  String get matchResultLoadError;

  /// No description provided for @matchEnterResultTooltip.
  ///
  /// In es, this message translates to:
  /// **'Introducir resultado'**
  String get matchEnterResultTooltip;

  /// No description provided for @matchEditResultTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar resultado'**
  String get matchEditResultTooltip;

  /// No description provided for @settingsSectionAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get settingsSectionAccount;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Eliminar mi cuenta'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsDeleteAccountSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Borra tu cuenta y tus datos personales'**
  String get settingsDeleteAccountSubtitle;

  /// No description provided for @deleteAccountDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar tu cuenta?'**
  String get deleteAccountDialogTitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In es, this message translates to:
  /// **'Se borrarán tu correo, tu contraseña, tus accesos al club, tus dispositivos y tus notificaciones. Las fichas del club (jugador, familiar o cuerpo técnico) se conservan, y los mensajes que enviaste se conservarán sin tu nombre. Esta acción no se puede deshacer.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu contraseña para confirmar'**
  String get deleteAccountPasswordLabel;

  /// No description provided for @deleteAccountPasswordRequired.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu contraseña'**
  String get deleteAccountPasswordRequired;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In es, this message translates to:
  /// **'Eliminar cuenta'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountWrongPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña no es correcta.'**
  String get deleteAccountWrongPassword;

  /// No description provided for @deleteAccountTooManyAttempts.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos fallidos. Inténtalo de nuevo en unos minutos.'**
  String get deleteAccountTooManyAttempts;

  /// No description provided for @deleteAccountError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido eliminar la cuenta. Inténtalo de nuevo.'**
  String get deleteAccountError;

  /// No description provided for @deleteAccountDone.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido eliminada.'**
  String get deleteAccountDone;

  /// No description provided for @reportAction.
  ///
  /// In es, this message translates to:
  /// **'Reportar'**
  String get reportAction;

  /// No description provided for @reportDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Reportar mensaje'**
  String get reportDialogTitle;

  /// No description provided for @reportDialogBody.
  ///
  /// In es, this message translates to:
  /// **'Se avisará al club para que revise este mensaje. Puedes indicar el motivo (opcional).'**
  String get reportDialogBody;

  /// No description provided for @reportReasonHint.
  ///
  /// In es, this message translates to:
  /// **'Motivo (opcional)'**
  String get reportReasonHint;

  /// No description provided for @reportSend.
  ///
  /// In es, this message translates to:
  /// **'Enviar reporte'**
  String get reportSend;

  /// No description provided for @reportSent.
  ///
  /// In es, this message translates to:
  /// **'Reporte enviado. El club lo revisará.'**
  String get reportSent;

  /// No description provided for @reportError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido enviar el reporte. Inténtalo de nuevo.'**
  String get reportError;

  /// No description provided for @matchAbsenceJustifyButton.
  ///
  /// In es, this message translates to:
  /// **'Justificar ausencia'**
  String get matchAbsenceJustifyButton;

  /// No description provided for @matchAbsenceJustifyTitle.
  ///
  /// In es, this message translates to:
  /// **'Justificar ausencia al partido'**
  String get matchAbsenceJustifyTitle;

  /// No description provided for @matchAbsenceEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar motivo de la ausencia'**
  String get matchAbsenceEditTitle;

  /// No description provided for @matchAbsenceHint.
  ///
  /// In es, this message translates to:
  /// **'Avisa al cuerpo técnico de que el jugador no podrá jugar este partido. Puedes cambiar el motivo o retirarlo hasta la hora de convocatoria.'**
  String get matchAbsenceHint;

  /// No description provided for @matchAbsenceReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivo'**
  String get matchAbsenceReasonLabel;

  /// No description provided for @matchAbsenceReasonRequired.
  ///
  /// In es, this message translates to:
  /// **'Indica el motivo (mínimo 3 caracteres)'**
  String get matchAbsenceReasonRequired;

  /// No description provided for @matchAbsenceBadge.
  ///
  /// In es, this message translates to:
  /// **'Ausencia justificada'**
  String get matchAbsenceBadge;

  /// No description provided for @matchAbsenceEditButton.
  ///
  /// In es, this message translates to:
  /// **'Editar motivo'**
  String get matchAbsenceEditButton;

  /// No description provided for @matchAbsenceWithdrawButton.
  ///
  /// In es, this message translates to:
  /// **'Retirar'**
  String get matchAbsenceWithdrawButton;

  /// No description provided for @matchAbsenceWithdrawTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Retirar la ausencia?'**
  String get matchAbsenceWithdrawTitle;

  /// No description provided for @matchAbsenceWithdrawBody.
  ///
  /// In es, this message translates to:
  /// **'El cuerpo técnico sabrá que el jugador ya puede jugar. El jugador podrá ser convocado de nuevo, pero no se añadirá a la convocatoria automáticamente.'**
  String get matchAbsenceWithdrawBody;

  /// No description provided for @matchAbsenceWithdrawConfirm.
  ///
  /// In es, this message translates to:
  /// **'Retirar'**
  String get matchAbsenceWithdrawConfirm;

  /// No description provided for @matchAbsenceDeadlineClosed.
  ///
  /// In es, this message translates to:
  /// **'Plazo cerrado ({deadline})'**
  String matchAbsenceDeadlineClosed(String deadline);

  /// No description provided for @matchAbsenceJustifiedSnack.
  ///
  /// In es, this message translates to:
  /// **'Ausencia justificada'**
  String get matchAbsenceJustifiedSnack;

  /// No description provided for @matchAbsenceWithdrawnSnack.
  ///
  /// In es, this message translates to:
  /// **'Ausencia retirada'**
  String get matchAbsenceWithdrawnSnack;

  /// No description provided for @matchAbsenceError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar. Inténtalo de nuevo.'**
  String get matchAbsenceError;

  /// No description provided for @callupDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria'**
  String get callupDetailTitle;

  /// No description provided for @callupPlayersCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 convocado} other{{count} convocados}}'**
  String callupPlayersCount(int count);

  /// No description provided for @callupAbsentBanner.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 jugador convocado ha justificado su ausencia} other{{count} jugadores convocados han justificado su ausencia}}'**
  String callupAbsentBanner(int count);

  /// No description provided for @callupAbsentCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ausencia justificada} other{{count} ausencias justificadas}}'**
  String callupAbsentCount(int count);

  /// No description provided for @seasonMatchAbsencesLine.
  ///
  /// In es, this message translates to:
  /// **'Partidos con ausencia justificada: {count}'**
  String seasonMatchAbsencesLine(int count);

  /// No description provided for @callupUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Esta convocatoria ya no está disponible'**
  String get callupUnavailable;

  /// No description provided for @connectionError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido conectar. Comprueba tu conexión e inténtalo de nuevo.'**
  String get connectionError;

  /// No description provided for @teamCardsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tarjetas'**
  String get teamCardsTitle;

  /// No description provided for @teamCardsDesc.
  ///
  /// In es, this message translates to:
  /// **'Amarillas y rojas de los jugadores y posibles sanciones'**
  String get teamCardsDesc;

  /// No description provided for @cardsNoPlayers.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores en este equipo'**
  String get cardsNoPlayers;

  /// No description provided for @cardsStatusOneAway.
  ///
  /// In es, this message translates to:
  /// **'A una de sanción'**
  String get cardsStatusOneAway;

  /// No description provided for @cardsStatusSanction.
  ///
  /// In es, this message translates to:
  /// **'Posible sanción'**
  String get cardsStatusSanction;

  /// No description provided for @cardsFooterNote.
  ///
  /// In es, this message translates to:
  /// **'Orientativo: la sanción la determina la FFCV.'**
  String get cardsFooterNote;

  /// No description provided for @yellowCardsLabel.
  ///
  /// In es, this message translates to:
  /// **'Amarillas'**
  String get yellowCardsLabel;

  /// No description provided for @redCardsLabel.
  ///
  /// In es, this message translates to:
  /// **'Rojas'**
  String get redCardsLabel;

  /// No description provided for @teamStatsTitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get teamStatsTitle;

  /// No description provided for @teamStatsDesc.
  ///
  /// In es, this message translates to:
  /// **'Goleadores, asistentes, asistencia y resultados'**
  String get teamStatsDesc;

  /// No description provided for @statsPlayedShort.
  ///
  /// In es, this message translates to:
  /// **'PJ'**
  String get statsPlayedShort;

  /// No description provided for @statsWonShort.
  ///
  /// In es, this message translates to:
  /// **'G'**
  String get statsWonShort;

  /// No description provided for @statsDrawnShort.
  ///
  /// In es, this message translates to:
  /// **'E'**
  String get statsDrawnShort;

  /// No description provided for @statsLostShort.
  ///
  /// In es, this message translates to:
  /// **'P'**
  String get statsLostShort;

  /// No description provided for @statsGoalsForShort.
  ///
  /// In es, this message translates to:
  /// **'GF'**
  String get statsGoalsForShort;

  /// No description provided for @statsGoalsAgainstShort.
  ///
  /// In es, this message translates to:
  /// **'GC'**
  String get statsGoalsAgainstShort;

  /// No description provided for @statsAttendanceAverage.
  ///
  /// In es, this message translates to:
  /// **'Asistencia media'**
  String get statsAttendanceAverage;

  /// No description provided for @statsTopScorers.
  ///
  /// In es, this message translates to:
  /// **'Goleadores'**
  String get statsTopScorers;

  /// No description provided for @statsTopAssisters.
  ///
  /// In es, this message translates to:
  /// **'Asistentes'**
  String get statsTopAssisters;

  /// No description provided for @statsTrainingAttendance.
  ///
  /// In es, this message translates to:
  /// **'Asistencia a entrenamientos'**
  String get statsTrainingAttendance;

  /// No description provided for @statsNoData.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay datos'**
  String get statsNoData;

  /// No description provided for @statsGoalsCount.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, one{{n} gol} other{{n} goles}}'**
  String statsGoalsCount(int n);

  /// No description provided for @statsAssistsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} asistencia} other{{count} asistencias}}'**
  String statsAssistsCount(int count);

  /// No description provided for @statsAttendedOf.
  ///
  /// In es, this message translates to:
  /// **'{asistidos} de {total}'**
  String statsAttendedOf(int asistidos, int total);

  /// No description provided for @statsPercent.
  ///
  /// In es, this message translates to:
  /// **'{percent} %'**
  String statsPercent(int percent);

  /// No description provided for @trainingListNotReviewed.
  ///
  /// In es, this message translates to:
  /// **'Lista sin revisar'**
  String get trainingListNotReviewed;

  /// No description provided for @trainingNotFound.
  ///
  /// In es, this message translates to:
  /// **'Este entrenamiento ya no está disponible'**
  String get trainingNotFound;

  /// No description provided for @clubPageWeekend.
  ///
  /// In es, this message translates to:
  /// **'Fin de semana'**
  String get clubPageWeekend;

  /// No description provided for @clubPageWeekendDesc.
  ///
  /// In es, this message translates to:
  /// **'Convocatorias, resultados y jornadas por revisar'**
  String get clubPageWeekendDesc;

  /// No description provided for @clubPagePlayerTracking.
  ///
  /// In es, this message translates to:
  /// **'Seguimiento de jugadores'**
  String get clubPagePlayerTracking;

  /// No description provided for @clubPagePlayerTrackingDesc.
  ///
  /// In es, this message translates to:
  /// **'Faltas y mal comportamiento en entrenamientos'**
  String get clubPagePlayerTrackingDesc;

  /// No description provided for @weekendPrevious.
  ///
  /// In es, this message translates to:
  /// **'Fin de semana anterior'**
  String get weekendPrevious;

  /// No description provided for @weekendNext.
  ///
  /// In es, this message translates to:
  /// **'Fin de semana siguiente'**
  String get weekendNext;

  /// No description provided for @weekendNoCallup.
  ///
  /// In es, this message translates to:
  /// **'Sin convocatoria'**
  String get weekendNoCallup;

  /// No description provided for @weekendPendingResults.
  ///
  /// In es, this message translates to:
  /// **'Resultados pendientes'**
  String get weekendPendingResults;

  /// No description provided for @weekendResting.
  ///
  /// In es, this message translates to:
  /// **'Descansan'**
  String get weekendResting;

  /// No description provided for @weekendNoMatch.
  ///
  /// In es, this message translates to:
  /// **'Sin partido ni descanso'**
  String get weekendNoMatch;

  /// No description provided for @weekendNoMatchNote.
  ///
  /// In es, this message translates to:
  /// **'¿Falta importar la jornada?'**
  String get weekendNoMatchNote;

  /// No description provided for @weekendAllClear.
  ///
  /// In es, this message translates to:
  /// **'Todo al día'**
  String get weekendAllClear;

  /// No description provided for @weekendLastImport.
  ///
  /// In es, this message translates to:
  /// **'Última importación FFCV: {fecha}'**
  String weekendLastImport(String fecha);

  /// No description provided for @weekendDelayDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Hoy} one{Hace {count} día} other{Hace {count} días}}'**
  String weekendDelayDays(int count);

  /// No description provided for @opponentWithdrawn.
  ///
  /// In es, this message translates to:
  /// **'Rival retirado'**
  String get opponentWithdrawn;

  /// No description provided for @ffcvOpponentWithdrawn.
  ///
  /// In es, this message translates to:
  /// **'Rival retirado: no se juega'**
  String get ffcvOpponentWithdrawn;

  /// No description provided for @weekendRound.
  ///
  /// In es, this message translates to:
  /// **'Jornada {jornada}'**
  String weekendRound(int jornada);

  /// No description provided for @trackingPeriodDays.
  ///
  /// In es, this message translates to:
  /// **'Últimos {count} días'**
  String trackingPeriodDays(int count);

  /// No description provided for @trackingExcusedChip.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} justificada} other{{count} justificadas}}'**
  String trackingExcusedChip(int count);

  /// No description provided for @trackingLateChip.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} retraso} other{{count} retrasos}}'**
  String trackingLateChip(int count);

  /// No description provided for @noPermission.
  ///
  /// In es, this message translates to:
  /// **'No tienes permiso'**
  String get noPermission;

  /// No description provided for @callupMatchUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Este partido ya no admite convocatoria'**
  String get callupMatchUnavailable;

  /// No description provided for @statsUnreviewedNote.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} entrenamiento sin lista revisada no cuenta en la asistencia} other{{count} entrenamientos sin lista revisada no cuentan en la asistencia}}'**
  String statsUnreviewedNote(int count);

  /// No description provided for @trackingPeriodSeason.
  ///
  /// In es, this message translates to:
  /// **'Temporada'**
  String get trackingPeriodSeason;

  /// No description provided for @trackingAllTeams.
  ///
  /// In es, this message translates to:
  /// **'Todos los equipos'**
  String get trackingAllTeams;

  /// No description provided for @trackingFaultsChip.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} falta} other{{count} faltas}}'**
  String trackingFaultsChip(int count);

  /// No description provided for @trackingMisconductChip.
  ///
  /// In es, this message translates to:
  /// **'{count} mal comportamiento'**
  String trackingMisconductChip(int count);

  /// No description provided for @trackingLastIncident.
  ///
  /// In es, this message translates to:
  /// **'Última incidencia: {fecha}'**
  String trackingLastIncident(String fecha);

  /// No description provided for @trackingEmpty.
  ///
  /// In es, this message translates to:
  /// **'Ningún jugador llega a los umbrales en este periodo'**
  String get trackingEmpty;

  /// No description provided for @trackingCoordinationOnly.
  ///
  /// In es, this message translates to:
  /// **'Datos solo para coordinación'**
  String get trackingCoordinationOnly;

  /// No description provided for @trackingNoIncidents.
  ///
  /// In es, this message translates to:
  /// **'Sin incidencias en este periodo'**
  String get trackingNoIncidents;

  /// No description provided for @clubPageModeration.
  ///
  /// In es, this message translates to:
  /// **'Moderación'**
  String get clubPageModeration;

  /// No description provided for @clubPageModerationDesc.
  ///
  /// In es, this message translates to:
  /// **'Mensajes reportados por los usuarios'**
  String get clubPageModerationDesc;

  /// No description provided for @clubPagePendingAccounts.
  ///
  /// In es, this message translates to:
  /// **'Cuentas pendientes'**
  String get clubPagePendingAccounts;

  /// No description provided for @clubPagePendingAccountsDesc.
  ///
  /// In es, this message translates to:
  /// **'Invitaciones que todavía no se han activado'**
  String get clubPagePendingAccountsDesc;

  /// No description provided for @moderationTabPending.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get moderationTabPending;

  /// No description provided for @moderationTabResolved.
  ///
  /// In es, this message translates to:
  /// **'Resueltos'**
  String get moderationTabResolved;

  /// No description provided for @moderationEmptyPending.
  ///
  /// In es, this message translates to:
  /// **'No hay reportes pendientes'**
  String get moderationEmptyPending;

  /// No description provided for @moderationEmptyResolved.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay reportes resueltos'**
  String get moderationEmptyResolved;

  /// No description provided for @moderationAuthor.
  ///
  /// In es, this message translates to:
  /// **'Autor: {nombre}'**
  String moderationAuthor(String nombre);

  /// No description provided for @moderationReporter.
  ///
  /// In es, this message translates to:
  /// **'Reportado por: {nombre}'**
  String moderationReporter(String nombre);

  /// No description provided for @moderationReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo: {motivo}'**
  String moderationReason(String motivo);

  /// No description provided for @moderationNoReason.
  ///
  /// In es, this message translates to:
  /// **'sin motivo indicado'**
  String get moderationNoReason;

  /// No description provided for @moderationMessageDate.
  ///
  /// In es, this message translates to:
  /// **'Mensaje: {fecha}'**
  String moderationMessageDate(String fecha);

  /// No description provided for @moderationReportDate.
  ///
  /// In es, this message translates to:
  /// **'Reportado: {fecha}'**
  String moderationReportDate(String fecha);

  /// No description provided for @moderationAuthorReports.
  ///
  /// In es, this message translates to:
  /// **'El autor tiene {count} reportes'**
  String moderationAuthorReports(int count);

  /// No description provided for @moderationShowMore.
  ///
  /// In es, this message translates to:
  /// **'Ver más'**
  String get moderationShowMore;

  /// No description provided for @moderationShowLess.
  ///
  /// In es, this message translates to:
  /// **'Ver menos'**
  String get moderationShowLess;

  /// No description provided for @moderationDiscard.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get moderationDiscard;

  /// No description provided for @moderationDeleteMessage.
  ///
  /// In es, this message translates to:
  /// **'Borrar mensaje'**
  String get moderationDeleteMessage;

  /// No description provided for @moderationDeactivateAuthor.
  ///
  /// In es, this message translates to:
  /// **'Desactivar autor'**
  String get moderationDeactivateAuthor;

  /// No description provided for @moderationNoteLabel.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get moderationNoteLabel;

  /// No description provided for @moderationDiscardConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Descartar este reporte? El mensaje se queda como está.'**
  String get moderationDiscardConfirm;

  /// No description provided for @moderationDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar el mensaje para todos los usuarios?'**
  String get moderationDeleteConfirm;

  /// No description provided for @moderationDeactivateConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Desactivar la cuenta del autor? Dejará de poder entrar en la app.'**
  String get moderationDeactivateConfirm;

  /// No description provided for @moderationAlsoDeleteMessage.
  ///
  /// In es, this message translates to:
  /// **'Borrar también el mensaje'**
  String get moderationAlsoDeleteMessage;

  /// No description provided for @moderationConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get moderationConfirm;

  /// No description provided for @moderationResolvedDone.
  ///
  /// In es, this message translates to:
  /// **'Reporte resuelto'**
  String get moderationResolvedDone;

  /// No description provided for @moderationStateDiscarded.
  ///
  /// In es, this message translates to:
  /// **'Descartado'**
  String get moderationStateDiscarded;

  /// No description provided for @moderationStateMessageDeleted.
  ///
  /// In es, this message translates to:
  /// **'Mensaje borrado'**
  String get moderationStateMessageDeleted;

  /// No description provided for @moderationStateAuthorDeactivated.
  ///
  /// In es, this message translates to:
  /// **'Autor desactivado'**
  String get moderationStateAuthorDeactivated;

  /// No description provided for @moderationResolvedBy.
  ///
  /// In es, this message translates to:
  /// **'Resuelto por {nombre} el {fecha}'**
  String moderationResolvedBy(String nombre, String fecha);

  /// No description provided for @pendingAccountsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay cuentas pendientes'**
  String get pendingAccountsEmpty;

  /// No description provided for @pendingAccountsSearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o email'**
  String get pendingAccountsSearch;

  /// No description provided for @pendingAccountsInvited.
  ///
  /// In es, this message translates to:
  /// **'Invitado el {fecha}'**
  String pendingAccountsInvited(String fecha);

  /// No description provided for @pendingAccountsCodeExpired.
  ///
  /// In es, this message translates to:
  /// **'Código caducado'**
  String get pendingAccountsCodeExpired;

  /// No description provided for @pendingAccountsResend.
  ///
  /// In es, this message translates to:
  /// **'Reenviar activación'**
  String get pendingAccountsResend;

  /// No description provided for @pendingAccountsResendConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Reenviar la invitación de activación a {email}?'**
  String pendingAccountsResendConfirm(String email);

  /// No description provided for @pendingAccountsResent.
  ///
  /// In es, this message translates to:
  /// **'Invitación reenviada a {email}'**
  String pendingAccountsResent(String email);

  /// No description provided for @versionUpdateRequiredBody.
  ///
  /// In es, this message translates to:
  /// **'Hay una nueva versión de la app. Actualízala para seguir usándola'**
  String get versionUpdateRequiredBody;

  /// No description provided for @versionUpdateButton.
  ///
  /// In es, this message translates to:
  /// **'Actualizar'**
  String get versionUpdateButton;

  /// No description provided for @versionUpdateAvailableTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva versión disponible'**
  String get versionUpdateAvailableTitle;

  /// No description provided for @versionUpdateAvailableBody.
  ///
  /// In es, this message translates to:
  /// **'Hay una versión más reciente de la app. ¿Quieres actualizarla ahora?'**
  String get versionUpdateAvailableBody;

  /// No description provided for @versionUpdateLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get versionUpdateLater;

  /// No description provided for @directionsButton.
  ///
  /// In es, this message translates to:
  /// **'Cómo llegar'**
  String get directionsButton;

  /// No description provided for @directionsOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido abrir el mapa.'**
  String get directionsOpenError;

  /// No description provided for @directionsGoogleMaps.
  ///
  /// In es, this message translates to:
  /// **'Google Maps'**
  String get directionsGoogleMaps;

  /// No description provided for @directionsAppleMaps.
  ///
  /// In es, this message translates to:
  /// **'Apple Maps'**
  String get directionsAppleMaps;

  /// No description provided for @calendarWithdrawJustificationTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Retirar la justificación?'**
  String get calendarWithdrawJustificationTitle;

  /// No description provided for @calendarWithdrawJustificationBody.
  ///
  /// In es, this message translates to:
  /// **'El cuerpo técnico sabrá que el jugador asistirá al entrenamiento.'**
  String get calendarWithdrawJustificationBody;

  /// No description provided for @calendarJustificationWithdrawnSnack.
  ///
  /// In es, this message translates to:
  /// **'Justificación retirada.'**
  String get calendarJustificationWithdrawnSnack;

  /// No description provided for @calendarJustificationWithdrawError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido retirar la justificación.'**
  String get calendarJustificationWithdrawError;

  /// No description provided for @callupFamilyMeetingTitle.
  ///
  /// In es, this message translates to:
  /// **'Citación'**
  String get callupFamilyMeetingTitle;

  /// No description provided for @callupFamilyMeetingTime.
  ///
  /// In es, this message translates to:
  /// **'Hora de citación: {time}'**
  String callupFamilyMeetingTime(String time);

  /// No description provided for @callupFamilyMeetingPlace.
  ///
  /// In es, this message translates to:
  /// **'Lugar: {place}'**
  String callupFamilyMeetingPlace(String place);

  /// No description provided for @callupFamilyHome.
  ///
  /// In es, this message translates to:
  /// **'Local'**
  String get callupFamilyHome;

  /// No description provided for @callupFamilyAway.
  ///
  /// In es, this message translates to:
  /// **'Visitante'**
  String get callupFamilyAway;

  /// No description provided for @callupFamilyYourPlayer.
  ///
  /// In es, this message translates to:
  /// **'Tu jugador'**
  String get callupFamilyYourPlayer;

  /// No description provided for @callupFamilyLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar la convocatoria.'**
  String get callupFamilyLoadError;

  /// No description provided for @callupDeleteButton.
  ///
  /// In es, this message translates to:
  /// **'Eliminar convocatoria'**
  String get callupDeleteButton;

  /// No description provided for @callupDeleteConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la convocatoria?'**
  String get callupDeleteConfirmTitle;

  /// No description provided for @callupDeleteConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Se avisará a los convocados.'**
  String get callupDeleteConfirmBody;

  /// No description provided for @callupDeletedSnack.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria eliminada.'**
  String get callupDeletedSnack;

  /// No description provided for @callupDeleteError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido eliminar la convocatoria.'**
  String get callupDeleteError;

  /// No description provided for @weekendRemind.
  ///
  /// In es, this message translates to:
  /// **'Recordar'**
  String get weekendRemind;

  /// No description provided for @weekendReminded.
  ///
  /// In es, this message translates to:
  /// **'Recordado'**
  String get weekendReminded;

  /// No description provided for @socialImagesTitle.
  ///
  /// In es, this message translates to:
  /// **'Imágenes para redes'**
  String get socialImagesTitle;

  /// No description provided for @socialImagesPreview.
  ///
  /// In es, this message translates to:
  /// **'Previa'**
  String get socialImagesPreview;

  /// No description provided for @socialImagesResults.
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get socialImagesResults;

  /// No description provided for @socialImagesEmptyPreview.
  ///
  /// In es, this message translates to:
  /// **'Todavía no se han generado. Pulsa Generar ahora para crearlas con los partidos de este fin de semana.'**
  String get socialImagesEmptyPreview;

  /// No description provided for @socialImagesEmptyResults.
  ///
  /// In es, this message translates to:
  /// **'Todavía no se han generado. Pulsa Generar ahora para crearlas con los resultados de este fin de semana.'**
  String get socialImagesEmptyResults;

  /// No description provided for @socialImagesGenerateNow.
  ///
  /// In es, this message translates to:
  /// **'Generar ahora'**
  String get socialImagesGenerateNow;

  /// No description provided for @socialImagesRegenerate.
  ///
  /// In es, this message translates to:
  /// **'Regenerar'**
  String get socialImagesRegenerate;

  /// No description provided for @socialImagesRegenerateAgain.
  ///
  /// In es, this message translates to:
  /// **'Volver a generar'**
  String get socialImagesRegenerateAgain;

  /// No description provided for @socialImagesRegenerateConfirm.
  ///
  /// In es, this message translates to:
  /// **'Se sustituirán las imágenes actuales de este fin de semana por unas nuevas.'**
  String get socialImagesRegenerateConfirm;

  /// No description provided for @socialImagesShare.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get socialImagesShare;

  /// No description provided for @socialImagesCopyText.
  ///
  /// In es, this message translates to:
  /// **'Copiar texto'**
  String get socialImagesCopyText;

  /// No description provided for @socialImagesTextCopied.
  ///
  /// In es, this message translates to:
  /// **'Texto copiado'**
  String get socialImagesTextCopied;

  /// No description provided for @socialImagesGenerated.
  ///
  /// In es, this message translates to:
  /// **'Imágenes generadas'**
  String get socialImagesGenerated;

  /// No description provided for @socialImagesNothing.
  ///
  /// In es, this message translates to:
  /// **'No hay partidos que mostrar en este fin de semana.'**
  String get socialImagesNothing;

  /// No description provided for @socialImagesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las imágenes.'**
  String get socialImagesLoadError;

  /// No description provided for @socialImagesShareError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido compartir las imágenes.'**
  String get socialImagesShareError;

  /// No description provided for @socialImagesF11.
  ///
  /// In es, this message translates to:
  /// **'Fútbol 11'**
  String get socialImagesF11;

  /// No description provided for @socialImagesF8.
  ///
  /// In es, this message translates to:
  /// **'Fútbol 8'**
  String get socialImagesF8;

  /// No description provided for @socialImagesF5.
  ///
  /// In es, this message translates to:
  /// **'Fútbol 5'**
  String get socialImagesF5;

  /// No description provided for @socialImagesPageOf.
  ///
  /// In es, this message translates to:
  /// **'{page} de {total}'**
  String socialImagesPageOf(int page, int total);

  /// No description provided for @socialImagesTabFirstTeam.
  ///
  /// In es, this message translates to:
  /// **'Partido Primer Equipo'**
  String get socialImagesTabFirstTeam;

  /// No description provided for @socialImagesTabReserve.
  ///
  /// In es, this message translates to:
  /// **'Partido Filial'**
  String get socialImagesTabReserve;

  /// No description provided for @socialImagesNoMatch.
  ///
  /// In es, this message translates to:
  /// **'No hay ningún próximo partido del Primer Equipo'**
  String get socialImagesNoMatch;

  /// No description provided for @socialImagesNoMatchReserve.
  ///
  /// In es, this message translates to:
  /// **'No hay ningún próximo partido del Filial'**
  String get socialImagesNoMatchReserve;

  /// No description provided for @socialImagesMatchStarted.
  ///
  /// In es, this message translates to:
  /// **'El partido ya ha empezado'**
  String get socialImagesMatchStarted;

  /// No description provided for @socialImagesLanguageLabel.
  ///
  /// In es, this message translates to:
  /// **'Idioma del cartel'**
  String get socialImagesLanguageLabel;

  /// No description provided for @socialImagesLanguageEs.
  ///
  /// In es, this message translates to:
  /// **'Castellano'**
  String get socialImagesLanguageEs;

  /// No description provided for @socialImagesLanguageCa.
  ///
  /// In es, this message translates to:
  /// **'Valencià'**
  String get socialImagesLanguageCa;

  /// No description provided for @socialImagesGenerate.
  ///
  /// In es, this message translates to:
  /// **'Generar'**
  String get socialImagesGenerate;

  /// No description provided for @socialImagesPosterOutdated.
  ///
  /// In es, this message translates to:
  /// **'Desactualizada: pulsa Generar para ver los cambios'**
  String get socialImagesPosterOutdated;

  /// No description provided for @socialImagesPosterError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido generar el cartel.'**
  String get socialImagesPosterError;

  /// No description provided for @socialImagesPosterLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar el próximo partido.'**
  String get socialImagesPosterLoadError;

  /// No description provided for @socialImagesPosterAlt.
  ///
  /// In es, this message translates to:
  /// **'Cartel del próximo partido'**
  String get socialImagesPosterAlt;

  /// No description provided for @socialImagesPosterAltReserve.
  ///
  /// In es, this message translates to:
  /// **'Cartel del próximo partido del Filial'**
  String get socialImagesPosterAltReserve;

  /// No description provided for @socialImagesNoPermissionBack.
  ///
  /// In es, this message translates to:
  /// **'Ya no tienes permiso para ver las imágenes para redes'**
  String get socialImagesNoPermissionBack;

  /// No description provided for @weekendReminderSent.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Recordatorio enviado a 1 entrenador} other{Recordatorio enviado a {count} entrenadores}}'**
  String weekendReminderSent(int count);

  /// No description provided for @weekendReminderNoCoaches.
  ///
  /// In es, this message translates to:
  /// **'El equipo no tiene entrenadores con cuenta en la app.'**
  String get weekendReminderNoCoaches;

  /// No description provided for @weekendReminderOnlyYou.
  ///
  /// In es, this message translates to:
  /// **'Eres el único entrenador con cuenta de este equipo'**
  String get weekendReminderOnlyYou;

  /// No description provided for @weekendReminderTooSoon.
  ///
  /// In es, this message translates to:
  /// **'Ya se envió este recordatorio a las {time}. Podrás repetirlo pasadas 2 horas.'**
  String weekendReminderTooSoon(String time);

  /// No description provided for @weekendReminderError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido enviar el recordatorio.'**
  String get weekendReminderError;

  /// No description provided for @liveMinuteLabel.
  ///
  /// In es, this message translates to:
  /// **'Minuto'**
  String get liveMinuteLabel;

  /// No description provided for @liveMinuteInvalid.
  ///
  /// In es, this message translates to:
  /// **'El minuto debe estar entre 0 y 150.'**
  String get liveMinuteInvalid;

  /// No description provided for @liveGoalAgainstRow.
  ///
  /// In es, this message translates to:
  /// **'Gol en contra'**
  String get liveGoalAgainstRow;

  /// No description provided for @liveMinuteEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Corregir el minuto'**
  String get liveMinuteEditTitle;

  /// No description provided for @liveMinuteSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get liveMinuteSave;

  /// No description provided for @liveMinuteSaved.
  ///
  /// In es, this message translates to:
  /// **'Minuto corregido.'**
  String get liveMinuteSaved;

  /// No description provided for @liveLineupOriginCallup.
  ///
  /// In es, this message translates to:
  /// **'De la convocatoria'**
  String get liveLineupOriginCallup;

  /// No description provided for @liveLineupOriginSquad.
  ///
  /// In es, this message translates to:
  /// **'De toda la plantilla'**
  String get liveLineupOriginSquad;

  /// No description provided for @liveLineupStartingHint.
  ///
  /// In es, this message translates to:
  /// **'Toca a los jugadores en el orden en que quieres publicarlos. Toca de nuevo para quitar a uno.'**
  String get liveLineupStartingHint;

  /// No description provided for @liveLineupSubstitutesHint.
  ///
  /// In es, this message translates to:
  /// **'Opcional. Toca a los suplentes en el orden en que quieres publicarlos.'**
  String get liveLineupSubstitutesHint;

  /// No description provided for @liveLineupIncompleteWarning.
  ///
  /// In es, this message translates to:
  /// **'El once no está completo ({count}/{max}). Puedes continuar igualmente.'**
  String liveLineupIncompleteWarning(int count, int max);

  /// No description provided for @liveLineupMaxReached.
  ///
  /// In es, this message translates to:
  /// **'Ya hay {max} titulares: quita uno para elegir a otro.'**
  String liveLineupMaxReached(int max);

  /// No description provided for @liveLineupNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get liveLineupNext;

  /// No description provided for @liveLineupBack.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get liveLineupBack;

  /// No description provided for @liveLineupAddRest.
  ///
  /// In es, this message translates to:
  /// **'Añadir el resto de convocados'**
  String get liveLineupAddRest;

  /// No description provided for @liveLineupPreviewTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista previa del aviso'**
  String get liveLineupPreviewTitle;

  /// No description provided for @liveLineupNoSubstitutes.
  ///
  /// In es, this message translates to:
  /// **'Sin suplentes'**
  String get liveLineupNoSubstitutes;

  /// No description provided for @liveLineupNoPlayers.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores entre los que elegir.'**
  String get liveLineupNoPlayers;

  /// No description provided for @liveLineupLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar los jugadores.'**
  String get liveLineupLoadError;

  /// No description provided for @liveLineupNeedStarters.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos un titular.'**
  String get liveLineupNeedStarters;

  /// No description provided for @matchLiveBanner.
  ///
  /// In es, this message translates to:
  /// **'PARTIDO EN JUEGO'**
  String get matchLiveBanner;

  /// No description provided for @matchHalfTime.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get matchHalfTime;

  /// No description provided for @matchViewMatch.
  ///
  /// In es, this message translates to:
  /// **'Ver partido'**
  String get matchViewMatch;

  /// No description provided for @matchFollowLive.
  ///
  /// In es, this message translates to:
  /// **'Seguir en directo'**
  String get matchFollowLive;

  /// No description provided for @matchViewMatchAgainst.
  ///
  /// In es, this message translates to:
  /// **'Ver partido contra {rival}'**
  String matchViewMatchAgainst(String rival);

  /// No description provided for @matchScorers.
  ///
  /// In es, this message translates to:
  /// **'Goles: {goleadores}'**
  String matchScorers(String goleadores);

  /// No description provided for @inviteButton.
  ///
  /// In es, this message translates to:
  /// **'Invitar'**
  String get inviteButton;

  /// No description provided for @inviteTitle.
  ///
  /// In es, this message translates to:
  /// **'Invitar usuario'**
  String get inviteTitle;

  /// No description provided for @inviteNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get inviteNameLabel;

  /// No description provided for @inviteSurnameLabel.
  ///
  /// In es, this message translates to:
  /// **'Apellidos'**
  String get inviteSurnameLabel;

  /// No description provided for @inviteEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get inviteEmailLabel;

  /// No description provided for @inviteEmailFromFamily.
  ///
  /// In es, this message translates to:
  /// **'Con un familiar vinculado se usa el email de su ficha.'**
  String get inviteEmailFromFamily;

  /// No description provided for @inviteLinksTitle.
  ///
  /// In es, this message translates to:
  /// **'Vínculos'**
  String get inviteLinksTitle;

  /// No description provided for @inviteLinkPlayer.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get inviteLinkPlayer;

  /// No description provided for @inviteLinkFamily.
  ///
  /// In es, this message translates to:
  /// **'Familiar'**
  String get inviteLinkFamily;

  /// No description provided for @inviteLinkStaff.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo técnico'**
  String get inviteLinkStaff;

  /// No description provided for @inviteSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre'**
  String get inviteSearchHint;

  /// No description provided for @inviteNoResults.
  ///
  /// In es, this message translates to:
  /// **'No hay personas sin cuenta que coincidan.'**
  String get inviteNoResults;

  /// No description provided for @inviteRolesTitle.
  ///
  /// In es, this message translates to:
  /// **'Roles adicionales'**
  String get inviteRolesTitle;

  /// No description provided for @inviteRoleBroadcastHint.
  ///
  /// In es, this message translates to:
  /// **'Solo el partido en directo'**
  String get inviteRoleBroadcastHint;

  /// No description provided for @inviteRoleSocialHint.
  ///
  /// In es, this message translates to:
  /// **'Imágenes para redes'**
  String get inviteRoleSocialHint;

  /// No description provided for @inviteSummaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Roles resultantes'**
  String get inviteSummaryTitle;

  /// No description provided for @inviteSummaryEmpty.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos un vínculo o un rol.'**
  String get inviteSummaryEmpty;

  /// No description provided for @inviteSubmit.
  ///
  /// In es, this message translates to:
  /// **'Enviar invitación'**
  String get inviteSubmit;

  /// No description provided for @inviteNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre de la persona.'**
  String get inviteNameRequired;

  /// No description provided for @inviteEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe un email válido.'**
  String get inviteEmailRequired;

  /// No description provided for @inviteSent.
  ///
  /// In es, this message translates to:
  /// **'Invitación enviada a {email}'**
  String inviteSent(String email);

  /// No description provided for @inviteCreatedNoEmail.
  ///
  /// In es, this message translates to:
  /// **'Cuenta creada para {email}, pero no se ha podido enviar el email. Reenvíalo desde Cuentas pendientes.'**
  String inviteCreatedNoEmail(String email);

  /// No description provided for @inviteLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las personas del club.'**
  String get inviteLoadError;

  /// No description provided for @clubPageAppStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado de la app'**
  String get clubPageAppStatus;

  /// No description provided for @clubPageAppStatusDesc.
  ///
  /// In es, this message translates to:
  /// **'Cuentas, dispositivos y versiones'**
  String get clubPageAppStatusDesc;

  /// No description provided for @appStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Cuentas activas'**
  String get appStatusActive;

  /// No description provided for @appStatusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendientes de activar'**
  String get appStatusPending;

  /// No description provided for @appStatusDeactivated.
  ///
  /// In es, this message translates to:
  /// **'Desactivadas'**
  String get appStatusDeactivated;

  /// No description provided for @appStatusNoDevice.
  ///
  /// In es, this message translates to:
  /// **'Sin dispositivo (sin push)'**
  String get appStatusNoDevice;

  /// No description provided for @appStatusNoNotifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones desactivadas'**
  String get appStatusNoNotifications;

  /// No description provided for @appStatusOldVersion.
  ///
  /// In es, this message translates to:
  /// **'Dispositivos con versión antigua'**
  String get appStatusOldVersion;

  /// No description provided for @appStatusInactive.
  ///
  /// In es, this message translates to:
  /// **'Sin entrar en {days} días'**
  String appStatusInactive(int days);

  /// No description provided for @appStatusVersionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Versiones por plataforma'**
  String get appStatusVersionsTitle;

  /// No description provided for @appStatusPlatform.
  ///
  /// In es, this message translates to:
  /// **'Plataforma'**
  String get appStatusPlatform;

  /// No description provided for @appStatusVersion.
  ///
  /// In es, this message translates to:
  /// **'Versión'**
  String get appStatusVersion;

  /// No description provided for @appStatusDevices.
  ///
  /// In es, this message translates to:
  /// **'Dispositivos'**
  String get appStatusDevices;

  /// No description provided for @appStatusMinimum.
  ///
  /// In es, this message translates to:
  /// **'Versión mínima: Android {android} · iOS {ios}'**
  String appStatusMinimum(String android, String ios);

  /// No description provided for @appStatusNoVersions.
  ///
  /// In es, this message translates to:
  /// **'No hay dispositivos activos.'**
  String get appStatusNoVersions;

  /// No description provided for @appStatusUsersEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay cuentas en esta lista.'**
  String get appStatusUsersEmpty;

  /// No description provided for @appStatusUsersMax.
  ///
  /// In es, this message translates to:
  /// **'Se muestran como máximo 200 cuentas.'**
  String get appStatusUsersMax;

  /// No description provided for @appStatusLastAccess.
  ///
  /// In es, this message translates to:
  /// **'Última vez en la app: {date}'**
  String appStatusLastAccess(String date);

  /// No description provided for @appStatusNeverAccessed.
  ///
  /// In es, this message translates to:
  /// **'Última vez en la app: nunca'**
  String get appStatusNeverAccessed;

  /// No description provided for @appStatusWriteTooltip.
  ///
  /// In es, this message translates to:
  /// **'Escribirle por chat privado'**
  String get appStatusWriteTooltip;

  /// No description provided for @moderationReactivate.
  ///
  /// In es, this message translates to:
  /// **'Reactivar cuenta'**
  String get moderationReactivate;

  /// No description provided for @moderationReactivateConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Reactivar la cuenta del autor? Podrá volver a entrar con su contraseña; sus dispositivos se registrarán al volver a entrar.'**
  String get moderationReactivateConfirm;

  /// No description provided for @moderationReactivated.
  ///
  /// In es, this message translates to:
  /// **'Cuenta reactivada'**
  String get moderationReactivated;

  /// No description provided for @continuityTitle.
  ///
  /// In es, this message translates to:
  /// **'Continuidad'**
  String get continuityTitle;

  /// No description provided for @continuityQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Seguirá {nombre} en la temporada {temporada}?'**
  String continuityQuestion(String nombre, String temporada);

  /// No description provided for @continuityYes.
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get continuityYes;

  /// No description provided for @continuityNo.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get continuityNo;

  /// No description provided for @continuityMaybe.
  ///
  /// In es, this message translates to:
  /// **'Aún no lo sé'**
  String get continuityMaybe;

  /// No description provided for @continuityNotAnswered.
  ///
  /// In es, this message translates to:
  /// **'Sin contestar todavía'**
  String get continuityNotAnswered;

  /// No description provided for @continuityAnswered.
  ///
  /// In es, this message translates to:
  /// **'Tu respuesta: {respuesta}'**
  String continuityAnswered(String respuesta);

  /// No description provided for @continuityAnsweredOn.
  ///
  /// In es, this message translates to:
  /// **'Tu respuesta: {respuesta} · {fecha}'**
  String continuityAnsweredOn(String respuesta, String fecha);

  /// No description provided for @continuityChangeHint.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiarla hasta el cierre de la temporada.'**
  String get continuityChangeHint;

  /// No description provided for @continuitySaved.
  ///
  /// In es, this message translates to:
  /// **'Respuesta guardada'**
  String get continuitySaved;

  /// No description provided for @continuityNothingToConfirm.
  ///
  /// In es, this message translates to:
  /// **'No tienes nada que confirmar ahora.'**
  String get continuityNothingToConfirm;

  /// No description provided for @rosterTitle.
  ///
  /// In es, this message translates to:
  /// **'Reparto de equipos'**
  String get rosterTitle;

  /// No description provided for @rosterNoSeason.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay una temporada disponible para esta acción. Créala antes en el panel.'**
  String get rosterNoSeason;

  /// No description provided for @rosterConfirm.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get rosterConfirm;

  /// No description provided for @rosterSelectPlayers.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos un jugador.'**
  String get rosterSelectPlayers;

  /// No description provided for @rosterChooseTeam.
  ///
  /// In es, this message translates to:
  /// **'Elige un equipo'**
  String get rosterChooseTeam;

  /// No description provided for @rosterDorsalInvalid.
  ///
  /// In es, this message translates to:
  /// **'El dorsal tiene que estar entre 0 y 99.'**
  String get rosterDorsalInvalid;

  /// No description provided for @rosterAssigned.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} jugador asignado} other{{count} jugadores asignados}}'**
  String rosterAssigned(int count);

  /// No description provided for @rosterWarningsTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get rosterWarningsTitle;

  /// No description provided for @rosterTrialDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Jugadores de prueba'**
  String get rosterTrialDialogTitle;

  /// No description provided for @rosterTrialDialogBody.
  ///
  /// In es, this message translates to:
  /// **'{nombres} pasarán a CONFIRMADO. ¿Continuar?'**
  String rosterTrialDialogBody(String nombres);

  /// No description provided for @rosterReturnTooltip.
  ///
  /// In es, this message translates to:
  /// **'Devolver a la pretemporada'**
  String get rosterReturnTooltip;

  /// No description provided for @rosterReturnConfirm.
  ///
  /// In es, this message translates to:
  /// **'{nombre} vuelve a la pretemporada de su categoría, sin dorsal. ¿Continuar?'**
  String rosterReturnConfirm(String nombre);

  /// No description provided for @rosterReturned.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} jugador devuelto a la pretemporada} other{{count} jugadores devueltos a la pretemporada}}'**
  String rosterReturned(int count);

  /// No description provided for @rosterNewTeam.
  ///
  /// In es, this message translates to:
  /// **'Nuevo equipo'**
  String get rosterNewTeam;

  /// No description provided for @rosterNewTeamConfirm.
  ///
  /// In es, this message translates to:
  /// **'Se creará un equipo nuevo de {categoria} con la siguiente letra libre. ¿Continuar?'**
  String rosterNewTeamConfirm(String categoria);

  /// No description provided for @rosterTeamCreated.
  ///
  /// In es, this message translates to:
  /// **'Equipo {nombre} creado. Se activará al asignarle el primer jugador.'**
  String rosterTeamCreated(String nombre);

  /// No description provided for @rosterNoCategories.
  ///
  /// In es, this message translates to:
  /// **'No hay categorías con equipos en la temporada activa.'**
  String get rosterNoCategories;

  /// No description provided for @rosterCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get rosterCategory;

  /// No description provided for @rosterToAssign.
  ///
  /// In es, this message translates to:
  /// **'Por asignar ({count})'**
  String rosterToAssign(int count);

  /// No description provided for @rosterPreseasonTeam.
  ///
  /// In es, this message translates to:
  /// **'Equipo de pretemporada: {nombre}'**
  String rosterPreseasonTeam(String nombre);

  /// No description provided for @rosterNothingToAssign.
  ///
  /// In es, this message translates to:
  /// **'No queda ningún jugador por asignar en esta categoría.'**
  String get rosterNothingToAssign;

  /// No description provided for @rosterTargetTeam.
  ///
  /// In es, this message translates to:
  /// **'Equipo destino'**
  String get rosterTargetTeam;

  /// No description provided for @rosterAssignButton.
  ///
  /// In es, this message translates to:
  /// **'Asignar seleccionados ({count})'**
  String rosterAssignButton(int count);

  /// No description provided for @rosterTrialBadge.
  ///
  /// In es, this message translates to:
  /// **'Prueba'**
  String get rosterTrialBadge;

  /// No description provided for @rosterDorsalRepeated.
  ///
  /// In es, this message translates to:
  /// **'Dorsal repetido'**
  String get rosterDorsalRepeated;

  /// No description provided for @rosterTeamsTitle.
  ///
  /// In es, this message translates to:
  /// **'Equipos'**
  String get rosterTeamsTitle;

  /// No description provided for @rosterNoTeams.
  ///
  /// In es, this message translates to:
  /// **'Esta categoría no tiene equipos definitivos: crea el primero.'**
  String get rosterNoTeams;

  /// No description provided for @rosterActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get rosterActive;

  /// No description provided for @rosterInactive.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get rosterInactive;

  /// No description provided for @rosterTeamEmpty.
  ///
  /// In es, this message translates to:
  /// **'Sin jugadores todavía'**
  String get rosterTeamEmpty;

  /// No description provided for @trialTitle.
  ///
  /// In es, this message translates to:
  /// **'Alta de prueba'**
  String get trialTitle;

  /// No description provided for @trialIntro.
  ///
  /// In es, this message translates to:
  /// **'Da de alta a un jugador de prueba en la temporada siguiente. Quedará en la categoría que le toque por edad, sin equipo, hasta que lo asignes en el reparto.'**
  String get trialIntro;

  /// No description provided for @trialName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get trialName;

  /// No description provided for @trialSurname.
  ///
  /// In es, this message translates to:
  /// **'Apellidos'**
  String get trialSurname;

  /// No description provided for @trialBirthYear.
  ///
  /// In es, this message translates to:
  /// **'Año de nacimiento'**
  String get trialBirthYear;

  /// No description provided for @trialRequired.
  ///
  /// In es, this message translates to:
  /// **'Campo obligatorio'**
  String get trialRequired;

  /// No description provided for @trialYearInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe un año válido (por ejemplo, 2016)'**
  String get trialYearInvalid;

  /// No description provided for @trialCreated.
  ///
  /// In es, this message translates to:
  /// **'Jugador de prueba creado en la categoría {categoria}'**
  String trialCreated(String categoria);

  /// No description provided for @clubPageRoster.
  ///
  /// In es, this message translates to:
  /// **'Reparto de equipos'**
  String get clubPageRoster;

  /// No description provided for @clubPageRosterDesc.
  ///
  /// In es, this message translates to:
  /// **'Asigna jugadores a su equipo definitivo'**
  String get clubPageRosterDesc;

  /// No description provided for @clubPageTrial.
  ///
  /// In es, this message translates to:
  /// **'Alta de prueba'**
  String get clubPageTrial;

  /// No description provided for @clubPageTrialDesc.
  ///
  /// In es, this message translates to:
  /// **'Jugadores de prueba para la temporada siguiente'**
  String get clubPageTrialDesc;

  /// No description provided for @playerPreseason.
  ///
  /// In es, this message translates to:
  /// **'{categoria} · Pretemporada'**
  String playerPreseason(String categoria);

  /// No description provided for @invGuestsTitle.
  ///
  /// In es, this message translates to:
  /// **'Jugadores de otros equipos'**
  String get invGuestsTitle;

  /// No description provided for @invGuestsCounter.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} seleccionado} other{{count} seleccionados}}'**
  String invGuestsCounter(num count);

  /// No description provided for @invGuestsHint.
  ///
  /// In es, this message translates to:
  /// **'Coordinación tiene que aprobar a cada jugador invitado antes de que pueda jugar.'**
  String get invGuestsHint;

  /// No description provided for @invAddButton.
  ///
  /// In es, this message translates to:
  /// **'Añadir jugadores de otro equipo'**
  String get invAddButton;

  /// No description provided for @invAddNeedsMatch.
  ///
  /// In es, this message translates to:
  /// **'Elige primero el partido para poder invitar a jugadores de otros equipos.'**
  String get invAddNeedsMatch;

  /// No description provided for @invPickTeamPrompt.
  ///
  /// In es, this message translates to:
  /// **'Elige un equipo'**
  String get invPickTeamPrompt;

  /// No description provided for @invNoTeams.
  ///
  /// In es, this message translates to:
  /// **'Este equipo no puede invitar a jugadores de otros equipos.'**
  String get invNoTeams;

  /// No description provided for @invNoPlayers.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores disponibles en este equipo.'**
  String get invNoPlayers;

  /// No description provided for @invConfirmSelection.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get invConfirmSelection;

  /// No description provided for @invBlockedDefault.
  ///
  /// In es, this message translates to:
  /// **'Ya está invitado con otro equipo ese día'**
  String get invBlockedDefault;

  /// No description provided for @invRemoveGuest.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get invRemoveGuest;

  /// No description provided for @invGuestTag.
  ///
  /// In es, this message translates to:
  /// **'Invitado · {team}'**
  String invGuestTag(String team);

  /// No description provided for @invGuestBadge.
  ///
  /// In es, this message translates to:
  /// **'Invitado'**
  String get invGuestBadge;

  /// No description provided for @invGuestWith.
  ///
  /// In es, this message translates to:
  /// **'Invitado con {team}'**
  String invGuestWith(String team);

  /// No description provided for @invStateToSend.
  ///
  /// In es, this message translates to:
  /// **'Se enviará a coordinación al guardar'**
  String get invStateToSend;

  /// No description provided for @invStatePendingCoordination.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de coordinación'**
  String get invStatePendingCoordination;

  /// No description provided for @invStatePendingCoach.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de que su entrenador lo autorice'**
  String get invStatePendingCoach;

  /// No description provided for @invStateRejected.
  ///
  /// In es, this message translates to:
  /// **'Rechazado por coordinación'**
  String get invStateRejected;

  /// No description provided for @invRejectedBanner.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 invitado rechazado por coordinación} other{{count} invitados rechazados por coordinación}}'**
  String invRejectedBanner(int count);

  /// No description provided for @invGuestAbsentHint.
  ///
  /// In es, this message translates to:
  /// **'La familia no puede ir. Quítalo y convoca a otro jugador.'**
  String get invGuestAbsentHint;

  /// No description provided for @invRemovedSnack.
  ///
  /// In es, this message translates to:
  /// **'Jugador invitado quitado'**
  String get invRemovedSnack;

  /// No description provided for @invRemoveError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido quitar al jugador.'**
  String get invRemoveError;

  /// No description provided for @invConflictTitle.
  ///
  /// In es, this message translates to:
  /// **'No se puede continuar'**
  String get invConflictTitle;

  /// No description provided for @invConflictOwnPlayer.
  ///
  /// In es, this message translates to:
  /// **'{player} ya va invitado con {team} ese día, así que no puedes convocarlo con tu equipo.'**
  String invConflictOwnPlayer(String player, String team);

  /// No description provided for @invConflictAlreadyGuest.
  ///
  /// In es, this message translates to:
  /// **'{player} ya está autorizado como invitado con {team} ese día. Elige a otro jugador.'**
  String invConflictAlreadyGuest(String player, String team);

  /// No description provided for @invConflictOk.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get invConflictOk;

  /// No description provided for @clubPageInvitations.
  ///
  /// In es, this message translates to:
  /// **'Invitaciones'**
  String get clubPageInvitations;

  /// No description provided for @clubPageInvitationsDesc.
  ///
  /// In es, this message translates to:
  /// **'Jugadores de otros equipos pendientes de aprobar'**
  String get clubPageInvitationsDesc;

  /// No description provided for @invPageEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay invitaciones pendientes'**
  String get invPageEmpty;

  /// No description provided for @invTabPending.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get invTabPending;

  /// No description provided for @invTabResolved.
  ///
  /// In es, this message translates to:
  /// **'Resueltas'**
  String get invTabResolved;

  /// No description provided for @invResolvedEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay invitaciones resueltas para los próximos partidos'**
  String get invResolvedEmpty;

  /// No description provided for @invResolvedTagApproved.
  ///
  /// In es, this message translates to:
  /// **'Autorizado'**
  String get invResolvedTagApproved;

  /// No description provided for @invResolvedTagRejected.
  ///
  /// In es, this message translates to:
  /// **'Rechazado'**
  String get invResolvedTagRejected;

  /// No description provided for @invApprovedByAt.
  ///
  /// In es, this message translates to:
  /// **'Aprobado por {who} · {when}'**
  String invApprovedByAt(String who, String when);

  /// No description provided for @invRejectedByAt.
  ///
  /// In es, this message translates to:
  /// **'Rechazado por {who} · {when}'**
  String invRejectedByAt(String who, String when);

  /// No description provided for @invRejectedReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo: {reason}'**
  String invRejectedReason(String reason);

  /// No description provided for @invApprovedAutomatically.
  ///
  /// In es, this message translates to:
  /// **'Aprobado automáticamente (lo convocó {who})'**
  String invApprovedAutomatically(String who);

  /// No description provided for @invReleasedByCoach.
  ///
  /// In es, this message translates to:
  /// **'Liberado por su entrenador · {when}'**
  String invReleasedByCoach(String when);

  /// No description provided for @invDismissedByFamily.
  ///
  /// In es, this message translates to:
  /// **'La familia lo ha desestimado'**
  String get invDismissedByFamily;

  /// No description provided for @invFromTo.
  ///
  /// In es, this message translates to:
  /// **'{origin} → {destination}'**
  String invFromTo(String origin, String destination);

  /// No description provided for @invMatchLine.
  ///
  /// In es, this message translates to:
  /// **'{date} · {time} · contra {rival}'**
  String invMatchLine(String date, String time, String rival);

  /// No description provided for @invConvokedBy.
  ///
  /// In es, this message translates to:
  /// **'Convoca: {who}'**
  String invConvokedBy(String who);

  /// No description provided for @invOverlapNone.
  ///
  /// In es, this message translates to:
  /// **'Su equipo no juega ese día'**
  String get invOverlapNone;

  /// No description provided for @invOverlapYes.
  ///
  /// In es, this message translates to:
  /// **'Su equipo juega ese día: {matches}'**
  String invOverlapYes(String matches);

  /// No description provided for @invOverlapConvoked.
  ///
  /// In es, this message translates to:
  /// **'Su entrenador lo tiene convocado'**
  String get invOverlapConvoked;

  /// No description provided for @invOtherInvitation.
  ///
  /// In es, this message translates to:
  /// **'Tiene otra invitación ese día: {team}'**
  String invOtherInvitation(String team);

  /// No description provided for @invDeadlineExpired.
  ///
  /// In es, this message translates to:
  /// **'Más de 12 h esperando a su entrenador'**
  String get invDeadlineExpired;

  /// No description provided for @invApprove.
  ///
  /// In es, this message translates to:
  /// **'Aprobar'**
  String get invApprove;

  /// No description provided for @invReject.
  ///
  /// In es, this message translates to:
  /// **'Rechazar'**
  String get invReject;

  /// No description provided for @invRelease.
  ///
  /// In es, this message translates to:
  /// **'Liberar'**
  String get invRelease;

  /// No description provided for @invRejectTitle.
  ///
  /// In es, this message translates to:
  /// **'Rechazar invitación'**
  String get invRejectTitle;

  /// No description provided for @invRejectReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivo (opcional)'**
  String get invRejectReasonLabel;

  /// No description provided for @invApprovedSnack.
  ///
  /// In es, this message translates to:
  /// **'Invitación aprobada'**
  String get invApprovedSnack;

  /// No description provided for @invApprovedWaitingSnack.
  ///
  /// In es, this message translates to:
  /// **'Aprobada: queda pendiente de su entrenador'**
  String get invApprovedWaitingSnack;

  /// No description provided for @invRejectedSnack.
  ///
  /// In es, this message translates to:
  /// **'Invitación rechazada'**
  String get invRejectedSnack;

  /// No description provided for @invReleasedSnack.
  ///
  /// In es, this message translates to:
  /// **'Jugador liberado'**
  String get invReleasedSnack;

  /// No description provided for @invActionError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido completar la acción.'**
  String get invActionError;

  /// No description provided for @invReleaseConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Liberar a {player}?'**
  String invReleaseConfirmTitle(String player);

  /// No description provided for @invReleaseConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Se quitará de la convocatoria de {team} ese día y se avisará a su entrenador.'**
  String invReleaseConfirmBody(String team);

  /// No description provided for @invReleaseBanner.
  ///
  /// In es, this message translates to:
  /// **'{player} ha sido invitado por otro equipo el mismo día que juega el tuyo. Si puede jugar con ellos, libéralo de tu convocatoria.'**
  String invReleaseBanner(String player);

  /// No description provided for @invReleaseButton.
  ///
  /// In es, this message translates to:
  /// **'Liberar a {player}'**
  String invReleaseButton(String player);

  /// No description provided for @invReleasedOriginSnack.
  ///
  /// In es, this message translates to:
  /// **'{player} liberado'**
  String invReleasedOriginSnack(String player);

  /// No description provided for @invCannotGo.
  ///
  /// In es, this message translates to:
  /// **'No puede ir'**
  String get invCannotGo;

  /// No description provided for @invCannotGoHint.
  ///
  /// In es, this message translates to:
  /// **'El entrenador que lo convocó recibirá un aviso para convocar a otro jugador. El motivo solo lo verá él.'**
  String get invCannotGoHint;

  /// No description provided for @invCannotGoSnack.
  ///
  /// In es, this message translates to:
  /// **'Aviso enviado al entrenador'**
  String get invCannotGoSnack;

  /// No description provided for @callupKitSection.
  ///
  /// In es, this message translates to:
  /// **'Equipaje'**
  String get callupKitSection;

  /// No description provided for @callupKitSelectorLabel.
  ///
  /// In es, this message translates to:
  /// **'Equipaje'**
  String get callupKitSelectorLabel;

  /// No description provided for @callupKitNone.
  ///
  /// In es, this message translates to:
  /// **'Sin indicar'**
  String get callupKitNone;

  /// No description provided for @callupKitBackpackCheck.
  ///
  /// In es, this message translates to:
  /// **'Llevar también en la mochila'**
  String get callupKitBackpackCheck;

  /// No description provided for @callupKitBackpackLabel.
  ///
  /// In es, this message translates to:
  /// **'Equipaje de la mochila'**
  String get callupKitBackpackLabel;

  /// No description provided for @callupKitBackpackMissing.
  ///
  /// In es, this message translates to:
  /// **'Elige el equipaje de la mochila o desmarca la casilla.'**
  String get callupKitBackpackMissing;

  /// No description provided for @callupKitEmpty.
  ///
  /// In es, this message translates to:
  /// **'El club aún no ha dado de alta los equipajes'**
  String get callupKitEmpty;

  /// No description provided for @callupKitLine.
  ///
  /// In es, this message translates to:
  /// **'Equipaje: {name}'**
  String callupKitLine(String name);

  /// No description provided for @callupKitBackpackLine.
  ///
  /// In es, this message translates to:
  /// **'En la mochila: {name}'**
  String callupKitBackpackLine(String name);

  /// No description provided for @callupKitShirt.
  ///
  /// In es, this message translates to:
  /// **'Camiseta {color}'**
  String callupKitShirt(String color);

  /// No description provided for @callupKitShorts.
  ///
  /// In es, this message translates to:
  /// **'Pantalón {color}'**
  String callupKitShorts(String color);

  /// No description provided for @callupKitSocks.
  ///
  /// In es, this message translates to:
  /// **'Medias {color}'**
  String callupKitSocks(String color);

  /// No description provided for @callupShowerReminder.
  ///
  /// In es, this message translates to:
  /// **'🚿 Ducha recomendable después del partido'**
  String get callupShowerReminder;

  /// No description provided for @fichaTitle.
  ///
  /// In es, this message translates to:
  /// **'Ficha del partido'**
  String get fichaTitle;

  /// No description provided for @fichaTabDetail.
  ///
  /// In es, this message translates to:
  /// **'Detalle'**
  String get fichaTabDetail;

  /// No description provided for @fichaTabLineup.
  ///
  /// In es, this message translates to:
  /// **'Alineación'**
  String get fichaTabLineup;

  /// No description provided for @fichaTabForm.
  ///
  /// In es, this message translates to:
  /// **'Últ. partidos'**
  String get fichaTabForm;

  /// No description provided for @fichaStatusLive.
  ///
  /// In es, this message translates to:
  /// **'En directo'**
  String get fichaStatusLive;

  /// No description provided for @fichaStatusHalftime.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get fichaStatusHalftime;

  /// No description provided for @fichaStatusFinished.
  ///
  /// In es, this message translates to:
  /// **'Finalizado'**
  String get fichaStatusFinished;

  /// No description provided for @fichaStatusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get fichaStatusCancelled;

  /// No description provided for @fichaNotBroadcast.
  ///
  /// In es, this message translates to:
  /// **'Este partido no se ha retransmitido'**
  String get fichaNotBroadcast;

  /// No description provided for @fichaNoLineup.
  ///
  /// In es, this message translates to:
  /// **'Sin alineación'**
  String get fichaNoLineup;

  /// No description provided for @fichaSubstitutes.
  ///
  /// In es, this message translates to:
  /// **'Suplentes'**
  String get fichaSubstitutes;

  /// No description provided for @fichaSubIn.
  ///
  /// In es, this message translates to:
  /// **'Entra'**
  String get fichaSubIn;

  /// No description provided for @fichaSubOut.
  ///
  /// In es, this message translates to:
  /// **'Sale'**
  String get fichaSubOut;

  /// No description provided for @fichaHalftimeSeparator.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get fichaHalftimeSeparator;

  /// No description provided for @fichaFinalSeparator.
  ///
  /// In es, this message translates to:
  /// **'Final'**
  String get fichaFinalSeparator;

  /// No description provided for @fichaGoal.
  ///
  /// In es, this message translates to:
  /// **'Gol'**
  String get fichaGoal;

  /// No description provided for @fichaGoalAgainst.
  ///
  /// In es, this message translates to:
  /// **'Gol del rival'**
  String get fichaGoalAgainst;

  /// No description provided for @fichaYellowCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta amarilla'**
  String get fichaYellowCard;

  /// No description provided for @fichaRedCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta roja'**
  String get fichaRedCard;

  /// No description provided for @fichaSecondYellow.
  ///
  /// In es, this message translates to:
  /// **'Doble amarilla'**
  String get fichaSecondYellow;

  /// No description provided for @fichaLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar la ficha del partido.'**
  String get fichaLoadError;

  /// No description provided for @fichaNotAvailable.
  ///
  /// In es, this message translates to:
  /// **'La ficha solo está disponible para los partidos del Primer Equipo.'**
  String get fichaNotAvailable;

  /// No description provided for @fichaFormEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay partidos con resultado'**
  String get fichaFormEmpty;

  /// No description provided for @liveFormationTitle.
  ///
  /// In es, this message translates to:
  /// **'Formación'**
  String get liveFormationTitle;

  /// No description provided for @liveFormationHint.
  ///
  /// In es, this message translates to:
  /// **'Elige la formación antes del once: el orden en que elijas a los jugadores los coloca en el campo (portero, defensas de izquierda a derecha, medios y delanteros).'**
  String get liveFormationHint;

  /// No description provided for @liveFormationNone.
  ///
  /// In es, this message translates to:
  /// **'Sin formación'**
  String get liveFormationNone;

  /// No description provided for @liveLineupNotify.
  ///
  /// In es, this message translates to:
  /// **'Enviar aviso'**
  String get liveLineupNotify;

  /// No description provided for @liveLineupFormationNeeds.
  ///
  /// In es, this message translates to:
  /// **'Con esta formación hacen falta {n} titulares (portero incluido).'**
  String liveLineupFormationNeeds(int n);

  /// No description provided for @liveSubButton.
  ///
  /// In es, this message translates to:
  /// **'Cambio'**
  String get liveSubButton;

  /// No description provided for @liveSubOutTitle.
  ///
  /// In es, this message translates to:
  /// **'Sale'**
  String get liveSubOutTitle;

  /// No description provided for @liveSubInTitle.
  ///
  /// In es, this message translates to:
  /// **'Entra'**
  String get liveSubInTitle;

  /// No description provided for @liveSubNoneOut.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores en el campo.'**
  String get liveSubNoneOut;

  /// No description provided for @liveSubNoneIn.
  ///
  /// In es, this message translates to:
  /// **'No quedan suplentes por entrar.'**
  String get liveSubNoneIn;

  /// No description provided for @liveSubPick.
  ///
  /// In es, this message translates to:
  /// **'Elige quién sale y quién entra.'**
  String get liveSubPick;

  /// No description provided for @liveSubSent.
  ///
  /// In es, this message translates to:
  /// **'Cambio registrado.'**
  String get liveSubSent;

  /// No description provided for @liveCardButton.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get liveCardButton;

  /// No description provided for @liveCardPlayerTitle.
  ///
  /// In es, this message translates to:
  /// **'¿A quién se la han enseñado?'**
  String get liveCardPlayerTitle;

  /// No description provided for @liveCardYellow.
  ///
  /// In es, this message translates to:
  /// **'Amarilla'**
  String get liveCardYellow;

  /// No description provided for @liveCardRed.
  ///
  /// In es, this message translates to:
  /// **'Roja'**
  String get liveCardRed;

  /// No description provided for @liveCardSecondYellow.
  ///
  /// In es, this message translates to:
  /// **'Es su segunda amarilla: será expulsado.'**
  String get liveCardSecondYellow;

  /// No description provided for @liveCardPick.
  ///
  /// In es, this message translates to:
  /// **'Elige al jugador.'**
  String get liveCardPick;

  /// No description provided for @liveCardSent.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta registrada.'**
  String get liveCardSent;

  /// No description provided for @liveCardsAndSubs.
  ///
  /// In es, this message translates to:
  /// **'Cambios y tarjetas'**
  String get liveCardsAndSubs;

  /// No description provided for @liveNoCardsAndSubs.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay cambios ni tarjetas'**
  String get liveNoCardsAndSubs;

  /// No description provided for @liveSendOffRow.
  ///
  /// In es, this message translates to:
  /// **'expulsión por doble amarilla'**
  String get liveSendOffRow;

  /// No description provided for @liveRivalRow.
  ///
  /// In es, this message translates to:
  /// **'Rival'**
  String get liveRivalRow;

  /// No description provided for @liveDorsalRow.
  ///
  /// In es, this message translates to:
  /// **'Dorsal {dorsal}'**
  String liveDorsalRow(String dorsal);

  /// No description provided for @liveDorsalLabel.
  ///
  /// In es, this message translates to:
  /// **'Dorsal'**
  String get liveDorsalLabel;

  /// No description provided for @liveDorsalInvalid.
  ///
  /// In es, this message translates to:
  /// **'El dorsal debe estar entre 0 y 99.'**
  String get liveDorsalInvalid;

  /// No description provided for @liveCardTeamClub.
  ///
  /// In es, this message translates to:
  /// **'Mutxamel C.F.'**
  String get liveCardTeamClub;

  /// No description provided for @liveCardTeamRival.
  ///
  /// In es, this message translates to:
  /// **'Rival'**
  String get liveCardTeamRival;

  /// No description provided for @fichaDorsal.
  ///
  /// In es, this message translates to:
  /// **'Dorsal {dorsal}'**
  String fichaDorsal(String dorsal);

  /// No description provided for @fichaRivalNombre.
  ///
  /// In es, this message translates to:
  /// **'Rival'**
  String get fichaRivalNombre;

  /// No description provided for @fichaRivalDorsal.
  ///
  /// In es, this message translates to:
  /// **'Rival · {dorsal}'**
  String fichaRivalDorsal(String dorsal);

  /// No description provided for @fichaSemSubstitution.
  ///
  /// In es, this message translates to:
  /// **'cambio: entra {entra}, sale {sale}'**
  String fichaSemSubstitution(String entra, String sale);

  /// No description provided for @countdownAboutToStart.
  ///
  /// In es, this message translates to:
  /// **'A punto de empezar'**
  String get countdownAboutToStart;

  /// No description provided for @countdownDaysHours.
  ///
  /// In es, this message translates to:
  /// **'Empieza en {d} d {h} h'**
  String countdownDaysHours(int d, int h);

  /// No description provided for @countdownHoursMinutes.
  ///
  /// In es, this message translates to:
  /// **'Empieza en {h} h {m} min'**
  String countdownHoursMinutes(int h, int m);

  /// No description provided for @countdownMinutes.
  ///
  /// In es, this message translates to:
  /// **'Empieza en {m} min'**
  String countdownMinutes(int m);

  /// No description provided for @countdownWarmingUp.
  ///
  /// In es, this message translates to:
  /// **'Calentando…'**
  String get countdownWarmingUp;

  /// No description provided for @followAlreadyAll.
  ///
  /// In es, this message translates to:
  /// **'Ya recibes los avisos de todos los partidos'**
  String get followAlreadyAll;

  /// No description provided for @followError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido actualizar el seguimiento. Inténtalo de nuevo.'**
  String get followError;

  /// No description provided for @followMatchButton.
  ///
  /// In es, this message translates to:
  /// **'Seguir este partido'**
  String get followMatchButton;

  /// No description provided for @followPermissionDenied.
  ///
  /// In es, this message translates to:
  /// **'Para seguir el partido activa las notificaciones de la app en los ajustes del móvil.'**
  String get followPermissionDenied;

  /// No description provided for @followStarted.
  ///
  /// In es, this message translates to:
  /// **'Recibirás los avisos de este partido.'**
  String get followStarted;

  /// No description provided for @followStopped.
  ///
  /// In es, this message translates to:
  /// **'Dejas de seguir este partido.'**
  String get followStopped;

  /// No description provided for @followingMatchButton.
  ///
  /// In es, this message translates to:
  /// **'Siguiendo'**
  String get followingMatchButton;

  /// No description provided for @goalCelebrationTitle.
  ///
  /// In es, this message translates to:
  /// **'¡GOOOL!'**
  String get goalCelebrationTitle;

  /// No description provided for @goalOurBanner.
  ///
  /// In es, this message translates to:
  /// **'¡Gol del Mutxamel! · {marcador}'**
  String goalOurBanner(String marcador);

  /// No description provided for @goalRivalBanner.
  ///
  /// In es, this message translates to:
  /// **'Gol del rival · {marcador}'**
  String goalRivalBanner(String marcador);

  /// No description provided for @momentSubstitution.
  ///
  /// In es, this message translates to:
  /// **'Cambio: entra {entra}, sale {sale}'**
  String momentSubstitution(String entra, String sale);

  /// No description provided for @momentsBarLabel.
  ///
  /// In es, this message translates to:
  /// **'Momentos del partido'**
  String get momentsBarLabel;

  /// No description provided for @momentsHalftimeShort.
  ///
  /// In es, this message translates to:
  /// **'DESC.'**
  String get momentsHalftimeShort;

  /// No description provided for @shareError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido compartir el partido.'**
  String get shareError;

  /// No description provided for @shareImageFooter.
  ///
  /// In es, this message translates to:
  /// **'Síguelo en la app del Mutxamel C.F.'**
  String get shareImageFooter;

  /// No description provided for @shareStatusFinal.
  ///
  /// In es, this message translates to:
  /// **'Final'**
  String get shareStatusFinal;

  /// No description provided for @shareTextScore.
  ///
  /// In es, this message translates to:
  /// **'{local} {marcador} {visitante} · {estado}'**
  String shareTextScore(
    String estado,
    String local,
    String marcador,
    String visitante,
  );

  /// No description provided for @shareTextUpcoming.
  ///
  /// In es, this message translates to:
  /// **'{local} - {visitante} · {cuando}'**
  String shareTextUpcoming(String cuando, String local, String visitante);

  /// No description provided for @shareTooltip.
  ///
  /// In es, this message translates to:
  /// **'Compartir partido'**
  String get shareTooltip;

  /// No description provided for @shareLabelLive.
  ///
  /// In es, this message translates to:
  /// **'EN DIRECTO'**
  String get shareLabelLive;

  /// No description provided for @shareLabelHalftime.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO'**
  String get shareLabelHalftime;

  /// No description provided for @shareLabelFinal.
  ///
  /// In es, this message translates to:
  /// **'FINAL'**
  String get shareLabelFinal;

  /// No description provided for @shareLabelCancelled.
  ///
  /// In es, this message translates to:
  /// **'CANCELADO'**
  String get shareLabelCancelled;

  /// No description provided for @shareLabelMatchDay.
  ///
  /// In es, this message translates to:
  /// **'DÍA DE PARTIDO'**
  String get shareLabelMatchDay;

  /// No description provided for @shareLabelNextMatch.
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMO PARTIDO'**
  String get shareLabelNextMatch;

  /// No description provided for @shareRibbonWin.
  ///
  /// In es, this message translates to:
  /// **'¡VICTORIA!'**
  String get shareRibbonWin;

  /// No description provided for @shareRibbonDraw.
  ///
  /// In es, this message translates to:
  /// **'EMPATE'**
  String get shareRibbonDraw;

  /// No description provided for @shareSeeYou.
  ///
  /// In es, this message translates to:
  /// **'¡Te esperamos!'**
  String get shareSeeYou;

  /// No description provided for @shareLastFive.
  ///
  /// In es, this message translates to:
  /// **'Últimos 5'**
  String get shareLastFive;

  /// No description provided for @shareMoreScorers.
  ///
  /// In es, this message translates to:
  /// **'y {n} más'**
  String shareMoreScorers(int n);

  /// No description provided for @shareDownloadApp.
  ///
  /// In es, this message translates to:
  /// **'Descarga la app'**
  String get shareDownloadApp;

  /// No description provided for @shareFormatLabel.
  ///
  /// In es, this message translates to:
  /// **'Formato'**
  String get shareFormatLabel;

  /// No description provided for @shareFormatPost.
  ///
  /// In es, this message translates to:
  /// **'Publicación'**
  String get shareFormatPost;

  /// No description provided for @shareFormatStory.
  ///
  /// In es, this message translates to:
  /// **'Historia'**
  String get shareFormatStory;

  /// No description provided for @shareStyleLabel.
  ///
  /// In es, this message translates to:
  /// **'Estilo'**
  String get shareStyleLabel;

  /// No description provided for @shareStyleClub.
  ///
  /// In es, this message translates to:
  /// **'Azul club'**
  String get shareStyleClub;

  /// No description provided for @shareStyleDark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get shareStyleDark;

  /// No description provided for @shareStyleLight.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get shareStyleLight;

  /// No description provided for @shareToggleScorers.
  ///
  /// In es, this message translates to:
  /// **'Goleadores'**
  String get shareToggleScorers;

  /// No description provided for @shareToggleForm.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get shareToggleForm;

  /// No description provided for @shareToggleQr.
  ///
  /// In es, this message translates to:
  /// **'QR'**
  String get shareToggleQr;

  /// No description provided for @shareToggleHashtags.
  ///
  /// In es, this message translates to:
  /// **'Hashtags'**
  String get shareToggleHashtags;

  /// No description provided for @shareButton.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get shareButton;

  /// No description provided for @familyRegisterButton.
  ///
  /// In es, this message translates to:
  /// **'Soy familiar de un jugador'**
  String get familyRegisterButton;

  /// No description provided for @familyRegisterComingSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximamente. Mientras tanto, pide la invitación a tu entrenador o al club.'**
  String get familyRegisterComingSoon;

  /// No description provided for @familyRegisterTitle.
  ///
  /// In es, this message translates to:
  /// **'Soy familiar de un jugador'**
  String get familyRegisterTitle;

  /// No description provided for @familyRegisterIntro.
  ///
  /// In es, this message translates to:
  /// **'Pide acceso a la información de tu hijo o hija. El club revisará tu solicitud antes de darte acceso.'**
  String get familyRegisterIntro;

  /// No description provided for @familyStepOf.
  ///
  /// In es, this message translates to:
  /// **'Paso {n} de {total}'**
  String familyStepOf(int n, int total);

  /// No description provided for @familyStepYou.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get familyStepYou;

  /// No description provided for @familyStepChildren.
  ///
  /// In es, this message translates to:
  /// **'Tus hijos'**
  String get familyStepChildren;

  /// No description provided for @familyStepConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmación'**
  String get familyStepConfirm;

  /// No description provided for @familyFirstName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get familyFirstName;

  /// No description provided for @familyLastName.
  ///
  /// In es, this message translates to:
  /// **'Apellidos'**
  String get familyLastName;

  /// No description provided for @familyPhoneOptional.
  ///
  /// In es, this message translates to:
  /// **'Teléfono (opcional)'**
  String get familyPhoneOptional;

  /// No description provided for @familyRelationship.
  ///
  /// In es, this message translates to:
  /// **'Parentesco'**
  String get familyRelationship;

  /// No description provided for @familyRelMother.
  ///
  /// In es, this message translates to:
  /// **'Madre'**
  String get familyRelMother;

  /// No description provided for @familyRelFather.
  ///
  /// In es, this message translates to:
  /// **'Padre'**
  String get familyRelFather;

  /// No description provided for @familyRelGuardian.
  ///
  /// In es, this message translates to:
  /// **'Tutor/a legal'**
  String get familyRelGuardian;

  /// No description provided for @familyRelOther.
  ///
  /// In es, this message translates to:
  /// **'Otro familiar autorizado'**
  String get familyRelOther;

  /// No description provided for @familyNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu nombre'**
  String get familyNameRequired;

  /// No description provided for @familyLastNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe tus apellidos'**
  String get familyLastNameRequired;

  /// No description provided for @familyPhoneInvalid.
  ///
  /// In es, this message translates to:
  /// **'El teléfono no es válido'**
  String get familyPhoneInvalid;

  /// No description provided for @familyRelationshipRequired.
  ///
  /// In es, this message translates to:
  /// **'Elige tu parentesco'**
  String get familyRelationshipRequired;

  /// No description provided for @familyChildrenIntro.
  ///
  /// In es, this message translates to:
  /// **'Escribe los datos de tu hijo o hija tal como figuran en el club. Puedes añadir hasta 5.'**
  String get familyChildrenIntro;

  /// No description provided for @familyChildNumber.
  ///
  /// In es, this message translates to:
  /// **'Hijo o hija {n}'**
  String familyChildNumber(int n);

  /// No description provided for @familyChildFirstName.
  ///
  /// In es, this message translates to:
  /// **'Nombre del jugador'**
  String get familyChildFirstName;

  /// No description provided for @familyChildLastName.
  ///
  /// In es, this message translates to:
  /// **'Apellidos del jugador'**
  String get familyChildLastName;

  /// No description provided for @familyChildTeam.
  ///
  /// In es, this message translates to:
  /// **'Equipo o categoría (opcional)'**
  String get familyChildTeam;

  /// No description provided for @familyChildTeamHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: Alevín B'**
  String get familyChildTeamHint;

  /// No description provided for @familyChildNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del jugador'**
  String get familyChildNameRequired;

  /// No description provided for @familyChildLastNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe los apellidos del jugador'**
  String get familyChildLastNameRequired;

  /// No description provided for @familyAddChild.
  ///
  /// In es, this message translates to:
  /// **'Añadir otro hijo o hija'**
  String get familyAddChild;

  /// No description provided for @familyRemoveChild.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get familyRemoveChild;

  /// No description provided for @familyMaxChildren.
  ///
  /// In es, this message translates to:
  /// **'Puedes pedir acceso a un máximo de 5 jugadores por solicitud.'**
  String get familyMaxChildren;

  /// No description provided for @familyDeclareRepresentative.
  ///
  /// In es, this message translates to:
  /// **'Declaro ser su representante legal o estar autorizado por él'**
  String get familyDeclareRepresentative;

  /// No description provided for @familyAcceptPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Acepto la política de privacidad'**
  String get familyAcceptPrivacy;

  /// No description provided for @familyReadPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Leer la política de privacidad'**
  String get familyReadPrivacy;

  /// No description provided for @familyCheckRequired.
  ///
  /// In es, this message translates to:
  /// **'Marca esta casilla para continuar'**
  String get familyCheckRequired;

  /// No description provided for @familyConfirmIntro.
  ///
  /// In es, this message translates to:
  /// **'Revisa y confirma. Los datos de tu hijo o hija solo los usa el club para comprobar la relación; hasta que el club apruebe tu solicitud no verás ningún dato suyo.'**
  String get familyConfirmIntro;

  /// No description provided for @familyNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get familyNext;

  /// No description provided for @familyBack.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get familyBack;

  /// No description provided for @familySend.
  ///
  /// In es, this message translates to:
  /// **'Enviar solicitud'**
  String get familySend;

  /// No description provided for @familyCodeTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirma tu email'**
  String get familyCodeTitle;

  /// No description provided for @familyCodeIntro.
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un código de 6 dígitos a {email}. Caduca en 5 días. Introdúcelo y elige tu contraseña.'**
  String familyCodeIntro(String email);

  /// No description provided for @familyResendCode.
  ///
  /// In es, this message translates to:
  /// **'Reenviar código'**
  String get familyResendCode;

  /// No description provided for @familyCodeResent.
  ///
  /// In es, this message translates to:
  /// **'Si la solicitud está pendiente de confirmar, te hemos enviado un código nuevo.'**
  String get familyCodeResent;

  /// No description provided for @familyConfirmAndEnter.
  ///
  /// In es, this message translates to:
  /// **'Confirmar y entrar'**
  String get familyConfirmAndEnter;

  /// No description provided for @familyAccountExists.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una cuenta con ese email. Inicia sesión y pide el acceso desde Área Club.'**
  String get familyAccountExists;

  /// No description provided for @familyInvitationPending.
  ///
  /// In es, this message translates to:
  /// **'El club ya te envió un código de activación. Usa «Activar cuenta» con el código que te enviamos.'**
  String get familyInvitationPending;

  /// No description provided for @familyTooManyAttempts.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Inténtalo de nuevo en unos minutos.'**
  String get familyTooManyAttempts;

  /// No description provided for @familySendFailed.
  ///
  /// In es, this message translates to:
  /// **'No hemos podido enviar el email. Pulsa «Reenviar código» en unos minutos.'**
  String get familySendFailed;

  /// No description provided for @familyRequestCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Solicitud pendiente de revisión por el club'**
  String get familyRequestCardTitle;

  /// No description provided for @familyRequestCardIntro.
  ///
  /// In es, this message translates to:
  /// **'Cuando el club la apruebe verás a tus jugadores, el calendario y los avisos del club. Hasta entonces no tienes acceso a más información.'**
  String get familyRequestCardIntro;

  /// No description provided for @familyRequestApprovedTitle.
  ///
  /// In es, this message translates to:
  /// **'Solicitud aprobada'**
  String get familyRequestApprovedTitle;

  /// No description provided for @familyRequestRejectedTitle.
  ///
  /// In es, this message translates to:
  /// **'Solicitud rechazada'**
  String get familyRequestRejectedTitle;

  /// No description provided for @familyChildPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get familyChildPending;

  /// No description provided for @familyChildApproved.
  ///
  /// In es, this message translates to:
  /// **'Aprobado'**
  String get familyChildApproved;

  /// No description provided for @familyChildRejected.
  ///
  /// In es, this message translates to:
  /// **'Rechazado'**
  String get familyChildRejected;

  /// No description provided for @familyRejectedReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo: {motivo}'**
  String familyRejectedReason(String motivo);

  /// No description provided for @familyRequestStatusTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi solicitud de acceso'**
  String get familyRequestStatusTitle;

  /// No description provided for @familyNoRequest.
  ///
  /// In es, this message translates to:
  /// **'No tienes ninguna solicitud de acceso.'**
  String get familyNoRequest;

  /// No description provided for @familyRequestAgain.
  ///
  /// In es, this message translates to:
  /// **'Pedir acceso a un jugador'**
  String get familyRequestAgain;

  /// No description provided for @familyAskAnotherPlayer.
  ///
  /// In es, this message translates to:
  /// **'Pedir acceso a otro jugador'**
  String get familyAskAnotherPlayer;

  /// No description provided for @familyAskAnotherPlayerDesc.
  ///
  /// In es, this message translates to:
  /// **'Vincula a otro hijo o hija a tu cuenta'**
  String get familyAskAnotherPlayerDesc;

  /// No description provided for @familyAskSent.
  ///
  /// In es, this message translates to:
  /// **'Solicitud enviada. El club la revisará.'**
  String get familyAskSent;

  /// No description provided for @familyAlreadyPending.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una solicitud pendiente de revisar.'**
  String get familyAlreadyPending;

  /// No description provided for @familyRequestsTitle.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes de familia'**
  String get familyRequestsTitle;

  /// No description provided for @familyRequestsDesc.
  ///
  /// In es, this message translates to:
  /// **'Familias que piden acceso a sus hijos'**
  String get familyRequestsDesc;

  /// No description provided for @familyRequestsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay solicitudes pendientes.'**
  String get familyRequestsEmpty;

  /// No description provided for @familyRequestedBy.
  ///
  /// In es, this message translates to:
  /// **'Solicitado por {nombre}'**
  String familyRequestedBy(String nombre);

  /// No description provided for @familyWrittenByFamily.
  ///
  /// In es, this message translates to:
  /// **'Escrito por la familia'**
  String get familyWrittenByFamily;

  /// No description provided for @familyMatchesTitle.
  ///
  /// In es, this message translates to:
  /// **'Coincidencias'**
  String get familyMatchesTitle;

  /// No description provided for @familyNoMatches.
  ///
  /// In es, this message translates to:
  /// **'Sin coincidencias. Busca al jugador.'**
  String get familyNoMatches;

  /// No description provided for @familySameTeam.
  ///
  /// In es, this message translates to:
  /// **'Mismo equipo'**
  String get familySameTeam;

  /// No description provided for @familyJerseyNumber.
  ///
  /// In es, this message translates to:
  /// **'Dorsal {n}'**
  String familyJerseyNumber(int n);

  /// No description provided for @familySearchOther.
  ///
  /// In es, this message translates to:
  /// **'Buscar otro jugador'**
  String get familySearchOther;

  /// No description provided for @familySearchHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre o apellidos (mínimo 3 letras)'**
  String get familySearchHint;

  /// No description provided for @familySearchNoResults.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get familySearchNoResults;

  /// No description provided for @familyApprove.
  ///
  /// In es, this message translates to:
  /// **'Aprobar'**
  String get familyApprove;

  /// No description provided for @familyReject.
  ///
  /// In es, this message translates to:
  /// **'Rechazar'**
  String get familyReject;

  /// No description provided for @familyChooseMatch.
  ///
  /// In es, this message translates to:
  /// **'Elige un jugador para poder aprobar'**
  String get familyChooseMatch;

  /// No description provided for @familyRejectTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Rechazar esta solicitud?'**
  String get familyRejectTitle;

  /// No description provided for @familyRejectBody.
  ///
  /// In es, this message translates to:
  /// **'{nombre} no tendrá acceso a la información de ese jugador.'**
  String familyRejectBody(String nombre);

  /// No description provided for @familyRejectReasonHint.
  ///
  /// In es, this message translates to:
  /// **'Motivo (opcional)'**
  String get familyRejectReasonHint;

  /// No description provided for @familyApprovedSnack.
  ///
  /// In es, this message translates to:
  /// **'Acceso aprobado'**
  String get familyApprovedSnack;

  /// No description provided for @familyRejectedSnack.
  ///
  /// In es, this message translates to:
  /// **'Solicitud rechazada'**
  String get familyRejectedSnack;

  /// No description provided for @viewStandings.
  ///
  /// In es, this message translates to:
  /// **'Clasificación'**
  String get viewStandings;

  /// No description provided for @countdownBlockDays.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get countdownBlockDays;

  /// No description provided for @countdownBlockHours.
  ///
  /// In es, this message translates to:
  /// **'Horas'**
  String get countdownBlockHours;

  /// No description provided for @countdownBlockMinutes.
  ///
  /// In es, this message translates to:
  /// **'Minutos'**
  String get countdownBlockMinutes;

  /// No description provided for @countdownBlockSeconds.
  ///
  /// In es, this message translates to:
  /// **'Segundos'**
  String get countdownBlockSeconds;

  /// No description provided for @clockFirstHalf.
  ///
  /// In es, this message translates to:
  /// **'1T'**
  String get clockFirstHalf;

  /// No description provided for @clockSecondHalf.
  ///
  /// In es, this message translates to:
  /// **'2T'**
  String get clockSecondHalf;

  /// No description provided for @clubPageFfcvUpload.
  ///
  /// In es, this message translates to:
  /// **'Subir datos FFCV'**
  String get clubPageFfcvUpload;

  /// No description provided for @clubPageFfcvUploadDesc.
  ///
  /// In es, this message translates to:
  /// **'Importa los partidos y las clasificaciones de la FFCV'**
  String get clubPageFfcvUploadDesc;

  /// No description provided for @clubPageUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get clubPageUsers;

  /// No description provided for @clubPageUsersDesc.
  ///
  /// In es, this message translates to:
  /// **'Cuentas de la app: invitar, editar roles, activar y desactivar'**
  String get clubPageUsersDesc;

  /// No description provided for @ffcvTabMatches.
  ///
  /// In es, this message translates to:
  /// **'Partidos'**
  String get ffcvTabMatches;

  /// No description provided for @ffcvTabStandings.
  ///
  /// In es, this message translates to:
  /// **'Clasificaciones'**
  String get ffcvTabStandings;

  /// No description provided for @ffcvMatchesHelp.
  ///
  /// In es, this message translates to:
  /// **'Descarga el listado LstPartidos.csv de la intranet de la FFCV y súbelo aquí. Primero verás una vista previa; no se guarda nada hasta pulsar «Confirmar».'**
  String get ffcvMatchesHelp;

  /// No description provided for @ffcvStandingsHelp.
  ///
  /// In es, this message translates to:
  /// **'Descarga ListadoClasificaciones.xlsx de la intranet de la FFCV y súbelo aquí. El archivo trae todas las clasificaciones de la Comunitat: solo se importan los grupos de los equipos relacionados en Equipos FFCV. Antes de guardar nada verás una vista previa.'**
  String get ffcvStandingsHelp;

  /// No description provided for @ffcvChooseFile.
  ///
  /// In es, this message translates to:
  /// **'Elegir fichero'**
  String get ffcvChooseFile;

  /// No description provided for @ffcvChangeFile.
  ///
  /// In es, this message translates to:
  /// **'Cambiar fichero'**
  String get ffcvChangeFile;

  /// No description provided for @ffcvNoFile.
  ///
  /// In es, this message translates to:
  /// **'Ningún fichero elegido'**
  String get ffcvNoFile;

  /// No description provided for @ffcvPreview.
  ///
  /// In es, this message translates to:
  /// **'Previsualizar'**
  String get ffcvPreview;

  /// No description provided for @ffcvConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar importación'**
  String get ffcvConfirm;

  /// No description provided for @ffcvUploading.
  ///
  /// In es, this message translates to:
  /// **'Subiendo y procesando el fichero…'**
  String get ffcvUploading;

  /// No description provided for @ffcvSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando la importación…'**
  String get ffcvSaving;

  /// No description provided for @ffcvNewImport.
  ///
  /// In es, this message translates to:
  /// **'Subir otro fichero'**
  String get ffcvNewImport;

  /// No description provided for @ffcvStatusNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo'**
  String get ffcvStatusNew;

  /// No description provided for @ffcvStatusUpdated.
  ///
  /// In es, this message translates to:
  /// **'Actualizado'**
  String get ffcvStatusUpdated;

  /// No description provided for @ffcvStatusUnchanged.
  ///
  /// In es, this message translates to:
  /// **'Sin cambios'**
  String get ffcvStatusUnchanged;

  /// No description provided for @ffcvStatusNoTeam.
  ///
  /// In es, this message translates to:
  /// **'Sin equipo'**
  String get ffcvStatusNoTeam;

  /// No description provided for @ffcvStatusConflict.
  ///
  /// In es, this message translates to:
  /// **'Conflicto manual'**
  String get ffcvStatusConflict;

  /// No description provided for @ffcvCountNew.
  ///
  /// In es, this message translates to:
  /// **'{n} nuevos'**
  String ffcvCountNew(int n);

  /// No description provided for @ffcvCountUpdated.
  ///
  /// In es, this message translates to:
  /// **'{n} actualizados'**
  String ffcvCountUpdated(int n);

  /// No description provided for @ffcvCountUnchanged.
  ///
  /// In es, this message translates to:
  /// **'{n} sin cambios'**
  String ffcvCountUnchanged(int n);

  /// No description provided for @ffcvCountNoTeam.
  ///
  /// In es, this message translates to:
  /// **'{n} sin equipo'**
  String ffcvCountNoTeam(int n);

  /// No description provided for @ffcvCountConflict.
  ///
  /// In es, this message translates to:
  /// **'{n} conflictos manuales'**
  String ffcvCountConflict(int n);

  /// No description provided for @ffcvWeekendSummary.
  ///
  /// In es, this message translates to:
  /// **'Fin de semana {desde} – {hasta}: {resumen}'**
  String ffcvWeekendSummary(String desde, String hasta, String resumen);

  /// No description provided for @ffcvNoMatchesFound.
  ///
  /// In es, this message translates to:
  /// **'No se ha encontrado ningún partido del Mutxamel en el archivo'**
  String get ffcvNoMatchesFound;

  /// No description provided for @ffcvHomeVs.
  ///
  /// In es, this message translates to:
  /// **'Local · {rival}'**
  String ffcvHomeVs(String rival);

  /// No description provided for @ffcvAwayVs.
  ///
  /// In es, this message translates to:
  /// **'Visitante · {rival}'**
  String ffcvAwayVs(String rival);

  /// No description provided for @ffcvChooseTeam.
  ///
  /// In es, this message translates to:
  /// **'— Elegir equipo —'**
  String get ffcvChooseTeam;

  /// No description provided for @ffcvAssignTeamFor.
  ///
  /// In es, this message translates to:
  /// **'Equipo para {grupo}'**
  String ffcvAssignTeamFor(String grupo);

  /// No description provided for @ffcvRests.
  ///
  /// In es, this message translates to:
  /// **'Descansan'**
  String get ffcvRests;

  /// No description provided for @ffcvVanished.
  ///
  /// In es, this message translates to:
  /// **'Ya no aparecen en la FFCV (¿aplazado?)'**
  String get ffcvVanished;

  /// No description provided for @ffcvVanishedNote.
  ///
  /// In es, this message translates to:
  /// **'No se borran ni se modifican automáticamente.'**
  String get ffcvVanishedNote;

  /// No description provided for @ffcvHasCallup.
  ///
  /// In es, this message translates to:
  /// **'tiene convocatoria'**
  String get ffcvHasCallup;

  /// No description provided for @ffcvErrorsTitle.
  ///
  /// In es, this message translates to:
  /// **'Líneas que no se han podido leer'**
  String get ffcvErrorsTitle;

  /// No description provided for @ffcvErrorLine.
  ///
  /// In es, this message translates to:
  /// **'Línea {n}: {mensaje}'**
  String ffcvErrorLine(int n, String mensaje);

  /// No description provided for @ffcvConfirmMatchesBody.
  ///
  /// In es, this message translates to:
  /// **'Se importarán {n} partidos ({nuevos} nuevos y {actualizados} actualizados). ¿Continuar?'**
  String ffcvConfirmMatchesBody(int n, int nuevos, int actualizados);

  /// No description provided for @ffcvResultMatches.
  ///
  /// In es, this message translates to:
  /// **'Importación guardada: {c} nuevos, {a} actualizados, {s} sin cambios, {m} conflictos manuales, {e} sin equipo. Descansos: +{dc} / −{de}.'**
  String ffcvResultMatches(int c, int a, int s, int m, int e, int dc, int de);

  /// No description provided for @ffcvWarnings.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get ffcvWarnings;

  /// No description provided for @ffcvStandingsSummary.
  ///
  /// In es, this message translates to:
  /// **'{filas} filas leídas en {grupos} grupos. Marca los equipos cuya clasificación quieres actualizar: se sustituye por completo la tabla guardada de cada uno.'**
  String ffcvStandingsSummary(int filas, int grupos);

  /// No description provided for @ffcvFound.
  ///
  /// In es, this message translates to:
  /// **'Encontrado'**
  String get ffcvFound;

  /// No description provided for @ffcvNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontrado'**
  String get ffcvNotFound;

  /// No description provided for @ffcvStandingsLine.
  ///
  /// In es, this message translates to:
  /// **'Jornada {jornada} · Pos. {pos} · {pts} pts · PJ {pj}'**
  String ffcvStandingsLine(String jornada, String pos, String pts, String pj);

  /// No description provided for @ffcvOldFileWarning.
  ///
  /// In es, this message translates to:
  /// **'Aviso: el archivo es de la jornada {jornada} y lo guardado es de la jornada {guardada} (¿archivo antiguo?). Desmarcado por defecto.'**
  String ffcvOldFileWarning(String jornada, String guardada);

  /// No description provided for @ffcvNoTeamsRelated.
  ///
  /// In es, this message translates to:
  /// **'No hay ningún equipo relacionado. Añádelos en Equipos FFCV, en el panel web.'**
  String get ffcvNoTeamsRelated;

  /// No description provided for @ffcvUnmappedTitle.
  ///
  /// In es, this message translates to:
  /// **'Equipos del club sin grupo asignado'**
  String get ffcvUnmappedTitle;

  /// No description provided for @ffcvUnmappedBody.
  ///
  /// In es, this message translates to:
  /// **'Estas filas del Mutxamel C.F. están en el archivo, pero ninguna relación de Equipos FFCV las reconoce, así que no se importan. Añade la relación (competición y letra) en el panel web.'**
  String get ffcvUnmappedBody;

  /// No description provided for @ffcvConfirmStandingsBody.
  ///
  /// In es, this message translates to:
  /// **'Se actualizará la clasificación de {n} equipos: se sustituye por completo la tabla guardada de cada uno. ¿Continuar?'**
  String ffcvConfirmStandingsBody(int n);

  /// No description provided for @ffcvNothingSelected.
  ///
  /// In es, this message translates to:
  /// **'Marca al menos un equipo.'**
  String get ffcvNothingSelected;

  /// No description provided for @ffcvResultStandings.
  ///
  /// In es, this message translates to:
  /// **'{equipos} equipo(s) actualizado(s), {filas} filas de clasificación guardadas.'**
  String ffcvResultStandings(int equipos, int filas);

  /// No description provided for @usersSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o email…'**
  String get usersSearchHint;

  /// No description provided for @usersFilterRole.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get usersFilterRole;

  /// No description provided for @usersAllRoles.
  ///
  /// In es, this message translates to:
  /// **'Todos los roles'**
  String get usersAllRoles;

  /// No description provided for @usersNoRoles.
  ///
  /// In es, this message translates to:
  /// **'Sin roles'**
  String get usersNoRoles;

  /// No description provided for @usersFilterState.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get usersFilterState;

  /// No description provided for @usersAllStates.
  ///
  /// In es, this message translates to:
  /// **'Todos los estados'**
  String get usersAllStates;

  /// No description provided for @usersStateActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get usersStateActive;

  /// No description provided for @usersStatePending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de activar'**
  String get usersStatePending;

  /// No description provided for @usersStateExpired.
  ///
  /// In es, this message translates to:
  /// **'Invitación caducada'**
  String get usersStateExpired;

  /// No description provided for @usersStateDisabled.
  ///
  /// In es, this message translates to:
  /// **'Desactivada'**
  String get usersStateDisabled;

  /// No description provided for @usersCount.
  ///
  /// In es, this message translates to:
  /// **'{x} de {y} cuentas'**
  String usersCount(int x, int y);

  /// No description provided for @usersNoneMatch.
  ///
  /// In es, this message translates to:
  /// **'Ninguna cuenta cumple los filtros'**
  String get usersNoneMatch;

  /// No description provided for @usersEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay ninguna cuenta de la app.'**
  String get usersEmpty;

  /// No description provided for @usersClearFilters.
  ///
  /// In es, this message translates to:
  /// **'Limpiar filtros'**
  String get usersClearFilters;

  /// No description provided for @usersLastAccess.
  ///
  /// In es, this message translates to:
  /// **'Última vez en la app: {fecha}'**
  String usersLastAccess(String fecha);

  /// No description provided for @usersNeverAccessed.
  ///
  /// In es, this message translates to:
  /// **'Última vez en la app: nunca'**
  String get usersNeverAccessed;

  /// No description provided for @usersDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get usersDetailTitle;

  /// No description provided for @usersName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get usersName;

  /// No description provided for @usersSurname.
  ///
  /// In es, this message translates to:
  /// **'Apellidos'**
  String get usersSurname;

  /// No description provided for @usersEditName.
  ///
  /// In es, this message translates to:
  /// **'Editar nombre'**
  String get usersEditName;

  /// No description provided for @usersNameFromProfile.
  ///
  /// In es, this message translates to:
  /// **'El nombre sale de su ficha vinculada.'**
  String get usersNameFromProfile;

  /// No description provided for @usersSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get usersSave;

  /// No description provided for @usersNameSaved.
  ///
  /// In es, this message translates to:
  /// **'Nombre actualizado.'**
  String get usersNameSaved;

  /// No description provided for @usersLinksTitle.
  ///
  /// In es, this message translates to:
  /// **'Vínculos y roles'**
  String get usersLinksTitle;

  /// No description provided for @usersNoLinks.
  ///
  /// In es, this message translates to:
  /// **'Esta cuenta no tiene ningún vínculo ni rol de club todavía.'**
  String get usersNoLinks;

  /// No description provided for @usersAddLink.
  ///
  /// In es, this message translates to:
  /// **'Añadir vínculo o rol'**
  String get usersAddLink;

  /// No description provided for @usersAddPersonTitle.
  ///
  /// In es, this message translates to:
  /// **'Vincular a una persona'**
  String get usersAddPersonTitle;

  /// No description provided for @usersAddRoleTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir un rol'**
  String get usersAddRoleTitle;

  /// No description provided for @usersChoosePerson.
  ///
  /// In es, this message translates to:
  /// **'Elige una persona'**
  String get usersChoosePerson;

  /// No description provided for @usersNoPeople.
  ///
  /// In es, this message translates to:
  /// **'No hay personas sin cuenta de este tipo.'**
  String get usersNoPeople;

  /// No description provided for @usersRemoveConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar «{nombre}» de esta cuenta?'**
  String usersRemoveConfirm(String nombre);

  /// No description provided for @usersRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get usersRemove;

  /// No description provided for @usersLinkAdded.
  ///
  /// In es, this message translates to:
  /// **'Vínculo o rol añadido.'**
  String get usersLinkAdded;

  /// No description provided for @usersLinkRemoved.
  ///
  /// In es, this message translates to:
  /// **'Vínculo o rol quitado.'**
  String get usersLinkRemoved;

  /// No description provided for @usersActivate.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get usersActivate;

  /// No description provided for @usersDeactivate.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get usersDeactivate;

  /// No description provided for @usersDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar invitación'**
  String get usersDelete;

  /// No description provided for @usersActivateConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Activar la cuenta de {email}? Podrá entrar en la app.'**
  String usersActivateConfirm(String email);

  /// No description provided for @usersDeactivateConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Desactivar la cuenta de {email}? Dejará de poder entrar en la app.'**
  String usersDeactivateConfirm(String email);

  /// No description provided for @usersDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la invitación de {email}? Se borra la cuenta sin activar.'**
  String usersDeleteConfirm(String email);

  /// No description provided for @usersActivated.
  ///
  /// In es, this message translates to:
  /// **'Cuenta activada.'**
  String get usersActivated;

  /// No description provided for @usersDeactivated.
  ///
  /// In es, this message translates to:
  /// **'Cuenta desactivada.'**
  String get usersDeactivated;

  /// No description provided for @usersDeleted.
  ///
  /// In es, this message translates to:
  /// **'Invitación eliminada.'**
  String get usersDeleted;

  /// No description provided for @usersReadOnlyOwn.
  ///
  /// In es, this message translates to:
  /// **'Es tu cuenta: no se puede modificar desde aquí.'**
  String get usersReadOnlyOwn;

  /// No description provided for @usersReadOnlyAdmin.
  ///
  /// In es, this message translates to:
  /// **'Es una cuenta de administrador: no se puede modificar desde la app.'**
  String get usersReadOnlyAdmin;

  /// No description provided for @usersSavingError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido completar la acción.'**
  String get usersSavingError;

  /// No description provided for @ffcvTabVeterans.
  ///
  /// In es, this message translates to:
  /// **'Clasificación veteranos (LVCA)'**
  String get ffcvTabVeterans;

  /// No description provided for @ffcvVeteransHelp.
  ///
  /// In es, this message translates to:
  /// **'Abre ligaveteranosalicante.es/scoretable en el navegador, guárdala como página web y súbela aquí'**
  String get ffcvVeteransHelp;

  /// No description provided for @ffcvVeteransSummary.
  ///
  /// In es, this message translates to:
  /// **'{n} clasificación(es) en las que aparece el Mutxamel'**
  String ffcvVeteransSummary(int n);

  /// No description provided for @ffcvVeteransRound.
  ///
  /// In es, this message translates to:
  /// **'Jornada {n} (máximo de PJ)'**
  String ffcvVeteransRound(int n);

  /// No description provided for @ffcvVeteransNewClubs.
  ///
  /// In es, this message translates to:
  /// **'Clubes que se crearán (sin escudo)'**
  String get ffcvVeteransNewClubs;

  /// No description provided for @ffcvVeteransNewClubsBody.
  ///
  /// In es, this message translates to:
  /// **'No existen en Escudos de rivales: se crean al confirmar y el escudo se sube después.'**
  String get ffcvVeteransNewClubsBody;

  /// No description provided for @ffcvConfirmVeteransBody.
  ///
  /// In es, this message translates to:
  /// **'Se guardarán {n} clasificaciones: se sustituye la guardada de cada una de esas competiciones. ¿Continuar?'**
  String ffcvConfirmVeteransBody(int n);

  /// No description provided for @ffcvResultVeterans.
  ///
  /// In es, this message translates to:
  /// **'{n} clasificación(es) guardada(s), {filas} filas.'**
  String ffcvResultVeterans(int n, int filas);

  /// No description provided for @ffcvCreatedClubs.
  ///
  /// In es, this message translates to:
  /// **'Clubes creados sin escudo: {clubes}'**
  String ffcvCreatedClubs(String clubes);

  /// No description provided for @navGame.
  ///
  /// In es, this message translates to:
  /// **'Fan Zone'**
  String get navGame;

  /// No description provided for @homeSeeAllNews.
  ///
  /// In es, this message translates to:
  /// **'Ver todas las noticias'**
  String get homeSeeAllNews;

  /// No description provided for @gameTitle.
  ///
  /// In es, this message translates to:
  /// **'Mutxigol'**
  String get gameTitle;

  /// No description provided for @gameKitLabel.
  ///
  /// In es, this message translates to:
  /// **'Equipación'**
  String get gameKitLabel;

  /// No description provided for @gameKitBlue.
  ///
  /// In es, this message translates to:
  /// **'Azul'**
  String get gameKitBlue;

  /// No description provided for @gameKitPink.
  ///
  /// In es, this message translates to:
  /// **'Rosa'**
  String get gameKitPink;

  /// No description provided for @gameYourRecord.
  ///
  /// In es, this message translates to:
  /// **'Tu récord: {points}'**
  String gameYourRecord(int points);

  /// No description provided for @gameNoRecordYet.
  ///
  /// In es, this message translates to:
  /// **'Aún sin récord'**
  String get gameNoRecordYet;

  /// No description provided for @gameRankingButton.
  ///
  /// In es, this message translates to:
  /// **'Ranking'**
  String get gameRankingButton;

  /// No description provided for @gameChooseAliasBanner.
  ///
  /// In es, this message translates to:
  /// **'Elige tu alias para salir en el ranking'**
  String get gameChooseAliasBanner;

  /// No description provided for @gameChooseAliasAction.
  ///
  /// In es, this message translates to:
  /// **'Elegir alias'**
  String get gameChooseAliasAction;

  /// No description provided for @gameChangeAliasAction.
  ///
  /// In es, this message translates to:
  /// **'Cambiar alias'**
  String get gameChangeAliasAction;

  /// No description provided for @gameLoginBanner.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión en el Área Club para guardar tus puntuaciones'**
  String get gameLoginBanner;

  /// No description provided for @gameYourAlias.
  ///
  /// In es, this message translates to:
  /// **'Tu alias: {alias}'**
  String gameYourAlias(String alias);

  /// No description provided for @gameAliasTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu alias'**
  String get gameAliasTitle;

  /// No description provided for @gameAliasLabel.
  ///
  /// In es, this message translates to:
  /// **'Alias'**
  String get gameAliasLabel;

  /// No description provided for @gameAliasRules.
  ///
  /// In es, this message translates to:
  /// **'De 3 a 15 caracteres: letras, números, espacios, guiones y guiones bajos. Sin emails, teléfonos ni palabras malsonantes. Es lo único que verán los demás en el ranking, nunca tu nombre.'**
  String get gameAliasRules;

  /// No description provided for @gameAliasSaved.
  ///
  /// In es, this message translates to:
  /// **'Alias guardado'**
  String get gameAliasSaved;

  /// No description provided for @gameKitSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar la equipación'**
  String get gameKitSaveError;

  /// No description provided for @gameLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar tu perfil del juego'**
  String get gameLoadError;

  /// No description provided for @gamePause.
  ///
  /// In es, this message translates to:
  /// **'Pausa'**
  String get gamePause;

  /// No description provided for @gameResume.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get gameResume;

  /// No description provided for @gameExit.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get gameExit;

  /// No description provided for @gamePausedTitle.
  ///
  /// In es, this message translates to:
  /// **'Juego en pausa'**
  String get gamePausedTitle;

  /// No description provided for @gameGo.
  ///
  /// In es, this message translates to:
  /// **'¡Ya!'**
  String get gameGo;

  /// No description provided for @gameScoreLabel.
  ///
  /// In es, this message translates to:
  /// **'Puntos: {points}'**
  String gameScoreLabel(int points);

  /// No description provided for @gameCatchHint.
  ///
  /// In es, this message translates to:
  /// **'Arrastra para moverte'**
  String get gameCatchHint;

  /// No description provided for @gameOverTitle.
  ///
  /// In es, this message translates to:
  /// **'Fin de la partida'**
  String get gameOverTitle;

  /// No description provided for @gameNewRecord.
  ///
  /// In es, this message translates to:
  /// **'¡Nuevo récord!'**
  String get gameNewRecord;

  /// No description provided for @gameFinalScore.
  ///
  /// In es, this message translates to:
  /// **'{points} puntos'**
  String gameFinalScore(int points);

  /// No description provided for @gamePlayAgain.
  ///
  /// In es, this message translates to:
  /// **'Otra vez'**
  String get gamePlayAgain;

  /// No description provided for @gameSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando tu puntuación…'**
  String get gameSaving;

  /// No description provided for @gameRecordWeek.
  ///
  /// In es, this message translates to:
  /// **'¡Récord de la semana!'**
  String get gameRecordWeek;

  /// No description provided for @gameRecordAllTime.
  ///
  /// In es, this message translates to:
  /// **'¡Récord histórico!'**
  String get gameRecordAllTime;

  /// No description provided for @gamePositionWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana: puesto {position}'**
  String gamePositionWeek(int position);

  /// No description provided for @gamePositionAllTime.
  ///
  /// In es, this message translates to:
  /// **'Histórico: puesto {position}'**
  String gamePositionAllTime(int position);

  /// No description provided for @gameSendError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar tu puntuación.'**
  String get gameSendError;

  /// No description provided for @gameSessionExpired.
  ///
  /// In es, this message translates to:
  /// **'Tu sesión ha caducado. Vuelve a iniciar sesión en el Área Club'**
  String get gameSessionExpired;

  /// No description provided for @gameUnavailable.
  ///
  /// In es, this message translates to:
  /// **'El juego no está disponible ahora mismo. Inténtalo más tarde'**
  String get gameUnavailable;

  /// No description provided for @gameAliasToSave.
  ///
  /// In es, this message translates to:
  /// **'Elige un alias para guardar esta puntuación'**
  String get gameAliasToSave;

  /// No description provided for @gameRankingTitle.
  ///
  /// In es, this message translates to:
  /// **'Ranking'**
  String get gameRankingTitle;

  /// No description provided for @gameThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana'**
  String get gameThisWeek;

  /// No description provided for @gameAllTime.
  ///
  /// In es, this message translates to:
  /// **'Histórico'**
  String get gameAllTime;

  /// No description provided for @gameRankingEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay puntuaciones'**
  String get gameRankingEmpty;

  /// No description provided for @gameYou.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get gameYou;

  /// No description provided for @gameYourPosition.
  ///
  /// In es, this message translates to:
  /// **'Tu posición'**
  String get gameYourPosition;

  /// No description provided for @gameModTab.
  ///
  /// In es, this message translates to:
  /// **'Juego Mutxigol'**
  String get gameModTab;

  /// No description provided for @gameModSearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar por alias'**
  String get gameModSearch;

  /// No description provided for @gameModNoProfiles.
  ///
  /// In es, this message translates to:
  /// **'No hay perfiles del juego'**
  String get gameModNoProfiles;

  /// No description provided for @gameModHiddenChip.
  ///
  /// In es, this message translates to:
  /// **'Oculto'**
  String get gameModHiddenChip;

  /// No description provided for @gameModChangeAlias.
  ///
  /// In es, this message translates to:
  /// **'Cambiar alias'**
  String get gameModChangeAlias;

  /// No description provided for @gameModNewAlias.
  ///
  /// In es, this message translates to:
  /// **'Nuevo alias'**
  String get gameModNewAlias;

  /// No description provided for @gameModHide.
  ///
  /// In es, this message translates to:
  /// **'Ocultar del ranking'**
  String get gameModHide;

  /// No description provided for @gameModShow.
  ///
  /// In es, this message translates to:
  /// **'Mostrar en el ranking'**
  String get gameModShow;

  /// No description provided for @gameModScores.
  ///
  /// In es, this message translates to:
  /// **'Puntuaciones'**
  String get gameModScores;

  /// No description provided for @gameModDeleteAll.
  ///
  /// In es, this message translates to:
  /// **'Borrar todas'**
  String get gameModDeleteAll;

  /// No description provided for @gameModDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get gameModDelete;

  /// No description provided for @gameModNoScores.
  ///
  /// In es, this message translates to:
  /// **'Este perfil no tiene puntuaciones'**
  String get gameModNoScores;

  /// No description provided for @gameModConfirmHide.
  ///
  /// In es, this message translates to:
  /// **'¿Ocultar a {alias} del ranking?'**
  String gameModConfirmHide(String alias);

  /// No description provided for @gameModConfirmShow.
  ///
  /// In es, this message translates to:
  /// **'¿Mostrar a {alias} en el ranking?'**
  String gameModConfirmShow(String alias);

  /// No description provided for @gameModConfirmDeleteScore.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar esta puntuación?'**
  String get gameModConfirmDeleteScore;

  /// No description provided for @gameModConfirmDeleteAll.
  ///
  /// In es, this message translates to:
  /// **'Se borrarán todas las puntuaciones de {alias}. ¿Seguro?'**
  String gameModConfirmDeleteAll(String alias);

  /// No description provided for @gameModDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get gameModDone;

  /// No description provided for @gameCatchName.
  ///
  /// In es, this message translates to:
  /// **'Atrapa balones'**
  String get gameCatchName;

  /// No description provided for @gameHeadName.
  ///
  /// In es, this message translates to:
  /// **'Cabezazos'**
  String get gameHeadName;

  /// No description provided for @gamePairsName.
  ///
  /// In es, this message translates to:
  /// **'Parejas de escudos'**
  String get gamePairsName;

  /// No description provided for @gameCatchShort.
  ///
  /// In es, this message translates to:
  /// **'Atrapa'**
  String get gameCatchShort;

  /// No description provided for @gameHeadShort.
  ///
  /// In es, this message translates to:
  /// **'Cabezazos'**
  String get gameHeadShort;

  /// No description provided for @gamePairsShort.
  ///
  /// In es, this message translates to:
  /// **'Parejas'**
  String get gamePairsShort;

  /// No description provided for @gameCatchHow.
  ///
  /// In es, this message translates to:
  /// **'Arrastra a Mutxigol y atrapa los balones. Deja caer lo que sea malo.'**
  String get gameCatchHow;

  /// No description provided for @gameHeadHow.
  ///
  /// In es, this message translates to:
  /// **'Toca para saltar y pasa entre las columnas de defensas.'**
  String get gameHeadHow;

  /// No description provided for @gamePairsHow.
  ///
  /// In es, this message translates to:
  /// **'Encuentra las 8 parejas de escudos en el menor tiempo.'**
  String get gamePairsHow;

  /// No description provided for @gameHeadHint.
  ///
  /// In es, this message translates to:
  /// **'Toca para saltar'**
  String get gameHeadHint;

  /// No description provided for @gameHowToPlay.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo se juega?'**
  String get gameHowToPlay;

  /// No description provided for @gameLegendTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo se juega?'**
  String get gameLegendTitle;

  /// No description provided for @gameLegendGotIt.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get gameLegendGotIt;

  /// No description provided for @gameLegendStart.
  ///
  /// In es, this message translates to:
  /// **'¡A jugar!'**
  String get gameLegendStart;

  /// No description provided for @gameLegendBall.
  ///
  /// In es, this message translates to:
  /// **'Balón: +1 punto. Si llega al suelo, pierdes una vida.'**
  String get gameLegendBall;

  /// No description provided for @gameLegendEffect.
  ///
  /// In es, this message translates to:
  /// **'Balón con efecto: cae en curva. +1 punto.'**
  String get gameLegendEffect;

  /// No description provided for @gameLegendGolden.
  ///
  /// In es, this message translates to:
  /// **'Balón dorado: +5 puntos.'**
  String get gameLegendGolden;

  /// No description provided for @gameLegendShield.
  ///
  /// In es, this message translates to:
  /// **'Escudo del club: +1 vida (máximo 3).'**
  String get gameLegendShield;

  /// No description provided for @gameLegendFlat.
  ///
  /// In es, this message translates to:
  /// **'Balón pinchado: déjalo caer. Si lo atrapas, pierdes una vida.'**
  String get gameLegendFlat;

  /// No description provided for @gameLegendRed.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta roja: pierdes una vida.'**
  String get gameLegendRed;

  /// No description provided for @gameLegendYellow.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta amarilla: con dos pierdes una vida.'**
  String get gameLegendYellow;

  /// No description provided for @gameLegendBoot.
  ///
  /// In es, this message translates to:
  /// **'Bota de tacos: cae rápido y rebota. Si la atrapas, pierdes una vida.'**
  String get gameLegendBoot;

  /// No description provided for @gameLegendWhistle.
  ///
  /// In es, this message translates to:
  /// **'Silbato: Mutxigol se queda quieto 2 segundos.'**
  String get gameLegendWhistle;

  /// No description provided for @gameCatchFrozen.
  ///
  /// In es, this message translates to:
  /// **'¡Quieto! {seconds} s'**
  String gameCatchFrozen(int seconds);

  /// No description provided for @gameYellowCards.
  ///
  /// In es, this message translates to:
  /// **'Amarillas'**
  String get gameYellowCards;

  /// No description provided for @gamePairsNoShields.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay escudos suficientes para jugar'**
  String get gamePairsNoShields;

  /// No description provided for @gamePairsLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando escudos…'**
  String get gamePairsLoading;

  /// No description provided for @gameFinalTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo: {time}'**
  String gameFinalTime(String time);

  /// No description provided for @gameYourBestTime.
  ///
  /// In es, this message translates to:
  /// **'Tu mejor tiempo: {time}'**
  String gameYourBestTime(String time);

  /// No description provided for @gameAttempts.
  ///
  /// In es, this message translates to:
  /// **'Intentos: {count}'**
  String gameAttempts(int count);

  /// No description provided for @gameModMarks.
  ///
  /// In es, this message translates to:
  /// **'Atrapa {catches} · Cabezazos {heads} · Parejas {pairs}'**
  String gameModMarks(int catches, int heads, String pairs);

  /// No description provided for @nextMatchTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu próximo partido'**
  String get nextMatchTitle;

  /// No description provided for @nextMatchCoachTeam.
  ///
  /// In es, this message translates to:
  /// **'Tu equipo · {team}'**
  String nextMatchCoachTeam(String team);

  /// No description provided for @nextMatchCalledUp.
  ///
  /// In es, this message translates to:
  /// **'Convocado'**
  String get nextMatchCalledUp;

  /// No description provided for @nextMatchCitation.
  ///
  /// In es, this message translates to:
  /// **'Citación {time} en {place}'**
  String nextMatchCitation(String time, String place);

  /// No description provided for @nextMatchCitationNoPlace.
  ///
  /// In es, this message translates to:
  /// **'Citación {time}'**
  String nextMatchCitationNoPlace(String time);

  /// No description provided for @nextMatchKit.
  ///
  /// In es, this message translates to:
  /// **'Equipaje {name}'**
  String nextMatchKit(String name);

  /// No description provided for @nextMatchBackpack.
  ///
  /// In es, this message translates to:
  /// **'En la mochila: {name}'**
  String nextMatchBackpack(String name);

  /// No description provided for @nextMatchInvitedWith.
  ///
  /// In es, this message translates to:
  /// **'Invitado con {team}'**
  String nextMatchInvitedWith(String team);

  /// No description provided for @nextMatchNotCalledUp.
  ///
  /// In es, this message translates to:
  /// **'No convocado'**
  String get nextMatchNotCalledUp;

  /// No description provided for @nextMatchAbsenceJustified.
  ///
  /// In es, this message translates to:
  /// **'Ausencia justificada'**
  String get nextMatchAbsenceJustified;

  /// No description provided for @nextMatchNoCallup.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria aún no publicada'**
  String get nextMatchNoCallup;

  /// No description provided for @nextMatchCallupPublished.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Convocatoria publicada · 1 convocado} other{Convocatoria publicada · {count} convocados}}'**
  String nextMatchCallupPublished(int count);

  /// No description provided for @nextMatchCallupUnpublished.
  ///
  /// In es, this message translates to:
  /// **'Convocatoria sin publicar'**
  String get nextMatchCallupUnpublished;

  /// No description provided for @pendingTitle.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get pendingTitle;

  /// No description provided for @pendingAllDone.
  ///
  /// In es, this message translates to:
  /// **'Todo al día ✓'**
  String get pendingAllDone;

  /// No description provided for @pendingSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todos'**
  String get pendingSeeAll;

  /// No description provided for @matchesFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get matchesFilterAll;

  /// No description provided for @matchesFilterMine.
  ///
  /// In es, this message translates to:
  /// **'Mis equipos'**
  String get matchesFilterMine;

  /// No description provided for @fanZoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Fan Zone'**
  String get fanZoneTitle;

  /// No description provided for @fanZoneSongCard.
  ///
  /// In es, this message translates to:
  /// **'Canción del club'**
  String get fanZoneSongCard;

  /// No description provided for @fanZoneLyrics.
  ///
  /// In es, this message translates to:
  /// **'Letra'**
  String get fanZoneLyrics;

  /// No description provided for @fanZoneListenSpotify.
  ///
  /// In es, this message translates to:
  /// **'Escuchar en Spotify'**
  String get fanZoneListenSpotify;

  /// No description provided for @fanZoneWatchYoutube.
  ///
  /// In es, this message translates to:
  /// **'Ver en YouTube'**
  String get fanZoneWatchYoutube;

  /// No description provided for @fanZoneGamesSection.
  ///
  /// In es, this message translates to:
  /// **'Juegos de Mutxigol'**
  String get fanZoneGamesSection;

  /// No description provided for @fanZonePlaySong.
  ///
  /// In es, this message translates to:
  /// **'Reproducir la canción'**
  String get fanZonePlaySong;

  /// No description provided for @fanZonePauseSong.
  ///
  /// In es, this message translates to:
  /// **'Pausar la canción'**
  String get fanZonePauseSong;

  /// No description provided for @fanZoneLoadingSong.
  ///
  /// In es, this message translates to:
  /// **'Cargando la canción'**
  String get fanZoneLoadingSong;

  /// No description provided for @fanZoneSongPosition.
  ///
  /// In es, this message translates to:
  /// **'Posición de la canción'**
  String get fanZoneSongPosition;

  /// No description provided for @fanZoneSongError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido reproducir la canción'**
  String get fanZoneSongError;

  /// No description provided for @weeklyScheduleCoordinationNote.
  ///
  /// In es, this message translates to:
  /// **'El horario semanal lo gestiona la coordinación. Puedes cancelar un entrenamiento o crear uno suelto.'**
  String get weeklyScheduleCoordinationNote;

  /// No description provided for @looseSessionAddButton.
  ///
  /// In es, this message translates to:
  /// **'Crear entrenamiento suelto'**
  String get looseSessionAddButton;

  /// No description provided for @looseSessionFormTitle.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento suelto'**
  String get looseSessionFormTitle;

  /// No description provided for @looseSessionDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get looseSessionDateLabel;

  /// No description provided for @looseSessionCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento creado.'**
  String get looseSessionCreatedSuccess;

  /// No description provided for @looseSessionHolidayConfirm.
  ///
  /// In es, this message translates to:
  /// **'Es festivo ({name}). ¿Crear el entrenamiento igualmente?'**
  String looseSessionHolidayConfirm(String name);

  /// No description provided for @looseSessionHolidayCreateAnyway.
  ///
  /// In es, this message translates to:
  /// **'Crear igualmente'**
  String get looseSessionHolidayCreateAnyway;

  /// No description provided for @calendarHolidayRow.
  ///
  /// In es, this message translates to:
  /// **'Festivo: {name} ({range})'**
  String calendarHolidayRow(String name, String range);

  /// No description provided for @clubPageHolidays.
  ///
  /// In es, this message translates to:
  /// **'Festivos'**
  String get clubPageHolidays;

  /// No description provided for @clubPageHolidaysDesc.
  ///
  /// In es, this message translates to:
  /// **'Periodos en los que el horario semanal no genera entrenamientos'**
  String get clubPageHolidaysDesc;

  /// No description provided for @holidaysTitle.
  ///
  /// In es, this message translates to:
  /// **'Festivos'**
  String get holidaysTitle;

  /// No description provided for @holidaysEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay periodos festivos en esta temporada.'**
  String get holidaysEmpty;

  /// No description provided for @holidaysAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir festivo'**
  String get holidaysAdd;

  /// No description provided for @holidayDaysCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{{count} día} other{{count} días}}'**
  String holidayDaysCount(num count);

  /// No description provided for @holidayAllClub.
  ///
  /// In es, this message translates to:
  /// **'Todo el club'**
  String get holidayAllClub;

  /// No description provided for @holidayFormTitleNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo festivo'**
  String get holidayFormTitleNew;

  /// No description provided for @holidayFormTitleEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar festivo'**
  String get holidayFormTitleEdit;

  /// No description provided for @holidayNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get holidayNameLabel;

  /// No description provided for @holidayStartLabel.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get holidayStartLabel;

  /// No description provided for @holidayEndLabel.
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get holidayEndLabel;

  /// No description provided for @holidayCategoriesLabel.
  ///
  /// In es, this message translates to:
  /// **'Categorías afectadas'**
  String get holidayCategoriesLabel;

  /// No description provided for @holidayEditTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar festivo'**
  String get holidayEditTooltip;

  /// No description provided for @holidayDeleteTooltip.
  ///
  /// In es, this message translates to:
  /// **'Borrar festivo'**
  String get holidayDeleteTooltip;

  /// No description provided for @holidayDeleteConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar el festivo?'**
  String get holidayDeleteConfirmTitle;

  /// No description provided for @holidayDeleteConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Se volverán a generar los entrenamientos de esas fechas.'**
  String get holidayDeleteConfirmMessage;

  /// No description provided for @holidayNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del festivo.'**
  String get holidayNameRequired;

  /// No description provided for @holidayEndBeforeStart.
  ///
  /// In es, this message translates to:
  /// **'La fecha de fin no puede ser anterior a la de inicio.'**
  String get holidayEndBeforeStart;

  /// No description provided for @holidayTooLong.
  ///
  /// In es, this message translates to:
  /// **'Un festivo no puede durar más de 90 días.'**
  String get holidayTooLong;

  /// No description provided for @holidayNeedsCategory.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos una categoría o activa «Todo el club».'**
  String get holidayNeedsCategory;

  /// No description provided for @holidaySummaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get holidaySummaryTitle;

  /// No description provided for @holidaySummaryRemoved.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{Se ha quitado {count} entrenamiento} other{Se han quitado {count} entrenamientos}}'**
  String holidaySummaryRemoved(num count);

  /// No description provided for @holidaySummaryCancelled.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{({count} cancelado porque tenía asistencia)} other{({count} cancelados porque tenían asistencia)}}'**
  String holidaySummaryCancelled(num count);

  /// No description provided for @holidaySummaryRegenerated.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{Se ha vuelto a generar {count} entrenamiento.} other{Se han vuelto a generar {count} entrenamientos.}}'**
  String holidaySummaryRegenerated(num count);

  /// No description provided for @holidaySummaryNotified.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, one{Se ha avisado a {count} equipo.} other{Se ha avisado a {count} equipos.}}'**
  String holidaySummaryNotified(num count);

  /// No description provided for @holidaySummaryNothing.
  ///
  /// In es, this message translates to:
  /// **'No ha cambiado ningún entrenamiento.'**
  String get holidaySummaryNothing;

  /// No description provided for @matchRivalWithdrawn.
  ///
  /// In es, this message translates to:
  /// **'Rival retirado'**
  String get matchRivalWithdrawn;

  /// No description provided for @statsButton.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get statsButton;

  /// No description provided for @statsPageTitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas de la temporada'**
  String get statsPageTitle;

  /// No description provided for @statsPosition.
  ///
  /// In es, this message translates to:
  /// **'Posición'**
  String get statsPosition;

  /// No description provided for @statsPoints.
  ///
  /// In es, this message translates to:
  /// **'Puntos'**
  String get statsPoints;

  /// No description provided for @statsForm.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get statsForm;

  /// No description provided for @statsLeaders.
  ///
  /// In es, this message translates to:
  /// **'Líderes'**
  String get statsLeaders;

  /// No description provided for @statsGoals.
  ///
  /// In es, this message translates to:
  /// **'Goles'**
  String get statsGoals;

  /// No description provided for @statsMinutes.
  ///
  /// In es, this message translates to:
  /// **'Minutos'**
  String get statsMinutes;

  /// No description provided for @statsCards.
  ///
  /// In es, this message translates to:
  /// **'Tarjetas'**
  String get statsCards;

  /// No description provided for @statsSquad.
  ///
  /// In es, this message translates to:
  /// **'Plantilla'**
  String get statsSquad;

  /// No description provided for @statsSortBy.
  ///
  /// In es, this message translates to:
  /// **'Ordenar por'**
  String get statsSortBy;

  /// No description provided for @statsSortMatches.
  ///
  /// In es, this message translates to:
  /// **'Partidos'**
  String get statsSortMatches;

  /// No description provided for @statsSortNumber.
  ///
  /// In es, this message translates to:
  /// **'Dorsal'**
  String get statsSortNumber;

  /// No description provided for @statsMinShort.
  ///
  /// In es, this message translates to:
  /// **'Min.'**
  String get statsMinShort;

  /// No description provided for @statsYellowShort.
  ///
  /// In es, this message translates to:
  /// **'TA'**
  String get statsYellowShort;

  /// No description provided for @statsRedShort.
  ///
  /// In es, this message translates to:
  /// **'TR'**
  String get statsRedShort;

  /// No description provided for @statsMinutesNote.
  ///
  /// In es, this message translates to:
  /// **'Los minutos no se muestran porque en algunos partidos no se registraron todos los cambios y expulsiones.'**
  String get statsMinutesNote;

  /// No description provided for @statsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay partidos con estadísticas'**
  String get statsEmpty;

  /// No description provided for @statsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las estadísticas'**
  String get statsLoadError;

  /// No description provided for @statsPlayerUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas no disponibles'**
  String get statsPlayerUnavailable;

  /// No description provided for @statsMatchesPlayed.
  ///
  /// In es, this message translates to:
  /// **'Partidos jugados'**
  String get statsMatchesPlayed;

  /// No description provided for @statsStarts.
  ///
  /// In es, this message translates to:
  /// **'Titular'**
  String get statsStarts;

  /// No description provided for @statsSubs.
  ///
  /// In es, this message translates to:
  /// **'Suplente'**
  String get statsSubs;

  /// No description provided for @statsCalledUp.
  ///
  /// In es, this message translates to:
  /// **'Convocatorias'**
  String get statsCalledUp;

  /// No description provided for @statsYellows.
  ///
  /// In es, this message translates to:
  /// **'Amarillas'**
  String get statsYellows;

  /// No description provided for @statsReds.
  ///
  /// In es, this message translates to:
  /// **'Rojas'**
  String get statsReds;

  /// No description provided for @statsRoundByRound.
  ///
  /// In es, this message translates to:
  /// **'Jornada a jornada'**
  String get statsRoundByRound;

  /// No description provided for @statsLegendStarter.
  ///
  /// In es, this message translates to:
  /// **'Titular'**
  String get statsLegendStarter;

  /// No description provided for @statsLegendSubIn.
  ///
  /// In es, this message translates to:
  /// **'Entra de suplente'**
  String get statsLegendSubIn;

  /// No description provided for @statsLegendBench.
  ///
  /// In es, this message translates to:
  /// **'Convocado sin jugar'**
  String get statsLegendBench;

  /// No description provided for @statsLegendNotCalled.
  ///
  /// In es, this message translates to:
  /// **'No convocado'**
  String get statsLegendNotCalled;

  /// No description provided for @statsLegendNoData.
  ///
  /// In es, this message translates to:
  /// **'Sin minutos'**
  String get statsLegendNoData;

  /// No description provided for @statsRound.
  ///
  /// In es, this message translates to:
  /// **'J{n}'**
  String statsRound(int n);

  /// No description provided for @statsHomeCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Líderes del Primer Equipo'**
  String get statsHomeCardTitle;

  /// No description provided for @statsTopScorer.
  ///
  /// In es, this message translates to:
  /// **'Máximo goleador'**
  String get statsTopScorer;

  /// No description provided for @statsLastFive.
  ///
  /// In es, this message translates to:
  /// **'Últimos 5 partidos'**
  String get statsLastFive;

  /// No description provided for @statsCup.
  ///
  /// In es, this message translates to:
  /// **'Copa'**
  String get statsCup;

  /// No description provided for @statsPlayerColumn.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get statsPlayerColumn;

  /// No description provided for @clubPageSchedules.
  ///
  /// In es, this message translates to:
  /// **'Horarios'**
  String get clubPageSchedules;

  /// No description provided for @clubPageSchedulesDesc.
  ///
  /// In es, this message translates to:
  /// **'Horario semanal de entrenamientos de todos los equipos'**
  String get clubPageSchedulesDesc;

  /// No description provided for @schedulesTitle.
  ///
  /// In es, this message translates to:
  /// **'Horarios'**
  String get schedulesTitle;

  /// No description provided for @scheduleEndTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Hora de fin'**
  String get scheduleEndTimeLabel;

  /// No description provided for @scheduleEndTimeClear.
  ///
  /// In es, this message translates to:
  /// **'Quitar hora de fin'**
  String get scheduleEndTimeClear;

  /// No description provided for @scheduleEndTimeAfterStart.
  ///
  /// In es, this message translates to:
  /// **'La hora de fin tiene que ser posterior a la de inicio'**
  String get scheduleEndTimeAfterStart;

  /// No description provided for @scheduleEndTimeTooLong.
  ///
  /// In es, this message translates to:
  /// **'El entrenamiento no puede durar más de 3 horas'**
  String get scheduleEndTimeTooLong;

  /// No description provided for @scheduleOutOfRange.
  ///
  /// In es, this message translates to:
  /// **'Los entrenamientos del horario semanal son entre las 15:00 y las 23:00.'**
  String get scheduleOutOfRange;

  /// No description provided for @timeRangeSemantics.
  ///
  /// In es, this message translates to:
  /// **'de {desde} a {hasta}'**
  String timeRangeSemantics(String desde, String hasta);

  /// No description provided for @schedulesShowInactive.
  ///
  /// In es, this message translates to:
  /// **'Mostrar inactivos'**
  String get schedulesShowInactive;

  /// No description provided for @schedulesInactive.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get schedulesInactive;

  /// No description provided for @schedulesAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir horario'**
  String get schedulesAdd;

  /// No description provided for @schedulesTeamsWithout.
  ///
  /// In es, this message translates to:
  /// **'Equipos sin horario'**
  String get schedulesTeamsWithout;

  /// No description provided for @schedulesAllCategories.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get schedulesAllCategories;

  /// No description provided for @schedulesCategoryLabel.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get schedulesCategoryLabel;

  /// No description provided for @schedulesTeamLabel.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get schedulesTeamLabel;

  /// No description provided for @schedulesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay horarios en esta temporada'**
  String get schedulesEmpty;

  /// No description provided for @schedulesNoneThatDay.
  ///
  /// In es, this message translates to:
  /// **'No hay horarios este día'**
  String get schedulesNoneThatDay;

  /// No description provided for @schedulesSaved.
  ///
  /// In es, this message translates to:
  /// **'Horario guardado. El equipo recibirá el aviso en unos minutos.'**
  String get schedulesSaved;

  /// No description provided for @schedulesDeleted.
  ///
  /// In es, this message translates to:
  /// **'Horario borrado. El equipo recibirá el aviso en unos minutos.'**
  String get schedulesDeleted;

  /// No description provided for @schedulesDayShort1.
  ///
  /// In es, this message translates to:
  /// **'L'**
  String get schedulesDayShort1;

  /// No description provided for @schedulesDayShort2.
  ///
  /// In es, this message translates to:
  /// **'M'**
  String get schedulesDayShort2;

  /// No description provided for @schedulesDayShort3.
  ///
  /// In es, this message translates to:
  /// **'X'**
  String get schedulesDayShort3;

  /// No description provided for @schedulesDayShort4.
  ///
  /// In es, this message translates to:
  /// **'J'**
  String get schedulesDayShort4;

  /// No description provided for @schedulesDayShort5.
  ///
  /// In es, this message translates to:
  /// **'V'**
  String get schedulesDayShort5;

  /// No description provided for @schedulesDayShort6.
  ///
  /// In es, this message translates to:
  /// **'S'**
  String get schedulesDayShort6;

  /// No description provided for @schedulesDayShort7.
  ///
  /// In es, this message translates to:
  /// **'D'**
  String get schedulesDayShort7;

  /// No description provided for @trainingPlaceOther.
  ///
  /// In es, this message translates to:
  /// **'Otro…'**
  String get trainingPlaceOther;

  /// No description provided for @trainingPlaceOtherHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el lugar'**
  String get trainingPlaceOtherHint;

  /// No description provided for @trainingPlaceNone.
  ///
  /// In es, this message translates to:
  /// **'Sin lugar'**
  String get trainingPlaceNone;

  /// No description provided for @trainingNotesLabel.
  ///
  /// In es, this message translates to:
  /// **'Observaciones'**
  String get trainingNotesLabel;

  /// No description provided for @trainingNotesHelpWeekly.
  ///
  /// In es, this message translates to:
  /// **'Se copia a todos los entrenamientos de este horario. Solo lo ve el cuerpo técnico.'**
  String get trainingNotesHelpWeekly;

  /// No description provided for @trainingNotesHelpSession.
  ///
  /// In es, this message translates to:
  /// **'Solo lo ve el cuerpo técnico.'**
  String get trainingNotesHelpSession;

  /// No description provided for @trainingNotesTooLong.
  ///
  /// In es, this message translates to:
  /// **'Las observaciones no pueden pasar de 500 caracteres'**
  String get trainingNotesTooLong;

  /// No description provided for @scheduleGroupFutsal.
  ///
  /// In es, this message translates to:
  /// **'Fútbol Sala'**
  String get scheduleGroupFutsal;

  /// No description provided for @scheduleViewAsGrid.
  ///
  /// In es, this message translates to:
  /// **'Ver como cuadrante'**
  String get scheduleViewAsGrid;

  /// No description provided for @trainingZoneHalf1.
  ///
  /// In es, this message translates to:
  /// **'Mitad 1'**
  String get trainingZoneHalf1;

  /// No description provided for @trainingZoneHalf2.
  ///
  /// In es, this message translates to:
  /// **'Mitad 2'**
  String get trainingZoneHalf2;

  /// No description provided for @scheduleGroupHogar.
  ///
  /// In es, this message translates to:
  /// **'Hogar Provincial'**
  String get scheduleGroupHogar;

  /// No description provided for @scheduleDurationNoEnd.
  ///
  /// In es, this message translates to:
  /// **'sin hora de fin'**
  String get scheduleDurationNoEnd;

  /// No description provided for @trainingZoneNone.
  ///
  /// In es, this message translates to:
  /// **'Sin zona'**
  String get trainingZoneNone;

  /// No description provided for @scheduleGroupNoZone.
  ///
  /// In es, this message translates to:
  /// **'Els Oms · sin zona'**
  String get scheduleGroupNoZone;

  /// No description provided for @scheduleGroupOthers.
  ///
  /// In es, this message translates to:
  /// **'Otros'**
  String get scheduleGroupOthers;

  /// No description provided for @trainingZoneWhole.
  ///
  /// In es, this message translates to:
  /// **'Campo entero'**
  String get trainingZoneWhole;

  /// No description provided for @trainingZoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Zona'**
  String get trainingZoneLabel;

  /// No description provided for @scheduleDurationHours.
  ///
  /// In es, this message translates to:
  /// **'{horas} h'**
  String scheduleDurationHours(int horas);

  /// No description provided for @scheduleDurationHoursMinutes.
  ///
  /// In es, this message translates to:
  /// **'{horas} h {minutos}'**
  String scheduleDurationHoursMinutes(int horas, int minutos);

  /// No description provided for @scheduleDurationMinutes.
  ///
  /// In es, this message translates to:
  /// **'{minutos} min'**
  String scheduleDurationMinutes(int minutos);

  /// No description provided for @bootGreetingChristmas.
  ///
  /// In es, this message translates to:
  /// **'¡Feliz Navidad!'**
  String get bootGreetingChristmas;

  /// No description provided for @bootGreetingNewYear.
  ///
  /// In es, this message translates to:
  /// **'¡Feliz {year}!'**
  String bootGreetingNewYear(String year);

  /// No description provided for @bootGreetingKings.
  ///
  /// In es, this message translates to:
  /// **'¡Felices Reyes!'**
  String get bootGreetingKings;

  /// No description provided for @bootGreetingSummer.
  ///
  /// In es, this message translates to:
  /// **'¡Feliz verano!'**
  String get bootGreetingSummer;

  /// No description provided for @bootGreetingValencianDay.
  ///
  /// In es, this message translates to:
  /// **'¡Feliz 9 d\'Octubre!'**
  String get bootGreetingValencianDay;

  /// No description provided for @bootGreetingMoorsChristians.
  ///
  /// In es, this message translates to:
  /// **'¡Felices Fiestas de Moros y Cristianos!'**
  String get bootGreetingMoorsChristians;

  /// No description provided for @bootGreetingBreastCancer.
  ///
  /// In es, this message translates to:
  /// **'Juntos contra el cáncer de mama'**
  String get bootGreetingBreastCancer;

  /// No description provided for @holidayThemeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tema de la app'**
  String get holidayThemeLabel;

  /// No description provided for @holidayThemeNone.
  ///
  /// In es, this message translates to:
  /// **'Ninguno'**
  String get holidayThemeNone;

  /// No description provided for @holidayThemeChristmas.
  ///
  /// In es, this message translates to:
  /// **'Navidad'**
  String get holidayThemeChristmas;

  /// No description provided for @holidayThemeNewYear.
  ///
  /// In es, this message translates to:
  /// **'Año Nuevo'**
  String get holidayThemeNewYear;

  /// No description provided for @holidayThemeKings.
  ///
  /// In es, this message translates to:
  /// **'Día de Reyes'**
  String get holidayThemeKings;

  /// No description provided for @holidayThemeSummer.
  ///
  /// In es, this message translates to:
  /// **'Verano'**
  String get holidayThemeSummer;

  /// No description provided for @holidayThemeValencianDay.
  ///
  /// In es, this message translates to:
  /// **'Día de la Comunitat Valenciana'**
  String get holidayThemeValencianDay;

  /// No description provided for @holidayThemeMoorsChristians.
  ///
  /// In es, this message translates to:
  /// **'Moros i Cristians'**
  String get holidayThemeMoorsChristians;

  /// No description provided for @holidayThemeBreastCancer.
  ///
  /// In es, this message translates to:
  /// **'Día del cáncer de mama'**
  String get holidayThemeBreastCancer;

  /// No description provided for @holidayOnlyThemeLabel.
  ///
  /// In es, this message translates to:
  /// **'Solo tema (no quita entrenamientos ni avisa)'**
  String get holidayOnlyThemeLabel;

  /// No description provided for @holidayOnlyThemeBadge.
  ///
  /// In es, this message translates to:
  /// **'Solo tema'**
  String get holidayOnlyThemeBadge;

  /// No description provided for @holidayThemeHelp.
  ///
  /// In es, this message translates to:
  /// **'Mientras dure el periodo, la pantalla de arranque de la app lleva adornos de esa época. Activa \"Solo tema\" para fechas en las que se entrena con normalidad.'**
  String get holidayThemeHelp;

  /// No description provided for @holidayOnlyThemeSaved.
  ///
  /// In es, this message translates to:
  /// **'Periodo guardado. No cambia ningún entrenamiento.'**
  String get holidayOnlyThemeSaved;

  /// No description provided for @matchStatusSuspended.
  ///
  /// In es, this message translates to:
  /// **'Suspendido'**
  String get matchStatusSuspended;

  /// No description provided for @matchSuspendedPendingDate.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de nueva fecha'**
  String get matchSuspendedPendingDate;

  /// No description provided for @matchModePlayed.
  ///
  /// In es, this message translates to:
  /// **'Jugado'**
  String get matchModePlayed;

  /// No description provided for @matchModeSuspended.
  ///
  /// In es, this message translates to:
  /// **'Suspendido'**
  String get matchModeSuspended;

  /// No description provided for @matchSuspendReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivo (opcional)'**
  String get matchSuspendReasonLabel;

  /// No description provided for @matchSuspendReasonHelp.
  ///
  /// In es, this message translates to:
  /// **'Lo verá todo el mundo. No pongas nombres ni datos personales.'**
  String get matchSuspendReasonHelp;

  /// No description provided for @matchSuspendNotifyLabel.
  ///
  /// In es, this message translates to:
  /// **'Avisar al equipo'**
  String get matchSuspendNotifyLabel;

  /// No description provided for @matchSuspendNotifyHelp.
  ///
  /// In es, this message translates to:
  /// **'Jugadores, familias y cuerpo técnico recibirán una notificación.'**
  String get matchSuspendNotifyHelp;

  /// No description provided for @matchSuspendButton.
  ///
  /// In es, this message translates to:
  /// **'Marcar como suspendido'**
  String get matchSuspendButton;

  /// No description provided for @matchSuspendedSaved.
  ///
  /// In es, this message translates to:
  /// **'Partido marcado como suspendido.'**
  String get matchSuspendedSaved;

  /// No description provided for @matchSuspendRemoveButton.
  ///
  /// In es, this message translates to:
  /// **'Quitar suspensión'**
  String get matchSuspendRemoveButton;

  /// No description provided for @matchSuspendRemoved.
  ///
  /// In es, this message translates to:
  /// **'Suspensión quitada.'**
  String get matchSuspendRemoved;

  /// No description provided for @matchSuspendDiscardTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Descartar los goles?'**
  String get matchSuspendDiscardTitle;

  /// No description provided for @matchSuspendDiscardMessage.
  ///
  /// In es, this message translates to:
  /// **'Si marcas el partido como suspendido se perderán los goles que has escrito y no has guardado.'**
  String get matchSuspendDiscardMessage;

  /// No description provided for @matchSuspendDiscardConfirm.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get matchSuspendDiscardConfirm;

  /// No description provided for @matchSuspendMenuAction.
  ///
  /// In es, this message translates to:
  /// **'Suspender partido'**
  String get matchSuspendMenuAction;

  /// No description provided for @matchSuspendDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Suspender partido'**
  String get matchSuspendDialogTitle;

  /// No description provided for @matchSuspendChangeDateWarning.
  ///
  /// In es, this message translates to:
  /// **'Al cambiar la fecha, el partido dejará de estar suspendido.'**
  String get matchSuspendChangeDateWarning;

  /// No description provided for @matchSuspendedShareLabel.
  ///
  /// In es, this message translates to:
  /// **'SUSPENDIDO'**
  String get matchSuspendedShareLabel;

  /// No description provided for @weekendSuspended.
  ///
  /// In es, this message translates to:
  /// **'Suspendidos'**
  String get weekendSuspended;

  /// No description provided for @clubPageThemes.
  ///
  /// In es, this message translates to:
  /// **'Temas'**
  String get clubPageThemes;

  /// No description provided for @clubPageThemesDesc.
  ///
  /// In es, this message translates to:
  /// **'Adornos de la pantalla de arranque por fechas'**
  String get clubPageThemesDesc;

  /// No description provided for @themesTitle.
  ///
  /// In es, this message translates to:
  /// **'Temas de la app'**
  String get themesTitle;

  /// No description provided for @themesTodayActive.
  ///
  /// In es, this message translates to:
  /// **'Tema de la app hoy: {nombre}'**
  String themesTodayActive(Object nombre);

  /// No description provided for @themesTodayNone.
  ///
  /// In es, this message translates to:
  /// **'Tema de la app hoy: ninguno'**
  String get themesTodayNone;

  /// No description provided for @themesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay temas. Crea uno para que la pantalla de arranque lleve adornos en unas fechas.'**
  String get themesEmpty;

  /// No description provided for @themesAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir tema'**
  String get themesAdd;

  /// No description provided for @themeStateActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get themeStateActive;

  /// No description provided for @themeStateNext.
  ///
  /// In es, this message translates to:
  /// **'Próximo'**
  String get themeStateNext;

  /// No description provided for @themeStatePast.
  ///
  /// In es, this message translates to:
  /// **'Pasado'**
  String get themeStatePast;

  /// No description provided for @themeHiddenBadge.
  ///
  /// In es, this message translates to:
  /// **'Oculto por otro tema'**
  String get themeHiddenBadge;

  /// No description provided for @themeWinsToday.
  ///
  /// In es, this message translates to:
  /// **'Se ve hoy'**
  String get themeWinsToday;

  /// No description provided for @themeFormTitleNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo tema'**
  String get themeFormTitleNew;

  /// No description provided for @themeFormTitleEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar tema'**
  String get themeFormTitleEdit;

  /// No description provided for @themeNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get themeNameLabel;

  /// No description provided for @themeNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del tema.'**
  String get themeNameRequired;

  /// No description provided for @themeSelectLabel.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get themeSelectLabel;

  /// No description provided for @themeSelectRequired.
  ///
  /// In es, this message translates to:
  /// **'Elige un tema.'**
  String get themeSelectRequired;

  /// No description provided for @themeOverlap.
  ///
  /// In es, this message translates to:
  /// **'Se solapa con \"{nombre}\". Esos días se verá el que empieza más tarde.'**
  String themeOverlap(Object nombre);

  /// No description provided for @themePreview.
  ///
  /// In es, this message translates to:
  /// **'Vista previa'**
  String get themePreview;

  /// No description provided for @themeEditTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar tema'**
  String get themeEditTooltip;

  /// No description provided for @themeDeleteTooltip.
  ///
  /// In es, this message translates to:
  /// **'Borrar tema'**
  String get themeDeleteTooltip;

  /// No description provided for @themeDeleteConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar el tema?'**
  String get themeDeleteConfirmTitle;

  /// No description provided for @themeDeleteConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'La pantalla de arranque dejará de llevar esos adornos en esas fechas.'**
  String get themeDeleteConfirmMessage;

  /// No description provided for @themeSaved.
  ///
  /// In es, this message translates to:
  /// **'Tema guardado.'**
  String get themeSaved;

  /// No description provided for @themeDeleted.
  ///
  /// In es, this message translates to:
  /// **'Tema borrado.'**
  String get themeDeleted;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ca', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
