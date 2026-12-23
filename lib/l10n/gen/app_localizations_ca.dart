// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get navHome => 'Inici';

  @override
  String get navMatches => 'Partits';

  @override
  String get navStore => 'Botiga';

  @override
  String get navClub => 'Club';

  @override
  String get retry => 'Torna-ho a intentar';

  @override
  String get linkOpenError => 'No s\'ha pogut obrir l\'enllaç';

  @override
  String get homeNotificationsTooltip => 'Notificacions';

  @override
  String get homeAreaClub => 'Àrea Club';

  @override
  String get homeLatestNews => 'Darreres notícies';

  @override
  String get homeOurSponsors => 'Els nostres patrocinadors';

  @override
  String get homeSponsorsHint =>
      'Prem en un patrocinador per a conéixer-ne més.';

  @override
  String get homeNewsLoadError => 'No s\'han pogut carregar les notícies.';

  @override
  String get homeNoNewsAvailable => 'No hi ha notícies disponibles.';

  @override
  String get homeMatchLoadError => 'No s\'ha pogut carregar el partit.';

  @override
  String get matchUpcoming => 'PRÒXIM PARTIT';

  @override
  String get matchUpcomingFirstTeam => 'PRÒXIM PARTIT PRIMER EQUIP';

  @override
  String get matchLastResult => 'ÚLTIM RESULTAT';

  @override
  String get matchLastResultFirstTeam => 'ÚLTIM RESULTAT PRIMER EQUIP';

  @override
  String get matchVs => 'VS';

  @override
  String get matchNoMatch => 'SENSE PARTIT';

  @override
  String get matchNoMatchFirstTeam => 'SENSE PARTIT PRIMER EQUIP';

  @override
  String get matchNoMatchThisRound => 'No hi ha partit esta jornada';

  @override
  String get matchTeamHasNoMatch => 'No té partit';

  @override
  String get matchTeamRests => 'Descansa';

  @override
  String get matchesCalendarTitle => 'CALENDARI';

  @override
  String get matchesCalendarSubtitle =>
      'Partits i resultats dels nostres equips';

  @override
  String get matchesNoMatchesAvailable => 'No hi ha partits disponibles.';

  @override
  String get matchesLoadError => 'No s\'han pogut carregar els partits.';

  @override
  String get matchesNoCategory => 'Sense categoria';

  @override
  String get matchesResult => 'RESULTAT';

  @override
  String get matchesRestsThisRound => 'Descansa esta jornada';

  @override
  String get newsTitle => 'Notícies';

  @override
  String get newsDetailTitle => 'Notícia';

  @override
  String get newsLoadMore => 'Carregar més notícies';

  @override
  String get newsLoadMoreError => 'No s\'han pogut carregar més notícies.';

  @override
  String get storeTitle => 'Botiga';

  @override
  String get storeHeroKicker => 'MUTXAMEL C.F.';

  @override
  String get storeHeroTitle => 'Vesteix els colors';

  @override
  String get storeHeroSubtitle =>
      'La nova col·lecció del club ja està ací. Tria la teua peça, selecciona les teues talles i fes-nos arribar la teua comanda.';

  @override
  String get storeProductShirtTitle => 'Samarreta oficial';

  @override
  String get storeProductShirtDescription =>
      'L\'essència del Mutxamel C.F., un any més, vestida de blau. La nostra primera equipació combina la tradició i la identitat del club amb un disseny modern.';

  @override
  String get storeProductSecondKitTitle => 'Segona equipació';

  @override
  String get storeProductSecondKitDescription =>
      'Molt més que una samarreta. La nostra segona equipació, de color rosa, naix d\'una col·laboració molt especial amb l\'Associació Espanyola Contra el Càncer, unint esport, compromís i solidaritat.';

  @override
  String get storeProductSecondKitNote =>
      'Col·laboració amb l\'Associació Espanyola Contra el Càncer';

  @override
  String get storeUnits => 'Unitats';

  @override
  String storeSizeUnitLabel(int n) {
    return 'Talla unitat $n';
  }

  @override
  String get storeSizeGuideTitle => 'Guia de talles';

  @override
  String get storeSizeGuideHint =>
      'Mesura una peça que et quede bé i compara-la amb estes mesures aproximades.';

  @override
  String get storeSizeGuideSize => 'Talla';

  @override
  String get storeSizeGuideChest => 'Pit (cm)';

  @override
  String get storeSizeGuideLength => 'Llarg (cm)';

  @override
  String get storeCustomerDataTitle => 'Les teues dades';

  @override
  String get storeCustomerDataHint =>
      'T\'escriurem per a confirmar disponibilitat i forma de pagament.';

  @override
  String get storeFullNameLabel => 'Nom i cognoms';

  @override
  String get storePhoneLabel => 'Telèfon (opcional)';

  @override
  String get storeEmailLabel => 'Correu electrònic';

  @override
  String get storePrivacyAcceptPrefix =>
      'Accepte el tractament de les meues dades segons la ';

  @override
  String get storePrivacyPolicyLink => 'política de privacitat';

  @override
  String get storeCreateOrderButton => 'CREAR COMANDA';

  @override
  String get storeSendingButton => 'Enviant...';

  @override
  String get storeErrorEnterName => 'Introdueix el teu nom i cognoms.';

  @override
  String get storeErrorInvalidEmail => 'Introdueix un correu electrònic vàlid.';

  @override
  String get storeErrorAcceptPrivacy =>
      'Has d\'acceptar la política de privacitat.';

  @override
  String storeErrorSelectSizeForProduct(String producto) {
    return 'Selecciona la talla de cada unitat de \"$producto\".';
  }

  @override
  String get storeErrorSelectAtLeastOne =>
      'Selecciona almenys una peça i les seues unitats.';

  @override
  String get storeOrderSentMessage =>
      'Comanda enviada. Ens posarem en contacte amb tu per a confirmar el pagament i la recollida/enviament.';

  @override
  String get clubTitle => 'Club';

  @override
  String get clubFullName => 'Mutxamel Club de Futbol';

  @override
  String get clubTagline => 'On estem i com contactar amb el club';

  @override
  String get clubSettingsTooltip => 'Ajustos';

  @override
  String get clubWhereWeAre => 'On estem';

  @override
  String get clubAddress => 'Adreça';

  @override
  String get clubWebsite => 'Pàgina web';

  @override
  String get clubPhone => 'Telèfon';

  @override
  String get clubEmail => 'Correu electrònic';

  @override
  String get clubFollowUs => 'Segueix-nos';

  @override
  String get clubViewOnGoogleMaps => 'Veure a Google Maps';

  @override
  String clubCopyright(int year) {
    return '© $year Mutxamel Club de Futbol';
  }

  @override
  String get settingsTitle => 'Ajustos';

  @override
  String get settingsSectionNotifications => 'Notificacions';

  @override
  String get settingsSectionApplication => 'Aplicació';

  @override
  String get settingsNotifAnonymousHint =>
      'Activa-les encara que no tingues un compte al club.';

  @override
  String get settingsNotifNewsAnon => 'Notícies';

  @override
  String get settingsNotifNewsAnonSubtitle => 'Rebre avisos de notícies noves';

  @override
  String get settingsNotifTopicsError =>
      'No s\'han pogut activar els avisos ara. Es tornarà a intentar en obrir l\'app.';

  @override
  String get settingsNotifResultsFirstTeam =>
      'Resultats en directe del primer equip';

  @override
  String get settingsNotifResultsFirstTeamSubtitle =>
      'Avisos de gols i resultats en directe';

  @override
  String get settingsPreferencesLoadError =>
      'No s\'han pogut carregar les preferències';

  @override
  String get settingsPreferenceSaveError =>
      'No s\'ha pogut guardar la preferència';

  @override
  String get settingsNotifGeneral => 'Notificacions';

  @override
  String get settingsNotifGeneralSubtitleOn => 'Rebre notificacions del club';

  @override
  String get settingsNotifGeneralSubtitleOff => 'No rebre notificacions';

  @override
  String get settingsNotifNews => 'Notícies';

  @override
  String get settingsNotifNewsSubtitle => 'Rebre avisos sobre notícies noves';

  @override
  String get settingsNotifMessages => 'Missatges';

  @override
  String get settingsNotifMessagesSubtitle => 'Rebre avisos de missatges nous';

  @override
  String get settingsNotifResults => 'Resultats';

  @override
  String get settingsNotifResultsSubtitle => 'Rebre avisos sobre resultats';

  @override
  String get settingsAppearance => 'Aparença';

  @override
  String get settingsAppearanceSubtitle => 'Tria com vols veure l\'aplicació';

  @override
  String get settingsThemeAuto => 'Automàtic';

  @override
  String get settingsThemeLight => 'Clar';

  @override
  String get settingsThemeDark => 'Fosc';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSubtitle => 'Tria l\'idioma de l\'aplicació';

  @override
  String get settingsLanguageSpanish => 'Castellà';

  @override
  String get settingsLanguageValencian => 'Valencià';

  @override
  String get settingsLanguageEnglish => 'Anglès';

  @override
  String get settingsAboutApp => 'Sobre Mutxamel C.F.';

  @override
  String get settingsAboutAppSubtitle => 'Informació de l\'aplicació';

  @override
  String get loginHeading => 'Accés a l\'Àrea Club';

  @override
  String get loginSubtitle => 'Introdueix les teues dades per a accedir';

  @override
  String get loginEmailRequired => 'Introdueix el teu correu electrònic';

  @override
  String get loginEmailInvalid => 'Introdueix un correu electrònic vàlid';

  @override
  String get loginPasswordLabel => 'Contrasenya';

  @override
  String get loginPasswordRequired => 'Introdueix la teua contrasenya';

  @override
  String get loginButton => 'Inicia sessió';

  @override
  String get activateAccountButton => 'Activa el compte';

  @override
  String get clubPageDefaultMember => 'Membre del club';

  @override
  String get clubPageSectionClub => 'Club';

  @override
  String get clubPageMyPlayers => 'Els meus jugadors';

  @override
  String get clubPageMyPlayersDesc => 'Jugadors vinculats al teu compte';

  @override
  String get clubPageFees => 'Quotes';

  @override
  String get clubPageFeesDesc => 'Quotes dels teus jugadors i el seu estat';

  @override
  String get clubPageFeesComingSoonDesc => 'Prompte disponible';

  @override
  String get clubPageFeesComingSoonMessage =>
      'Estem treballant en esta funcionalitat. Estarà operativa pròximament.';

  @override
  String get clubPageMyTeams => 'Els meus equips';

  @override
  String get clubPageMyTeamsDesc =>
      'Equips vinculats a la teua activitat al club';

  @override
  String get clubPageMyMatches => 'Els meus partits';

  @override
  String get clubPageMyMatchesDesc => 'Pròxims partits i resultats';

  @override
  String get clubPageCalendar => 'Calendari';

  @override
  String get clubPageCalendarDesc =>
      'La teua agenda: entrenaments i partits dels teus equips';

  @override
  String get clubPageLiveMatch => 'Partit en directe';

  @override
  String get clubPageLiveMatchDesc => 'Avisos en directe del primer equip';

  @override
  String get clubPageSocialImages => 'Imatges per a xarxes';

  @override
  String get clubPageSocialImagesDesc =>
      'Prèvia, resultats i cartells del Primer Equip i del Filial';

  @override
  String get clubPageCommunications => 'Comunicacions';

  @override
  String get clubPageCommunicationsDesc => 'Avisos i comunicacions del club';

  @override
  String get clubPageSectionAccount => 'El meu compte';

  @override
  String get clubSectionPlayer => 'Jugador';

  @override
  String get clubSectionFamily => 'Família';

  @override
  String get clubSectionCoach => 'Entrenador';

  @override
  String get clubSectionCoordination => 'Coordinació';

  @override
  String get clubSectionAdministration => 'Administració';

  @override
  String get clubSectionBroadcast => 'Directe i XXSS';

  @override
  String get clubPageMyProfile => 'El meu perfil';

  @override
  String get clubPageMyProfileDesc =>
      'Les teues dades personals i configuració';

  @override
  String get clubPageLogout => 'Tanca la sessió';

  @override
  String aboutVersionText(String version) {
    return 'Versió $version';
  }

  @override
  String aboutVersionTextWithBuild(String version, String build) {
    return 'Versió $version ($build)';
  }

  @override
  String get aboutSectionClub => 'El club';

  @override
  String get aboutClubDescription =>
      'L\'aplicació oficial del Mutxamel Club de Futbol et manté al dia de convocatòries, entrenaments, resultats i comunicacions del club, estigues on estigues.';

  @override
  String get aboutSectionContact => 'Contacte';

  @override
  String get aboutSectionLegal => 'Legal';

  @override
  String get aboutPrivacyPolicy => 'Política de privacitat';

  @override
  String get aboutPrivacyPolicySubtitle => 'Com tractem les teues dades';

  @override
  String get aboutThirdPartyLicenses => 'Llicències de tercers';

  @override
  String get aboutThirdPartyLicensesSubtitle =>
      'Programari lliure utilitzat en l\'aplicació';

  @override
  String get aboutAppTagline => 'Aplicació oficial del Mutxamel Club de Futbol';

  @override
  String get mailAppOpenError => 'No es pot obrir l\'aplicació de correu';

  @override
  String get profileLoadError => 'No s\'ha pogut carregar el perfil.';

  @override
  String get defaultUser => 'Usuari';

  @override
  String get profileSectionMyData => 'Les meues dades';

  @override
  String get profileSectionSettings => 'Configuració';

  @override
  String get profileSettingsSubtitle => 'Notificacions, aparença i aplicació';

  @override
  String get profileRole => 'Rol';

  @override
  String get roleFamiliar => 'Familiar';

  @override
  String get roleJugador => 'Jugador';

  @override
  String get roleEntrenador => 'Entrenador';

  @override
  String get roleCoordinador => 'Coordinador';

  @override
  String get roleRetransmision => 'Retransmissió';

  @override
  String get roleRrss => 'Xarxes socials';

  @override
  String get roleAdministrador => 'Administrador';

  @override
  String get roleSocio => 'Soci';

  @override
  String get noPlayersLinked => 'No tens jugadors vinculats al teu compte.';

  @override
  String playersLinkedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadors vinculats',
      one: '$count jugador vinculat',
    );
    return '$_temp0';
  }

  @override
  String get fieldTeam => 'Equip';

  @override
  String get playerNoTeamThisSeason => 'Sense equip esta temporada';

  @override
  String get fieldSport => 'Esport';

  @override
  String get sportFootball => 'Futbol';

  @override
  String get fieldDorsal => 'Dorsal';

  @override
  String get fieldPosition => 'Posició';

  @override
  String get playerEditTooltip => 'Editar dorsal i posició';

  @override
  String get playerDorsalInvalid => 'El dorsal ha d\'estar entre 1 i 99';

  @override
  String get playerDataUpdated => 'Dades del jugador actualitzades';

  @override
  String get playerPositionNone => 'Sense posició';

  @override
  String get settingsCrashReports => 'Enviar informes d\'errors';

  @override
  String get settingsCrashReportsSubtitle =>
      'Si l\'app es tanca de manera inesperada, s\'envia un informe tècnic sense dades personals per a poder corregir-ho.';

  @override
  String get notifPromptTitle => 'No et perdes res del Mutxamel C.F.';

  @override
  String get notifPromptBenefitGoals => 'Gols i resultats al moment';

  @override
  String get notifPromptBenefitCallups => 'Convocatòries i canvis d\'horari';

  @override
  String get notifPromptBenefitNews => 'Notícies i avisos del club';

  @override
  String get notifPromptEnable => 'Activar notificacions';

  @override
  String get notifPromptNotNow => 'Ara no';

  @override
  String get notifDeniedTitle => 'Notificacions desactivades';

  @override
  String get notifDeniedBody =>
      'Per a rebre els avisos del club, activa-les en els ajustos del teu dispositiu.';

  @override
  String get openSettingsAction => 'Obrir ajustos';

  @override
  String get welcomeLanguageTitle => 'Tria el teu idioma';

  @override
  String get welcomeLanguageSubtitle => 'Podràs canviar-lo després en Ajustos.';

  @override
  String get welcomeContinue => 'Continuar';

  @override
  String get welcomeSkip => 'Saltar';

  @override
  String welcomeStepOf(int current, int total) {
    return 'Pas $current de $total';
  }

  @override
  String get welcomeSwitchResults => 'Resultats';

  @override
  String get welcomeSwitchNews => 'Notícies';

  @override
  String get calendarAddButton => 'Afegir al meu calendari';

  @override
  String get calendarAddDenied =>
      'No s\'ha afegit l\'esdeveniment. Si no vas donar permís al calendari, pots activar-lo en els ajustos.';

  @override
  String get calendarAddError =>
      'No s\'ha pogut afegir el partit al calendari.';

  @override
  String calendarNoteRound(int round) {
    return 'Jornada $round';
  }

  @override
  String calendarNoteMeetTime(String time) {
    return 'Hora de citació: $time';
  }

  @override
  String calendarNoteMeetPlace(String place) {
    return 'Lloc de citació: $place';
  }

  @override
  String calendarNoteKit(String kit) {
    return 'Equipació: $kit';
  }

  @override
  String get playerPositionLegacyHint =>
      'Aquest text no és de la llista: en guardar s\'eliminarà si no tries una posició.';

  @override
  String playerPositionCurrent(String text) {
    return '$text (actual)';
  }

  @override
  String get positionPORTERO => 'Porter';

  @override
  String get positionDEFENSA => 'Defensa';

  @override
  String get positionCENTROCAMPISTA => 'Centrecampista';

  @override
  String get positionEXTREMO => 'Extrem';

  @override
  String get positionDELANTERO => 'Davanter';

  @override
  String get allTeamsTitle => 'Tots els equips';

  @override
  String get noTeamsAvailable => 'No hi ha equips disponibles.';

  @override
  String get noTeamsAssociated => 'No tens equips associats.';

  @override
  String get playerCountLabel => 'Nombre de jugadors';

  @override
  String get teamsLoadError => 'No s\'han pogut carregar els equips.';

  @override
  String get markAllReadTooltip => 'Marca-les totes com a llegides';

  @override
  String get notificationsLoadError =>
      'No s\'han pogut carregar les notificacions.';

  @override
  String get noNotifications => 'No tens notificacions.';

  @override
  String get notificationsSignedOutMessage =>
      'Inicia sessió a l\'Àrea Club per a veure els teus avisos personals (convocatòries, missatges…)';

  @override
  String get notificationsPublicHint =>
      'Els avisos de notícies i resultats s\'activen a Club → Ajustos';

  @override
  String get notificationsOpenSettings => 'Anar a Ajustos';

  @override
  String get loginForgotPassword => 'Has oblidat la teua contrasenya?';

  @override
  String get recoverTitle => 'Recuperar contrasenya';

  @override
  String get recoverSubtitle =>
      'T\'enviarem un codi per email perquè triïs una contrasenya nova.';

  @override
  String get recoverSendCode => 'Enviar codi';

  @override
  String get recoverCodeSent =>
      'Si l\'email té un compte al club, rebràs un codi en uns minuts. Revisa també la carpeta de correu brossa.';

  @override
  String get recoverResetHeading => 'Tria la teua nova contrasenya';

  @override
  String get recoverChangePassword => 'Canviar contrasenya';

  @override
  String get recoverResend => 'Reenviar codi';

  @override
  String recoverResendIn(String time) {
    return 'Reenviar codi ($time)';
  }

  @override
  String get recoverPasswordChanged => 'Contrasenya canviada';

  @override
  String get recoverCodeInvalid => 'Codi incorrecte o caducat';

  @override
  String get recoverTooManyAttempts =>
      'Massa intents. Espera uns minuts i torna-ho a provar.';

  @override
  String get recoverChangedLoginHint =>
      'La teua contrasenya s\'ha canviat. Entra amb la contrasenya nova.';

  @override
  String get recoverNotActivated =>
      'Encara no has activat el teu compte? Usa el codi a';

  @override
  String get markAllReadError =>
      'No s\'han pogut marcar les notificacions com a llegides.';

  @override
  String todayAt(String time) {
    return 'Hui, $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'Ahir, $time';
  }

  @override
  String get noFeesRegistered =>
      'No hi ha quotes registrades per als teus jugadors.';

  @override
  String playersCountSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadors',
      one: '$count jugador',
    );
    return '$_temp0';
  }

  @override
  String feesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quotes',
      one: '$count quota',
    );
    return '$_temp0';
  }

  @override
  String get feesAllPaidSuffix => ' · totes pagades';

  @override
  String feesPendingSuffix(int pending) {
    return ' · $pending per pagar';
  }

  @override
  String get noPaymentRegistered =>
      'Esta quota encara no té cap pagament registrat.';

  @override
  String get close => 'Tanca';

  @override
  String get noDateRegistered => 'Sense data registrada';

  @override
  String get methodNotIndicated => 'Mètode no indicat';

  @override
  String get feeStatusOverdue => 'Vençuda';

  @override
  String get feeStatusPaid => 'Pagada';

  @override
  String get feeStatusPartial => 'Pagament parcial';

  @override
  String get feeStatusPending => 'Pendent';

  @override
  String get chatDefaultTitle => 'Xat';

  @override
  String get chatNoMessages => 'Encara no hi ha missatges. Escriu el primer.';

  @override
  String get chatMessageHint => 'Escriu un missatge...';

  @override
  String get tabConversations => 'Converses';

  @override
  String get tabReceived => 'Rebudes';

  @override
  String get tabSent => 'Enviades';

  @override
  String get newButton => 'Nova';

  @override
  String get noConversations => 'No tens converses';

  @override
  String get noConversationsSubtitle =>
      'Ací apareixeran els teus xats privats.';

  @override
  String get noCommunicationsReceived => 'No tens comunicacions';

  @override
  String get noCommunicationsReceivedSubtitleGlobal =>
      'Ací apareixeran les comunicacions del club.';

  @override
  String get noCommunicationsReceivedSubtitleTeam =>
      'Ací apareixeran les comunicacions dels teus equips.';

  @override
  String get noCommunicationsSent => 'No has enviat comunicacions';

  @override
  String get noCommunicationsSentSubtitle =>
      'Ací apareixeran les comunicacions que hages enviat.';

  @override
  String get splashTagline => 'L\'app oficial del club';

  @override
  String get activateHeading => 'Activa el teu compte';

  @override
  String get activateSubtitle =>
      'Introdueix el teu correu electrònic i el codi de 6 dígits que t\'ha enviat el club per correu, i tria la teua contrasenya d\'accés.';

  @override
  String get codeLabel => 'Codi de 6 dígits';

  @override
  String get codeRequired => 'Introdueix el codi que t\'hem enviat per correu';

  @override
  String get codeLength => 'El codi ha de tindre 6 dígits';

  @override
  String get newPasswordLabel => 'Contrasenya nova';

  @override
  String get passwordChooseRequired => 'Tria una contrasenya';

  @override
  String get passwordMinLength => 'Ha de tindre almenys 8 caràcters';

  @override
  String get repeatPasswordLabel => 'Repeteix la contrasenya';

  @override
  String get passwordsDontMatch => 'Les contrasenyes no coincideixen';

  @override
  String get activateAndEnterButton => 'Activa i entra';

  @override
  String get commDetailTitle => 'Comunicació';

  @override
  String get commLoadError => 'No s\'ha pogut carregar la comunicació.';

  @override
  String get commNewTitle => 'Nova comunicació';

  @override
  String get commSelectRecipientError => 'Selecciona a qui vols escriure.';

  @override
  String get commSelectTeamError => 'Selecciona almenys un equip.';

  @override
  String get commSelectCategoryError => 'Selecciona almenys una categoria.';

  @override
  String get commSelectRecipientPersonError => 'Selecciona un destinatari.';

  @override
  String get commSelectAll => 'Marcar totes';

  @override
  String get commDeselectAll => 'Desmarcar totes';

  @override
  String get commImagesTitle => 'Imatges';

  @override
  String get commAddImage => 'Afegir imatge';

  @override
  String get commMaxImages => 'Màxim 3 imatges';

  @override
  String get commImagesHint =>
      'Fins a 3 imatges. Mantén premuda una i arrossega-la per canviar l\'ordre.';

  @override
  String get commRemoveImage => 'Llevar la imatge';

  @override
  String commImageUnreadable(String nombre) {
    return 'No s\'ha pogut llegir $nombre: s\'ha llevat.';
  }

  @override
  String commImageTooLarge(String nombre) {
    return '$nombre pesa més de 8 MB fins i tot reduïda: no s\'afig.';
  }

  @override
  String get commImageClose => 'Tancar';

  @override
  String get commPreparingImages => 'Preparant imatges…';

  @override
  String get commCreatedSuccess => 'Comunicació creada correctament.';

  @override
  String commCreateError(String error) {
    return 'No s\'ha pogut crear la comunicació: $error';
  }

  @override
  String get titleLabel => 'Títol';

  @override
  String get titleHint => 'Escriu el títol';

  @override
  String get titleRequired => 'El títol és obligatori.';

  @override
  String get messageLabel => 'Missatge';

  @override
  String get messageHint => 'Escriu el contingut de la comunicació';

  @override
  String get messageRequired => 'El missatge és obligatori.';

  @override
  String get recipientsTitle => 'Destinataris';

  @override
  String get teamsSegment => 'Equips';

  @override
  String get categoriesSegment => 'Categories';

  @override
  String get privateSegment => 'Privat';

  @override
  String get noRecipientsAvailable =>
      'No tens cap destinatari disponible per a escriure una comunicació.';

  @override
  String get chooseTeamsHint => 'Tria un o diversos equips.';

  @override
  String get chooseCategoriesHint => 'Tria una o diverses categories.';

  @override
  String get choosePrivateRecipientHint =>
      'Tria una única persona; el missatge serà privat només per a ella.';

  @override
  String get searchRecipientLabel => 'Cercar destinatari';

  @override
  String get searchRecipientHint => 'Nom o cognoms';

  @override
  String get noRecipientsFound => 'No s\'han trobat destinataris.';

  @override
  String get savingButton => 'Guardant...';

  @override
  String get saveCommunicationButton => 'Guardar comunicació';

  @override
  String get recipientsLoadError =>
      'No s\'han pogut carregar els destinataris.';

  @override
  String get liveMatchTitle => 'Partit en directe';

  @override
  String get liveMatchWarning =>
      'Cada botó envia un avís en directe a tots els usuaris de l\'app. Pots desfer l\'últim avís durant 2 minuts; passat aquest temps ja no es pot.';

  @override
  String get liveEventKickoff => 'Inici de partit';

  @override
  String get liveConfirmKickoff => 'Avisar que comença el partit?';

  @override
  String get liveEventGoalAgainst => 'Gol en contra';

  @override
  String get liveConfirmGoalAgainst => 'Avisar d\'un gol en contra?';

  @override
  String get liveEventHalftime => 'Descans';

  @override
  String get liveConfirmHalftime => 'Avisar del descans?';

  @override
  String get liveEventSecondHalf => 'Segona part';

  @override
  String get liveConfirmSecondHalf => 'Avisar de l\'inici de la segona part?';

  @override
  String get liveEventFulltime => 'Final de partit';

  @override
  String get liveConfirmFulltime => 'Avisar que ha finalitzat el partit?';

  @override
  String get liveLineupButton => 'Alineació';

  @override
  String get liveGoalForButton => 'Gol a favor';

  @override
  String get cancel => 'Cancel·la';

  @override
  String get send => 'Envia';

  @override
  String get liveStartingLineupLabel => 'Onze inicial';

  @override
  String get liveSubstitutesLabel => 'Suplents';

  @override
  String get liveLineupSentMessage => 'Alineació enviada.';

  @override
  String get liveEnterGoalAuthorError => 'Escriu l\'autor del gol.';

  @override
  String get liveGoalSentMessage => 'Gol enviat.';

  @override
  String get liveNoMatchesToday => 'No hi ha cap partit del Primer Equip avui';

  @override
  String get liveChooseMatch => 'Tria el partit que retransmetràs';

  @override
  String get liveMatchHome => 'Local';

  @override
  String get liveMatchAway => 'Visitant';

  @override
  String get liveChangeMatch => 'Canviar de partit';

  @override
  String get liveLoadError => 'No s\'han pogut carregar els partits d\'avui.';

  @override
  String get livePhaseNotStarted => 'Sense començar';

  @override
  String get livePhaseFirstHalf => '1a part';

  @override
  String get livePhaseHalftime => 'Descans';

  @override
  String get livePhaseSecondHalf => '2a part';

  @override
  String get livePhaseFinished => 'Final';

  @override
  String get liveScorers => 'Golejadors';

  @override
  String get liveNoScorersYet => 'Encara no hi ha gols a favor';

  @override
  String get liveOwnGoalShort => 'p.p. (pròpia porta del rival)';

  @override
  String get liveGoalAuthorTitle => 'Qui ha marcat?';

  @override
  String get liveGoalOther => 'Un altre…';

  @override
  String get liveGoalOtherLabel => 'Autor del gol (màx. 60 caràcters)';

  @override
  String get liveGoalOwnGoal => 'Pròpia porta (rival)';

  @override
  String get liveNoPlayersToPick =>
      'No hi ha jugadors a la llista: tria \"Un altre\" o \"Pròpia porta\".';

  @override
  String liveUndoButton(String time) {
    return 'Desfer ($time)';
  }

  @override
  String liveUndoLast(String event) {
    return 'Últim avís: $event';
  }

  @override
  String get liveUndoFulltimeTitle => 'Desfer el final?';

  @override
  String get liveUndoFulltimeMessage =>
      'S\'anul·larà el final del partit i el resultat guardat tornarà a com estava.';

  @override
  String get liveUndoneMessage => 'Avís desfet.';

  @override
  String get liveUndoConfirm => 'Desfer';

  @override
  String get liveEventAlert => 'Avís';

  @override
  String liveNotificationSentMessage(String titulo) {
    return 'Avís de \"$titulo\" enviat.';
  }

  @override
  String liveSendError(String error) {
    return 'No s\'ha pogut enviar l\'avís: $error';
  }

  @override
  String get weekdayMonday => 'Dilluns';

  @override
  String get weekdayTuesday => 'Dimarts';

  @override
  String get weekdayWednesday => 'Dimecres';

  @override
  String get weekdayThursday => 'Dijous';

  @override
  String get weekdayFriday => 'Divendres';

  @override
  String get weekdaySaturday => 'Dissabte';

  @override
  String get weekdaySunday => 'Diumenge';

  @override
  String get trainingsTitle => 'Entrenaments';

  @override
  String get newMasculineButton => 'Nou';

  @override
  String get trainingsNextBadge => 'PRÒXIM ENTRENAMENT';

  @override
  String get noUpcomingTrainings =>
      'No hi ha entrenaments en les pròximes dues setmanes.';

  @override
  String get pastTrainingsButton => 'Entrenaments passats';

  @override
  String get pastTrainingsTitle => 'Entrenaments passats';

  @override
  String get noPastTrainings => 'Encara no hi ha entrenaments anteriors.';

  @override
  String get trainingsLoadError => 'No s\'han pogut carregar els entrenaments.';

  @override
  String get editTrainingTitle => 'Edita l\'entrenament';

  @override
  String get newTrainingTitle => 'Nou entrenament';

  @override
  String get noPlayersForTraining =>
      'No hi ha jugadors per a registrar l\'entrenament.';

  @override
  String get trainingDateFutureError =>
      'La data de l\'entrenament no pot ser posterior a hui.';

  @override
  String get trainingUpdatedSuccess => 'Entrenament actualitzat correctament.';

  @override
  String get trainingSavedSuccess => 'Entrenament guardat correctament.';

  @override
  String trainingSaveError(String error) {
    return 'No s\'ha pogut guardar: $error';
  }

  @override
  String get trainingDateLabel => 'Data de l\'entrenament';

  @override
  String get attendanceTitle => 'Assistència';

  @override
  String get attendanceHint => 'Marca l\'estat de cada jugador';

  @override
  String get attendanceStatusPresent => 'Present';

  @override
  String get attendanceStatusAbsent => 'Falta';

  @override
  String get attendanceStatusLate => 'Retard';

  @override
  String get attendanceStatusJustifiedAbsence => 'Falta justificada';

  @override
  String get attendanceStatusMisconduct => 'Mal comportament';

  @override
  String get saveChangesButton => 'Guarda els canvis';

  @override
  String get saveTrainingButton => 'Guarda l\'entrenament';

  @override
  String get noPlayersAvailableForTeam =>
      'No hi ha jugadors disponibles per a aquest equip.';

  @override
  String get playersLoadError => 'No s\'han pogut carregar els jugadors.';

  @override
  String get callupsTitle => 'Convocatòries';

  @override
  String get noCallupsYet => 'Encara no hi ha convocatòries.';

  @override
  String get createFirstCallupHint => 'Crea la primera prement el botó Nova.';

  @override
  String get callupsLoadError => 'No s\'han pogut carregar les convocatòries.';

  @override
  String get editCallupTitle => 'Edita la convocatòria';

  @override
  String get newCallupTitle => 'Nova convocatòria';

  @override
  String get rivalLabel => 'Rival';

  @override
  String get fieldLabelCampo => 'Camp';

  @override
  String get matchTimeLabel => 'Hora del partit';

  @override
  String get callupTimeLabel => 'Hora de convocatòria';

  @override
  String get callupMeetingPlaceLabel => 'Lloc de citació';

  @override
  String get callupMeetingPlaceOther => 'Un altre…';

  @override
  String get callupMeetingPlaceOtherHint => 'Escriu el lloc de citació';

  @override
  String get matchDateLabel => 'Data del partit';

  @override
  String get selectMatchLabel => 'Partit';

  @override
  String get selectMatchHint => 'Selecciona un partit';

  @override
  String get selectMatchError => 'Selecciona un partit.';

  @override
  String get noMatchesAvailableForCallup =>
      'No hi ha partits disponibles per crear una convocatòria. Crea primer un partit.';

  @override
  String get callupPlayersTitle => 'Jugadors convocats';

  @override
  String selectedCountLabel(int count) {
    return '$count seleccionats';
  }

  @override
  String get saveCallupButton => 'Guarda la convocatòria';

  @override
  String get selectAtLeastOnePlayerError => 'Selecciona almenys un jugador.';

  @override
  String get callupUpdatedSuccess => 'Convocatòria actualitzada correctament.';

  @override
  String get callupCreatedSuccess => 'Convocatòria creada correctament.';

  @override
  String callupUpdateError(String error) {
    return 'No s\'ha pogut actualitzar la convocatòria: $error';
  }

  @override
  String callupCreateError(String error) {
    return 'No s\'ha pogut crear la convocatòria: $error';
  }

  @override
  String get teamManagementTitle => 'Gestió de l\'equip';

  @override
  String get trainingsDesc => 'Crear i consultar entrenaments i assistència';

  @override
  String get callupsDesc => 'Crear i consultar convocatòries de partits';

  @override
  String get playersMenuLabel => 'Jugadors';

  @override
  String get playersMenuDesc => 'Consultar els jugadors de l\'equip';

  @override
  String get noPlayersInTeam => 'No hi ha jugadors en aquest equip.';

  @override
  String get matchResultPending => 'Pendent de resultat';

  @override
  String seasonTitle(String name) {
    return 'Temporada $name';
  }

  @override
  String get seasonTitleNoName => 'Temporada';

  @override
  String get seasonNoData => 'Encara no hi ha dades d\'aquesta temporada';

  @override
  String get seasonGoals => 'Gols';

  @override
  String get seasonAssists => 'Assistències';

  @override
  String get seasonYellows => 'Grogues';

  @override
  String get seasonReds => 'Roges';

  @override
  String get seasonCallupsCard => 'Convocatòries';

  @override
  String get seasonTrainingsTitle => 'Entrenaments';

  @override
  String seasonTrainingsLine(int attended, int total, int percent) {
    return '$attended de $total ($percent %)';
  }

  @override
  String get seasonTrainingsNone => 'Encara no hi ha entrenaments';

  @override
  String seasonAbsences(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faltes',
      one: '1 falta',
    );
    return '$_temp0';
  }

  @override
  String seasonExcused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count justificades',
      one: '1 justificada',
    );
    return '$_temp0';
  }

  @override
  String seasonShortTrainings(int attended, int total) {
    return 'Entrenaments $attended/$total';
  }

  @override
  String seasonShortGoals(int goals) {
    String _temp0 = intl.Intl.pluralLogic(
      goals,
      locale: localeName,
      other: '$goals gols',
      one: '1 gol',
    );
    return '$_temp0';
  }

  @override
  String get clubPageMyCard => 'La meua fitxa';

  @override
  String get clubPageMyCardDesc => 'Les teues dades de jugador';

  @override
  String callupMatchLine(String date) {
    return 'Partit: $date';
  }

  @override
  String callupMeetingLine(String time, String place) {
    return 'Convocatòria: $time · $place';
  }

  @override
  String callupReasonShown(String reason) {
    return 'Motiu: $reason';
  }

  @override
  String get clubPageMyStandings => 'Les meues classificacions';

  @override
  String get clubPageMyStandingsDesc => 'Classificació dels teus equips';

  @override
  String get allStandingsTitle => 'Classificacions';

  @override
  String get clubPageAllStandingsDesc => 'Classificació de tots els equips';

  @override
  String get standingsNone => 'Encara sense classificació';

  @override
  String standingsSummary(int pos, int pts, int round) {
    return '${pos}a · $pts pts · J$round';
  }

  @override
  String standingsSummaryNoRound(int pos, int pts) {
    return '${pos}a · $pts pts';
  }

  @override
  String standingsUpdated(int round, String date) {
    return 'Jornada $round · actualitzat el $date';
  }

  @override
  String standingsUpdatedNoRound(String date) {
    return 'Actualitzat el $date';
  }

  @override
  String get standingsEmpty => 'Classificació encara no disponible';

  @override
  String get standingsLoadError => 'No s\'ha pogut carregar la classificació.';

  @override
  String get standingsColPos => 'Pos';

  @override
  String get standingsColTeam => 'Equip';

  @override
  String get standingsColPlayed => 'PJ';

  @override
  String get standingsColPoints => 'Pts';

  @override
  String get standingsColWon => 'G';

  @override
  String get standingsColDrawn => 'E';

  @override
  String get standingsColLost => 'P';

  @override
  String get standingsColGoalsFor => 'GF';

  @override
  String get standingsColGoalsAgainst => 'GC';

  @override
  String get familiesTitle => 'Familiars';

  @override
  String get phoneAppOpenError => 'No es pot obrir l\'aplicació de telèfon';

  @override
  String get whatsappOpenError => 'No es pot obrir WhatsApp';

  @override
  String get noFamiliesRegistered => 'Este jugador no té familiars registrats';

  @override
  String get callButton => 'Truca';

  @override
  String get emailButton => 'Correu';

  @override
  String get whatsappButton => 'WhatsApp';

  @override
  String get allMatchesTitle => 'Tots els partits';

  @override
  String get matchDeletedSuccess => 'Partit eliminat correctament.';

  @override
  String get matchCreatedSuccess => 'Partit creat correctament.';

  @override
  String get matchUpdatedSuccess => 'Partit actualitzat correctament.';

  @override
  String get teamMatchesLoadError =>
      'No s\'han pogut carregar els partits d\'este equip.';

  @override
  String get addMatchButton => 'Afig un partit';

  @override
  String get teamNoMatchesAvailable =>
      'No hi ha partits disponibles per a este equip.';

  @override
  String get editMatchTooltip => 'Edita el partit';

  @override
  String get matchTypeLiga => 'Lliga';

  @override
  String get matchTypeAmistoso => 'Amistós';

  @override
  String get matchTypeCopa => 'Copa';

  @override
  String get matchTypeTorneo => 'Torneig';

  @override
  String get rivalRequiredError => 'El rival és obligatori.';

  @override
  String get deleteMatchTitle => 'Elimina el partit';

  @override
  String get deleteMatchConfirm =>
      'Vols eliminar este partit? Esta acció no es pot desfer.';

  @override
  String get delete => 'Elimina';

  @override
  String get editMatchTitle => 'Edita el partit';

  @override
  String get newMatchTitle => 'Nou partit';

  @override
  String get matchTypeLabel => 'Tipus de partit';

  @override
  String get noDateSelected => 'Sense data';

  @override
  String get dateLabel => 'Data';

  @override
  String get hourLabelHint => 'Hora (ex. 18:00)';

  @override
  String get save => 'Guarda';

  @override
  String get calendarAllTeamsTitle => 'Calendari d\'equips';

  @override
  String get calendarLoadError => 'No s\'ha pogut carregar el calendari.';

  @override
  String get calendarNoItems => 'No hi ha entrenaments ni partits programats.';

  @override
  String get calendarSessionLabel => 'Entrenament';

  @override
  String get calendarMatchLabel => 'Partit';

  @override
  String get calendarCancelledBadge => 'Cancel·lat';

  @override
  String get calendarJustifiedBadge => 'Justificada';

  @override
  String get calendarCalledUpBadge => 'Convocat';

  @override
  String get calendarNotCalledUpBadge => 'No convocat';

  @override
  String get matchResultLabel => 'Resultat';

  @override
  String get calendarJustifyAbsenceButton => 'Justifica la falta';

  @override
  String get calendarEditJustificationButton => 'Edita la justificació';

  @override
  String get calendarJustifyAbsenceTitle =>
      'Justifica la falta a l\'entrenament';

  @override
  String get calendarEditJustificationTitle =>
      'Edita la justificació de la falta';

  @override
  String get calendarJustifyAbsenceHint =>
      'Indica el motiu de la falta (opcional). Si ja havies justificat esta sessió, s\'actualitzarà el motiu.';

  @override
  String get calendarEditJustificationHint =>
      'Ja has justificat esta falta. Pots editar el motiu si vols.';

  @override
  String get calendarJustifyAbsenceReasonLabel => 'Motiu';

  @override
  String get calendarJustifyAbsenceSubmit => 'Envia';

  @override
  String get calendarJustifyAbsenceSuccess => 'Falta justificada correctament.';

  @override
  String get calendarManagementTitle => 'Gestió del calendari';

  @override
  String get calendarManagementDesc =>
      'Sessions, entrenaments solts, cancel·lacions i resultats de l\'equip';

  @override
  String get calendarManagementLoadError =>
      'No s\'ha pogut carregar el calendari de l\'equip.';

  @override
  String get weeklyScheduleTitle => 'Horari setmanal d\'entrenaments';

  @override
  String get weeklyScheduleEmpty =>
      'Encara no s\'ha configurat cap horari setmanal per a este equip.';

  @override
  String get weeklyScheduleAddButton => 'Afig un horari';

  @override
  String get weeklyScheduleEditTooltip => 'Edita l\'horari';

  @override
  String get weeklyScheduleDeactivateTooltip => 'Desactiva l\'horari';

  @override
  String get weeklyScheduleDeactivateConfirmTitle => 'Desactiva l\'horari';

  @override
  String get weeklyScheduleDeactivateConfirmMessage =>
      'Es desactivarà este horari i es cancel·laran les seues sessions futures encara programades. Vols continuar?';

  @override
  String get weeklyScheduleDeactivatedSuccess => 'Horari desactivat.';

  @override
  String weeklyScheduleDeactivateError(String error) {
    return 'No s\'ha pogut desactivar l\'horari: $error';
  }

  @override
  String get weeklyScheduleSavedSuccess => 'Horari guardat correctament.';

  @override
  String get weeklyScheduleFormTitleNew => 'Nou horari';

  @override
  String get weeklyScheduleFormTitleEdit => 'Edita l\'horari';

  @override
  String get weeklyScheduleDayLabel => 'Dia de la setmana';

  @override
  String get weeklyScheduleTimeLabel => 'Hora';

  @override
  String get weeklySchedulePlaceLabel => 'Lloc';

  @override
  String get weeklyScheduleActiveLabel => 'Actiu';

  @override
  String get weeklyScheduleInactiveBadge => 'Inactiu';

  @override
  String get upcomingItemsTitle => 'Pròximes sessions i partits';

  @override
  String get upcomingItemsEmpty =>
      'No hi ha entrenaments ni partits programats per a les pròximes setmanes.';

  @override
  String get sessionEditTooltip => 'Edita la sessió';

  @override
  String get sessionEditFormTitle => 'Edita la sessió d\'entrenament';

  @override
  String get sessionEditSavedSuccess => 'Sessió actualitzada correctament.';

  @override
  String get sessionCancelTooltip => 'Cancel·la la sessió';

  @override
  String get sessionCancelConfirmTitle => 'Cancel·la la sessió';

  @override
  String get sessionCancelConfirmMessage =>
      'S\'avisarà als jugadors i familiars. Esta acció no es pot desfer. Indica el motiu de la cancel·lació:';

  @override
  String get cancelReasonLabel => 'Motiu';

  @override
  String get cancelReasonRequiredError => 'El motiu és obligatori';

  @override
  String get sessionCancelledSuccess => 'Sessió cancel·lada.';

  @override
  String sessionCancelError(String error) {
    return 'No s\'ha pogut cancel·lar la sessió: $error';
  }

  @override
  String get matchCancelTooltip => 'Cancel·la el partit';

  @override
  String get matchCancelConfirmTitle => 'Cancel·la el partit';

  @override
  String get matchCancelConfirmMessage =>
      'Es cancel·larà este partit. Esta acció no es pot desfer. Vols continuar?';

  @override
  String get matchCancelledSuccess => 'Partit cancel·lat.';

  @override
  String matchCancelError(String error) {
    return 'No s\'ha pogut cancel·lar el partit: $error';
  }

  @override
  String get viewJustificationsTooltip => 'Veure justificacions';

  @override
  String get viewJustificationsTitle => 'Justificacions de falta';

  @override
  String get viewJustificationsEmpty =>
      'Encara no hi ha cap justificació per a esta sessió.';

  @override
  String get viewJustificationsLoadError =>
      'No s\'han pogut carregar les justificacions.';

  @override
  String get justificationNoReasonGiven => 'Sense motiu indicat';

  @override
  String get matchResultFormTitle => 'Resultat del partit';

  @override
  String get matchResultGoalsForLabel => 'Gols a favor';

  @override
  String get matchResultGoalsAgainstLabel => 'Gols en contra';

  @override
  String get matchResultGoalsHelp => 'Gols del Mutxamel – gols del rival';

  @override
  String get matchResultOnlyScoreNote =>
      'En aquest equip només es registra el resultat del partit';

  @override
  String get matchResultPlayersTitle => 'Estadístiques per jugador';

  @override
  String get matchResultGoalsShort => 'Gols';

  @override
  String get matchResultAssistsShort => 'Assist.';

  @override
  String get matchResultYellowCardsShort => 'T. grogues';

  @override
  String get matchResultRedCardShort => 'T. roja';

  @override
  String get matchResultCardsHelp =>
      'Una expulsió per doble groga s\'anota com 1 vermella (sense grogues): les dues grogues que la causen no compten per a l\'acumulació.';

  @override
  String get matchResultSaveButton => 'Guarda el resultat';

  @override
  String get matchResultSavedSuccess => 'Resultat guardat correctament.';

  @override
  String matchResultSaveError(String error) {
    return 'No s\'ha pogut guardar el resultat: $error';
  }

  @override
  String get matchResultLoadError =>
      'No s\'han pogut carregar les dades del partit.';

  @override
  String get matchEnterResultTooltip => 'Introdueix el resultat';

  @override
  String get matchEditResultTooltip => 'Edita el resultat';

  @override
  String get settingsSectionAccount => 'Compte';

  @override
  String get settingsDeleteAccount => 'Eliminar el meu compte';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Esborra el teu compte i les teues dades personals';

  @override
  String get deleteAccountDialogTitle => 'Vols eliminar el teu compte?';

  @override
  String get deleteAccountWarning =>
      'S\'esborraran el teu correu, la teua contrasenya, els teus accessos al club, els teus dispositius i les teues notificacions. Les fitxes del club (jugador, familiar o cos tècnic) es conserven, i els missatges que vas enviar es conservaran sense el teu nom. Aquesta acció no es pot desfer.';

  @override
  String get deleteAccountPasswordLabel =>
      'Introdueix la teua contrasenya per a confirmar';

  @override
  String get deleteAccountPasswordRequired => 'Introdueix la teua contrasenya';

  @override
  String get deleteAccountConfirm => 'Eliminar compte';

  @override
  String get deleteAccountWrongPassword => 'La contrasenya no és correcta.';

  @override
  String get deleteAccountTooManyAttempts =>
      'Massa intents fallits. Torna-ho a provar d\'ací a uns minuts.';

  @override
  String get deleteAccountError =>
      'No s\'ha pogut eliminar el compte. Torna-ho a provar.';

  @override
  String get deleteAccountDone => 'El teu compte ha sigut eliminat.';

  @override
  String get reportAction => 'Reportar';

  @override
  String get reportDialogTitle => 'Reportar missatge';

  @override
  String get reportDialogBody =>
      'S\'avisarà el club perquè revise aquest missatge. Pots indicar el motiu (opcional).';

  @override
  String get reportReasonHint => 'Motiu (opcional)';

  @override
  String get reportSend => 'Enviar report';

  @override
  String get reportSent => 'Report enviat. El club el revisarà.';

  @override
  String get reportError =>
      'No s\'ha pogut enviar el report. Torna-ho a provar.';

  @override
  String get matchAbsenceJustifyButton => 'Justificar absència';

  @override
  String get matchAbsenceJustifyTitle => 'Justificar absència al partit';

  @override
  String get matchAbsenceEditTitle => 'Editar el motiu de l\'absència';

  @override
  String get matchAbsenceHint =>
      'Avisa el cos tècnic que el jugador no podrà jugar aquest partit. Pots canviar el motiu o retirar-lo fins a l\'hora de convocatòria.';

  @override
  String get matchAbsenceReasonLabel => 'Motiu';

  @override
  String get matchAbsenceReasonRequired =>
      'Indica el motiu (mínim 3 caràcters)';

  @override
  String get matchAbsenceBadge => 'Absència justificada';

  @override
  String get matchAbsenceEditButton => 'Editar motiu';

  @override
  String get matchAbsenceWithdrawButton => 'Retirar';

  @override
  String get matchAbsenceWithdrawTitle => 'Retirar l\'absència?';

  @override
  String get matchAbsenceWithdrawBody =>
      'El cos tècnic sabrà que el jugador ja pot jugar. El jugador podrà ser convocat de nou, però no s\'afegirà a la convocatòria automàticament.';

  @override
  String get matchAbsenceWithdrawConfirm => 'Retirar';

  @override
  String matchAbsenceDeadlineClosed(String deadline) {
    return 'Termini tancat ($deadline)';
  }

  @override
  String get matchAbsenceJustifiedSnack => 'Absència justificada';

  @override
  String get matchAbsenceWithdrawnSnack => 'Absència retirada';

  @override
  String get matchAbsenceError => 'No s\'ha pogut desar. Torna-ho a provar.';

  @override
  String get callupDetailTitle => 'Convocatòria';

  @override
  String callupPlayersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count convocats',
      one: '1 convocat',
    );
    return '$_temp0';
  }

  @override
  String callupAbsentBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadors convocats han justificat la seva absència',
      one: '1 jugador convocat ha justificat la seva absència',
    );
    return '$_temp0';
  }

  @override
  String callupAbsentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count absències justificades',
      one: '1 absència justificada',
    );
    return '$_temp0';
  }

  @override
  String seasonMatchAbsencesLine(int count) {
    return 'Partits amb absència justificada: $count';
  }

  @override
  String get callupUnavailable => 'Aquesta convocatòria ja no està disponible';

  @override
  String get connectionError =>
      'No s\'ha pogut connectar. Comprova la connexió i torna-ho a provar.';

  @override
  String get teamCardsTitle => 'Targetes';

  @override
  String get teamCardsDesc =>
      'Grogues i vermelles dels jugadors i possibles sancions';

  @override
  String get cardsNoPlayers => 'No hi ha jugadors en aquest equip';

  @override
  String get cardsStatusOneAway => 'A una de sanció';

  @override
  String get cardsStatusSanction => 'Possible sanció';

  @override
  String get cardsFooterNote => 'Orientatiu: la sanció la determina la FFCV.';

  @override
  String get yellowCardsLabel => 'Grogues';

  @override
  String get redCardsLabel => 'Vermelles';

  @override
  String get teamStatsTitle => 'Estadístiques';

  @override
  String get teamStatsDesc => 'Golejadors, assistents, assistència i resultats';

  @override
  String get statsPlayedShort => 'PJ';

  @override
  String get statsWonShort => 'G';

  @override
  String get statsDrawnShort => 'E';

  @override
  String get statsLostShort => 'P';

  @override
  String get statsGoalsForShort => 'GF';

  @override
  String get statsGoalsAgainstShort => 'GC';

  @override
  String get statsAttendanceAverage => 'Assistència mitjana';

  @override
  String get statsTopScorers => 'Golejadors';

  @override
  String get statsTopAssisters => 'Assistents';

  @override
  String get statsTrainingAttendance => 'Assistència a entrenaments';

  @override
  String get statsNoData => 'Encara no hi ha dades';

  @override
  String statsGoalsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gols',
      one: '$n gol',
    );
    return '$_temp0';
  }

  @override
  String statsAssistsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count assistències',
      one: '$count assistència',
    );
    return '$_temp0';
  }

  @override
  String statsAttendedOf(int asistidos, int total) {
    return '$asistidos de $total';
  }

  @override
  String statsPercent(int percent) {
    return '$percent %';
  }

  @override
  String get trainingListNotReviewed => 'Llista sense revisar';

  @override
  String get trainingNotFound => 'Aquest entrenament ja no està disponible';

  @override
  String get clubPageWeekend => 'Cap de setmana';

  @override
  String get clubPageWeekendDesc =>
      'Convocatòries, resultats i jornades per revisar';

  @override
  String get clubPagePlayerTracking => 'Seguiment de jugadors';

  @override
  String get clubPagePlayerTrackingDesc =>
      'Faltes i mal comportament en entrenaments';

  @override
  String get weekendPrevious => 'Cap de setmana anterior';

  @override
  String get weekendNext => 'Cap de setmana següent';

  @override
  String get weekendNoCallup => 'Sense convocatòria';

  @override
  String get weekendPendingResults => 'Resultats pendents';

  @override
  String get weekendResting => 'Descansen';

  @override
  String get weekendNoMatch => 'Sense partit ni descans';

  @override
  String get weekendNoMatchNote => 'Falta importar la jornada?';

  @override
  String get weekendAllClear => 'Tot al dia';

  @override
  String weekendLastImport(String fecha) {
    return 'Última importació FFCV: $fecha';
  }

  @override
  String weekendDelayDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fa $count dies',
      one: 'Fa $count dia',
      zero: 'Hui',
    );
    return '$_temp0';
  }

  @override
  String get opponentWithdrawn => 'Rival retirat';

  @override
  String get ffcvOpponentWithdrawn => 'Rival retirat: no es juga';

  @override
  String weekendRound(int jornada) {
    return 'Jornada $jornada';
  }

  @override
  String trackingPeriodDays(int count) {
    return 'Últims $count dies';
  }

  @override
  String trackingExcusedChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count justificades',
      one: '$count justificada',
    );
    return '$_temp0';
  }

  @override
  String trackingLateChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count retards',
      one: '$count retard',
    );
    return '$_temp0';
  }

  @override
  String get noPermission => 'No tens permís';

  @override
  String get callupMatchUnavailable => 'Aquest partit ja no admet convocatòria';

  @override
  String statsUnreviewedNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count entrenaments sense llista revisada no compten en l\'assistència',
      one:
          '$count entrenament sense llista revisada no compta en l\'assistència',
    );
    return '$_temp0';
  }

  @override
  String get trackingPeriodSeason => 'Temporada';

  @override
  String get trackingAllTeams => 'Tots els equips';

  @override
  String trackingFaultsChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faltes',
      one: '$count falta',
    );
    return '$_temp0';
  }

  @override
  String trackingMisconductChip(int count) {
    return '$count mal comportament';
  }

  @override
  String trackingLastIncident(String fecha) {
    return 'Última incidència: $fecha';
  }

  @override
  String get trackingEmpty =>
      'Cap jugador arriba als llindars en aquest període';

  @override
  String get trackingCoordinationOnly => 'Dades només per a coordinació';

  @override
  String get trackingNoIncidents => 'Sense incidències en aquest període';

  @override
  String get clubPageModeration => 'Moderació';

  @override
  String get clubPageModerationDesc => 'Missatges reportats pels usuaris';

  @override
  String get clubPagePendingAccounts => 'Comptes pendents';

  @override
  String get clubPagePendingAccountsDesc =>
      'Invitacions que encara no s\'han activat';

  @override
  String get moderationTabPending => 'Pendents';

  @override
  String get moderationTabResolved => 'Resolts';

  @override
  String get moderationEmptyPending => 'No hi ha reports pendents';

  @override
  String get moderationEmptyResolved => 'Encara no hi ha reports resolts';

  @override
  String moderationAuthor(String nombre) {
    return 'Autor: $nombre';
  }

  @override
  String moderationReporter(String nombre) {
    return 'Reportat per: $nombre';
  }

  @override
  String moderationReason(String motivo) {
    return 'Motiu: $motivo';
  }

  @override
  String get moderationNoReason => 'sense motiu indicat';

  @override
  String moderationMessageDate(String fecha) {
    return 'Missatge: $fecha';
  }

  @override
  String moderationReportDate(String fecha) {
    return 'Reportat: $fecha';
  }

  @override
  String moderationAuthorReports(int count) {
    return 'L\'autor té $count reports';
  }

  @override
  String get moderationShowMore => 'Veure més';

  @override
  String get moderationShowLess => 'Veure menys';

  @override
  String get moderationDiscard => 'Descartar';

  @override
  String get moderationDeleteMessage => 'Esborrar missatge';

  @override
  String get moderationDeactivateAuthor => 'Desactivar autor';

  @override
  String get moderationNoteLabel => 'Nota (opcional)';

  @override
  String get moderationDiscardConfirm =>
      'Descartar aquest report? El missatge es queda tal com està.';

  @override
  String get moderationDeleteConfirm =>
      'Esborrar el missatge per a tots els usuaris?';

  @override
  String get moderationDeactivateConfirm =>
      'Desactivar el compte de l\'autor? Deixarà de poder entrar a l\'app.';

  @override
  String get moderationAlsoDeleteMessage => 'Esborrar també el missatge';

  @override
  String get moderationConfirm => 'Confirmar';

  @override
  String get moderationResolvedDone => 'Report resolt';

  @override
  String get moderationStateDiscarded => 'Descartat';

  @override
  String get moderationStateMessageDeleted => 'Missatge esborrat';

  @override
  String get moderationStateAuthorDeactivated => 'Autor desactivat';

  @override
  String moderationResolvedBy(String nombre, String fecha) {
    return 'Resolt per $nombre el $fecha';
  }

  @override
  String get pendingAccountsEmpty => 'No hi ha comptes pendents';

  @override
  String get pendingAccountsSearch => 'Cercar per nom o email';

  @override
  String pendingAccountsInvited(String fecha) {
    return 'Convidat el $fecha';
  }

  @override
  String get pendingAccountsCodeExpired => 'Codi caducat';

  @override
  String get pendingAccountsResend => 'Reenviar activació';

  @override
  String pendingAccountsResendConfirm(String email) {
    return 'Reenviar la invitació d\'activació a $email?';
  }

  @override
  String pendingAccountsResent(String email) {
    return 'Invitació reenviada a $email';
  }

  @override
  String get versionUpdateRequiredBody =>
      'Hi ha una nova versió de l\'app. Actualitza-la per continuar usant-la';

  @override
  String get versionUpdateButton => 'Actualitza';

  @override
  String get versionUpdateAvailableTitle => 'Nova versió disponible';

  @override
  String get versionUpdateAvailableBody =>
      'Hi ha una versió més recent de l\'app. Vols actualitzar-la ara?';

  @override
  String get versionUpdateLater => 'Més tard';

  @override
  String get directionsButton => 'Com arribar';

  @override
  String get directionsOpenError => 'No s\'ha pogut obrir el mapa.';

  @override
  String get directionsGoogleMaps => 'Google Maps';

  @override
  String get directionsAppleMaps => 'Apple Maps';

  @override
  String get calendarWithdrawJustificationTitle => 'Retirar la justificació?';

  @override
  String get calendarWithdrawJustificationBody =>
      'El cos tècnic sabrà que el jugador assistirà a l\'entrenament.';

  @override
  String get calendarJustificationWithdrawnSnack => 'Justificació retirada.';

  @override
  String get calendarJustificationWithdrawError =>
      'No s\'ha pogut retirar la justificació.';

  @override
  String get callupFamilyMeetingTitle => 'Citació';

  @override
  String callupFamilyMeetingTime(String time) {
    return 'Hora de citació: $time';
  }

  @override
  String callupFamilyMeetingPlace(String place) {
    return 'Lloc: $place';
  }

  @override
  String get callupFamilyHome => 'Local';

  @override
  String get callupFamilyAway => 'Visitant';

  @override
  String get callupFamilyYourPlayer => 'El teu jugador';

  @override
  String get callupFamilyLoadError =>
      'No s\'ha pogut carregar la convocatòria.';

  @override
  String get callupDeleteButton => 'Elimina la convocatòria';

  @override
  String get callupDeleteConfirmTitle => 'Eliminar la convocatòria?';

  @override
  String get callupDeleteConfirmBody => 'S\'avisarà els convocats.';

  @override
  String get callupDeletedSnack => 'Convocatòria eliminada.';

  @override
  String get callupDeleteError => 'No s\'ha pogut eliminar la convocatòria.';

  @override
  String get weekendRemind => 'Recorda';

  @override
  String get weekendReminded => 'Recordat';

  @override
  String get socialImagesTitle => 'Imatges per a xarxes';

  @override
  String get socialImagesPreview => 'Prèvia';

  @override
  String get socialImagesResults => 'Resultats';

  @override
  String get socialImagesEmptyPreview =>
      'Encara no s\'han generat. Prem Generar ara per crear-les amb els partits d\'aquest cap de setmana.';

  @override
  String get socialImagesEmptyResults =>
      'Encara no s\'han generat. Prem Generar ara per crear-les amb els resultats d\'aquest cap de setmana.';

  @override
  String get socialImagesGenerateNow => 'Generar ara';

  @override
  String get socialImagesRegenerate => 'Regenerar';

  @override
  String get socialImagesRegenerateAgain => 'Torna a generar';

  @override
  String get socialImagesRegenerateConfirm =>
      'Se substituiran les imatges actuals d\'aquest cap de setmana per unes de noves.';

  @override
  String get socialImagesShare => 'Compartir';

  @override
  String get socialImagesCopyText => 'Copiar text';

  @override
  String get socialImagesTextCopied => 'Text copiat';

  @override
  String get socialImagesGenerated => 'Imatges generades';

  @override
  String get socialImagesNothing =>
      'No hi ha partits que mostrar en este cap de setmana.';

  @override
  String get socialImagesLoadError => 'No s\'han pogut carregar les imatges.';

  @override
  String get socialImagesShareError => 'No s\'han pogut compartir les imatges.';

  @override
  String get socialImagesF11 => 'Futbol 11';

  @override
  String get socialImagesF8 => 'Futbol 8';

  @override
  String get socialImagesF5 => 'Futbol 5';

  @override
  String socialImagesPageOf(int page, int total) {
    return '$page de $total';
  }

  @override
  String get socialImagesTabFirstTeam => 'Partit Primer Equip';

  @override
  String get socialImagesTabReserve => 'Partit Filial';

  @override
  String get socialImagesNoMatch =>
      'No hi ha cap pròxim partit del Primer Equip';

  @override
  String get socialImagesNoMatchReserve =>
      'No hi ha cap pròxim partit del Filial';

  @override
  String get socialImagesMatchStarted => 'El partit ja ha començat';

  @override
  String get socialImagesLanguageLabel => 'Idioma del cartell';

  @override
  String get socialImagesLanguageEs => 'Castellà';

  @override
  String get socialImagesLanguageCa => 'Valencià';

  @override
  String get socialImagesGenerate => 'Generar';

  @override
  String get socialImagesPosterOutdated =>
      'Desactualitzada: prem Generar per veure els canvis';

  @override
  String get socialImagesPosterError => 'No s\'ha pogut generar el cartell.';

  @override
  String get socialImagesPosterLoadError =>
      'No s\'ha pogut carregar el pròxim partit.';

  @override
  String get socialImagesPosterAlt => 'Cartell del pròxim partit';

  @override
  String get socialImagesPosterAltReserve =>
      'Cartell del pròxim partit del Filial';

  @override
  String get socialImagesNoPermissionBack =>
      'Ja no tens permís per veure les imatges per a xarxes';

  @override
  String weekendReminderSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recordatori enviat a $count entrenadors',
      one: 'Recordatori enviat a 1 entrenador',
    );
    return '$_temp0';
  }

  @override
  String get weekendReminderNoCoaches =>
      'L\'equip no té entrenadors amb compte a l\'app.';

  @override
  String get weekendReminderOnlyYou =>
      'Eres l\'únic entrenador amb compte d\'aquest equip';

  @override
  String weekendReminderTooSoon(String time) {
    return 'Aquest recordatori ja es va enviar a les $time. Podràs repetir-lo passades 2 hores.';
  }

  @override
  String get weekendReminderError => 'No s\'ha pogut enviar el recordatori.';

  @override
  String get liveMinuteLabel => 'Minut';

  @override
  String get liveMinuteInvalid => 'El minut ha d\'estar entre 0 i 150.';

  @override
  String get liveGoalAgainstRow => 'Gol en contra';

  @override
  String get liveMinuteEditTitle => 'Corregir el minut';

  @override
  String get liveMinuteSave => 'Guarda';

  @override
  String get liveMinuteSaved => 'Minut corregit.';

  @override
  String get liveLineupOriginCallup => 'De la convocatòria';

  @override
  String get liveLineupOriginSquad => 'De tota la plantilla';

  @override
  String get liveLineupStartingHint =>
      'Toca els jugadors en l\'ordre en què vols publicar-los. Toca de nou per llevar-ne un.';

  @override
  String get liveLineupSubstitutesHint =>
      'Opcional. Toca els suplents en l\'ordre en què vols publicar-los.';

  @override
  String liveLineupIncompleteWarning(int count, int max) {
    return 'L\'onze no està complet ($count/$max). Pots continuar igualment.';
  }

  @override
  String liveLineupMaxReached(int max) {
    return 'Ja hi ha $max titulars: lleva\'n un per triar-ne un altre.';
  }

  @override
  String get liveLineupNext => 'Següent';

  @override
  String get liveLineupBack => 'Enrere';

  @override
  String get liveLineupAddRest => 'Afegir la resta de convocats';

  @override
  String get liveLineupPreviewTitle => 'Vista prèvia de l\'avís';

  @override
  String get liveLineupNoSubstitutes => 'Sense suplents';

  @override
  String get liveLineupNoPlayers => 'No hi ha jugadors per triar.';

  @override
  String get liveLineupLoadError => 'No s\'han pogut carregar els jugadors.';

  @override
  String get liveLineupNeedStarters => 'Tria almenys un titular.';

  @override
  String get matchLiveBanner => 'PARTIT EN JOC';

  @override
  String get matchHalfTime => 'Descans';

  @override
  String get matchViewMatch => 'Veure el partit';

  @override
  String get matchFollowLive => 'Seguir en directe';

  @override
  String matchViewMatchAgainst(String rival) {
    return 'Veure el partit contra $rival';
  }

  @override
  String matchScorers(String goleadores) {
    return 'Gols: $goleadores';
  }

  @override
  String get inviteButton => 'Convida';

  @override
  String get inviteTitle => 'Convidar usuari';

  @override
  String get inviteNameLabel => 'Nom';

  @override
  String get inviteSurnameLabel => 'Cognoms';

  @override
  String get inviteEmailLabel => 'Correu electrònic';

  @override
  String get inviteEmailFromFamily =>
      'Amb un familiar vinculat s\'usa el correu de la seua fitxa.';

  @override
  String get inviteLinksTitle => 'Vincles';

  @override
  String get inviteLinkPlayer => 'Jugador';

  @override
  String get inviteLinkFamily => 'Familiar';

  @override
  String get inviteLinkStaff => 'Cos tècnic';

  @override
  String get inviteSearchHint => 'Cerca per nom';

  @override
  String get inviteNoResults =>
      'No hi ha persones sense compte que coincidisquen.';

  @override
  String get inviteRolesTitle => 'Rols addicionals';

  @override
  String get inviteRoleBroadcastHint => 'Només el partit en directe';

  @override
  String get inviteRoleSocialHint => 'Imatges per a xarxes';

  @override
  String get inviteSummaryTitle => 'Rols resultants';

  @override
  String get inviteSummaryEmpty => 'Tria almenys un vincle o un rol.';

  @override
  String get inviteSubmit => 'Envia la invitació';

  @override
  String get inviteNameRequired => 'Escriu el nom de la persona.';

  @override
  String get inviteEmailRequired => 'Escriu un correu electrònic vàlid.';

  @override
  String inviteSent(String email) {
    return 'Invitació enviada a $email';
  }

  @override
  String inviteCreatedNoEmail(String email) {
    return 'Compte creat per a $email, però no s\'ha pogut enviar el correu. Reenvia\'l des de Comptes pendents.';
  }

  @override
  String get inviteLoadError =>
      'No s\'han pogut carregar les persones del club.';

  @override
  String get clubPageAppStatus => 'Estat de l\'app';

  @override
  String get clubPageAppStatusDesc => 'Comptes, dispositius i versions';

  @override
  String get appStatusActive => 'Comptes actius';

  @override
  String get appStatusPending => 'Pendents d\'activar';

  @override
  String get appStatusDeactivated => 'Desactivats';

  @override
  String get appStatusNoDevice => 'Sense dispositiu (sense push)';

  @override
  String get appStatusNoNotifications => 'Notificacions desactivades';

  @override
  String get appStatusOldVersion => 'Dispositius amb versió antiga';

  @override
  String appStatusInactive(int days) {
    return 'Sense entrar en $days dies';
  }

  @override
  String get appStatusVersionsTitle => 'Versions per plataforma';

  @override
  String get appStatusPlatform => 'Plataforma';

  @override
  String get appStatusVersion => 'Versió';

  @override
  String get appStatusDevices => 'Dispositius';

  @override
  String appStatusMinimum(String android, String ios) {
    return 'Versió mínima: Android $android · iOS $ios';
  }

  @override
  String get appStatusNoVersions => 'No hi ha dispositius actius.';

  @override
  String get appStatusUsersEmpty => 'No hi ha comptes en aquesta llista.';

  @override
  String get appStatusUsersMax => 'Es mostren com a màxim 200 comptes.';

  @override
  String appStatusLastAccess(String date) {
    return 'Última vegada a l\'app: $date';
  }

  @override
  String get appStatusNeverAccessed => 'Última vegada a l\'app: mai';

  @override
  String get appStatusWriteTooltip => 'Escriu-li per xat privat';

  @override
  String get moderationReactivate => 'Reactiva el compte';

  @override
  String get moderationReactivateConfirm =>
      'Vols reactivar el compte de l\'autor? Podrà tornar a entrar amb la seua contrasenya; els seus dispositius es registraran en tornar a entrar.';

  @override
  String get moderationReactivated => 'Compte reactivat';

  @override
  String get continuityTitle => 'Continuïtat';

  @override
  String continuityQuestion(String nombre, String temporada) {
    return 'Continuarà $nombre la temporada $temporada?';
  }

  @override
  String get continuityYes => 'Sí';

  @override
  String get continuityNo => 'No';

  @override
  String get continuityMaybe => 'Encara no ho sé';

  @override
  String get continuityNotAnswered => 'Encara sense contestar';

  @override
  String continuityAnswered(String respuesta) {
    return 'La teva resposta: $respuesta';
  }

  @override
  String continuityAnsweredOn(String respuesta, String fecha) {
    return 'La teva resposta: $respuesta · $fecha';
  }

  @override
  String get continuityChangeHint =>
      'Pots canviar-la fins al tancament de la temporada.';

  @override
  String get continuitySaved => 'Resposta guardada';

  @override
  String get continuityNothingToConfirm => 'No tens res per confirmar ara.';

  @override
  String get rosterTitle => 'Repartiment d\'equips';

  @override
  String get rosterNoSeason =>
      'Encara no hi ha una temporada disponible per a aquesta acció. Crea-la abans al panell.';

  @override
  String get rosterConfirm => 'Continuar';

  @override
  String get rosterSelectPlayers => 'Selecciona almenys un jugador.';

  @override
  String get rosterChooseTeam => 'Tria un equip';

  @override
  String get rosterDorsalInvalid => 'El dorsal ha d\'estar entre 0 i 99.';

  @override
  String rosterAssigned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadors assignats',
      one: '$count jugador assignat',
    );
    return '$_temp0';
  }

  @override
  String get rosterWarningsTitle => 'Avisos';

  @override
  String get rosterTrialDialogTitle => 'Jugadors de prova';

  @override
  String rosterTrialDialogBody(String nombres) {
    return '$nombres passaran a CONFIRMAT. Continuar?';
  }

  @override
  String get rosterReturnTooltip => 'Tornar a la pretemporada';

  @override
  String rosterReturnConfirm(String nombre) {
    return '$nombre torna a la pretemporada de la seva categoria, sense dorsal. Continuar?';
  }

  @override
  String rosterReturned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadors tornats a la pretemporada',
      one: '$count jugador tornat a la pretemporada',
    );
    return '$_temp0';
  }

  @override
  String get rosterNewTeam => 'Nou equip';

  @override
  String rosterNewTeamConfirm(String categoria) {
    return 'Es crearà un equip nou de $categoria amb la següent lletra lliure. Continuar?';
  }

  @override
  String rosterTeamCreated(String nombre) {
    return 'Equip $nombre creat. S\'activarà en assignar-li el primer jugador.';
  }

  @override
  String get rosterNoCategories =>
      'No hi ha categories amb equips a la temporada activa.';

  @override
  String get rosterCategory => 'Categoria';

  @override
  String rosterToAssign(int count) {
    return 'Per assignar ($count)';
  }

  @override
  String rosterPreseasonTeam(String nombre) {
    return 'Equip de pretemporada: $nombre';
  }

  @override
  String get rosterNothingToAssign =>
      'No queda cap jugador per assignar en aquesta categoria.';

  @override
  String get rosterTargetTeam => 'Equip destí';

  @override
  String rosterAssignButton(int count) {
    return 'Assignar seleccionats ($count)';
  }

  @override
  String get rosterTrialBadge => 'Prova';

  @override
  String get rosterDorsalRepeated => 'Dorsal repetit';

  @override
  String get rosterTeamsTitle => 'Equips';

  @override
  String get rosterNoTeams =>
      'Aquesta categoria no té equips definitius: crea el primer.';

  @override
  String get rosterActive => 'Actiu';

  @override
  String get rosterInactive => 'Inactiu';

  @override
  String get rosterTeamEmpty => 'Encara sense jugadors';

  @override
  String get trialTitle => 'Alta de prova';

  @override
  String get trialIntro =>
      'Dona d\'alta un jugador de prova a la temporada següent. Quedarà a la categoria que li toqui per edat, sense equip, fins que l\'assignes al repartiment.';

  @override
  String get trialName => 'Nom';

  @override
  String get trialSurname => 'Cognoms';

  @override
  String get trialBirthYear => 'Any de naixement';

  @override
  String get trialRequired => 'Camp obligatori';

  @override
  String get trialYearInvalid => 'Escriu un any vàlid (per exemple, 2016)';

  @override
  String trialCreated(String categoria) {
    return 'Jugador de prova creat a la categoria $categoria';
  }

  @override
  String get clubPageRoster => 'Repartiment d\'equips';

  @override
  String get clubPageRosterDesc => 'Assigna jugadors al seu equip definitiu';

  @override
  String get clubPageTrial => 'Alta de prova';

  @override
  String get clubPageTrialDesc =>
      'Jugadors de prova per a la temporada següent';

  @override
  String playerPreseason(String categoria) {
    return '$categoria · Pretemporada';
  }

  @override
  String get invGuestsTitle => 'Jugadors d\'altres equips';

  @override
  String invGuestsCounter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionats',
      one: '$count seleccionat',
    );
    return '$_temp0';
  }

  @override
  String get invGuestsHint =>
      'Coordinació ha d\'aprovar cada jugador convidat abans que pugui jugar.';

  @override
  String get invAddButton => 'Afegeix jugadors d\'un altre equip';

  @override
  String get invAddNeedsMatch =>
      'Tria primer el partit per poder convidar jugadors d\'altres equips.';

  @override
  String get invPickTeamPrompt => 'Tria un equip';

  @override
  String get invNoTeams =>
      'Aquest equip no pot convidar jugadors d\'altres equips.';

  @override
  String get invNoPlayers => 'No hi ha jugadors disponibles en aquest equip.';

  @override
  String get invConfirmSelection => 'Fet';

  @override
  String get invBlockedDefault =>
      'Ja està convidat amb un altre equip aquell dia';

  @override
  String get invRemoveGuest => 'Treu';

  @override
  String invGuestTag(String team) {
    return 'Convidat · $team';
  }

  @override
  String get invGuestBadge => 'Convidat';

  @override
  String invGuestWith(String team) {
    return 'Convidat amb $team';
  }

  @override
  String get invStateToSend => 'S\'enviarà a coordinació en desar';

  @override
  String get invStatePendingCoordination => 'Pendent de coordinació';

  @override
  String get invStatePendingCoach =>
      'Pendent que el seu entrenador l\'autoritzi';

  @override
  String get invStateRejected => 'Rebutjat per coordinació';

  @override
  String invRejectedBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count convidats rebutjats per coordinació',
      one: '1 convidat rebutjat per coordinació',
    );
    return '$_temp0';
  }

  @override
  String get invGuestAbsentHint =>
      'La família no pot anar-hi. Treu-lo i convoca un altre jugador.';

  @override
  String get invRemovedSnack => 'Jugador convidat tret';

  @override
  String get invRemoveError => 'No s\'ha pogut treure el jugador.';

  @override
  String get invConflictTitle => 'No es pot continuar';

  @override
  String invConflictOwnPlayer(String player, String team) {
    return '$player ja va convidat amb $team aquell dia, així que no pots convocar-lo amb el teu equip.';
  }

  @override
  String invConflictAlreadyGuest(String player, String team) {
    return '$player ja està autoritzat com a convidat amb $team aquell dia. Tria un altre jugador.';
  }

  @override
  String get invConflictOk => 'Entesos';

  @override
  String get clubPageInvitations => 'Invitacions';

  @override
  String get clubPageInvitationsDesc =>
      'Jugadors d\'altres equips pendents d\'aprovar';

  @override
  String get invPageEmpty => 'No hi ha invitacions pendents';

  @override
  String get invTabPending => 'Pendents';

  @override
  String get invTabResolved => 'Resoltes';

  @override
  String get invResolvedEmpty =>
      'No hi ha invitacions resoltes per als pròxims partits';

  @override
  String get invResolvedTagApproved => 'Autoritzat';

  @override
  String get invResolvedTagRejected => 'Rebutjat';

  @override
  String invApprovedByAt(String who, String when) {
    return 'Aprovat per $who · $when';
  }

  @override
  String invRejectedByAt(String who, String when) {
    return 'Rebutjat per $who · $when';
  }

  @override
  String invRejectedReason(String reason) {
    return 'Motiu: $reason';
  }

  @override
  String invApprovedAutomatically(String who) {
    return 'Aprovat automàticament (el va convocar $who)';
  }

  @override
  String invReleasedByCoach(String when) {
    return 'Alliberat pel seu entrenador · $when';
  }

  @override
  String get invDismissedByFamily => 'La família l\'ha desestimat';

  @override
  String invFromTo(String origin, String destination) {
    return '$origin → $destination';
  }

  @override
  String invMatchLine(String date, String time, String rival) {
    return '$date · $time · contra $rival';
  }

  @override
  String invConvokedBy(String who) {
    return 'Convoca: $who';
  }

  @override
  String get invOverlapNone => 'El seu equip no juga aquell dia';

  @override
  String invOverlapYes(String matches) {
    return 'El seu equip juga aquell dia: $matches';
  }

  @override
  String get invOverlapConvoked => 'El seu entrenador el té convocat';

  @override
  String invOtherInvitation(String team) {
    return 'Té una altra invitació aquell dia: $team';
  }

  @override
  String get invDeadlineExpired => 'Més de 12 h esperant el seu entrenador';

  @override
  String get invApprove => 'Aprova';

  @override
  String get invReject => 'Rebutja';

  @override
  String get invRelease => 'Allibera';

  @override
  String get invRejectTitle => 'Rebutja la invitació';

  @override
  String get invRejectReasonLabel => 'Motiu (opcional)';

  @override
  String get invApprovedSnack => 'Invitació aprovada';

  @override
  String get invApprovedWaitingSnack =>
      'Aprovada: queda pendent del seu entrenador';

  @override
  String get invRejectedSnack => 'Invitació rebutjada';

  @override
  String get invReleasedSnack => 'Jugador alliberat';

  @override
  String get invActionError => 'No s\'ha pogut completar l\'acció.';

  @override
  String invReleaseConfirmTitle(String player) {
    return 'Alliberar $player?';
  }

  @override
  String invReleaseConfirmBody(String team) {
    return 'Es traurà de la convocatòria de $team aquell dia i s\'avisarà el seu entrenador.';
  }

  @override
  String invReleaseBanner(String player) {
    return '$player ha estat convidat per un altre equip el mateix dia que juga el teu. Si pot jugar amb ells, allibera\'l de la teva convocatòria.';
  }

  @override
  String invReleaseButton(String player) {
    return 'Allibera $player';
  }

  @override
  String invReleasedOriginSnack(String player) {
    return '$player alliberat';
  }

  @override
  String get invCannotGo => 'No pot anar-hi';

  @override
  String get invCannotGoHint =>
      'L\'entrenador que el va convocar rebrà un avís per convocar un altre jugador. El motiu només el veurà ell.';

  @override
  String get invCannotGoSnack => 'Avís enviat a l\'entrenador';

  @override
  String get callupKitSection => 'Equipament';

  @override
  String get callupKitSelectorLabel => 'Equipament';

  @override
  String get callupKitNone => 'Sense indicar';

  @override
  String get callupKitBackpackCheck => 'Portar també a la motxilla';

  @override
  String get callupKitBackpackLabel => 'Equipament de la motxilla';

  @override
  String get callupKitBackpackMissing =>
      'Tria l\'equipament de la motxilla o desmarca la casella.';

  @override
  String get callupKitEmpty =>
      'El club encara no ha donat d\'alta els equipaments';

  @override
  String callupKitLine(String name) {
    return 'Equipament: $name';
  }

  @override
  String callupKitBackpackLine(String name) {
    return 'A la motxilla: $name';
  }

  @override
  String callupKitShirt(String color) {
    return 'Samarreta $color';
  }

  @override
  String callupKitShorts(String color) {
    return 'Pantaló $color';
  }

  @override
  String callupKitSocks(String color) {
    return 'Mitjons $color';
  }

  @override
  String get callupShowerReminder => '🚿 Dutxa recomanable després del partit';

  @override
  String get fichaTitle => 'Fitxa del partit';

  @override
  String get fichaTabDetail => 'Detall';

  @override
  String get fichaTabLineup => 'Alineació';

  @override
  String get fichaTabForm => 'Últ. partits';

  @override
  String get fichaStatusLive => 'En directe';

  @override
  String get fichaStatusHalftime => 'Descans';

  @override
  String get fichaStatusFinished => 'Finalitzat';

  @override
  String get fichaStatusCancelled => 'Cancel·lat';

  @override
  String get fichaNotBroadcast => 'Aquest partit no s\'ha retransmés';

  @override
  String get fichaNoLineup => 'Sense alineació';

  @override
  String get fichaSubstitutes => 'Suplents';

  @override
  String get fichaSubIn => 'Entra';

  @override
  String get fichaSubOut => 'Surt';

  @override
  String get fichaHalftimeSeparator => 'Descans';

  @override
  String get fichaFinalSeparator => 'Final';

  @override
  String get fichaGoal => 'Gol';

  @override
  String get fichaGoalAgainst => 'Gol del rival';

  @override
  String get fichaYellowCard => 'Targeta groga';

  @override
  String get fichaRedCard => 'Targeta vermella';

  @override
  String get fichaSecondYellow => 'Doble groga';

  @override
  String get fichaLoadError => 'No s\'ha pogut carregar la fitxa del partit.';

  @override
  String get fichaNotAvailable =>
      'La fitxa només està disponible per als partits del Primer Equip.';

  @override
  String get fichaFormEmpty => 'Encara no hi ha partits amb resultat';

  @override
  String get liveFormationTitle => 'Formació';

  @override
  String get liveFormationHint =>
      'Tria la formació abans de l\'onze: l\'ordre en què triïs els jugadors els col·loca al camp (porter, defenses d\'esquerra a dreta, migcampistes i davanters).';

  @override
  String get liveFormationNone => 'Sense formació';

  @override
  String get liveLineupNotify => 'Enviar avís';

  @override
  String liveLineupFormationNeeds(int n) {
    return 'Amb aquesta formació calen $n titulars (porter inclòs).';
  }

  @override
  String get liveSubButton => 'Canvi';

  @override
  String get liveSubOutTitle => 'Surt';

  @override
  String get liveSubInTitle => 'Entra';

  @override
  String get liveSubNoneOut => 'No hi ha jugadors al camp.';

  @override
  String get liveSubNoneIn => 'No queden suplents per entrar.';

  @override
  String get liveSubPick => 'Tria qui surt i qui entra.';

  @override
  String get liveSubSent => 'Canvi registrat.';

  @override
  String get liveCardButton => 'Targeta';

  @override
  String get liveCardPlayerTitle => 'A qui l\'han ensenyada?';

  @override
  String get liveCardYellow => 'Groga';

  @override
  String get liveCardRed => 'Vermella';

  @override
  String get liveCardSecondYellow => 'És la seua segona groga: serà expulsat.';

  @override
  String get liveCardPick => 'Tria el jugador.';

  @override
  String get liveCardSent => 'Targeta registrada.';

  @override
  String get liveCardsAndSubs => 'Canvis i targetes';

  @override
  String get liveNoCardsAndSubs => 'Encara no hi ha canvis ni targetes';

  @override
  String get liveSendOffRow => 'expulsió per doble groga';

  @override
  String get liveRivalRow => 'Rival';

  @override
  String liveDorsalRow(String dorsal) {
    return 'Dorsal $dorsal';
  }

  @override
  String get liveDorsalLabel => 'Dorsal';

  @override
  String get liveDorsalInvalid => 'El dorsal ha d\'estar entre 0 i 99.';

  @override
  String get liveCardTeamClub => 'Mutxamel C.F.';

  @override
  String get liveCardTeamRival => 'Rival';

  @override
  String fichaDorsal(String dorsal) {
    return 'Dorsal $dorsal';
  }

  @override
  String get fichaRivalNombre => 'Rival';

  @override
  String fichaRivalDorsal(String dorsal) {
    return 'Rival · $dorsal';
  }

  @override
  String fichaSemSubstitution(String entra, String sale) {
    return 'canvi: entra $entra, surt $sale';
  }

  @override
  String get countdownAboutToStart => 'A punt de començar';

  @override
  String countdownDaysHours(int d, int h) {
    return 'Comença en $d d $h h';
  }

  @override
  String countdownHoursMinutes(int h, int m) {
    return 'Comença en $h h $m min';
  }

  @override
  String countdownMinutes(int m) {
    return 'Comença en $m min';
  }

  @override
  String get countdownWarmingUp => 'Escalfant…';

  @override
  String get followAlreadyAll => 'Ja reps els avisos de tots els partits';

  @override
  String get followError =>
      'No s\'ha pogut actualitzar el seguiment. Torna-ho a provar.';

  @override
  String get followMatchButton => 'Seguir aquest partit';

  @override
  String get followPermissionDenied =>
      'Per seguir el partit activa les notificacions de l\'app als ajustos del mòbil.';

  @override
  String get followStarted => 'Rebràs els avisos d\'aquest partit.';

  @override
  String get followStopped => 'Deixes de seguir aquest partit.';

  @override
  String get followingMatchButton => 'Seguint';

  @override
  String get goalCelebrationTitle => 'GOOOL!';

  @override
  String goalOurBanner(String marcador) {
    return 'Gol del Mutxamel! · $marcador';
  }

  @override
  String goalRivalBanner(String marcador) {
    return 'Gol del rival · $marcador';
  }

  @override
  String momentSubstitution(String entra, String sale) {
    return 'Canvi: entra $entra, surt $sale';
  }

  @override
  String get momentsBarLabel => 'Moments del partit';

  @override
  String get momentsHalftimeShort => 'DESC.';

  @override
  String get shareError => 'No s\'ha pogut compartir el partit.';

  @override
  String get shareImageFooter => 'Segueix-lo a l\'app del Mutxamel C.F.';

  @override
  String get shareStatusFinal => 'Final';

  @override
  String shareTextScore(
    String estado,
    String local,
    String marcador,
    String visitante,
  ) {
    return '$local $marcador $visitante · $estado';
  }

  @override
  String shareTextUpcoming(String cuando, String local, String visitante) {
    return '$local - $visitante · $cuando';
  }

  @override
  String get shareTooltip => 'Compartir partit';

  @override
  String get shareLabelLive => 'EN DIRECTE';

  @override
  String get shareLabelHalftime => 'DESCANS';

  @override
  String get shareLabelFinal => 'FINAL';

  @override
  String get shareLabelCancelled => 'CANCEL·LAT';

  @override
  String get shareLabelMatchDay => 'DIA DE PARTIT';

  @override
  String get shareLabelNextMatch => 'PRÒXIM PARTIT';

  @override
  String get shareRibbonWin => 'VICTÒRIA!';

  @override
  String get shareRibbonDraw => 'EMPAT';

  @override
  String get shareSeeYou => 'Us esperem!';

  @override
  String get shareLastFive => 'Últims 5';

  @override
  String shareMoreScorers(int n) {
    return 'i $n més';
  }

  @override
  String get shareDownloadApp => 'Descarrega l\'app';

  @override
  String get shareFormatLabel => 'Format';

  @override
  String get shareFormatPost => 'Publicació';

  @override
  String get shareFormatStory => 'Història';

  @override
  String get shareStyleLabel => 'Estil';

  @override
  String get shareStyleClub => 'Blau club';

  @override
  String get shareStyleDark => 'Fosc';

  @override
  String get shareStyleLight => 'Clar';

  @override
  String get shareToggleScorers => 'Golejadors';

  @override
  String get shareToggleForm => 'Ratxa';

  @override
  String get shareToggleQr => 'QR';

  @override
  String get shareToggleHashtags => 'Hashtags';

  @override
  String get shareButton => 'Compartir';

  @override
  String get familyRegisterButton => 'Sóc familiar d\'un jugador';

  @override
  String get familyRegisterComingSoon =>
      'Pròximament. Mentrestant, demana la invitació al teu entrenador o al club.';

  @override
  String get familyRegisterTitle => 'Sóc familiar d\'un jugador';

  @override
  String get familyRegisterIntro =>
      'Demana accés a la informació del teu fill o filla. El club revisarà la teua sol·licitud abans de donar-te accés.';

  @override
  String familyStepOf(int n, int total) {
    return 'Pas $n de $total';
  }

  @override
  String get familyStepYou => 'Les teues dades';

  @override
  String get familyStepChildren => 'Els teus fills';

  @override
  String get familyStepConfirm => 'Confirmació';

  @override
  String get familyFirstName => 'Nom';

  @override
  String get familyLastName => 'Cognoms';

  @override
  String get familyPhoneOptional => 'Telèfon (opcional)';

  @override
  String get familyRelationship => 'Parentiu';

  @override
  String get familyRelMother => 'Mare';

  @override
  String get familyRelFather => 'Pare';

  @override
  String get familyRelGuardian => 'Tutor/a legal';

  @override
  String get familyRelOther => 'Un altre familiar autoritzat';

  @override
  String get familyNameRequired => 'Escriu el teu nom';

  @override
  String get familyLastNameRequired => 'Escriu els teus cognoms';

  @override
  String get familyPhoneInvalid => 'El telèfon no és vàlid';

  @override
  String get familyRelationshipRequired => 'Tria el teu parentiu';

  @override
  String get familyChildrenIntro =>
      'Escriu les dades del teu fill o filla tal com figuren al club. Pots afegir-ne fins a 5.';

  @override
  String familyChildNumber(int n) {
    return 'Fill o filla $n';
  }

  @override
  String get familyChildFirstName => 'Nom del jugador';

  @override
  String get familyChildLastName => 'Cognoms del jugador';

  @override
  String get familyChildTeam => 'Equip o categoria (opcional)';

  @override
  String get familyChildTeamHint => 'Ex.: Aleví B';

  @override
  String get familyChildNameRequired => 'Escriu el nom del jugador';

  @override
  String get familyChildLastNameRequired => 'Escriu els cognoms del jugador';

  @override
  String get familyAddChild => 'Afegir un altre fill o filla';

  @override
  String get familyRemoveChild => 'Llevar';

  @override
  String get familyMaxChildren =>
      'Pots demanar accés a un màxim de 5 jugadors per sol·licitud.';

  @override
  String get familyDeclareRepresentative =>
      'Declare ser el seu representant legal o estar autoritzat per ell';

  @override
  String get familyAcceptPrivacy => 'Accepte la política de privacitat';

  @override
  String get familyReadPrivacy => 'Llegir la política de privacitat';

  @override
  String get familyCheckRequired => 'Marca esta casella per a continuar';

  @override
  String get familyConfirmIntro =>
      'Revisa i confirma. Les dades del teu fill o filla només les usa el club per a comprovar la relació; fins que el club aprove la teua sol·licitud no veuràs cap dada seua.';

  @override
  String get familyNext => 'Següent';

  @override
  String get familyBack => 'Enrere';

  @override
  String get familySend => 'Enviar sol·licitud';

  @override
  String get familyCodeTitle => 'Confirma el teu email';

  @override
  String familyCodeIntro(String email) {
    return 'T\'hem enviat un codi de 6 dígits a $email. Caduca en 5 dies. Introdueix-lo i tria la teua contrasenya.';
  }

  @override
  String get familyResendCode => 'Reenviar codi';

  @override
  String get familyCodeResent =>
      'Si la sol·licitud està pendent de confirmar, t\'hem enviat un codi nou.';

  @override
  String get familyConfirmAndEnter => 'Confirmar i entrar';

  @override
  String get familyAccountExists =>
      'Ja tens un compte amb eixe email. Inicia sessió i demana l\'accés des d\'Àrea Club.';

  @override
  String get familyInvitationPending =>
      'El club ja et va enviar un codi d\'activació. Usa «Activar compte» amb el codi que et vam enviar.';

  @override
  String get familyTooManyAttempts =>
      'Massa intents. Torna-ho a provar d\'ací a uns minuts.';

  @override
  String get familySendFailed =>
      'No hem pogut enviar l\'email. Prem «Reenviar codi» d\'ací a uns minuts.';

  @override
  String get familyRequestCardTitle =>
      'Sol·licitud pendent de revisió pel club';

  @override
  String get familyRequestCardIntro =>
      'Quan el club l\'aprove veuràs els teus jugadors, el calendari i els avisos del club. Fins llavors no tens accés a més informació.';

  @override
  String get familyRequestApprovedTitle => 'Sol·licitud aprovada';

  @override
  String get familyRequestRejectedTitle => 'Sol·licitud rebutjada';

  @override
  String get familyChildPending => 'Pendent';

  @override
  String get familyChildApproved => 'Aprovat';

  @override
  String get familyChildRejected => 'Rebutjat';

  @override
  String familyRejectedReason(String motivo) {
    return 'Motiu: $motivo';
  }

  @override
  String get familyRequestStatusTitle => 'La meua sol·licitud d\'accés';

  @override
  String get familyNoRequest => 'No tens cap sol·licitud d\'accés.';

  @override
  String get familyRequestAgain => 'Demanar accés a un jugador';

  @override
  String get familyAskAnotherPlayer => 'Demanar accés a un altre jugador';

  @override
  String get familyAskAnotherPlayerDesc =>
      'Vincula un altre fill o filla al teu compte';

  @override
  String get familyAskSent => 'Sol·licitud enviada. El club la revisarà.';

  @override
  String get familyAlreadyPending =>
      'Ja tens una sol·licitud pendent de revisar.';

  @override
  String get familyRequestsTitle => 'Sol·licituds de família';

  @override
  String get familyRequestsDesc => 'Famílies que demanen accés als seus fills';

  @override
  String get familyRequestsEmpty => 'No hi ha sol·licituds pendents.';

  @override
  String familyRequestedBy(String nombre) {
    return 'Sol·licitat per $nombre';
  }

  @override
  String get familyWrittenByFamily => 'Escrit per la família';

  @override
  String get familyMatchesTitle => 'Coincidències';

  @override
  String get familyNoMatches => 'Sense coincidències. Busca el jugador.';

  @override
  String get familySameTeam => 'Mateix equip';

  @override
  String familyJerseyNumber(int n) {
    return 'Dorsal $n';
  }

  @override
  String get familySearchOther => 'Buscar un altre jugador';

  @override
  String get familySearchHint => 'Nom o cognoms (mínim 3 lletres)';

  @override
  String get familySearchNoResults => 'Sense resultats';

  @override
  String get familyApprove => 'Aprovar';

  @override
  String get familyReject => 'Rebutjar';

  @override
  String get familyChooseMatch => 'Tria un jugador per a poder aprovar';

  @override
  String get familyRejectTitle => 'Rebutjar esta sol·licitud?';

  @override
  String familyRejectBody(String nombre) {
    return '$nombre no tindrà accés a la informació d\'eixe jugador.';
  }

  @override
  String get familyRejectReasonHint => 'Motiu (opcional)';

  @override
  String get familyApprovedSnack => 'Accés aprovat';

  @override
  String get familyRejectedSnack => 'Sol·licitud rebutjada';

  @override
  String get viewStandings => 'Classificació';

  @override
  String get countdownBlockDays => 'Dies';

  @override
  String get countdownBlockHours => 'Hores';

  @override
  String get countdownBlockMinutes => 'Minuts';

  @override
  String get countdownBlockSeconds => 'Segons';

  @override
  String get clockFirstHalf => '1T';

  @override
  String get clockSecondHalf => '2T';

  @override
  String get clubPageFfcvUpload => 'Pujar dades FFCV';

  @override
  String get clubPageFfcvUploadDesc =>
      'Importa els partits i les classificacions de la FFCV';

  @override
  String get clubPageUsers => 'Usuaris';

  @override
  String get clubPageUsersDesc =>
      'Comptes de l\'app: convidar, editar rols, activar i desactivar';

  @override
  String get ffcvTabMatches => 'Partits';

  @override
  String get ffcvTabStandings => 'Classificacions';

  @override
  String get ffcvMatchesHelp =>
      'Descarrega el llistat LstPartidos.csv de la intranet de la FFCV i puja\'l ací. Primer veuràs una vista prèvia; no es guarda res fins que premes «Confirmar».';

  @override
  String get ffcvStandingsHelp =>
      'Descarrega ListadoClasificaciones.xlsx de la intranet de la FFCV i puja\'l ací. L\'arxiu porta totes les classificacions de la Comunitat: només s\'importen els grups dels equips relacionats a Equips FFCV. Abans de guardar res veuràs una vista prèvia.';

  @override
  String get ffcvChooseFile => 'Triar fitxer';

  @override
  String get ffcvChangeFile => 'Canviar fitxer';

  @override
  String get ffcvNoFile => 'Cap fitxer triat';

  @override
  String get ffcvPreview => 'Previsualitzar';

  @override
  String get ffcvConfirm => 'Confirmar la importació';

  @override
  String get ffcvUploading => 'Pujant i processant el fitxer…';

  @override
  String get ffcvSaving => 'Guardant la importació…';

  @override
  String get ffcvNewImport => 'Pujar un altre fitxer';

  @override
  String get ffcvStatusNew => 'Nou';

  @override
  String get ffcvStatusUpdated => 'Actualitzat';

  @override
  String get ffcvStatusUnchanged => 'Sense canvis';

  @override
  String get ffcvStatusNoTeam => 'Sense equip';

  @override
  String get ffcvStatusConflict => 'Conflicte manual';

  @override
  String ffcvCountNew(int n) {
    return '$n nous';
  }

  @override
  String ffcvCountUpdated(int n) {
    return '$n actualitzats';
  }

  @override
  String ffcvCountUnchanged(int n) {
    return '$n sense canvis';
  }

  @override
  String ffcvCountNoTeam(int n) {
    return '$n sense equip';
  }

  @override
  String ffcvCountConflict(int n) {
    return '$n conflictes manuals';
  }

  @override
  String ffcvWeekendSummary(String desde, String hasta, String resumen) {
    return 'Cap de setmana $desde – $hasta: $resumen';
  }

  @override
  String get ffcvNoMatchesFound =>
      'No s\'ha trobat cap partit del Mutxamel a l\'arxiu';

  @override
  String ffcvHomeVs(String rival) {
    return 'Local · $rival';
  }

  @override
  String ffcvAwayVs(String rival) {
    return 'Visitant · $rival';
  }

  @override
  String get ffcvChooseTeam => '— Triar equip —';

  @override
  String ffcvAssignTeamFor(String grupo) {
    return 'Equip per a $grupo';
  }

  @override
  String get ffcvRests => 'Descansen';

  @override
  String get ffcvVanished => 'Ja no apareixen a la FFCV (ajornat?)';

  @override
  String get ffcvVanishedNote =>
      'No s\'esborren ni es modifiquen automàticament.';

  @override
  String get ffcvHasCallup => 'té convocatòria';

  @override
  String get ffcvErrorsTitle => 'Línies que no s\'han pogut llegir';

  @override
  String ffcvErrorLine(int n, String mensaje) {
    return 'Línia $n: $mensaje';
  }

  @override
  String ffcvConfirmMatchesBody(int n, int nuevos, int actualizados) {
    return 'S\'importaran $n partits ($nuevos nous i $actualizados actualitzats). Continuar?';
  }

  @override
  String ffcvResultMatches(int c, int a, int s, int m, int e, int dc, int de) {
    return 'Importació guardada: $c nous, $a actualitzats, $s sense canvis, $m conflictes manuals, $e sense equip. Descansos: +$dc / −$de.';
  }

  @override
  String get ffcvWarnings => 'Avisos';

  @override
  String ffcvStandingsSummary(int filas, int grupos) {
    return '$filas files llegides en $grupos grups. Marca els equips la classificació dels quals vols actualitzar: se substitueix per complet la taula guardada de cadascun.';
  }

  @override
  String get ffcvFound => 'Trobat';

  @override
  String get ffcvNotFound => 'No trobat';

  @override
  String ffcvStandingsLine(String jornada, String pos, String pts, String pj) {
    return 'Jornada $jornada · Pos. $pos · $pts pts · PJ $pj';
  }

  @override
  String ffcvOldFileWarning(String jornada, String guardada) {
    return 'Avís: l\'arxiu és de la jornada $jornada i el guardat és de la jornada $guardada (arxiu antic?). Desmarcat per defecte.';
  }

  @override
  String get ffcvNoTeamsRelated =>
      'No hi ha cap equip relacionat. Afegeix-los a Equips FFCV, al panell web.';

  @override
  String get ffcvUnmappedTitle => 'Equips del club sense grup assignat';

  @override
  String get ffcvUnmappedBody =>
      'Aquestes files del Mutxamel C.F. són a l\'arxiu, però cap relació d\'Equips FFCV les reconeix, així que no s\'importen. Afegeix la relació (competició i lletra) al panell web.';

  @override
  String ffcvConfirmStandingsBody(int n) {
    return 'S\'actualitzarà la classificació de $n equips: se substitueix per complet la taula guardada de cadascun. Continuar?';
  }

  @override
  String get ffcvNothingSelected => 'Marca almenys un equip.';

  @override
  String ffcvResultStandings(int equipos, int filas) {
    return '$equipos equip(s) actualitzat(s), $filas files de classificació guardades.';
  }

  @override
  String get usersSearchHint => 'Cerca per nom o email…';

  @override
  String get usersFilterRole => 'Rol';

  @override
  String get usersAllRoles => 'Tots els rols';

  @override
  String get usersNoRoles => 'Sense rols';

  @override
  String get usersFilterState => 'Estat';

  @override
  String get usersAllStates => 'Tots els estats';

  @override
  String get usersStateActive => 'Activa';

  @override
  String get usersStatePending => 'Pendent d\'activar';

  @override
  String get usersStateExpired => 'Invitació caducada';

  @override
  String get usersStateDisabled => 'Desactivada';

  @override
  String usersCount(int x, int y) {
    return '$x de $y comptes';
  }

  @override
  String get usersNoneMatch => 'Cap compte compleix els filtres';

  @override
  String get usersEmpty => 'Encara no hi ha cap compte de l\'app.';

  @override
  String get usersClearFilters => 'Netejar filtres';

  @override
  String usersLastAccess(String fecha) {
    return 'Última vegada a l\'app: $fecha';
  }

  @override
  String get usersNeverAccessed => 'Última vegada a l\'app: mai';

  @override
  String get usersDetailTitle => 'Compte';

  @override
  String get usersName => 'Nom';

  @override
  String get usersSurname => 'Cognoms';

  @override
  String get usersEditName => 'Editar nom';

  @override
  String get usersNameFromProfile => 'El nom ix de la seua fitxa vinculada.';

  @override
  String get usersSave => 'Guardar';

  @override
  String get usersNameSaved => 'Nom actualitzat.';

  @override
  String get usersLinksTitle => 'Vincles i rols';

  @override
  String get usersNoLinks =>
      'Aquest compte encara no té cap vincle ni rol de club.';

  @override
  String get usersAddLink => 'Afegir vincle o rol';

  @override
  String get usersAddPersonTitle => 'Vincular a una persona';

  @override
  String get usersAddRoleTitle => 'Afegir un rol';

  @override
  String get usersChoosePerson => 'Tria una persona';

  @override
  String get usersNoPeople => 'No hi ha persones sense compte d\'aquest tipus.';

  @override
  String usersRemoveConfirm(String nombre) {
    return 'Llevar «$nombre» d\'aquest compte?';
  }

  @override
  String get usersRemove => 'Llevar';

  @override
  String get usersLinkAdded => 'Vincle o rol afegit.';

  @override
  String get usersLinkRemoved => 'Vincle o rol llevat.';

  @override
  String get usersActivate => 'Activar';

  @override
  String get usersDeactivate => 'Desactivar';

  @override
  String get usersDelete => 'Eliminar invitació';

  @override
  String usersActivateConfirm(String email) {
    return 'Activar el compte de $email? Podrà entrar a l\'app.';
  }

  @override
  String usersDeactivateConfirm(String email) {
    return 'Desactivar el compte de $email? Deixarà de poder entrar a l\'app.';
  }

  @override
  String usersDeleteConfirm(String email) {
    return 'Eliminar la invitació de $email? S\'esborra el compte sense activar.';
  }

  @override
  String get usersActivated => 'Compte activat.';

  @override
  String get usersDeactivated => 'Compte desactivat.';

  @override
  String get usersDeleted => 'Invitació eliminada.';

  @override
  String get usersReadOnlyOwn =>
      'És el teu compte: no es pot modificar des d\'ací.';

  @override
  String get usersReadOnlyAdmin =>
      'És un compte d\'administrador: no es pot modificar des de l\'app.';

  @override
  String get usersSavingError => 'No s\'ha pogut completar l\'acció.';

  @override
  String get ffcvTabVeterans => 'Classificació veterans (LVCA)';

  @override
  String get ffcvVeteransHelp =>
      'Obri ligaveteranosalicante.es/scoretable al navegador, guarda-la com a pàgina web i puja-la ací';

  @override
  String ffcvVeteransSummary(int n) {
    return '$n classificació(ns) on apareix el Mutxamel';
  }

  @override
  String ffcvVeteransRound(int n) {
    return 'Jornada $n (màxim de PJ)';
  }

  @override
  String get ffcvVeteransNewClubs => 'Clubs que es crearan (sense escut)';

  @override
  String get ffcvVeteransNewClubsBody =>
      'No existeixen a Escuts de rivals: es creen en confirmar i l\'escut es puja després.';

  @override
  String ffcvConfirmVeteransBody(int n) {
    return 'Es guardaran $n classificacions: se substitueix la guardada de cadascuna d\'aquestes competicions. Continuar?';
  }

  @override
  String ffcvResultVeterans(int n, int filas) {
    return '$n classificació(ns) guardada(es), $filas files.';
  }

  @override
  String ffcvCreatedClubs(String clubes) {
    return 'Clubs creats sense escut: $clubes';
  }

  @override
  String get navGame => 'Fan Zone';

  @override
  String get homeSeeAllNews => 'Veure totes les notícies';

  @override
  String get gameTitle => 'Mutxigol';

  @override
  String get gameKitLabel => 'Equipació';

  @override
  String get gameKitBlue => 'Blava';

  @override
  String get gameKitPink => 'Rosa';

  @override
  String gameYourRecord(int points) {
    return 'El teu rècord: $points';
  }

  @override
  String get gameNoRecordYet => 'Encara sense rècord';

  @override
  String get gameRankingButton => 'Rànquing';

  @override
  String get gameChooseAliasBanner => 'Tria el teu àlies per eixir al rànquing';

  @override
  String get gameChooseAliasAction => 'Triar àlies';

  @override
  String get gameChangeAliasAction => 'Canviar àlies';

  @override
  String get gameLoginBanner =>
      'Inicia sessió a l\'Àrea Club per a guardar les teues puntuacions';

  @override
  String gameYourAlias(String alias) {
    return 'El teu àlies: $alias';
  }

  @override
  String get gameAliasTitle => 'El teu àlies';

  @override
  String get gameAliasLabel => 'Àlies';

  @override
  String get gameAliasRules =>
      'De 3 a 15 caràcters: lletres, números, espais, guions i guions baixos. Sense emails, telèfons ni paraules malsonants. És l\'únic que veuran els altres al rànquing, mai el teu nom.';

  @override
  String get gameAliasSaved => 'Àlies guardat';

  @override
  String get gameKitSaveError => 'No s\'ha pogut guardar l\'equipació';

  @override
  String get gameLoadError => 'No s\'ha pogut carregar el teu perfil del joc';

  @override
  String get gamePause => 'Pausa';

  @override
  String get gameResume => 'Continuar';

  @override
  String get gameExit => 'Eixir';

  @override
  String get gamePausedTitle => 'Joc en pausa';

  @override
  String get gameGo => 'Au!';

  @override
  String gameScoreLabel(int points) {
    return 'Punts: $points';
  }

  @override
  String get gameCatchHint => 'Arrossega per moure\'t';

  @override
  String get gameOverTitle => 'Fi de la partida';

  @override
  String get gameNewRecord => 'Nou rècord!';

  @override
  String gameFinalScore(int points) {
    return '$points punts';
  }

  @override
  String get gamePlayAgain => 'Una altra vegada';

  @override
  String get gameSaving => 'Guardant la teua puntuació…';

  @override
  String get gameRecordWeek => 'Rècord de la setmana!';

  @override
  String get gameRecordAllTime => 'Rècord històric!';

  @override
  String gamePositionWeek(int position) {
    return 'Esta setmana: lloc $position';
  }

  @override
  String gamePositionAllTime(int position) {
    return 'Històric: lloc $position';
  }

  @override
  String get gameSendError => 'No s\'ha pogut guardar la teua puntuació.';

  @override
  String get gameSessionExpired =>
      'La teua sessió ha caducat. Torna a iniciar sessió a l\'Àrea Club';

  @override
  String get gameUnavailable =>
      'El joc no està disponible ara mateix. Torna-ho a provar més tard';

  @override
  String get gameAliasToSave => 'Tria un àlies per a guardar esta puntuació';

  @override
  String get gameRankingTitle => 'Rànquing';

  @override
  String get gameThisWeek => 'Esta setmana';

  @override
  String get gameAllTime => 'Històric';

  @override
  String get gameRankingEmpty => 'Encara no hi ha puntuacions';

  @override
  String get gameYou => 'Tu';

  @override
  String get gameYourPosition => 'La teua posició';

  @override
  String get gameModTab => 'Joc Mutxigol';

  @override
  String get gameModSearch => 'Buscar per àlies';

  @override
  String get gameModNoProfiles => 'No hi ha perfils del joc';

  @override
  String get gameModHiddenChip => 'Ocult';

  @override
  String get gameModChangeAlias => 'Canviar àlies';

  @override
  String get gameModNewAlias => 'Nou àlies';

  @override
  String get gameModHide => 'Ocultar del rànquing';

  @override
  String get gameModShow => 'Mostrar al rànquing';

  @override
  String get gameModScores => 'Puntuacions';

  @override
  String get gameModDeleteAll => 'Esborrar totes';

  @override
  String get gameModDelete => 'Esborrar';

  @override
  String get gameModNoScores => 'Este perfil no té puntuacions';

  @override
  String gameModConfirmHide(String alias) {
    return 'Ocultar $alias del rànquing?';
  }

  @override
  String gameModConfirmShow(String alias) {
    return 'Mostrar $alias al rànquing?';
  }

  @override
  String get gameModConfirmDeleteScore => 'Esborrar esta puntuació?';

  @override
  String gameModConfirmDeleteAll(String alias) {
    return 'S\'esborraran totes les puntuacions de $alias. Segur?';
  }

  @override
  String get gameModDone => 'Fet';

  @override
  String get gameCatchName => 'Atrapa pilotes';

  @override
  String get gameHeadName => 'Cabdellades';

  @override
  String get gamePairsName => 'Parelles d\'escuts';

  @override
  String get gameCatchShort => 'Atrapa';

  @override
  String get gameHeadShort => 'Cabdellades';

  @override
  String get gamePairsShort => 'Parelles';

  @override
  String get gameCatchHow =>
      'Arrossega Mutxigol i atrapa les pilotes. Deixa caure el que siga roín.';

  @override
  String get gameHeadHow =>
      'Toca per botar i passa entre les columnes de defenses.';

  @override
  String get gamePairsHow =>
      'Troba les 8 parelles d\'escuts en el menor temps.';

  @override
  String get gameHeadHint => 'Toca per botar';

  @override
  String get gameHowToPlay => 'Com es juga?';

  @override
  String get gameLegendTitle => 'Com es juga?';

  @override
  String get gameLegendGotIt => 'Entés';

  @override
  String get gameLegendStart => 'A jugar!';

  @override
  String get gameLegendBall =>
      'Pilota: +1 punt. Si arriba a terra, perds una vida.';

  @override
  String get gameLegendEffect => 'Pilota amb efecte: cau en corba. +1 punt.';

  @override
  String get gameLegendGolden => 'Pilota daurada: +5 punts.';

  @override
  String get gameLegendShield => 'Escut del club: +1 vida (màxim 3).';

  @override
  String get gameLegendFlat =>
      'Pilota punxada: deixa-la caure. Si l\'atrapes, perds una vida.';

  @override
  String get gameLegendRed => 'Targeta roja: perds una vida.';

  @override
  String get gameLegendYellow => 'Targeta groga: amb dues perds una vida.';

  @override
  String get gameLegendBoot =>
      'Bota de tacs: cau ràpid i rebota. Si l\'atrapes, perds una vida.';

  @override
  String get gameLegendWhistle => 'Xiulet: Mutxigol es queda quiet 2 segons.';

  @override
  String gameCatchFrozen(int seconds) {
    return 'Quiet! $seconds s';
  }

  @override
  String get gameYellowCards => 'Grogues';

  @override
  String get gamePairsNoShields =>
      'Encara no hi ha escuts suficients per a jugar';

  @override
  String get gamePairsLoading => 'Carregant escuts…';

  @override
  String gameFinalTime(String time) {
    return 'Temps: $time';
  }

  @override
  String gameYourBestTime(String time) {
    return 'El teu millor temps: $time';
  }

  @override
  String gameAttempts(int count) {
    return 'Intents: $count';
  }

  @override
  String gameModMarks(int catches, int heads, String pairs) {
    return 'Atrapa $catches · Cabdellades $heads · Parelles $pairs';
  }

  @override
  String get nextMatchTitle => 'El teu pròxim partit';

  @override
  String nextMatchCoachTeam(String team) {
    return 'El teu equip · $team';
  }

  @override
  String get nextMatchCalledUp => 'Convocat';

  @override
  String nextMatchCitation(String time, String place) {
    return 'Citació $time a $place';
  }

  @override
  String nextMatchCitationNoPlace(String time) {
    return 'Citació $time';
  }

  @override
  String nextMatchKit(String name) {
    return 'Equipatge $name';
  }

  @override
  String nextMatchBackpack(String name) {
    return 'A la motxilla: $name';
  }

  @override
  String nextMatchInvitedWith(String team) {
    return 'Convidat amb $team';
  }

  @override
  String get nextMatchNotCalledUp => 'No convocat';

  @override
  String get nextMatchAbsenceJustified => 'Absència justificada';

  @override
  String get nextMatchNoCallup => 'Convocatòria encara no publicada';

  @override
  String nextMatchCallupPublished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Convocatòria publicada · $count convocats',
      one: 'Convocatòria publicada · 1 convocat',
    );
    return '$_temp0';
  }

  @override
  String get nextMatchCallupUnpublished => 'Convocatòria sense publicar';

  @override
  String get pendingTitle => 'Pendents';

  @override
  String get pendingAllDone => 'Tot al dia ✓';

  @override
  String get pendingSeeAll => 'Veure\'ls tots';

  @override
  String get matchesFilterAll => 'Tots';

  @override
  String get matchesFilterMine => 'Els meus equips';

  @override
  String get fanZoneTitle => 'Fan Zone';

  @override
  String get fanZoneSongCard => 'Cançó del club';

  @override
  String get fanZoneLyrics => 'Lletra';

  @override
  String get fanZoneListenSpotify => 'Escoltar a Spotify';

  @override
  String get fanZoneWatchYoutube => 'Veure a YouTube';

  @override
  String get fanZoneGamesSection => 'Jocs de Mutxigol';

  @override
  String get fanZonePlaySong => 'Reproduir la cançó';

  @override
  String get fanZonePauseSong => 'Pausar la cançó';

  @override
  String get fanZoneLoadingSong => 'Carregant la cançó';

  @override
  String get fanZoneSongPosition => 'Posició de la cançó';

  @override
  String get fanZoneSongError => 'No s\'ha pogut reproduir la cançó';

  @override
  String get weeklyScheduleCoordinationNote =>
      'L\'horari setmanal el gestiona la coordinació. Pots cancel·lar un entrenament o crear-ne un de solt.';

  @override
  String get looseSessionAddButton => 'Crear entrenament solt';

  @override
  String get looseSessionFormTitle => 'Entrenament solt';

  @override
  String get looseSessionDateLabel => 'Data';

  @override
  String get looseSessionCreatedSuccess => 'Entrenament creat.';

  @override
  String looseSessionHolidayConfirm(String name) {
    return 'És festiu ($name). Vols crear l\'entrenament igualment?';
  }

  @override
  String get looseSessionHolidayCreateAnyway => 'Crear igualment';

  @override
  String calendarHolidayRow(String name, String range) {
    return 'Festiu: $name ($range)';
  }

  @override
  String get clubPageHolidays => 'Festius';

  @override
  String get clubPageHolidaysDesc =>
      'Períodes en què l\'horari setmanal no genera entrenaments';

  @override
  String get holidaysTitle => 'Festius';

  @override
  String get holidaysEmpty => 'No hi ha períodes festius en aquesta temporada.';

  @override
  String get holidaysAdd => 'Afegir festiu';

  @override
  String holidayDaysCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dies',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String get holidayAllClub => 'Tot el club';

  @override
  String get holidayFormTitleNew => 'Nou festiu';

  @override
  String get holidayFormTitleEdit => 'Editar festiu';

  @override
  String get holidayNameLabel => 'Nom';

  @override
  String get holidayStartLabel => 'Inici';

  @override
  String get holidayEndLabel => 'Fi';

  @override
  String get holidayCategoriesLabel => 'Categories afectades';

  @override
  String get holidayEditTooltip => 'Editar festiu';

  @override
  String get holidayDeleteTooltip => 'Esborrar festiu';

  @override
  String get holidayDeleteConfirmTitle => 'Vols esborrar el festiu?';

  @override
  String get holidayDeleteConfirmMessage =>
      'Es tornaran a generar els entrenaments d\'aquestes dates.';

  @override
  String get holidayNameRequired => 'Escriu el nom del festiu.';

  @override
  String get holidayEndBeforeStart =>
      'La data de fi no pot ser anterior a la d\'inici.';

  @override
  String get holidayTooLong => 'Un festiu no pot durar més de 90 dies.';

  @override
  String get holidayNeedsCategory =>
      'Tria almenys una categoria o activa «Tot el club».';

  @override
  String get holidaySummaryTitle => 'Fet';

  @override
  String holidaySummaryRemoved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S\'han tret $count entrenaments',
      one: 'S\'ha tret $count entrenament',
    );
    return '$_temp0';
  }

  @override
  String holidaySummaryCancelled(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count cancel·lats perquè tenien assistència)',
      one: '($count cancel·lat perquè tenia assistència)',
    );
    return '$_temp0';
  }

  @override
  String holidaySummaryRegenerated(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S\'han tornat a generar $count entrenaments.',
      one: 'S\'ha tornat a generar $count entrenament.',
    );
    return '$_temp0';
  }

  @override
  String holidaySummaryNotified(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S\'ha avisat $count equips.',
      one: 'S\'ha avisat $count equip.',
    );
    return '$_temp0';
  }

  @override
  String get holidaySummaryNothing => 'No ha canviat cap entrenament.';

  @override
  String get matchRivalWithdrawn => 'Rival retirat';

  @override
  String get statsButton => 'Estadístiques';

  @override
  String get statsPageTitle => 'Estadístiques de la temporada';

  @override
  String get statsPosition => 'Posició';

  @override
  String get statsPoints => 'Punts';

  @override
  String get statsForm => 'Ratxa';

  @override
  String get statsLeaders => 'Líders';

  @override
  String get statsGoals => 'Gols';

  @override
  String get statsMinutes => 'Minuts';

  @override
  String get statsCards => 'Targetes';

  @override
  String get statsSquad => 'Plantilla';

  @override
  String get statsSortBy => 'Ordena per';

  @override
  String get statsSortMatches => 'Partits';

  @override
  String get statsSortNumber => 'Dorsal';

  @override
  String get statsMinShort => 'Min.';

  @override
  String get statsYellowShort => 'TG';

  @override
  String get statsRedShort => 'TV';

  @override
  String get statsMinutesNote =>
      'Els minuts no es mostren perquè en alguns partits no es van registrar tots els canvis i expulsions.';

  @override
  String get statsEmpty => 'Encara no hi ha partits amb estadístiques';

  @override
  String get statsLoadError => 'No s\'han pogut carregar les estadístiques';

  @override
  String get statsPlayerUnavailable => 'Estadístiques no disponibles';

  @override
  String get statsMatchesPlayed => 'Partits jugats';

  @override
  String get statsStarts => 'Titular';

  @override
  String get statsSubs => 'Suplent';

  @override
  String get statsCalledUp => 'Convocatòries';

  @override
  String get statsYellows => 'Grogues';

  @override
  String get statsReds => 'Vermelles';

  @override
  String get statsRoundByRound => 'Jornada a jornada';

  @override
  String get statsLegendStarter => 'Titular';

  @override
  String get statsLegendSubIn => 'Entra de suplent';

  @override
  String get statsLegendBench => 'Convocat sense jugar';

  @override
  String get statsLegendNotCalled => 'No convocat';

  @override
  String get statsLegendNoData => 'Sense minuts';

  @override
  String statsRound(int n) {
    return 'J$n';
  }

  @override
  String get statsHomeCardTitle => 'Líders del Primer Equip';

  @override
  String get statsTopScorer => 'Màxim golejador';

  @override
  String get statsLastFive => 'Últims 5 partits';

  @override
  String get statsCup => 'Copa';

  @override
  String get statsPlayerColumn => 'Jugador';

  @override
  String get clubPageSchedules => 'Horaris';

  @override
  String get clubPageSchedulesDesc =>
      'Horari setmanal d\'entrenaments de tots els equips';

  @override
  String get schedulesTitle => 'Horaris';

  @override
  String get scheduleEndTimeLabel => 'Hora de fi';

  @override
  String get scheduleEndTimeClear => 'Llevar l\'hora de fi';

  @override
  String get scheduleEndTimeAfterStart =>
      'L\'hora de fi ha de ser posterior a la d\'inici';

  @override
  String get scheduleEndTimeTooLong =>
      'L\'entrenament no pot durar més de 3 hores';

  @override
  String get scheduleOutOfRange =>
      'Els entrenaments de l\'horari setmanal són entre les 15:00 i les 23:00.';

  @override
  String timeRangeSemantics(String desde, String hasta) {
    return 'de $desde a $hasta';
  }

  @override
  String get schedulesShowInactive => 'Mostrar inactius';

  @override
  String get schedulesInactive => 'Inactiu';

  @override
  String get schedulesAdd => 'Afegir horari';

  @override
  String get schedulesTeamsWithout => 'Equips sense horari';

  @override
  String get schedulesAllCategories => 'Totes';

  @override
  String get schedulesCategoryLabel => 'Categoria';

  @override
  String get schedulesTeamLabel => 'Equip';

  @override
  String get schedulesEmpty => 'Encara no hi ha horaris en esta temporada';

  @override
  String get schedulesNoneThatDay => 'No hi ha horaris este dia';

  @override
  String get schedulesSaved =>
      'Horari guardat. L\'equip rebrà l\'avís en uns minuts.';

  @override
  String get schedulesDeleted =>
      'Horari esborrat. L\'equip rebrà l\'avís en uns minuts.';

  @override
  String get schedulesDayShort1 => 'Dl';

  @override
  String get schedulesDayShort2 => 'Dt';

  @override
  String get schedulesDayShort3 => 'Dc';

  @override
  String get schedulesDayShort4 => 'Dj';

  @override
  String get schedulesDayShort5 => 'Dv';

  @override
  String get schedulesDayShort6 => 'Ds';

  @override
  String get schedulesDayShort7 => 'Dg';

  @override
  String get trainingPlaceOther => 'Altre…';

  @override
  String get trainingPlaceOtherHint => 'Escriu el lloc';

  @override
  String get trainingPlaceNone => 'Sense lloc';

  @override
  String get trainingNotesLabel => 'Observacions';

  @override
  String get trainingNotesHelpWeekly =>
      'Es copia a tots els entrenaments d\'aquest horari. Només ho veu el cos tècnic.';

  @override
  String get trainingNotesHelpSession => 'Només ho veu el cos tècnic.';

  @override
  String get trainingNotesTooLong =>
      'Les observacions no poden passar de 500 caràcters';

  @override
  String get scheduleGroupFutsal => 'Futbol Sala';

  @override
  String get scheduleViewAsGrid => 'Veure com a quadrant';

  @override
  String get trainingZoneHalf1 => 'Meitat 1';

  @override
  String get trainingZoneHalf2 => 'Meitat 2';

  @override
  String get scheduleGroupHogar => 'Llar Provincial';

  @override
  String get scheduleDurationNoEnd => 'sense hora de fi';

  @override
  String get trainingZoneNone => 'Sense zona';

  @override
  String get scheduleGroupNoZone => 'Els Oms · sense zona';

  @override
  String get scheduleGroupOthers => 'Altres';

  @override
  String get trainingZoneWhole => 'Camp sencer';

  @override
  String get trainingZoneLabel => 'Zona';

  @override
  String scheduleDurationHours(int horas) {
    return '$horas h';
  }

  @override
  String scheduleDurationHoursMinutes(int horas, int minutos) {
    return '$horas h $minutos';
  }

  @override
  String scheduleDurationMinutes(int minutos) {
    return '$minutos min';
  }

  @override
  String get bootGreetingChristmas => 'Bon Nadal!';

  @override
  String bootGreetingNewYear(String year) {
    return 'Bon $year!';
  }

  @override
  String get bootGreetingKings => 'Bon dia de Reis!';

  @override
  String get bootGreetingSummer => 'Bon estiu!';

  @override
  String get bootGreetingValencianDay => 'Bon 9 d\'Octubre!';

  @override
  String get bootGreetingMoorsChristians =>
      'Bones Festes de Moros i Cristians!';

  @override
  String get bootGreetingBreastCancer => 'Junts contra el càncer de mama';

  @override
  String get holidayThemeLabel => 'Tema de l\'app';

  @override
  String get holidayThemeNone => 'Cap';

  @override
  String get holidayThemeChristmas => 'Nadal';

  @override
  String get holidayThemeNewYear => 'Cap d\'Any';

  @override
  String get holidayThemeKings => 'Dia de Reis';

  @override
  String get holidayThemeSummer => 'Estiu';

  @override
  String get holidayThemeValencianDay => 'Dia de la Comunitat Valenciana';

  @override
  String get holidayThemeMoorsChristians => 'Moros i Cristians';

  @override
  String get holidayThemeBreastCancer => 'Dia del càncer de mama';

  @override
  String get holidayOnlyThemeLabel =>
      'Només tema (no lleva entrenaments ni avisa)';

  @override
  String get holidayOnlyThemeBadge => 'Només tema';

  @override
  String get holidayThemeHelp =>
      'Mentre dure el període, la pantalla d\'arrencada de l\'app porta adorns d\'aquella època. Activa \"Només tema\" per a dates en què s\'entrena amb normalitat.';

  @override
  String get holidayOnlyThemeSaved =>
      'Període guardat. No canvia cap entrenament.';

  @override
  String get matchStatusSuspended => 'Suspès';

  @override
  String get matchSuspendedPendingDate => 'Pendent de nova data';

  @override
  String get matchModePlayed => 'Jugat';

  @override
  String get matchModeSuspended => 'Suspès';

  @override
  String get matchSuspendReasonLabel => 'Motiu (opcional)';

  @override
  String get matchSuspendReasonHelp =>
      'Ho veurà tothom. No hi posis noms ni dades personals.';

  @override
  String get matchSuspendNotifyLabel => 'Avisar l\'equip';

  @override
  String get matchSuspendNotifyHelp =>
      'Jugadors, famílies i cos tècnic rebran una notificació.';

  @override
  String get matchSuspendButton => 'Marcar com a suspès';

  @override
  String get matchSuspendedSaved => 'Partit marcat com a suspès.';

  @override
  String get matchSuspendRemoveButton => 'Treure la suspensió';

  @override
  String get matchSuspendRemoved => 'Suspensió treta.';

  @override
  String get matchSuspendDiscardTitle => 'Descartar els gols?';

  @override
  String get matchSuspendDiscardMessage =>
      'Si marques el partit com a suspès es perdran els gols que has escrit i no has guardat.';

  @override
  String get matchSuspendDiscardConfirm => 'Descartar';

  @override
  String get matchSuspendMenuAction => 'Suspendre el partit';

  @override
  String get matchSuspendDialogTitle => 'Suspendre el partit';

  @override
  String get matchSuspendChangeDateWarning =>
      'En canviar la data, el partit deixarà d\'estar suspès.';

  @override
  String get matchSuspendedShareLabel => 'SUSPÈS';

  @override
  String get weekendSuspended => 'Suspesos';

  @override
  String get clubPageThemes => 'Temes';

  @override
  String get clubPageThemesDesc =>
      'Adorns de la pantalla d\'arrencada per dates';

  @override
  String get themesTitle => 'Temes de l\'app';

  @override
  String themesTodayActive(Object nombre) {
    return 'Tema de l\'app hui: $nombre';
  }

  @override
  String get themesTodayNone => 'Tema de l\'app hui: cap';

  @override
  String get themesEmpty =>
      'Encara no hi ha temes. Crea\'n un perquè la pantalla d\'arrencada porte adorns en unes dates.';

  @override
  String get themesAdd => 'Afegir tema';

  @override
  String get themeStateActive => 'Actiu';

  @override
  String get themeStateNext => 'Pròxim';

  @override
  String get themeStatePast => 'Passat';

  @override
  String get themeHiddenBadge => 'Ocult per un altre tema';

  @override
  String get themeWinsToday => 'Es veu hui';

  @override
  String get themeFormTitleNew => 'Nou tema';

  @override
  String get themeFormTitleEdit => 'Editar tema';

  @override
  String get themeNameLabel => 'Nom';

  @override
  String get themeNameRequired => 'Escriu el nom del tema.';

  @override
  String get themeSelectLabel => 'Tema';

  @override
  String get themeSelectRequired => 'Tria un tema.';

  @override
  String themeOverlap(Object nombre) {
    return 'Se solapa amb \"$nombre\". Eixos dies es veurà el que comença més tard.';
  }

  @override
  String get themePreview => 'Vista prèvia';

  @override
  String get themeEditTooltip => 'Editar tema';

  @override
  String get themeDeleteTooltip => 'Esborrar tema';

  @override
  String get themeDeleteConfirmTitle => 'Vols esborrar el tema?';

  @override
  String get themeDeleteConfirmMessage =>
      'La pantalla d\'arrencada deixarà de portar eixos adorns en eixes dates.';

  @override
  String get themeSaved => 'Tema guardat.';

  @override
  String get themeDeleted => 'Tema esborrat.';
}
