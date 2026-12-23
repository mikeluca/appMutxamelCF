// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navMatches => 'Matches';

  @override
  String get navStore => 'Store';

  @override
  String get navClub => 'Club';

  @override
  String get retry => 'Retry';

  @override
  String get linkOpenError => 'Could not open the link';

  @override
  String get homeNotificationsTooltip => 'Notifications';

  @override
  String get homeAreaClub => 'Club Area';

  @override
  String get homeLatestNews => 'Latest news';

  @override
  String get homeOurSponsors => 'Our sponsors';

  @override
  String get homeSponsorsHint => 'Tap a sponsor to learn more about them.';

  @override
  String get homeNewsLoadError => 'The news could not be loaded.';

  @override
  String get homeNoNewsAvailable => 'No news available.';

  @override
  String get homeMatchLoadError => 'The match could not be loaded.';

  @override
  String get matchUpcoming => 'NEXT MATCH';

  @override
  String get matchUpcomingFirstTeam => 'NEXT MATCH FIRST TEAM';

  @override
  String get matchLastResult => 'LATEST RESULT';

  @override
  String get matchLastResultFirstTeam => 'LATEST RESULT FIRST TEAM';

  @override
  String get matchVs => 'VS';

  @override
  String get matchNoMatch => 'NO MATCH';

  @override
  String get matchNoMatchFirstTeam => 'NO MATCH FIRST TEAM';

  @override
  String get matchNoMatchThisRound => 'No match this matchday';

  @override
  String get matchTeamHasNoMatch => 'Has no match';

  @override
  String get matchTeamRests => 'Rest week';

  @override
  String get matchesCalendarTitle => 'CALENDAR';

  @override
  String get matchesCalendarSubtitle => 'Matches and results of our teams';

  @override
  String get matchesNoMatchesAvailable => 'No matches available.';

  @override
  String get matchesLoadError => 'The matches could not be loaded.';

  @override
  String get matchesNoCategory => 'No category';

  @override
  String get matchesResult => 'RESULT';

  @override
  String get matchesRestsThisRound => 'Resting this matchday';

  @override
  String get newsTitle => 'News';

  @override
  String get newsDetailTitle => 'News';

  @override
  String get newsLoadMore => 'Load more news';

  @override
  String get newsLoadMoreError => 'Could not load more news.';

  @override
  String get storeTitle => 'Store';

  @override
  String get storeHeroKicker => 'MUTXAMEL C.F.';

  @override
  String get storeHeroTitle => 'Wear the colors';

  @override
  String get storeHeroSubtitle =>
      'The club\'s new collection is here. Choose your garment, select your sizes and send us your order.';

  @override
  String get storeProductShirtTitle => 'Official shirt';

  @override
  String get storeProductShirtDescription =>
      'The essence of Mutxamel C.F., once again dressed in blue. Our home kit combines the club\'s tradition and identity with a modern design.';

  @override
  String get storeProductSecondKitTitle => 'Second kit';

  @override
  String get storeProductSecondKitDescription =>
      'Much more than a shirt. Our second kit, in pink, comes from a very special collaboration with the Spanish Association Against Cancer, bringing together sport, commitment and solidarity.';

  @override
  String get storeProductSecondKitNote =>
      'Collaboration with the Spanish Association Against Cancer';

  @override
  String get storeUnits => 'Units';

  @override
  String storeSizeUnitLabel(int n) {
    return 'Size for unit $n';
  }

  @override
  String get storeSizeGuideTitle => 'Size guide';

  @override
  String get storeSizeGuideHint =>
      'Measure a garment that fits you well and compare it with these approximate measurements.';

  @override
  String get storeSizeGuideSize => 'Size';

  @override
  String get storeSizeGuideChest => 'Chest (cm)';

  @override
  String get storeSizeGuideLength => 'Length (cm)';

  @override
  String get storeCustomerDataTitle => 'Your details';

  @override
  String get storeCustomerDataHint =>
      'We\'ll write to you to confirm availability and payment method.';

  @override
  String get storeFullNameLabel => 'Full name';

  @override
  String get storePhoneLabel => 'Phone (optional)';

  @override
  String get storeEmailLabel => 'Email';

  @override
  String get storePrivacyAcceptPrefix =>
      'I accept the processing of my data according to the ';

  @override
  String get storePrivacyPolicyLink => 'privacy policy';

  @override
  String get storeCreateOrderButton => 'PLACE ORDER';

  @override
  String get storeSendingButton => 'Sending...';

  @override
  String get storeErrorEnterName => 'Enter your full name.';

  @override
  String get storeErrorInvalidEmail => 'Enter a valid email.';

  @override
  String get storeErrorAcceptPrivacy => 'You must accept the privacy policy.';

  @override
  String storeErrorSelectSizeForProduct(String producto) {
    return 'Select the size for each unit of \"$producto\".';
  }

  @override
  String get storeErrorSelectAtLeastOne =>
      'Select at least one garment and its units.';

  @override
  String get storeOrderSentMessage =>
      'Order sent. We\'ll get in touch to confirm payment and pickup/delivery.';

  @override
  String get clubTitle => 'Club';

  @override
  String get clubFullName => 'Mutxamel Club de Fútbol';

  @override
  String get clubTagline => 'Where we are and how to contact the club';

  @override
  String get clubSettingsTooltip => 'Settings';

  @override
  String get clubWhereWeAre => 'Where we are';

  @override
  String get clubAddress => 'Address';

  @override
  String get clubWebsite => 'Website';

  @override
  String get clubPhone => 'Phone';

  @override
  String get clubEmail => 'Email';

  @override
  String get clubFollowUs => 'Follow us';

  @override
  String get clubViewOnGoogleMaps => 'View on Google Maps';

  @override
  String clubCopyright(int year) {
    return '© $year Mutxamel Club de Fútbol';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionApplication => 'Application';

  @override
  String get settingsNotifAnonymousHint =>
      'Turn these on even if you don\'t have a club account.';

  @override
  String get settingsNotifNewsAnon => 'News';

  @override
  String get settingsNotifNewsAnonSubtitle => 'Receive alerts for new news';

  @override
  String get settingsNotifTopicsError =>
      'Couldn\'t turn on the alerts right now. We\'ll try again when you open the app.';

  @override
  String get settingsNotifResultsFirstTeam => 'Live results for the first team';

  @override
  String get settingsNotifResultsFirstTeamSubtitle =>
      'Live alerts for goals and results';

  @override
  String get settingsPreferencesLoadError => 'Could not load preferences';

  @override
  String get settingsPreferenceSaveError => 'Could not save the preference';

  @override
  String get settingsNotifGeneral => 'Notifications';

  @override
  String get settingsNotifGeneralSubtitleOn =>
      'Receive notifications from the club';

  @override
  String get settingsNotifGeneralSubtitleOff => 'Do not receive notifications';

  @override
  String get settingsNotifNews => 'News';

  @override
  String get settingsNotifNewsSubtitle => 'Receive alerts about new news';

  @override
  String get settingsNotifMessages => 'Messages';

  @override
  String get settingsNotifMessagesSubtitle => 'Receive alerts for new messages';

  @override
  String get settingsNotifResults => 'Results';

  @override
  String get settingsNotifResultsSubtitle => 'Receive alerts about results';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceSubtitle => 'Choose how you want to see the app';

  @override
  String get settingsThemeAuto => 'Automatic';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSubtitle => 'Choose the app language';

  @override
  String get settingsLanguageSpanish => 'Spanish';

  @override
  String get settingsLanguageValencian => 'Valencian';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsAboutApp => 'About Mutxamel C.F.';

  @override
  String get settingsAboutAppSubtitle => 'App information';

  @override
  String get loginHeading => 'Sign in to the Club Area';

  @override
  String get loginSubtitle => 'Enter your details to sign in';

  @override
  String get loginEmailRequired => 'Enter your email';

  @override
  String get loginEmailInvalid => 'Enter a valid email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordRequired => 'Enter your password';

  @override
  String get loginButton => 'Sign in';

  @override
  String get activateAccountButton => 'Activate account';

  @override
  String get clubPageDefaultMember => 'Club member';

  @override
  String get clubPageSectionClub => 'Club';

  @override
  String get clubPageMyPlayers => 'My players';

  @override
  String get clubPageMyPlayersDesc => 'Players linked to your account';

  @override
  String get clubPageFees => 'Fees';

  @override
  String get clubPageFeesDesc => 'Your players\' fees and their status';

  @override
  String get clubPageFeesComingSoonDesc => 'Coming soon';

  @override
  String get clubPageFeesComingSoonMessage =>
      'We\'re working on this feature. It will be available soon.';

  @override
  String get clubPageMyTeams => 'My teams';

  @override
  String get clubPageMyTeamsDesc => 'Teams linked to your activity in the club';

  @override
  String get clubPageMyMatches => 'My matches';

  @override
  String get clubPageMyMatchesDesc => 'Upcoming matches and results';

  @override
  String get clubPageCalendar => 'Calendar';

  @override
  String get clubPageCalendarDesc =>
      'Your schedule: trainings and matches for your teams';

  @override
  String get clubPageLiveMatch => 'Live match';

  @override
  String get clubPageLiveMatchDesc => 'Live alerts for the first team';

  @override
  String get clubPageSocialImages => 'Social media images';

  @override
  String get clubPageSocialImagesDesc =>
      'Preview, results and posters for the First Team and the reserve team';

  @override
  String get clubPageCommunications => 'Communications';

  @override
  String get clubPageCommunicationsDesc => 'Club notices and communications';

  @override
  String get clubPageSectionAccount => 'My account';

  @override
  String get clubSectionPlayer => 'Player';

  @override
  String get clubSectionFamily => 'Family';

  @override
  String get clubSectionCoach => 'Coach';

  @override
  String get clubSectionCoordination => 'Coordination';

  @override
  String get clubSectionAdministration => 'Administration';

  @override
  String get clubSectionBroadcast => 'Live & social media';

  @override
  String get clubPageMyProfile => 'My profile';

  @override
  String get clubPageMyProfileDesc => 'Your personal details and settings';

  @override
  String get clubPageLogout => 'Sign out';

  @override
  String aboutVersionText(String version) {
    return 'Version $version';
  }

  @override
  String aboutVersionTextWithBuild(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutSectionClub => 'The club';

  @override
  String get aboutClubDescription =>
      'The official Mutxamel Club de Fútbol app keeps you up to date with call-ups, training sessions, results and club communications, wherever you are.';

  @override
  String get aboutSectionContact => 'Contact';

  @override
  String get aboutSectionLegal => 'Legal';

  @override
  String get aboutPrivacyPolicy => 'Privacy policy';

  @override
  String get aboutPrivacyPolicySubtitle => 'How we handle your data';

  @override
  String get aboutThirdPartyLicenses => 'Third-party licenses';

  @override
  String get aboutThirdPartyLicensesSubtitle =>
      'Open-source software used in the app';

  @override
  String get aboutAppTagline => 'Official app of Mutxamel Club de Fútbol';

  @override
  String get mailAppOpenError => 'The mail app could not be opened';

  @override
  String get profileLoadError => 'The profile could not be loaded.';

  @override
  String get defaultUser => 'User';

  @override
  String get profileSectionMyData => 'My details';

  @override
  String get profileSectionSettings => 'Settings';

  @override
  String get profileSettingsSubtitle => 'Notifications, appearance and app';

  @override
  String get profileRole => 'Role';

  @override
  String get roleFamiliar => 'Family member';

  @override
  String get roleJugador => 'Player';

  @override
  String get roleEntrenador => 'Coach';

  @override
  String get roleCoordinador => 'Coordinator';

  @override
  String get roleRetransmision => 'Broadcast';

  @override
  String get roleRrss => 'Social media';

  @override
  String get roleAdministrador => 'Administrator';

  @override
  String get roleSocio => 'Member';

  @override
  String get noPlayersLinked => 'You have no players linked to your account.';

  @override
  String playersLinkedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linked players',
      one: '$count linked player',
    );
    return '$_temp0';
  }

  @override
  String get fieldTeam => 'Team';

  @override
  String get playerNoTeamThisSeason => 'No team this season';

  @override
  String get fieldSport => 'Sport';

  @override
  String get sportFootball => 'Football';

  @override
  String get fieldDorsal => 'Number';

  @override
  String get fieldPosition => 'Position';

  @override
  String get playerEditTooltip => 'Edit number and position';

  @override
  String get playerDorsalInvalid => 'The number must be between 1 and 99';

  @override
  String get playerDataUpdated => 'Player details updated';

  @override
  String get playerPositionNone => 'No position';

  @override
  String get settingsCrashReports => 'Send crash reports';

  @override
  String get settingsCrashReportsSubtitle =>
      'If the app closes unexpectedly, a technical report without personal data is sent so we can fix it.';

  @override
  String get notifPromptTitle => 'Don\'t miss anything from Mutxamel C.F.';

  @override
  String get notifPromptBenefitGoals => 'Goals and results as they happen';

  @override
  String get notifPromptBenefitCallups => 'Call-ups and schedule changes';

  @override
  String get notifPromptBenefitNews => 'Club news and notices';

  @override
  String get notifPromptEnable => 'Turn on notifications';

  @override
  String get notifPromptNotNow => 'Not now';

  @override
  String get notifDeniedTitle => 'Notifications are off';

  @override
  String get notifDeniedBody =>
      'To receive the club\'s alerts, turn them on in your device settings.';

  @override
  String get openSettingsAction => 'Open settings';

  @override
  String get welcomeLanguageTitle => 'Choose your language';

  @override
  String get welcomeLanguageSubtitle => 'You can change it later in Settings.';

  @override
  String get welcomeContinue => 'Continue';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String welcomeStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get welcomeSwitchResults => 'Results';

  @override
  String get welcomeSwitchNews => 'News';

  @override
  String get calendarAddButton => 'Add to my calendar';

  @override
  String get calendarAddDenied =>
      'The event was not added. If you did not allow calendar access, you can turn it on in settings.';

  @override
  String get calendarAddError =>
      'The match could not be added to the calendar.';

  @override
  String calendarNoteRound(int round) {
    return 'Round $round';
  }

  @override
  String calendarNoteMeetTime(String time) {
    return 'Meeting time: $time';
  }

  @override
  String calendarNoteMeetPlace(String place) {
    return 'Meeting place: $place';
  }

  @override
  String calendarNoteKit(String kit) {
    return 'Kit: $kit';
  }

  @override
  String get playerPositionLegacyHint =>
      'This text is not in the list: it will be removed when saving unless you pick a position.';

  @override
  String playerPositionCurrent(String text) {
    return '$text (current)';
  }

  @override
  String get positionPORTERO => 'Goalkeeper';

  @override
  String get positionDEFENSA => 'Defender';

  @override
  String get positionCENTROCAMPISTA => 'Midfielder';

  @override
  String get positionEXTREMO => 'Winger';

  @override
  String get positionDELANTERO => 'Forward';

  @override
  String get allTeamsTitle => 'All teams';

  @override
  String get noTeamsAvailable => 'No teams available.';

  @override
  String get noTeamsAssociated =>
      'You have no teams associated with your account.';

  @override
  String get playerCountLabel => 'Number of players';

  @override
  String get teamsLoadError => 'The teams could not be loaded.';

  @override
  String get markAllReadTooltip => 'Mark all as read';

  @override
  String get notificationsLoadError => 'The notifications could not be loaded.';

  @override
  String get noNotifications => 'You have no notifications.';

  @override
  String get notificationsSignedOutMessage =>
      'Sign in to the Club Area to see your personal alerts (call-ups, messages…)';

  @override
  String get notificationsPublicHint =>
      'News and results alerts are turned on in Club → Settings';

  @override
  String get notificationsOpenSettings => 'Go to Settings';

  @override
  String get loginForgotPassword => 'Forgot your password?';

  @override
  String get recoverTitle => 'Recover password';

  @override
  String get recoverSubtitle =>
      'We will email you a code so you can choose a new password.';

  @override
  String get recoverSendCode => 'Send code';

  @override
  String get recoverCodeSent =>
      'If the email has an account at the club, you will receive a code in a few minutes. Check your spam folder too.';

  @override
  String get recoverResetHeading => 'Choose your new password';

  @override
  String get recoverChangePassword => 'Change password';

  @override
  String get recoverResend => 'Resend code';

  @override
  String recoverResendIn(String time) {
    return 'Resend code ($time)';
  }

  @override
  String get recoverPasswordChanged => 'Password changed';

  @override
  String get recoverCodeInvalid => 'Wrong or expired code';

  @override
  String get recoverTooManyAttempts =>
      'Too many attempts. Wait a few minutes and try again.';

  @override
  String get recoverChangedLoginHint =>
      'Your password has been changed. Sign in with the new password.';

  @override
  String get recoverNotActivated =>
      'Have not activated your account yet? Use the code in';

  @override
  String get markAllReadError =>
      'The notifications could not be marked as read.';

  @override
  String todayAt(String time) {
    return 'Today, $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'Yesterday, $time';
  }

  @override
  String get noFeesRegistered =>
      'There are no fees registered for your players.';

  @override
  String playersCountSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '$count player',
    );
    return '$_temp0';
  }

  @override
  String feesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fees',
      one: '$count fee',
    );
    return '$_temp0';
  }

  @override
  String get feesAllPaidSuffix => ' · all paid';

  @override
  String feesPendingSuffix(int pending) {
    return ' · $pending pending';
  }

  @override
  String get noPaymentRegistered => 'This fee has no payments registered yet.';

  @override
  String get close => 'Close';

  @override
  String get noDateRegistered => 'No date registered';

  @override
  String get methodNotIndicated => 'Method not indicated';

  @override
  String get feeStatusOverdue => 'Overdue';

  @override
  String get feeStatusPaid => 'Paid';

  @override
  String get feeStatusPartial => 'Partial payment';

  @override
  String get feeStatusPending => 'Pending';

  @override
  String get chatDefaultTitle => 'Chat';

  @override
  String get chatNoMessages => 'No messages yet. Write the first one.';

  @override
  String get chatMessageHint => 'Write a message...';

  @override
  String get tabConversations => 'Conversations';

  @override
  String get tabReceived => 'Received';

  @override
  String get tabSent => 'Sent';

  @override
  String get newButton => 'New';

  @override
  String get noConversations => 'You have no conversations';

  @override
  String get noConversationsSubtitle => 'Your private chats will appear here.';

  @override
  String get noCommunicationsReceived => 'You have no communications';

  @override
  String get noCommunicationsReceivedSubtitleGlobal =>
      'The club\'s communications will appear here.';

  @override
  String get noCommunicationsReceivedSubtitleTeam =>
      'Your teams\' communications will appear here.';

  @override
  String get noCommunicationsSent => 'You haven\'t sent any communications';

  @override
  String get noCommunicationsSentSubtitle =>
      'The communications you send will appear here.';

  @override
  String get splashTagline => 'The official club app';

  @override
  String get activateHeading => 'Activate your account';

  @override
  String get activateSubtitle =>
      'Enter your email and the 6-digit code the club sent you by email, and choose your password.';

  @override
  String get codeLabel => '6-digit code';

  @override
  String get codeRequired => 'Enter the code we sent you by email';

  @override
  String get codeLength => 'The code must be 6 digits long';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get passwordChooseRequired => 'Choose a password';

  @override
  String get passwordMinLength => 'Must be at least 8 characters';

  @override
  String get repeatPasswordLabel => 'Repeat the password';

  @override
  String get passwordsDontMatch => 'The passwords don\'t match';

  @override
  String get activateAndEnterButton => 'Activate and sign in';

  @override
  String get commDetailTitle => 'Communication';

  @override
  String get commLoadError => 'The communication could not be loaded.';

  @override
  String get commNewTitle => 'New communication';

  @override
  String get commSelectRecipientError => 'Select who you want to write to.';

  @override
  String get commSelectTeamError => 'Select at least one team.';

  @override
  String get commSelectCategoryError => 'Select at least one category.';

  @override
  String get commSelectRecipientPersonError => 'Select a recipient.';

  @override
  String get commSelectAll => 'Select all';

  @override
  String get commDeselectAll => 'Deselect all';

  @override
  String get commImagesTitle => 'Images';

  @override
  String get commAddImage => 'Add image';

  @override
  String get commMaxImages => 'Maximum 3 images';

  @override
  String get commImagesHint =>
      'Up to 3 images. Long-press one and drag it to change the order.';

  @override
  String get commRemoveImage => 'Remove image';

  @override
  String commImageUnreadable(String nombre) {
    return 'Could not read $nombre: it has been removed.';
  }

  @override
  String commImageTooLarge(String nombre) {
    return '$nombre is over 8 MB even after resizing: it was not added.';
  }

  @override
  String get commImageClose => 'Close';

  @override
  String get commPreparingImages => 'Preparing images…';

  @override
  String get commCreatedSuccess => 'Communication created successfully.';

  @override
  String commCreateError(String error) {
    return 'The communication could not be created: $error';
  }

  @override
  String get titleLabel => 'Title';

  @override
  String get titleHint => 'Write the title';

  @override
  String get titleRequired => 'The title is required.';

  @override
  String get messageLabel => 'Message';

  @override
  String get messageHint => 'Write the content of the communication';

  @override
  String get messageRequired => 'The message is required.';

  @override
  String get recipientsTitle => 'Recipients';

  @override
  String get teamsSegment => 'Teams';

  @override
  String get categoriesSegment => 'Categories';

  @override
  String get privateSegment => 'Private';

  @override
  String get noRecipientsAvailable =>
      'You have no available recipients to write a communication.';

  @override
  String get chooseTeamsHint => 'Choose one or more teams.';

  @override
  String get chooseCategoriesHint => 'Choose one or more categories.';

  @override
  String get choosePrivateRecipientHint =>
      'Choose a single person; the message will be private to them only.';

  @override
  String get searchRecipientLabel => 'Search recipient';

  @override
  String get searchRecipientHint => 'First or last name';

  @override
  String get noRecipientsFound => 'No recipients found.';

  @override
  String get savingButton => 'Saving...';

  @override
  String get saveCommunicationButton => 'Save communication';

  @override
  String get recipientsLoadError => 'The recipients could not be loaded.';

  @override
  String get liveMatchTitle => 'Live match';

  @override
  String get liveMatchWarning =>
      'Each button sends a live alert to every app user. You can undo the last alert for 2 minutes; after that it cannot be undone.';

  @override
  String get liveEventKickoff => 'Kick-off';

  @override
  String get liveConfirmKickoff => 'Announce that the match is starting?';

  @override
  String get liveEventGoalAgainst => 'Goal against';

  @override
  String get liveConfirmGoalAgainst => 'Announce a goal against?';

  @override
  String get liveEventHalftime => 'Half-time';

  @override
  String get liveConfirmHalftime => 'Announce half-time?';

  @override
  String get liveEventSecondHalf => 'Second half';

  @override
  String get liveConfirmSecondHalf => 'Announce the start of the second half?';

  @override
  String get liveEventFulltime => 'Full-time';

  @override
  String get liveConfirmFulltime => 'Announce that the match has finished?';

  @override
  String get liveLineupButton => 'Line-up';

  @override
  String get liveGoalForButton => 'Goal for';

  @override
  String get cancel => 'Cancel';

  @override
  String get send => 'Send';

  @override
  String get liveStartingLineupLabel => 'Starting line-up';

  @override
  String get liveSubstitutesLabel => 'Substitutes';

  @override
  String get liveLineupSentMessage => 'Line-up sent.';

  @override
  String get liveEnterGoalAuthorError => 'Enter the goal scorer.';

  @override
  String get liveGoalSentMessage => 'Goal sent.';

  @override
  String get liveNoMatchesToday => 'There is no First Team match today';

  @override
  String get liveChooseMatch => 'Choose the match you are going to broadcast';

  @override
  String get liveMatchHome => 'Home';

  @override
  String get liveMatchAway => 'Away';

  @override
  String get liveChangeMatch => 'Change match';

  @override
  String get liveLoadError => 'Today\'s matches could not be loaded.';

  @override
  String get livePhaseNotStarted => 'Not started';

  @override
  String get livePhaseFirstHalf => '1st half';

  @override
  String get livePhaseHalftime => 'Half-time';

  @override
  String get livePhaseSecondHalf => '2nd half';

  @override
  String get livePhaseFinished => 'Full time';

  @override
  String get liveScorers => 'Scorers';

  @override
  String get liveNoScorersYet => 'No goals scored yet';

  @override
  String get liveOwnGoalShort => 'o.g. (opponent\'s own goal)';

  @override
  String get liveGoalAuthorTitle => 'Who scored?';

  @override
  String get liveGoalOther => 'Other…';

  @override
  String get liveGoalOtherLabel => 'Goal scorer (max. 60 characters)';

  @override
  String get liveGoalOwnGoal => 'Own goal (opponent)';

  @override
  String get liveNoPlayersToPick =>
      'There are no players in the list: choose \"Other\" or \"Own goal\".';

  @override
  String liveUndoButton(String time) {
    return 'Undo ($time)';
  }

  @override
  String liveUndoLast(String event) {
    return 'Last alert: $event';
  }

  @override
  String get liveUndoFulltimeTitle => 'Undo full time?';

  @override
  String get liveUndoFulltimeMessage =>
      'Full time will be cancelled and the saved result will go back to how it was.';

  @override
  String get liveUndoneMessage => 'Alert undone.';

  @override
  String get liveUndoConfirm => 'Undo';

  @override
  String get liveEventAlert => 'Alert';

  @override
  String liveNotificationSentMessage(String titulo) {
    return '\"$titulo\" alert sent.';
  }

  @override
  String liveSendError(String error) {
    return 'The alert could not be sent: $error';
  }

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get trainingsTitle => 'Training sessions';

  @override
  String get newMasculineButton => 'New';

  @override
  String get trainingsNextBadge => 'NEXT TRAINING';

  @override
  String get noUpcomingTrainings =>
      'There are no trainings in the next two weeks.';

  @override
  String get pastTrainingsButton => 'Past trainings';

  @override
  String get pastTrainingsTitle => 'Past trainings';

  @override
  String get noPastTrainings => 'There are no previous trainings yet.';

  @override
  String get trainingsLoadError => 'The training sessions could not be loaded.';

  @override
  String get editTrainingTitle => 'Edit training session';

  @override
  String get newTrainingTitle => 'New training session';

  @override
  String get noPlayersForTraining =>
      'There are no players to register the training session.';

  @override
  String get trainingDateFutureError =>
      'The training date cannot be later than today.';

  @override
  String get trainingUpdatedSuccess => 'Training session updated successfully.';

  @override
  String get trainingSavedSuccess => 'Training session saved successfully.';

  @override
  String trainingSaveError(String error) {
    return 'Could not save: $error';
  }

  @override
  String get trainingDateLabel => 'Training date';

  @override
  String get attendanceTitle => 'Attendance';

  @override
  String get attendanceHint => 'Mark each player\'s status';

  @override
  String get attendanceStatusPresent => 'Present';

  @override
  String get attendanceStatusAbsent => 'Absent';

  @override
  String get attendanceStatusLate => 'Late';

  @override
  String get attendanceStatusJustifiedAbsence => 'Justified absence';

  @override
  String get attendanceStatusMisconduct => 'Misconduct';

  @override
  String get saveChangesButton => 'Save changes';

  @override
  String get saveTrainingButton => 'Save training session';

  @override
  String get noPlayersAvailableForTeam => 'No players available for this team.';

  @override
  String get playersLoadError => 'The players could not be loaded.';

  @override
  String get callupsTitle => 'Call-ups';

  @override
  String get noCallupsYet => 'There are no call-ups yet.';

  @override
  String get createFirstCallupHint =>
      'Create the first one using the New button.';

  @override
  String get callupsLoadError => 'The call-ups could not be loaded.';

  @override
  String get editCallupTitle => 'Edit call-up';

  @override
  String get newCallupTitle => 'New call-up';

  @override
  String get rivalLabel => 'Opponent';

  @override
  String get fieldLabelCampo => 'Ground';

  @override
  String get matchTimeLabel => 'Match time';

  @override
  String get callupTimeLabel => 'Call-up time';

  @override
  String get callupMeetingPlaceLabel => 'Meeting place';

  @override
  String get callupMeetingPlaceOther => 'Other…';

  @override
  String get callupMeetingPlaceOtherHint => 'Write the meeting place';

  @override
  String get matchDateLabel => 'Match date';

  @override
  String get selectMatchLabel => 'Match';

  @override
  String get selectMatchHint => 'Select a match';

  @override
  String get selectMatchError => 'Select a match.';

  @override
  String get noMatchesAvailableForCallup =>
      'There are no matches available to create a call-up. Create a match first.';

  @override
  String get callupPlayersTitle => 'Called-up players';

  @override
  String selectedCountLabel(int count) {
    return '$count selected';
  }

  @override
  String get saveCallupButton => 'Save call-up';

  @override
  String get selectAtLeastOnePlayerError => 'Select at least one player.';

  @override
  String get callupUpdatedSuccess => 'Call-up updated successfully.';

  @override
  String get callupCreatedSuccess => 'Call-up created successfully.';

  @override
  String callupUpdateError(String error) {
    return 'The call-up could not be updated: $error';
  }

  @override
  String callupCreateError(String error) {
    return 'The call-up could not be created: $error';
  }

  @override
  String get teamManagementTitle => 'Team management';

  @override
  String get trainingsDesc =>
      'Create and view training sessions and attendance';

  @override
  String get callupsDesc => 'Create and view match call-ups';

  @override
  String get playersMenuLabel => 'Players';

  @override
  String get playersMenuDesc => 'View the team\'s players';

  @override
  String get noPlayersInTeam => 'There are no players in this team.';

  @override
  String get matchResultPending => 'Result pending';

  @override
  String seasonTitle(String name) {
    return 'Season $name';
  }

  @override
  String get seasonTitleNoName => 'Season';

  @override
  String get seasonNoData => 'There is no data for this season yet';

  @override
  String get seasonGoals => 'Goals';

  @override
  String get seasonAssists => 'Assists';

  @override
  String get seasonYellows => 'Yellows';

  @override
  String get seasonReds => 'Reds';

  @override
  String get seasonCallupsCard => 'Call-ups';

  @override
  String get seasonTrainingsTitle => 'Training';

  @override
  String seasonTrainingsLine(int attended, int total, int percent) {
    return '$attended of $total ($percent %)';
  }

  @override
  String get seasonTrainingsNone => 'No training sessions yet';

  @override
  String seasonAbsences(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count absences',
      one: '1 absence',
    );
    return '$_temp0';
  }

  @override
  String seasonExcused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count excused',
      one: '1 excused',
    );
    return '$_temp0';
  }

  @override
  String seasonShortTrainings(int attended, int total) {
    return 'Training $attended/$total';
  }

  @override
  String seasonShortGoals(int goals) {
    String _temp0 = intl.Intl.pluralLogic(
      goals,
      locale: localeName,
      other: '$goals goals',
      one: '1 goal',
    );
    return '$_temp0';
  }

  @override
  String get clubPageMyCard => 'My player card';

  @override
  String get clubPageMyCardDesc => 'Your player details';

  @override
  String callupMatchLine(String date) {
    return 'Match: $date';
  }

  @override
  String callupMeetingLine(String time, String place) {
    return 'Meeting: $time · $place';
  }

  @override
  String callupReasonShown(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get clubPageMyStandings => 'My standings';

  @override
  String get clubPageMyStandingsDesc => 'Your teams\' standings';

  @override
  String get allStandingsTitle => 'Standings';

  @override
  String get clubPageAllStandingsDesc => 'All teams\' standings';

  @override
  String get standingsNone => 'No standings yet';

  @override
  String standingsSummary(int pos, int pts, int round) {
    return '#$pos · $pts pts · MD$round';
  }

  @override
  String standingsSummaryNoRound(int pos, int pts) {
    return '#$pos · $pts pts';
  }

  @override
  String standingsUpdated(int round, String date) {
    return 'Matchday $round · updated on $date';
  }

  @override
  String standingsUpdatedNoRound(String date) {
    return 'Updated on $date';
  }

  @override
  String get standingsEmpty => 'Standings not available yet';

  @override
  String get standingsLoadError => 'The standings could not be loaded.';

  @override
  String get standingsColPos => 'Pos';

  @override
  String get standingsColTeam => 'Team';

  @override
  String get standingsColPlayed => 'P';

  @override
  String get standingsColPoints => 'Pts';

  @override
  String get standingsColWon => 'W';

  @override
  String get standingsColDrawn => 'D';

  @override
  String get standingsColLost => 'L';

  @override
  String get standingsColGoalsFor => 'GF';

  @override
  String get standingsColGoalsAgainst => 'GA';

  @override
  String get familiesTitle => 'Family members';

  @override
  String get phoneAppOpenError => 'The phone app could not be opened';

  @override
  String get whatsappOpenError => 'WhatsApp could not be opened';

  @override
  String get noFamiliesRegistered =>
      'This player has no family members registered';

  @override
  String get callButton => 'Call';

  @override
  String get emailButton => 'Email';

  @override
  String get whatsappButton => 'WhatsApp';

  @override
  String get allMatchesTitle => 'All matches';

  @override
  String get matchDeletedSuccess => 'Match deleted successfully.';

  @override
  String get matchCreatedSuccess => 'Match created successfully.';

  @override
  String get matchUpdatedSuccess => 'Match updated successfully.';

  @override
  String get teamMatchesLoadError =>
      'This team\'s matches could not be loaded.';

  @override
  String get addMatchButton => 'Add match';

  @override
  String get teamNoMatchesAvailable => 'No matches available for this team.';

  @override
  String get editMatchTooltip => 'Edit match';

  @override
  String get matchTypeLiga => 'League';

  @override
  String get matchTypeAmistoso => 'Friendly';

  @override
  String get matchTypeCopa => 'Cup';

  @override
  String get matchTypeTorneo => 'Tournament';

  @override
  String get rivalRequiredError => 'The opponent is required.';

  @override
  String get deleteMatchTitle => 'Delete match';

  @override
  String get deleteMatchConfirm =>
      'Delete this match? This action cannot be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get editMatchTitle => 'Edit match';

  @override
  String get newMatchTitle => 'New match';

  @override
  String get matchTypeLabel => 'Match type';

  @override
  String get noDateSelected => 'No date';

  @override
  String get dateLabel => 'Date';

  @override
  String get hourLabelHint => 'Time (e.g. 18:00)';

  @override
  String get save => 'Save';

  @override
  String get calendarAllTeamsTitle => 'Teams calendar';

  @override
  String get calendarLoadError => 'The calendar could not be loaded.';

  @override
  String get calendarNoItems => 'There are no trainings or matches scheduled.';

  @override
  String get calendarSessionLabel => 'Training';

  @override
  String get calendarMatchLabel => 'Match';

  @override
  String get calendarCancelledBadge => 'Cancelled';

  @override
  String get calendarJustifiedBadge => 'Justified';

  @override
  String get calendarCalledUpBadge => 'Called up';

  @override
  String get calendarNotCalledUpBadge => 'Not called up';

  @override
  String get matchResultLabel => 'Result';

  @override
  String get calendarJustifyAbsenceButton => 'Justify absence';

  @override
  String get calendarEditJustificationButton => 'Edit justification';

  @override
  String get calendarJustifyAbsenceTitle => 'Justify training absence';

  @override
  String get calendarEditJustificationTitle => 'Edit absence justification';

  @override
  String get calendarJustifyAbsenceHint =>
      'Enter the reason for the absence (optional). If you had already justified this session, the reason will be updated.';

  @override
  String get calendarEditJustificationHint =>
      'You have already justified this absence. You can edit the reason if you want.';

  @override
  String get calendarJustifyAbsenceReasonLabel => 'Reason';

  @override
  String get calendarJustifyAbsenceSubmit => 'Send';

  @override
  String get calendarJustifyAbsenceSuccess => 'Absence justified successfully.';

  @override
  String get calendarManagementTitle => 'Calendar management';

  @override
  String get calendarManagementDesc =>
      'Team sessions, one-off trainings, cancellations and results';

  @override
  String get calendarManagementLoadError =>
      'The team\'s calendar could not be loaded.';

  @override
  String get weeklyScheduleTitle => 'Weekly training schedule';

  @override
  String get weeklyScheduleEmpty =>
      'No weekly schedule has been set up for this team yet.';

  @override
  String get weeklyScheduleAddButton => 'Add schedule';

  @override
  String get weeklyScheduleEditTooltip => 'Edit schedule';

  @override
  String get weeklyScheduleDeactivateTooltip => 'Deactivate schedule';

  @override
  String get weeklyScheduleDeactivateConfirmTitle => 'Deactivate schedule';

  @override
  String get weeklyScheduleDeactivateConfirmMessage =>
      'This schedule will be deactivated and its future, still-scheduled sessions will be cancelled. Continue?';

  @override
  String get weeklyScheduleDeactivatedSuccess => 'Schedule deactivated.';

  @override
  String weeklyScheduleDeactivateError(String error) {
    return 'The schedule could not be deactivated: $error';
  }

  @override
  String get weeklyScheduleSavedSuccess => 'Schedule saved successfully.';

  @override
  String get weeklyScheduleFormTitleNew => 'New schedule';

  @override
  String get weeklyScheduleFormTitleEdit => 'Edit schedule';

  @override
  String get weeklyScheduleDayLabel => 'Day of the week';

  @override
  String get weeklyScheduleTimeLabel => 'Time';

  @override
  String get weeklySchedulePlaceLabel => 'Place';

  @override
  String get weeklyScheduleActiveLabel => 'Active';

  @override
  String get weeklyScheduleInactiveBadge => 'Inactive';

  @override
  String get upcomingItemsTitle => 'Upcoming sessions and matches';

  @override
  String get upcomingItemsEmpty =>
      'There are no trainings or matches scheduled for the coming weeks.';

  @override
  String get sessionEditTooltip => 'Edit session';

  @override
  String get sessionEditFormTitle => 'Edit training session';

  @override
  String get sessionEditSavedSuccess => 'Session updated successfully.';

  @override
  String get sessionCancelTooltip => 'Cancel session';

  @override
  String get sessionCancelConfirmTitle => 'Cancel session';

  @override
  String get sessionCancelConfirmMessage =>
      'Players and family members will be notified. This action cannot be undone. Enter the reason for the cancellation:';

  @override
  String get cancelReasonLabel => 'Reason';

  @override
  String get cancelReasonRequiredError => 'The reason is required';

  @override
  String get sessionCancelledSuccess => 'Session cancelled.';

  @override
  String sessionCancelError(String error) {
    return 'The session could not be cancelled: $error';
  }

  @override
  String get matchCancelTooltip => 'Cancel match';

  @override
  String get matchCancelConfirmTitle => 'Cancel match';

  @override
  String get matchCancelConfirmMessage =>
      'This match will be cancelled. This action cannot be undone. Continue?';

  @override
  String get matchCancelledSuccess => 'Match cancelled.';

  @override
  String matchCancelError(String error) {
    return 'The match could not be cancelled: $error';
  }

  @override
  String get viewJustificationsTooltip => 'View justifications';

  @override
  String get viewJustificationsTitle => 'Absence justifications';

  @override
  String get viewJustificationsEmpty =>
      'There are no justifications for this session yet.';

  @override
  String get viewJustificationsLoadError =>
      'The justifications could not be loaded.';

  @override
  String get justificationNoReasonGiven => 'No reason given';

  @override
  String get matchResultFormTitle => 'Match result';

  @override
  String get matchResultGoalsForLabel => 'Goals for';

  @override
  String get matchResultGoalsAgainstLabel => 'Goals against';

  @override
  String get matchResultGoalsHelp => 'Mutxamel goals – opponent goals';

  @override
  String get matchResultOnlyScoreNote =>
      'Only the match result is recorded for this team';

  @override
  String get matchResultPlayersTitle => 'Player statistics';

  @override
  String get matchResultGoalsShort => 'Goals';

  @override
  String get matchResultAssistsShort => 'Assists';

  @override
  String get matchResultYellowCardsShort => 'Yellow cards';

  @override
  String get matchResultRedCardShort => 'Red card';

  @override
  String get matchResultCardsHelp =>
      'A sending-off for two yellow cards is recorded as 1 red card (no yellows): the two yellows that cause it do not count towards accumulation.';

  @override
  String get matchResultSaveButton => 'Save result';

  @override
  String get matchResultSavedSuccess => 'Result saved successfully.';

  @override
  String matchResultSaveError(String error) {
    return 'The result could not be saved: $error';
  }

  @override
  String get matchResultLoadError => 'The match data could not be loaded.';

  @override
  String get matchEnterResultTooltip => 'Enter result';

  @override
  String get matchEditResultTooltip => 'Edit result';

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsDeleteAccount => 'Delete my account';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Deletes your account and personal data';

  @override
  String get deleteAccountDialogTitle => 'Delete your account?';

  @override
  String get deleteAccountWarning =>
      'Your email, password, club access, devices and notifications will be deleted. Club records (player, family member or coaching staff) are kept, and messages you sent will be kept without your name. This cannot be undone.';

  @override
  String get deleteAccountPasswordLabel => 'Enter your password to confirm';

  @override
  String get deleteAccountPasswordRequired => 'Enter your password';

  @override
  String get deleteAccountConfirm => 'Delete account';

  @override
  String get deleteAccountWrongPassword => 'The password is incorrect.';

  @override
  String get deleteAccountTooManyAttempts =>
      'Too many failed attempts. Try again in a few minutes.';

  @override
  String get deleteAccountError =>
      'The account could not be deleted. Please try again.';

  @override
  String get deleteAccountDone => 'Your account has been deleted.';

  @override
  String get reportAction => 'Report';

  @override
  String get reportDialogTitle => 'Report message';

  @override
  String get reportDialogBody =>
      'The club will be notified so they can review this message. You can add a reason (optional).';

  @override
  String get reportReasonHint => 'Reason (optional)';

  @override
  String get reportSend => 'Send report';

  @override
  String get reportSent => 'Report sent. The club will review it.';

  @override
  String get reportError => 'The report could not be sent. Please try again.';

  @override
  String get matchAbsenceJustifyButton => 'Justify absence';

  @override
  String get matchAbsenceJustifyTitle => 'Justify absence from the match';

  @override
  String get matchAbsenceEditTitle => 'Edit absence reason';

  @override
  String get matchAbsenceHint =>
      'Let the coaching staff know the player can\'t play this match. You can change the reason or withdraw it until the call-up time.';

  @override
  String get matchAbsenceReasonLabel => 'Reason';

  @override
  String get matchAbsenceReasonRequired =>
      'Enter the reason (at least 3 characters)';

  @override
  String get matchAbsenceBadge => 'Absence justified';

  @override
  String get matchAbsenceEditButton => 'Edit reason';

  @override
  String get matchAbsenceWithdrawButton => 'Withdraw';

  @override
  String get matchAbsenceWithdrawTitle => 'Withdraw the absence?';

  @override
  String get matchAbsenceWithdrawBody =>
      'The coaching staff will know the player can play. The player can be called up again, but won\'t be added to the call-up automatically.';

  @override
  String get matchAbsenceWithdrawConfirm => 'Withdraw';

  @override
  String matchAbsenceDeadlineClosed(String deadline) {
    return 'Deadline passed ($deadline)';
  }

  @override
  String get matchAbsenceJustifiedSnack => 'Absence justified';

  @override
  String get matchAbsenceWithdrawnSnack => 'Absence withdrawn';

  @override
  String get matchAbsenceError => 'Could not save. Please try again.';

  @override
  String get callupDetailTitle => 'Call-up';

  @override
  String callupPlayersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players called up',
      one: '1 player called up',
    );
    return '$_temp0';
  }

  @override
  String callupAbsentBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count called-up players have justified their absence',
      one: '1 called-up player has justified their absence',
    );
    return '$_temp0';
  }

  @override
  String callupAbsentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count justified absences',
      one: '1 justified absence',
    );
    return '$_temp0';
  }

  @override
  String seasonMatchAbsencesLine(int count) {
    return 'Matches with justified absence: $count';
  }

  @override
  String get callupUnavailable => 'This call-up is no longer available';

  @override
  String get connectionError =>
      'Could not connect. Check your connection and try again.';

  @override
  String get teamCardsTitle => 'Cards';

  @override
  String get teamCardsDesc =>
      'Players\' yellow and red cards and possible suspensions';

  @override
  String get cardsNoPlayers => 'There are no players in this team';

  @override
  String get cardsStatusOneAway => 'One away from suspension';

  @override
  String get cardsStatusSanction => 'Possible suspension';

  @override
  String get cardsFooterNote =>
      'For guidance only: the FFCV decides on suspensions.';

  @override
  String get yellowCardsLabel => 'Yellow';

  @override
  String get redCardsLabel => 'Red';

  @override
  String get teamStatsTitle => 'Statistics';

  @override
  String get teamStatsDesc => 'Top scorers, assists, attendance and results';

  @override
  String get statsPlayedShort => 'P';

  @override
  String get statsWonShort => 'W';

  @override
  String get statsDrawnShort => 'D';

  @override
  String get statsLostShort => 'L';

  @override
  String get statsGoalsForShort => 'GF';

  @override
  String get statsGoalsAgainstShort => 'GA';

  @override
  String get statsAttendanceAverage => 'Average attendance';

  @override
  String get statsTopScorers => 'Top scorers';

  @override
  String get statsTopAssisters => 'Top assisters';

  @override
  String get statsTrainingAttendance => 'Training attendance';

  @override
  String get statsNoData => 'No data yet';

  @override
  String statsGoalsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n goals',
      one: '$n goal',
    );
    return '$_temp0';
  }

  @override
  String statsAssistsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count assists',
      one: '$count assist',
    );
    return '$_temp0';
  }

  @override
  String statsAttendedOf(int asistidos, int total) {
    return '$asistidos of $total';
  }

  @override
  String statsPercent(int percent) {
    return '$percent%';
  }

  @override
  String get trainingListNotReviewed => 'Attendance not reviewed';

  @override
  String get trainingNotFound => 'This training is no longer available';

  @override
  String get clubPageWeekend => 'Weekend';

  @override
  String get clubPageWeekendDesc => 'Call-ups, results and rounds to review';

  @override
  String get clubPagePlayerTracking => 'Player follow-up';

  @override
  String get clubPagePlayerTrackingDesc =>
      'Absences and misconduct in training';

  @override
  String get weekendPrevious => 'Previous weekend';

  @override
  String get weekendNext => 'Next weekend';

  @override
  String get weekendNoCallup => 'No call-up';

  @override
  String get weekendPendingResults => 'Pending results';

  @override
  String get weekendResting => 'Resting';

  @override
  String get weekendNoMatch => 'No match or rest';

  @override
  String get weekendNoMatchNote => 'Is the round missing from the import?';

  @override
  String get weekendAllClear => 'All up to date';

  @override
  String weekendLastImport(String fecha) {
    return 'Last FFCV import: $fecha';
  }

  @override
  String weekendDelayDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '$count day ago',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get opponentWithdrawn => 'Opponent withdrawn';

  @override
  String get ffcvOpponentWithdrawn =>
      'Opponent withdrawn: the match is not played';

  @override
  String weekendRound(int jornada) {
    return 'Round $jornada';
  }

  @override
  String trackingPeriodDays(int count) {
    return 'Last $count days';
  }

  @override
  String trackingExcusedChip(int count) {
    return '$count excused';
  }

  @override
  String trackingLateChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count late arrivals',
      one: '$count late arrival',
    );
    return '$_temp0';
  }

  @override
  String get noPermission => 'You don\'t have permission';

  @override
  String get callupMatchUnavailable => 'This match no longer accepts a call-up';

  @override
  String statsUnreviewedNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count trainings without a reviewed list do not count towards attendance',
      one:
          '$count training without a reviewed list does not count towards attendance',
    );
    return '$_temp0';
  }

  @override
  String get trackingPeriodSeason => 'Season';

  @override
  String get trackingAllTeams => 'All teams';

  @override
  String trackingFaultsChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count absences',
      one: '$count absence',
    );
    return '$_temp0';
  }

  @override
  String trackingMisconductChip(int count) {
    return '$count misconduct';
  }

  @override
  String trackingLastIncident(String fecha) {
    return 'Last incident: $fecha';
  }

  @override
  String get trackingEmpty => 'No player reaches the thresholds in this period';

  @override
  String get trackingCoordinationOnly => 'Data for coordination only';

  @override
  String get trackingNoIncidents => 'No incidents in this period';

  @override
  String get clubPageModeration => 'Moderation';

  @override
  String get clubPageModerationDesc => 'Messages reported by users';

  @override
  String get clubPagePendingAccounts => 'Pending accounts';

  @override
  String get clubPagePendingAccountsDesc =>
      'Invitations that have not been activated yet';

  @override
  String get moderationTabPending => 'Pending';

  @override
  String get moderationTabResolved => 'Resolved';

  @override
  String get moderationEmptyPending => 'There are no pending reports';

  @override
  String get moderationEmptyResolved => 'There are no resolved reports yet';

  @override
  String moderationAuthor(String nombre) {
    return 'Author: $nombre';
  }

  @override
  String moderationReporter(String nombre) {
    return 'Reported by: $nombre';
  }

  @override
  String moderationReason(String motivo) {
    return 'Reason: $motivo';
  }

  @override
  String get moderationNoReason => 'no reason given';

  @override
  String moderationMessageDate(String fecha) {
    return 'Message: $fecha';
  }

  @override
  String moderationReportDate(String fecha) {
    return 'Reported: $fecha';
  }

  @override
  String moderationAuthorReports(int count) {
    return 'The author has $count reports';
  }

  @override
  String get moderationShowMore => 'Show more';

  @override
  String get moderationShowLess => 'Show less';

  @override
  String get moderationDiscard => 'Dismiss';

  @override
  String get moderationDeleteMessage => 'Delete message';

  @override
  String get moderationDeactivateAuthor => 'Deactivate author';

  @override
  String get moderationNoteLabel => 'Note (optional)';

  @override
  String get moderationDiscardConfirm =>
      'Dismiss this report? The message stays as it is.';

  @override
  String get moderationDeleteConfirm => 'Delete the message for all users?';

  @override
  String get moderationDeactivateConfirm =>
      'Deactivate the author\'s account? They will no longer be able to use the app.';

  @override
  String get moderationAlsoDeleteMessage => 'Also delete the message';

  @override
  String get moderationConfirm => 'Confirm';

  @override
  String get moderationResolvedDone => 'Report resolved';

  @override
  String get moderationStateDiscarded => 'Dismissed';

  @override
  String get moderationStateMessageDeleted => 'Message deleted';

  @override
  String get moderationStateAuthorDeactivated => 'Author deactivated';

  @override
  String moderationResolvedBy(String nombre, String fecha) {
    return 'Resolved by $nombre on $fecha';
  }

  @override
  String get pendingAccountsEmpty => 'There are no pending accounts';

  @override
  String get pendingAccountsSearch => 'Search by name or email';

  @override
  String pendingAccountsInvited(String fecha) {
    return 'Invited on $fecha';
  }

  @override
  String get pendingAccountsCodeExpired => 'Code expired';

  @override
  String get pendingAccountsResend => 'Resend activation';

  @override
  String pendingAccountsResendConfirm(String email) {
    return 'Resend the activation invitation to $email?';
  }

  @override
  String pendingAccountsResent(String email) {
    return 'Invitation resent to $email';
  }

  @override
  String get versionUpdateRequiredBody =>
      'There is a new version of the app. Update it to keep using it';

  @override
  String get versionUpdateButton => 'Update';

  @override
  String get versionUpdateAvailableTitle => 'New version available';

  @override
  String get versionUpdateAvailableBody =>
      'There is a newer version of the app. Do you want to update it now?';

  @override
  String get versionUpdateLater => 'Later';

  @override
  String get directionsButton => 'Get directions';

  @override
  String get directionsOpenError => 'The map could not be opened.';

  @override
  String get directionsGoogleMaps => 'Google Maps';

  @override
  String get directionsAppleMaps => 'Apple Maps';

  @override
  String get calendarWithdrawJustificationTitle =>
      'Withdraw the justification?';

  @override
  String get calendarWithdrawJustificationBody =>
      'The coaching staff will know the player will attend the training.';

  @override
  String get calendarJustificationWithdrawnSnack => 'Justification withdrawn.';

  @override
  String get calendarJustificationWithdrawError =>
      'The justification could not be withdrawn.';

  @override
  String get callupFamilyMeetingTitle => 'Meeting point';

  @override
  String callupFamilyMeetingTime(String time) {
    return 'Meeting time: $time';
  }

  @override
  String callupFamilyMeetingPlace(String place) {
    return 'Place: $place';
  }

  @override
  String get callupFamilyHome => 'Home';

  @override
  String get callupFamilyAway => 'Away';

  @override
  String get callupFamilyYourPlayer => 'Your player';

  @override
  String get callupFamilyLoadError => 'The call-up could not be loaded.';

  @override
  String get callupDeleteButton => 'Delete call-up';

  @override
  String get callupDeleteConfirmTitle => 'Delete the call-up?';

  @override
  String get callupDeleteConfirmBody =>
      'The called-up players will be notified.';

  @override
  String get callupDeletedSnack => 'Call-up deleted.';

  @override
  String get callupDeleteError => 'The call-up could not be deleted.';

  @override
  String get weekendRemind => 'Remind';

  @override
  String get weekendReminded => 'Reminded';

  @override
  String get socialImagesTitle => 'Social media images';

  @override
  String get socialImagesPreview => 'Preview';

  @override
  String get socialImagesResults => 'Results';

  @override
  String get socialImagesEmptyPreview =>
      'Not generated yet. Tap Generate now to create them with this weekend\'s matches.';

  @override
  String get socialImagesEmptyResults =>
      'Not generated yet. Tap Generate now to create them with this weekend\'s results.';

  @override
  String get socialImagesGenerateNow => 'Generate now';

  @override
  String get socialImagesRegenerate => 'Regenerate';

  @override
  String get socialImagesRegenerateAgain => 'Generate again';

  @override
  String get socialImagesRegenerateConfirm =>
      'The current images for this weekend will be replaced by new ones.';

  @override
  String get socialImagesShare => 'Share';

  @override
  String get socialImagesCopyText => 'Copy text';

  @override
  String get socialImagesTextCopied => 'Text copied';

  @override
  String get socialImagesGenerated => 'Images generated';

  @override
  String get socialImagesNothing =>
      'There are no matches to show this weekend.';

  @override
  String get socialImagesLoadError => 'The images could not be loaded.';

  @override
  String get socialImagesShareError => 'The images could not be shared.';

  @override
  String get socialImagesF11 => 'Football 11';

  @override
  String get socialImagesF8 => 'Football 8';

  @override
  String get socialImagesF5 => 'Football 5';

  @override
  String socialImagesPageOf(int page, int total) {
    return '$page of $total';
  }

  @override
  String get socialImagesTabFirstTeam => 'First Team match';

  @override
  String get socialImagesTabReserve => 'Reserve team match';

  @override
  String get socialImagesNoMatch => 'There is no upcoming First Team match';

  @override
  String get socialImagesNoMatchReserve =>
      'There is no upcoming reserve team match';

  @override
  String get socialImagesMatchStarted => 'The match has already started';

  @override
  String get socialImagesLanguageLabel => 'Poster language';

  @override
  String get socialImagesLanguageEs => 'Spanish';

  @override
  String get socialImagesLanguageCa => 'Valencian';

  @override
  String get socialImagesGenerate => 'Generate';

  @override
  String get socialImagesPosterOutdated =>
      'Out of date: tap Generate to see the changes';

  @override
  String get socialImagesPosterError => 'The poster could not be generated.';

  @override
  String get socialImagesPosterLoadError =>
      'The next match could not be loaded.';

  @override
  String get socialImagesPosterAlt => 'Next-match poster';

  @override
  String get socialImagesPosterAltReserve => 'Reserve team next-match poster';

  @override
  String get socialImagesNoPermissionBack =>
      'You no longer have permission to see the social media images';

  @override
  String weekendReminderSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reminder sent to $count coaches',
      one: 'Reminder sent to 1 coach',
    );
    return '$_temp0';
  }

  @override
  String get weekendReminderNoCoaches =>
      'The team has no coaches with an account in the app.';

  @override
  String get weekendReminderOnlyYou =>
      'You are the only coach with an account for this team';

  @override
  String weekendReminderTooSoon(String time) {
    return 'This reminder was already sent at $time. You can send it again after 2 hours.';
  }

  @override
  String get weekendReminderError => 'The reminder could not be sent.';

  @override
  String get liveMinuteLabel => 'Minute';

  @override
  String get liveMinuteInvalid => 'The minute must be between 0 and 150.';

  @override
  String get liveGoalAgainstRow => 'Goal against';

  @override
  String get liveMinuteEditTitle => 'Correct the minute';

  @override
  String get liveMinuteSave => 'Save';

  @override
  String get liveMinuteSaved => 'Minute corrected.';

  @override
  String get liveLineupOriginCallup => 'From the match squad';

  @override
  String get liveLineupOriginSquad => 'From the whole squad';

  @override
  String get liveLineupStartingHint =>
      'Tap the players in the order you want them published. Tap again to remove one.';

  @override
  String get liveLineupSubstitutesHint =>
      'Optional. Tap the substitutes in the order you want them published.';

  @override
  String liveLineupIncompleteWarning(int count, int max) {
    return 'The starting eleven is not complete ($count/$max). You can still continue.';
  }

  @override
  String liveLineupMaxReached(int max) {
    return 'There are already $max starters: remove one to pick another.';
  }

  @override
  String get liveLineupNext => 'Next';

  @override
  String get liveLineupBack => 'Back';

  @override
  String get liveLineupAddRest => 'Add the rest of the squad';

  @override
  String get liveLineupPreviewTitle => 'Notification preview';

  @override
  String get liveLineupNoSubstitutes => 'No substitutes';

  @override
  String get liveLineupNoPlayers => 'There are no players to choose from.';

  @override
  String get liveLineupLoadError => 'The players could not be loaded.';

  @override
  String get liveLineupNeedStarters => 'Pick at least one starter.';

  @override
  String get matchLiveBanner => 'MATCH IN PROGRESS';

  @override
  String get matchHalfTime => 'Half-time';

  @override
  String get matchViewMatch => 'View match';

  @override
  String get matchFollowLive => 'Follow live';

  @override
  String matchViewMatchAgainst(String rival) {
    return 'View match against $rival';
  }

  @override
  String matchScorers(String goleadores) {
    return 'Goals: $goleadores';
  }

  @override
  String get inviteButton => 'Invite';

  @override
  String get inviteTitle => 'Invite user';

  @override
  String get inviteNameLabel => 'First name';

  @override
  String get inviteSurnameLabel => 'Last name';

  @override
  String get inviteEmailLabel => 'Email';

  @override
  String get inviteEmailFromFamily =>
      'With a linked family member, the email on their record is used.';

  @override
  String get inviteLinksTitle => 'Links';

  @override
  String get inviteLinkPlayer => 'Player';

  @override
  String get inviteLinkFamily => 'Family member';

  @override
  String get inviteLinkStaff => 'Coaching staff';

  @override
  String get inviteSearchHint => 'Search by name';

  @override
  String get inviteNoResults => 'No matching people without an account.';

  @override
  String get inviteRolesTitle => 'Additional roles';

  @override
  String get inviteRoleBroadcastHint => 'Only the live match';

  @override
  String get inviteRoleSocialHint => 'Images for social media';

  @override
  String get inviteSummaryTitle => 'Resulting roles';

  @override
  String get inviteSummaryEmpty => 'Choose at least one link or role.';

  @override
  String get inviteSubmit => 'Send invitation';

  @override
  String get inviteNameRequired => 'Enter the person\'s name.';

  @override
  String get inviteEmailRequired => 'Enter a valid email.';

  @override
  String inviteSent(String email) {
    return 'Invitation sent to $email';
  }

  @override
  String inviteCreatedNoEmail(String email) {
    return 'Account created for $email, but the email could not be sent. Resend it from Pending accounts.';
  }

  @override
  String get inviteLoadError => 'The club\'s people could not be loaded.';

  @override
  String get clubPageAppStatus => 'App status';

  @override
  String get clubPageAppStatusDesc => 'Accounts, devices and versions';

  @override
  String get appStatusActive => 'Active accounts';

  @override
  String get appStatusPending => 'Pending activation';

  @override
  String get appStatusDeactivated => 'Deactivated';

  @override
  String get appStatusNoDevice => 'No device (no push)';

  @override
  String get appStatusNoNotifications => 'Notifications turned off';

  @override
  String get appStatusOldVersion => 'Devices on an old version';

  @override
  String appStatusInactive(int days) {
    return 'Not logged in for $days days';
  }

  @override
  String get appStatusVersionsTitle => 'Versions by platform';

  @override
  String get appStatusPlatform => 'Platform';

  @override
  String get appStatusVersion => 'Version';

  @override
  String get appStatusDevices => 'Devices';

  @override
  String appStatusMinimum(String android, String ios) {
    return 'Minimum version: Android $android · iOS $ios';
  }

  @override
  String get appStatusNoVersions => 'There are no active devices.';

  @override
  String get appStatusUsersEmpty => 'There are no accounts in this list.';

  @override
  String get appStatusUsersMax => 'At most 200 accounts are shown.';

  @override
  String appStatusLastAccess(String date) {
    return 'Last seen in the app: $date';
  }

  @override
  String get appStatusNeverAccessed => 'Last seen in the app: never';

  @override
  String get appStatusWriteTooltip => 'Message them in a private chat';

  @override
  String get moderationReactivate => 'Reactivate account';

  @override
  String get moderationReactivateConfirm =>
      'Reactivate the author\'s account? They will be able to log in again with their password; their devices will be registered when they log in.';

  @override
  String get moderationReactivated => 'Account reactivated';

  @override
  String get continuityTitle => 'Next season';

  @override
  String continuityQuestion(String nombre, String temporada) {
    return 'Will $nombre continue in the $temporada season?';
  }

  @override
  String get continuityYes => 'Yes';

  @override
  String get continuityNo => 'No';

  @override
  String get continuityMaybe => 'I don\'t know yet';

  @override
  String get continuityNotAnswered => 'Not answered yet';

  @override
  String continuityAnswered(String respuesta) {
    return 'Your answer: $respuesta';
  }

  @override
  String continuityAnsweredOn(String respuesta, String fecha) {
    return 'Your answer: $respuesta · $fecha';
  }

  @override
  String get continuityChangeHint =>
      'You can change it until the season closes.';

  @override
  String get continuitySaved => 'Answer saved';

  @override
  String get continuityNothingToConfirm =>
      'You have nothing to confirm right now.';

  @override
  String get rosterTitle => 'Team allocation';

  @override
  String get rosterNoSeason =>
      'There is no season available for this action yet. Create it first in the web panel.';

  @override
  String get rosterConfirm => 'Continue';

  @override
  String get rosterSelectPlayers => 'Select at least one player.';

  @override
  String get rosterChooseTeam => 'Choose a team';

  @override
  String get rosterDorsalInvalid =>
      'The shirt number must be between 0 and 99.';

  @override
  String rosterAssigned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players assigned',
      one: '$count player assigned',
    );
    return '$_temp0';
  }

  @override
  String get rosterWarningsTitle => 'Warnings';

  @override
  String get rosterTrialDialogTitle => 'Trial players';

  @override
  String rosterTrialDialogBody(String nombres) {
    return '$nombres will become CONFIRMED. Continue?';
  }

  @override
  String get rosterReturnTooltip => 'Return to preseason';

  @override
  String rosterReturnConfirm(String nombre) {
    return '$nombre goes back to the preseason team of their category, without a shirt number. Continue?';
  }

  @override
  String rosterReturned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players returned to preseason',
      one: '$count player returned to preseason',
    );
    return '$_temp0';
  }

  @override
  String get rosterNewTeam => 'New team';

  @override
  String rosterNewTeamConfirm(String categoria) {
    return 'A new $categoria team will be created with the next free letter. Continue?';
  }

  @override
  String rosterTeamCreated(String nombre) {
    return 'Team $nombre created. It will become active when its first player is assigned.';
  }

  @override
  String get rosterNoCategories =>
      'There are no categories with teams in the active season.';

  @override
  String get rosterCategory => 'Category';

  @override
  String rosterToAssign(int count) {
    return 'To assign ($count)';
  }

  @override
  String rosterPreseasonTeam(String nombre) {
    return 'Preseason team: $nombre';
  }

  @override
  String get rosterNothingToAssign =>
      'No players left to assign in this category.';

  @override
  String get rosterTargetTeam => 'Target team';

  @override
  String rosterAssignButton(int count) {
    return 'Assign selected ($count)';
  }

  @override
  String get rosterTrialBadge => 'Trial';

  @override
  String get rosterDorsalRepeated => 'Repeated number';

  @override
  String get rosterTeamsTitle => 'Teams';

  @override
  String get rosterNoTeams =>
      'This category has no final teams: create the first one.';

  @override
  String get rosterActive => 'Active';

  @override
  String get rosterInactive => 'Inactive';

  @override
  String get rosterTeamEmpty => 'No players yet';

  @override
  String get trialTitle => 'Trial player';

  @override
  String get trialIntro =>
      'Register a trial player for next season. They will be placed in the category matching their age, without a team, until you assign them in the allocation.';

  @override
  String get trialName => 'First name';

  @override
  String get trialSurname => 'Surname';

  @override
  String get trialBirthYear => 'Year of birth';

  @override
  String get trialRequired => 'Required field';

  @override
  String get trialYearInvalid => 'Enter a valid year (for example, 2016)';

  @override
  String trialCreated(String categoria) {
    return 'Trial player created in the $categoria category';
  }

  @override
  String get clubPageRoster => 'Team allocation';

  @override
  String get clubPageRosterDesc => 'Assign players to their final team';

  @override
  String get clubPageTrial => 'Trial player';

  @override
  String get clubPageTrialDesc => 'Trial players for next season';

  @override
  String playerPreseason(String categoria) {
    return '$categoria · Preseason';
  }

  @override
  String get invGuestsTitle => 'Players from other teams';

  @override
  String invGuestsCounter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '$count selected',
    );
    return '$_temp0';
  }

  @override
  String get invGuestsHint =>
      'Coordination has to approve each guest player before they can play.';

  @override
  String get invAddButton => 'Add players from another team';

  @override
  String get invAddNeedsMatch =>
      'Choose the match first to invite players from other teams.';

  @override
  String get invPickTeamPrompt => 'Choose a team';

  @override
  String get invNoTeams => 'This team cannot invite players from other teams.';

  @override
  String get invNoPlayers => 'There are no players available in this team.';

  @override
  String get invConfirmSelection => 'Done';

  @override
  String get invBlockedDefault => 'Already a guest with another team that day';

  @override
  String get invRemoveGuest => 'Remove';

  @override
  String invGuestTag(String team) {
    return 'Guest · $team';
  }

  @override
  String get invGuestBadge => 'Guest';

  @override
  String invGuestWith(String team) {
    return 'Guest with $team';
  }

  @override
  String get invStateToSend => 'Will be sent to coordination when you save';

  @override
  String get invStatePendingCoordination => 'Pending coordination';

  @override
  String get invStatePendingCoach => 'Waiting for their coach to authorise';

  @override
  String get invStateRejected => 'Rejected by coordination';

  @override
  String invRejectedBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guests rejected by coordination',
      one: '1 guest rejected by coordination',
    );
    return '$_temp0';
  }

  @override
  String get invGuestAbsentHint =>
      'Their family cannot make it. Remove them and call up another player.';

  @override
  String get invRemovedSnack => 'Guest player removed';

  @override
  String get invRemoveError => 'The player could not be removed.';

  @override
  String get invConflictTitle => 'Cannot continue';

  @override
  String invConflictOwnPlayer(String player, String team) {
    return '$player is already a guest with $team that day, so you cannot call them up with your team.';
  }

  @override
  String invConflictAlreadyGuest(String player, String team) {
    return '$player is already authorised as a guest with $team that day. Choose another player.';
  }

  @override
  String get invConflictOk => 'Got it';

  @override
  String get clubPageInvitations => 'Invitations';

  @override
  String get clubPageInvitationsDesc =>
      'Players from other teams waiting for approval';

  @override
  String get invPageEmpty => 'No pending invitations';

  @override
  String get invTabPending => 'Pending';

  @override
  String get invTabResolved => 'Resolved';

  @override
  String get invResolvedEmpty =>
      'No resolved invitations for the upcoming matches';

  @override
  String get invResolvedTagApproved => 'Authorized';

  @override
  String get invResolvedTagRejected => 'Rejected';

  @override
  String invApprovedByAt(String who, String when) {
    return 'Approved by $who · $when';
  }

  @override
  String invRejectedByAt(String who, String when) {
    return 'Rejected by $who · $when';
  }

  @override
  String invRejectedReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String invApprovedAutomatically(String who) {
    return 'Approved automatically (called up by $who)';
  }

  @override
  String invReleasedByCoach(String when) {
    return 'Released by their coach · $when';
  }

  @override
  String get invDismissedByFamily => 'The family has dismissed it';

  @override
  String invFromTo(String origin, String destination) {
    return '$origin → $destination';
  }

  @override
  String invMatchLine(String date, String time, String rival) {
    return '$date · $time · vs $rival';
  }

  @override
  String invConvokedBy(String who) {
    return 'Called up by: $who';
  }

  @override
  String get invOverlapNone => 'Their team does not play that day';

  @override
  String invOverlapYes(String matches) {
    return 'Their team plays that day: $matches';
  }

  @override
  String get invOverlapConvoked => 'Their coach has called them up';

  @override
  String invOtherInvitation(String team) {
    return 'Has another invitation that day: $team';
  }

  @override
  String get invDeadlineExpired => 'Over 12 h waiting for their coach';

  @override
  String get invApprove => 'Approve';

  @override
  String get invReject => 'Reject';

  @override
  String get invRelease => 'Release';

  @override
  String get invRejectTitle => 'Reject invitation';

  @override
  String get invRejectReasonLabel => 'Reason (optional)';

  @override
  String get invApprovedSnack => 'Invitation approved';

  @override
  String get invApprovedWaitingSnack => 'Approved: waiting for their coach';

  @override
  String get invRejectedSnack => 'Invitation rejected';

  @override
  String get invReleasedSnack => 'Player released';

  @override
  String get invActionError => 'The action could not be completed.';

  @override
  String invReleaseConfirmTitle(String player) {
    return 'Release $player?';
  }

  @override
  String invReleaseConfirmBody(String team) {
    return 'They will be removed from the $team call-up that day and their coach will be notified.';
  }

  @override
  String invReleaseBanner(String player) {
    return '$player has been invited by another team on the same day your team plays. If they can play with them, release them from your call-up.';
  }

  @override
  String invReleaseButton(String player) {
    return 'Release $player';
  }

  @override
  String invReleasedOriginSnack(String player) {
    return '$player released';
  }

  @override
  String get invCannotGo => 'Can\'t make it';

  @override
  String get invCannotGoHint =>
      'The coach who called them up will be notified so they can call up another player. Only they will see the reason.';

  @override
  String get invCannotGoSnack => 'Coach notified';

  @override
  String get callupKitSection => 'Kit';

  @override
  String get callupKitSelectorLabel => 'Kit';

  @override
  String get callupKitNone => 'Not specified';

  @override
  String get callupKitBackpackCheck => 'Also bring in the bag';

  @override
  String get callupKitBackpackLabel => 'Bag kit';

  @override
  String get callupKitBackpackMissing =>
      'Choose the bag kit or untick the box.';

  @override
  String get callupKitEmpty => 'The club has not added its kits yet';

  @override
  String callupKitLine(String name) {
    return 'Kit: $name';
  }

  @override
  String callupKitBackpackLine(String name) {
    return 'In the bag: $name';
  }

  @override
  String callupKitShirt(String color) {
    return '$color shirt';
  }

  @override
  String callupKitShorts(String color) {
    return '$color shorts';
  }

  @override
  String callupKitSocks(String color) {
    return '$color socks';
  }

  @override
  String get callupShowerReminder => '🚿 Shower recommended after the match';

  @override
  String get fichaTitle => 'Match sheet';

  @override
  String get fichaTabDetail => 'Details';

  @override
  String get fichaTabLineup => 'Lineup';

  @override
  String get fichaTabForm => 'Last matches';

  @override
  String get fichaStatusLive => 'Live';

  @override
  String get fichaStatusHalftime => 'Half-time';

  @override
  String get fichaStatusFinished => 'Finished';

  @override
  String get fichaStatusCancelled => 'Cancelled';

  @override
  String get fichaNotBroadcast => 'This match was not broadcast';

  @override
  String get fichaNoLineup => 'No lineup';

  @override
  String get fichaSubstitutes => 'Substitutes';

  @override
  String get fichaSubIn => 'On';

  @override
  String get fichaSubOut => 'Off';

  @override
  String get fichaHalftimeSeparator => 'Half-time';

  @override
  String get fichaFinalSeparator => 'Full-time';

  @override
  String get fichaGoal => 'Goal';

  @override
  String get fichaGoalAgainst => 'Opponent goal';

  @override
  String get fichaYellowCard => 'Yellow card';

  @override
  String get fichaRedCard => 'Red card';

  @override
  String get fichaSecondYellow => 'Second yellow';

  @override
  String get fichaLoadError => 'The match sheet could not be loaded.';

  @override
  String get fichaNotAvailable =>
      'The match sheet is only available for First Team matches.';

  @override
  String get fichaFormEmpty => 'No matches with a result yet';

  @override
  String get liveFormationTitle => 'Formation';

  @override
  String get liveFormationHint =>
      'Choose the formation before the starting eleven: the order you pick players in places them on the pitch (goalkeeper, defenders left to right, midfielders and forwards).';

  @override
  String get liveFormationNone => 'No formation';

  @override
  String get liveLineupNotify => 'Send notification';

  @override
  String liveLineupFormationNeeds(int n) {
    return 'This formation needs $n starters (goalkeeper included).';
  }

  @override
  String get liveSubButton => 'Substitution';

  @override
  String get liveSubOutTitle => 'Comes off';

  @override
  String get liveSubInTitle => 'Comes on';

  @override
  String get liveSubNoneOut => 'There are no players on the pitch.';

  @override
  String get liveSubNoneIn => 'No substitutes left to come on.';

  @override
  String get liveSubPick => 'Choose who comes off and who comes on.';

  @override
  String get liveSubSent => 'Substitution recorded.';

  @override
  String get liveCardButton => 'Card';

  @override
  String get liveCardPlayerTitle => 'Who was shown the card?';

  @override
  String get liveCardYellow => 'Yellow';

  @override
  String get liveCardRed => 'Red';

  @override
  String get liveCardSecondYellow =>
      'This is his second yellow: he will be sent off.';

  @override
  String get liveCardPick => 'Choose the player.';

  @override
  String get liveCardSent => 'Card recorded.';

  @override
  String get liveCardsAndSubs => 'Substitutions and cards';

  @override
  String get liveNoCardsAndSubs => 'No substitutions or cards yet';

  @override
  String get liveSendOffRow => 'sent off for two yellows';

  @override
  String get liveRivalRow => 'Opponent';

  @override
  String liveDorsalRow(String dorsal) {
    return 'Number $dorsal';
  }

  @override
  String get liveDorsalLabel => 'Number';

  @override
  String get liveDorsalInvalid => 'The number must be between 0 and 99.';

  @override
  String get liveCardTeamClub => 'Mutxamel C.F.';

  @override
  String get liveCardTeamRival => 'Opponent';

  @override
  String fichaDorsal(String dorsal) {
    return 'Number $dorsal';
  }

  @override
  String get fichaRivalNombre => 'Rival';

  @override
  String fichaRivalDorsal(String dorsal) {
    return 'Rival · $dorsal';
  }

  @override
  String fichaSemSubstitution(String entra, String sale) {
    return 'substitution: $entra on, $sale off';
  }

  @override
  String get countdownAboutToStart => 'About to start';

  @override
  String countdownDaysHours(int d, int h) {
    return 'Starts in $d d $h h';
  }

  @override
  String countdownHoursMinutes(int h, int m) {
    return 'Starts in $h h $m min';
  }

  @override
  String countdownMinutes(int m) {
    return 'Starts in $m min';
  }

  @override
  String get countdownWarmingUp => 'Warming up…';

  @override
  String get followAlreadyAll => 'You already get alerts for all matches';

  @override
  String get followError => 'Couldn\'t update following. Please try again.';

  @override
  String get followMatchButton => 'Follow this match';

  @override
  String get followPermissionDenied =>
      'To follow the match, turn on the app\'s notifications in your phone settings.';

  @override
  String get followStarted => 'You\'ll get alerts for this match.';

  @override
  String get followStopped => 'You stopped following this match.';

  @override
  String get followingMatchButton => 'Following';

  @override
  String get goalCelebrationTitle => 'GOOOAL!';

  @override
  String goalOurBanner(String marcador) {
    return 'Mutxamel goal! · $marcador';
  }

  @override
  String goalRivalBanner(String marcador) {
    return 'Opponent goal · $marcador';
  }

  @override
  String momentSubstitution(String entra, String sale) {
    return 'Substitution: $entra on, $sale off';
  }

  @override
  String get momentsBarLabel => 'Match moments';

  @override
  String get momentsHalftimeShort => 'HT';

  @override
  String get shareError => 'Couldn\'t share the match.';

  @override
  String get shareImageFooter => 'Follow it in the Mutxamel C.F. app';

  @override
  String get shareStatusFinal => 'Full time';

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
  String get shareTooltip => 'Share match';

  @override
  String get shareLabelLive => 'LIVE';

  @override
  String get shareLabelHalftime => 'HALF-TIME';

  @override
  String get shareLabelFinal => 'FULL TIME';

  @override
  String get shareLabelCancelled => 'CANCELLED';

  @override
  String get shareLabelMatchDay => 'MATCH DAY';

  @override
  String get shareLabelNextMatch => 'NEXT MATCH';

  @override
  String get shareRibbonWin => 'VICTORY!';

  @override
  String get shareRibbonDraw => 'DRAW';

  @override
  String get shareSeeYou => 'See you there!';

  @override
  String get shareLastFive => 'Last 5';

  @override
  String shareMoreScorers(int n) {
    return 'and $n more';
  }

  @override
  String get shareDownloadApp => 'Download the app';

  @override
  String get shareFormatLabel => 'Format';

  @override
  String get shareFormatPost => 'Post';

  @override
  String get shareFormatStory => 'Story';

  @override
  String get shareStyleLabel => 'Style';

  @override
  String get shareStyleClub => 'Club blue';

  @override
  String get shareStyleDark => 'Dark';

  @override
  String get shareStyleLight => 'Light';

  @override
  String get shareToggleScorers => 'Scorers';

  @override
  String get shareToggleForm => 'Form';

  @override
  String get shareToggleQr => 'QR';

  @override
  String get shareToggleHashtags => 'Hashtags';

  @override
  String get shareButton => 'Share';

  @override
  String get familyRegisterButton => 'I\'m a relative of a player';

  @override
  String get familyRegisterComingSoon =>
      'Coming soon. In the meantime, ask your coach or the club for an invitation.';

  @override
  String get familyRegisterTitle => 'I\'m a relative of a player';

  @override
  String get familyRegisterIntro =>
      'Ask for access to your child\'s information. The club will review your request before giving you access.';

  @override
  String familyStepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get familyStepYou => 'Your details';

  @override
  String get familyStepChildren => 'Your children';

  @override
  String get familyStepConfirm => 'Confirmation';

  @override
  String get familyFirstName => 'First name';

  @override
  String get familyLastName => 'Surname';

  @override
  String get familyPhoneOptional => 'Phone (optional)';

  @override
  String get familyRelationship => 'Relationship';

  @override
  String get familyRelMother => 'Mother';

  @override
  String get familyRelFather => 'Father';

  @override
  String get familyRelGuardian => 'Legal guardian';

  @override
  String get familyRelOther => 'Other authorised relative';

  @override
  String get familyNameRequired => 'Enter your first name';

  @override
  String get familyLastNameRequired => 'Enter your surname';

  @override
  String get familyPhoneInvalid => 'The phone number is not valid';

  @override
  String get familyRelationshipRequired => 'Choose your relationship';

  @override
  String get familyChildrenIntro =>
      'Enter your child\'s details as they appear at the club. You can add up to 5.';

  @override
  String familyChildNumber(int n) {
    return 'Child $n';
  }

  @override
  String get familyChildFirstName => 'Player\'s first name';

  @override
  String get familyChildLastName => 'Player\'s surname';

  @override
  String get familyChildTeam => 'Team or category (optional)';

  @override
  String get familyChildTeamHint => 'E.g.: Alevín B';

  @override
  String get familyChildNameRequired => 'Enter the player\'s first name';

  @override
  String get familyChildLastNameRequired => 'Enter the player\'s surname';

  @override
  String get familyAddChild => 'Add another child';

  @override
  String get familyRemoveChild => 'Remove';

  @override
  String get familyMaxChildren =>
      'You can ask for access to a maximum of 5 players per request.';

  @override
  String get familyDeclareRepresentative =>
      'I declare that I am their legal representative or that I am authorised by them';

  @override
  String get familyAcceptPrivacy => 'I accept the privacy policy';

  @override
  String get familyReadPrivacy => 'Read the privacy policy';

  @override
  String get familyCheckRequired => 'Tick this box to continue';

  @override
  String get familyConfirmIntro =>
      'Review and confirm. Your child\'s details are only used by the club to check the relationship; until the club approves your request you will not see any of their data.';

  @override
  String get familyNext => 'Next';

  @override
  String get familyBack => 'Back';

  @override
  String get familySend => 'Send request';

  @override
  String get familyCodeTitle => 'Confirm your email';

  @override
  String familyCodeIntro(String email) {
    return 'We have sent a 6-digit code to $email. It expires in 5 days. Enter it and choose your password.';
  }

  @override
  String get familyResendCode => 'Resend code';

  @override
  String get familyCodeResent =>
      'If the request is waiting to be confirmed, we have sent you a new code.';

  @override
  String get familyConfirmAndEnter => 'Confirm and sign in';

  @override
  String get familyAccountExists =>
      'You already have an account with that email. Sign in and ask for access from Club Area.';

  @override
  String get familyInvitationPending =>
      'The club has already sent you an activation code. Use \"Activate account\" with the code we sent you.';

  @override
  String get familyTooManyAttempts =>
      'Too many attempts. Try again in a few minutes.';

  @override
  String get familySendFailed =>
      'We could not send the email. Tap \"Resend code\" in a few minutes.';

  @override
  String get familyRequestCardTitle => 'Request pending review by the club';

  @override
  String get familyRequestCardIntro =>
      'Once the club approves it you will see your players, the calendar and the club\'s notices. Until then you have no access to further information.';

  @override
  String get familyRequestApprovedTitle => 'Request approved';

  @override
  String get familyRequestRejectedTitle => 'Request rejected';

  @override
  String get familyChildPending => 'Pending';

  @override
  String get familyChildApproved => 'Approved';

  @override
  String get familyChildRejected => 'Rejected';

  @override
  String familyRejectedReason(String motivo) {
    return 'Reason: $motivo';
  }

  @override
  String get familyRequestStatusTitle => 'My access request';

  @override
  String get familyNoRequest => 'You have no access request.';

  @override
  String get familyRequestAgain => 'Ask for access to a player';

  @override
  String get familyAskAnotherPlayer => 'Ask for access to another player';

  @override
  String get familyAskAnotherPlayerDesc => 'Link another child to your account';

  @override
  String get familyAskSent => 'Request sent. The club will review it.';

  @override
  String get familyAlreadyPending =>
      'You already have a request waiting for review.';

  @override
  String get familyRequestsTitle => 'Family requests';

  @override
  String get familyRequestsDesc =>
      'Families asking for access to their children';

  @override
  String get familyRequestsEmpty => 'There are no pending requests.';

  @override
  String familyRequestedBy(String nombre) {
    return 'Requested by $nombre';
  }

  @override
  String get familyWrittenByFamily => 'Written by the family';

  @override
  String get familyMatchesTitle => 'Matches';

  @override
  String get familyNoMatches => 'No matches. Search for the player.';

  @override
  String get familySameTeam => 'Same team';

  @override
  String familyJerseyNumber(int n) {
    return 'Shirt $n';
  }

  @override
  String get familySearchOther => 'Search another player';

  @override
  String get familySearchHint => 'First name or surname (at least 3 letters)';

  @override
  String get familySearchNoResults => 'No results';

  @override
  String get familyApprove => 'Approve';

  @override
  String get familyReject => 'Reject';

  @override
  String get familyChooseMatch => 'Choose a player to be able to approve';

  @override
  String get familyRejectTitle => 'Reject this request?';

  @override
  String familyRejectBody(String nombre) {
    return '$nombre will not have access to that player\'s information.';
  }

  @override
  String get familyRejectReasonHint => 'Reason (optional)';

  @override
  String get familyApprovedSnack => 'Access approved';

  @override
  String get familyRejectedSnack => 'Request rejected';

  @override
  String get viewStandings => 'Standings';

  @override
  String get countdownBlockDays => 'Days';

  @override
  String get countdownBlockHours => 'Hours';

  @override
  String get countdownBlockMinutes => 'Minutes';

  @override
  String get countdownBlockSeconds => 'Seconds';

  @override
  String get clockFirstHalf => '1H';

  @override
  String get clockSecondHalf => '2H';

  @override
  String get clubPageFfcvUpload => 'Upload FFCV data';

  @override
  String get clubPageFfcvUploadDesc => 'Import the FFCV matches and standings';

  @override
  String get clubPageUsers => 'Users';

  @override
  String get clubPageUsersDesc =>
      'App accounts: invite, edit roles, activate and deactivate';

  @override
  String get ffcvTabMatches => 'Matches';

  @override
  String get ffcvTabStandings => 'Standings';

  @override
  String get ffcvMatchesHelp =>
      'Download the LstPartidos.csv list from the FFCV intranet and upload it here. You will see a preview first; nothing is saved until you tap “Confirm”.';

  @override
  String get ffcvStandingsHelp =>
      'Download ListadoClasificaciones.xlsx from the FFCV intranet and upload it here. The file has every standing in the region: only the groups of the teams linked in FFCV Teams are imported. You will see a preview before anything is saved.';

  @override
  String get ffcvChooseFile => 'Choose file';

  @override
  String get ffcvChangeFile => 'Change file';

  @override
  String get ffcvNoFile => 'No file chosen';

  @override
  String get ffcvPreview => 'Preview';

  @override
  String get ffcvConfirm => 'Confirm import';

  @override
  String get ffcvUploading => 'Uploading and processing the file…';

  @override
  String get ffcvSaving => 'Saving the import…';

  @override
  String get ffcvNewImport => 'Upload another file';

  @override
  String get ffcvStatusNew => 'New';

  @override
  String get ffcvStatusUpdated => 'Updated';

  @override
  String get ffcvStatusUnchanged => 'Unchanged';

  @override
  String get ffcvStatusNoTeam => 'No team';

  @override
  String get ffcvStatusConflict => 'Manual conflict';

  @override
  String ffcvCountNew(int n) {
    return '$n new';
  }

  @override
  String ffcvCountUpdated(int n) {
    return '$n updated';
  }

  @override
  String ffcvCountUnchanged(int n) {
    return '$n unchanged';
  }

  @override
  String ffcvCountNoTeam(int n) {
    return '$n without a team';
  }

  @override
  String ffcvCountConflict(int n) {
    return '$n manual conflicts';
  }

  @override
  String ffcvWeekendSummary(String desde, String hasta, String resumen) {
    return 'Weekend $desde – $hasta: $resumen';
  }

  @override
  String get ffcvNoMatchesFound => 'No Mutxamel match was found in the file';

  @override
  String ffcvHomeVs(String rival) {
    return 'Home · $rival';
  }

  @override
  String ffcvAwayVs(String rival) {
    return 'Away · $rival';
  }

  @override
  String get ffcvChooseTeam => '— Choose a team —';

  @override
  String ffcvAssignTeamFor(String grupo) {
    return 'Team for $grupo';
  }

  @override
  String get ffcvRests => 'Resting';

  @override
  String get ffcvVanished => 'No longer in the FFCV list (postponed?)';

  @override
  String get ffcvVanishedNote =>
      'They are not deleted or changed automatically.';

  @override
  String get ffcvHasCallup => 'has a call-up';

  @override
  String get ffcvErrorsTitle => 'Lines that could not be read';

  @override
  String ffcvErrorLine(int n, String mensaje) {
    return 'Line $n: $mensaje';
  }

  @override
  String ffcvConfirmMatchesBody(int n, int nuevos, int actualizados) {
    return '$n matches will be imported ($nuevos new and $actualizados updated). Continue?';
  }

  @override
  String ffcvResultMatches(int c, int a, int s, int m, int e, int dc, int de) {
    return 'Import saved: $c new, $a updated, $s unchanged, $m manual conflicts, $e without a team. Rest days: +$dc / −$de.';
  }

  @override
  String get ffcvWarnings => 'Warnings';

  @override
  String ffcvStandingsSummary(int filas, int grupos) {
    return '$filas rows read in $grupos groups. Tick the teams whose standings you want to update: each team’s saved table is replaced completely.';
  }

  @override
  String get ffcvFound => 'Found';

  @override
  String get ffcvNotFound => 'Not found';

  @override
  String ffcvStandingsLine(String jornada, String pos, String pts, String pj) {
    return 'Round $jornada · Pos. $pos · $pts pts · P $pj';
  }

  @override
  String ffcvOldFileWarning(String jornada, String guardada) {
    return 'Warning: the file is from round $jornada and the saved data is from round $guardada (old file?). Unticked by default.';
  }

  @override
  String get ffcvNoTeamsRelated =>
      'No team is linked. Add them in FFCV Teams, on the web panel.';

  @override
  String get ffcvUnmappedTitle => 'Club teams without an assigned group';

  @override
  String get ffcvUnmappedBody =>
      'These Mutxamel C.F. rows are in the file, but no FFCV Teams link recognises them, so they are not imported. Add the link (competition and letter) on the web panel.';

  @override
  String ffcvConfirmStandingsBody(int n) {
    return 'The standings of $n teams will be updated: each team’s saved table is replaced completely. Continue?';
  }

  @override
  String get ffcvNothingSelected => 'Tick at least one team.';

  @override
  String ffcvResultStandings(int equipos, int filas) {
    return '$equipos team(s) updated, $filas standings rows saved.';
  }

  @override
  String get usersSearchHint => 'Search by name or email…';

  @override
  String get usersFilterRole => 'Role';

  @override
  String get usersAllRoles => 'All roles';

  @override
  String get usersNoRoles => 'No roles';

  @override
  String get usersFilterState => 'Status';

  @override
  String get usersAllStates => 'All statuses';

  @override
  String get usersStateActive => 'Active';

  @override
  String get usersStatePending => 'Pending activation';

  @override
  String get usersStateExpired => 'Invitation expired';

  @override
  String get usersStateDisabled => 'Deactivated';

  @override
  String usersCount(int x, int y) {
    return '$x of $y accounts';
  }

  @override
  String get usersNoneMatch => 'No account matches the filters';

  @override
  String get usersEmpty => 'There are no app accounts yet.';

  @override
  String get usersClearFilters => 'Clear filters';

  @override
  String usersLastAccess(String fecha) {
    return 'Last seen in the app: $fecha';
  }

  @override
  String get usersNeverAccessed => 'Last seen in the app: never';

  @override
  String get usersDetailTitle => 'Account';

  @override
  String get usersName => 'Name';

  @override
  String get usersSurname => 'Surname';

  @override
  String get usersEditName => 'Edit name';

  @override
  String get usersNameFromProfile => 'The name comes from the linked profile.';

  @override
  String get usersSave => 'Save';

  @override
  String get usersNameSaved => 'Name updated.';

  @override
  String get usersLinksTitle => 'Links and roles';

  @override
  String get usersNoLinks => 'This account has no club link or role yet.';

  @override
  String get usersAddLink => 'Add link or role';

  @override
  String get usersAddPersonTitle => 'Link to a person';

  @override
  String get usersAddRoleTitle => 'Add a role';

  @override
  String get usersChoosePerson => 'Choose a person';

  @override
  String get usersNoPeople =>
      'There are no people of this type without an account.';

  @override
  String usersRemoveConfirm(String nombre) {
    return 'Remove “$nombre” from this account?';
  }

  @override
  String get usersRemove => 'Remove';

  @override
  String get usersLinkAdded => 'Link or role added.';

  @override
  String get usersLinkRemoved => 'Link or role removed.';

  @override
  String get usersActivate => 'Activate';

  @override
  String get usersDeactivate => 'Deactivate';

  @override
  String get usersDelete => 'Delete invitation';

  @override
  String usersActivateConfirm(String email) {
    return 'Activate the account of $email? They will be able to sign in.';
  }

  @override
  String usersDeactivateConfirm(String email) {
    return 'Deactivate the account of $email? They will no longer be able to sign in.';
  }

  @override
  String usersDeleteConfirm(String email) {
    return 'Delete the invitation of $email? The unactivated account is removed.';
  }

  @override
  String get usersActivated => 'Account activated.';

  @override
  String get usersDeactivated => 'Account deactivated.';

  @override
  String get usersDeleted => 'Invitation deleted.';

  @override
  String get usersReadOnlyOwn =>
      'This is your account: it can’t be changed from here.';

  @override
  String get usersReadOnlyAdmin =>
      'This is an administrator account: it can’t be changed from the app.';

  @override
  String get usersSavingError => 'The action could not be completed.';

  @override
  String get ffcvTabVeterans => 'Veterans standings (LVCA)';

  @override
  String get ffcvVeteransHelp =>
      'Open ligaveteranosalicante.es/scoretable in your browser, save it as a web page and upload it here';

  @override
  String ffcvVeteransSummary(int n) {
    return '$n standing(s) where Mutxamel appears';
  }

  @override
  String ffcvVeteransRound(int n) {
    return 'Round $n (highest played)';
  }

  @override
  String get ffcvVeteransNewClubs => 'Clubs that will be created (no crest)';

  @override
  String get ffcvVeteransNewClubsBody =>
      'They are not in Rival crests yet: they are created on confirm and the crest is uploaded afterwards.';

  @override
  String ffcvConfirmVeteransBody(int n) {
    return '$n standings will be saved: the saved one of each of those competitions is replaced. Continue?';
  }

  @override
  String ffcvResultVeterans(int n, int filas) {
    return '$n standing(s) saved, $filas rows.';
  }

  @override
  String ffcvCreatedClubs(String clubes) {
    return 'Clubs created without a crest: $clubes';
  }

  @override
  String get navGame => 'Fan Zone';

  @override
  String get homeSeeAllNews => 'See all news';

  @override
  String get gameTitle => 'Mutxigol';

  @override
  String get gameKitLabel => 'Kit';

  @override
  String get gameKitBlue => 'Blue';

  @override
  String get gameKitPink => 'Pink';

  @override
  String gameYourRecord(int points) {
    return 'Your record: $points';
  }

  @override
  String get gameNoRecordYet => 'No record yet';

  @override
  String get gameRankingButton => 'Ranking';

  @override
  String get gameChooseAliasBanner =>
      'Choose your alias to appear in the ranking';

  @override
  String get gameChooseAliasAction => 'Choose alias';

  @override
  String get gameChangeAliasAction => 'Change alias';

  @override
  String get gameLoginBanner => 'Sign in to the Club Area to save your scores';

  @override
  String gameYourAlias(String alias) {
    return 'Your alias: $alias';
  }

  @override
  String get gameAliasTitle => 'Your alias';

  @override
  String get gameAliasLabel => 'Alias';

  @override
  String get gameAliasRules =>
      '3 to 15 characters: letters, numbers, spaces, hyphens and underscores. No emails, phone numbers or bad words. It is all that other players see in the ranking, never your name.';

  @override
  String get gameAliasSaved => 'Alias saved';

  @override
  String get gameKitSaveError => 'The kit could not be saved';

  @override
  String get gameLoadError => 'Your game profile could not be loaded';

  @override
  String get gamePause => 'Pause';

  @override
  String get gameResume => 'Resume';

  @override
  String get gameExit => 'Exit';

  @override
  String get gamePausedTitle => 'Game paused';

  @override
  String get gameGo => 'Go!';

  @override
  String gameScoreLabel(int points) {
    return 'Score: $points';
  }

  @override
  String get gameCatchHint => 'Drag to move';

  @override
  String get gameOverTitle => 'Game over';

  @override
  String get gameNewRecord => 'New record!';

  @override
  String gameFinalScore(int points) {
    return '$points points';
  }

  @override
  String get gamePlayAgain => 'Play again';

  @override
  String get gameSaving => 'Saving your score…';

  @override
  String get gameRecordWeek => 'Record of the week!';

  @override
  String get gameRecordAllTime => 'All-time record!';

  @override
  String gamePositionWeek(int position) {
    return 'This week: position $position';
  }

  @override
  String gamePositionAllTime(int position) {
    return 'All time: position $position';
  }

  @override
  String get gameSendError => 'Your score could not be saved.';

  @override
  String get gameSessionExpired =>
      'Your session has expired. Sign in again in the Club Area';

  @override
  String get gameUnavailable =>
      'The game is not available right now. Please try again later';

  @override
  String get gameAliasToSave => 'Choose an alias to save this score';

  @override
  String get gameRankingTitle => 'Ranking';

  @override
  String get gameThisWeek => 'This week';

  @override
  String get gameAllTime => 'All time';

  @override
  String get gameRankingEmpty => 'There are no scores yet';

  @override
  String get gameYou => 'You';

  @override
  String get gameYourPosition => 'Your position';

  @override
  String get gameModTab => 'Mutxigol game';

  @override
  String get gameModSearch => 'Search by alias';

  @override
  String get gameModNoProfiles => 'There are no game profiles';

  @override
  String get gameModHiddenChip => 'Hidden';

  @override
  String get gameModChangeAlias => 'Change alias';

  @override
  String get gameModNewAlias => 'New alias';

  @override
  String get gameModHide => 'Hide from ranking';

  @override
  String get gameModShow => 'Show in ranking';

  @override
  String get gameModScores => 'Scores';

  @override
  String get gameModDeleteAll => 'Delete all';

  @override
  String get gameModDelete => 'Delete';

  @override
  String get gameModNoScores => 'This profile has no scores';

  @override
  String gameModConfirmHide(String alias) {
    return 'Hide $alias from the ranking?';
  }

  @override
  String gameModConfirmShow(String alias) {
    return 'Show $alias in the ranking?';
  }

  @override
  String get gameModConfirmDeleteScore => 'Delete this score?';

  @override
  String gameModConfirmDeleteAll(String alias) {
    return 'All scores of $alias will be deleted. Are you sure?';
  }

  @override
  String get gameModDone => 'Done';

  @override
  String get gameCatchName => 'Catch the balls';

  @override
  String get gameHeadName => 'Headers';

  @override
  String get gamePairsName => 'Crest pairs';

  @override
  String get gameCatchShort => 'Catch';

  @override
  String get gameHeadShort => 'Headers';

  @override
  String get gamePairsShort => 'Pairs';

  @override
  String get gameCatchHow =>
      'Drag Mutxigol and catch the balls. Let the bad stuff fall.';

  @override
  String get gameHeadHow =>
      'Tap to jump and fly between the columns of defenders.';

  @override
  String get gamePairsHow => 'Find the 8 pairs of crests in the shortest time.';

  @override
  String get gameHeadHint => 'Tap to jump';

  @override
  String get gameHowToPlay => 'How to play';

  @override
  String get gameLegendTitle => 'How to play';

  @override
  String get gameLegendGotIt => 'Got it';

  @override
  String get gameLegendStart => 'Let\'s play!';

  @override
  String get gameLegendBall =>
      'Ball: +1 point. If it hits the ground, you lose a life.';

  @override
  String get gameLegendEffect => 'Curve ball: it falls in a curve. +1 point.';

  @override
  String get gameLegendGolden => 'Golden ball: +5 points.';

  @override
  String get gameLegendShield => 'Club crest: +1 life (maximum 3).';

  @override
  String get gameLegendFlat =>
      'Flat ball: let it fall. If you catch it, you lose a life.';

  @override
  String get gameLegendRed => 'Red card: you lose a life.';

  @override
  String get gameLegendYellow => 'Yellow card: two of them cost you a life.';

  @override
  String get gameLegendBoot =>
      'Football boot: falls fast and bounces. If you catch it, you lose a life.';

  @override
  String get gameLegendWhistle => 'Whistle: Mutxigol freezes for 2 seconds.';

  @override
  String gameCatchFrozen(int seconds) {
    return 'Frozen! $seconds s';
  }

  @override
  String get gameYellowCards => 'Yellows';

  @override
  String get gamePairsNoShields => 'There are not enough crests to play yet';

  @override
  String get gamePairsLoading => 'Loading crests…';

  @override
  String gameFinalTime(String time) {
    return 'Time: $time';
  }

  @override
  String gameYourBestTime(String time) {
    return 'Your best time: $time';
  }

  @override
  String gameAttempts(int count) {
    return 'Attempts: $count';
  }

  @override
  String gameModMarks(int catches, int heads, String pairs) {
    return 'Catch $catches · Headers $heads · Pairs $pairs';
  }

  @override
  String get nextMatchTitle => 'Your next match';

  @override
  String nextMatchCoachTeam(String team) {
    return 'Your team · $team';
  }

  @override
  String get nextMatchCalledUp => 'Called up';

  @override
  String nextMatchCitation(String time, String place) {
    return 'Meet at $time at $place';
  }

  @override
  String nextMatchCitationNoPlace(String time) {
    return 'Meet at $time';
  }

  @override
  String nextMatchKit(String name) {
    return 'Kit $name';
  }

  @override
  String nextMatchBackpack(String name) {
    return 'In the bag: $name';
  }

  @override
  String nextMatchInvitedWith(String team) {
    return 'Invited with $team';
  }

  @override
  String get nextMatchNotCalledUp => 'Not called up';

  @override
  String get nextMatchAbsenceJustified => 'Absence justified';

  @override
  String get nextMatchNoCallup => 'Squad not published yet';

  @override
  String nextMatchCallupPublished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Squad published · $count players',
      one: 'Squad published · 1 player',
    );
    return '$_temp0';
  }

  @override
  String get nextMatchCallupUnpublished => 'Squad not published';

  @override
  String get pendingTitle => 'To do';

  @override
  String get pendingAllDone => 'All caught up ✓';

  @override
  String get pendingSeeAll => 'See all';

  @override
  String get matchesFilterAll => 'All';

  @override
  String get matchesFilterMine => 'My teams';

  @override
  String get fanZoneTitle => 'Fan Zone';

  @override
  String get fanZoneSongCard => 'Club song';

  @override
  String get fanZoneLyrics => 'Lyrics';

  @override
  String get fanZoneListenSpotify => 'Listen on Spotify';

  @override
  String get fanZoneWatchYoutube => 'Watch on YouTube';

  @override
  String get fanZoneGamesSection => 'Mutxigol games';

  @override
  String get fanZonePlaySong => 'Play the song';

  @override
  String get fanZonePauseSong => 'Pause the song';

  @override
  String get fanZoneLoadingSong => 'Loading the song';

  @override
  String get fanZoneSongPosition => 'Song position';

  @override
  String get fanZoneSongError => 'The song could not be played';

  @override
  String get weeklyScheduleCoordinationNote =>
      'The weekly schedule is managed by the coordinators. You can cancel a training session or create a one-off one.';

  @override
  String get looseSessionAddButton => 'Create one-off training';

  @override
  String get looseSessionFormTitle => 'One-off training';

  @override
  String get looseSessionDateLabel => 'Date';

  @override
  String get looseSessionCreatedSuccess => 'Training created.';

  @override
  String looseSessionHolidayConfirm(String name) {
    return 'It is a holiday ($name). Create the training anyway?';
  }

  @override
  String get looseSessionHolidayCreateAnyway => 'Create anyway';

  @override
  String calendarHolidayRow(String name, String range) {
    return 'Holiday: $name ($range)';
  }

  @override
  String get clubPageHolidays => 'Holidays';

  @override
  String get clubPageHolidaysDesc =>
      'Periods when the weekly schedule creates no training sessions';

  @override
  String get holidaysTitle => 'Holidays';

  @override
  String get holidaysEmpty => 'There are no holiday periods this season.';

  @override
  String get holidaysAdd => 'Add holiday';

  @override
  String holidayDaysCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String get holidayAllClub => 'Whole club';

  @override
  String get holidayFormTitleNew => 'New holiday';

  @override
  String get holidayFormTitleEdit => 'Edit holiday';

  @override
  String get holidayNameLabel => 'Name';

  @override
  String get holidayStartLabel => 'Start';

  @override
  String get holidayEndLabel => 'End';

  @override
  String get holidayCategoriesLabel => 'Categories affected';

  @override
  String get holidayEditTooltip => 'Edit holiday';

  @override
  String get holidayDeleteTooltip => 'Delete holiday';

  @override
  String get holidayDeleteConfirmTitle => 'Delete the holiday?';

  @override
  String get holidayDeleteConfirmMessage =>
      'The training sessions for those dates will be generated again.';

  @override
  String get holidayNameRequired => 'Enter the name of the holiday.';

  @override
  String get holidayEndBeforeStart =>
      'The end date cannot be before the start date.';

  @override
  String get holidayTooLong => 'A holiday cannot last more than 90 days.';

  @override
  String get holidayNeedsCategory =>
      'Choose at least one category or turn on \"Whole club\".';

  @override
  String get holidaySummaryTitle => 'Done';

  @override
  String holidaySummaryRemoved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count training sessions have been removed',
      one: '$count training session has been removed',
    );
    return '$_temp0';
  }

  @override
  String holidaySummaryCancelled(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count cancelled because they had attendance)',
      one: '($count cancelled because it had attendance)',
    );
    return '$_temp0';
  }

  @override
  String holidaySummaryRegenerated(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count training sessions have been generated again.',
      one: '$count training session has been generated again.',
    );
    return '$_temp0';
  }

  @override
  String holidaySummaryNotified(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teams have been notified.',
      one: '$count team has been notified.',
    );
    return '$_temp0';
  }

  @override
  String get holidaySummaryNothing => 'No training session has changed.';

  @override
  String get matchRivalWithdrawn => 'Opponent withdrawn';

  @override
  String get statsButton => 'Stats';

  @override
  String get statsPageTitle => 'Season statistics';

  @override
  String get statsPosition => 'Position';

  @override
  String get statsPoints => 'Points';

  @override
  String get statsForm => 'Form';

  @override
  String get statsLeaders => 'Leaders';

  @override
  String get statsGoals => 'Goals';

  @override
  String get statsMinutes => 'Minutes';

  @override
  String get statsCards => 'Cards';

  @override
  String get statsSquad => 'Squad';

  @override
  String get statsSortBy => 'Sort by';

  @override
  String get statsSortMatches => 'Matches';

  @override
  String get statsSortNumber => 'Number';

  @override
  String get statsMinShort => 'Min.';

  @override
  String get statsYellowShort => 'YC';

  @override
  String get statsRedShort => 'RC';

  @override
  String get statsMinutesNote =>
      'Minutes are not shown because substitutions and sendings-off were not fully recorded in some matches.';

  @override
  String get statsEmpty => 'There are no matches with statistics yet';

  @override
  String get statsLoadError => 'Could not load the statistics';

  @override
  String get statsPlayerUnavailable => 'Statistics not available';

  @override
  String get statsMatchesPlayed => 'Matches played';

  @override
  String get statsStarts => 'Starts';

  @override
  String get statsSubs => 'Substitute';

  @override
  String get statsCalledUp => 'Squad calls';

  @override
  String get statsYellows => 'Yellows';

  @override
  String get statsReds => 'Reds';

  @override
  String get statsRoundByRound => 'Round by round';

  @override
  String get statsLegendStarter => 'Starter';

  @override
  String get statsLegendSubIn => 'Comes on as sub';

  @override
  String get statsLegendBench => 'Unused substitute';

  @override
  String get statsLegendNotCalled => 'Not in the squad';

  @override
  String get statsLegendNoData => 'No minutes data';

  @override
  String statsRound(int n) {
    return 'R$n';
  }

  @override
  String get statsHomeCardTitle => 'First Team leaders';

  @override
  String get statsTopScorer => 'Top scorer';

  @override
  String get statsLastFive => 'Last 5 matches';

  @override
  String get statsCup => 'Cup';

  @override
  String get statsPlayerColumn => 'Player';

  @override
  String get clubPageSchedules => 'Schedules';

  @override
  String get clubPageSchedulesDesc =>
      'Weekly training schedule of all the teams';

  @override
  String get schedulesTitle => 'Schedules';

  @override
  String get scheduleEndTimeLabel => 'End time';

  @override
  String get scheduleEndTimeClear => 'Remove end time';

  @override
  String get scheduleEndTimeAfterStart =>
      'The end time must be after the start time';

  @override
  String get scheduleEndTimeTooLong =>
      'A training session cannot last more than 3 hours';

  @override
  String get scheduleOutOfRange =>
      'Weekly schedule training sessions must be between 15:00 and 23:00.';

  @override
  String timeRangeSemantics(String desde, String hasta) {
    return 'from $desde to $hasta';
  }

  @override
  String get schedulesShowInactive => 'Show inactive';

  @override
  String get schedulesInactive => 'Inactive';

  @override
  String get schedulesAdd => 'Add schedule';

  @override
  String get schedulesTeamsWithout => 'Teams without a schedule';

  @override
  String get schedulesAllCategories => 'All';

  @override
  String get schedulesCategoryLabel => 'Category';

  @override
  String get schedulesTeamLabel => 'Team';

  @override
  String get schedulesEmpty => 'There are no schedules in this season yet';

  @override
  String get schedulesNoneThatDay => 'No schedules on this day';

  @override
  String get schedulesSaved =>
      'Schedule saved. The team will get the notice in a few minutes.';

  @override
  String get schedulesDeleted =>
      'Schedule deleted. The team will get the notice in a few minutes.';

  @override
  String get schedulesDayShort1 => 'M';

  @override
  String get schedulesDayShort2 => 'T';

  @override
  String get schedulesDayShort3 => 'W';

  @override
  String get schedulesDayShort4 => 'T';

  @override
  String get schedulesDayShort5 => 'F';

  @override
  String get schedulesDayShort6 => 'S';

  @override
  String get schedulesDayShort7 => 'S';

  @override
  String get trainingPlaceOther => 'Other…';

  @override
  String get trainingPlaceOtherHint => 'Type the place';

  @override
  String get trainingPlaceNone => 'No place';

  @override
  String get trainingNotesLabel => 'Notes';

  @override
  String get trainingNotesHelpWeekly =>
      'Copied to every training session of this schedule. Only the coaching staff can see it.';

  @override
  String get trainingNotesHelpSession => 'Only the coaching staff can see it.';

  @override
  String get trainingNotesTooLong =>
      'Notes cannot be longer than 500 characters';

  @override
  String get scheduleGroupFutsal => 'Futsal';

  @override
  String get scheduleViewAsGrid => 'View as grid';

  @override
  String get trainingZoneHalf1 => 'Half 1';

  @override
  String get trainingZoneHalf2 => 'Half 2';

  @override
  String get scheduleGroupHogar => 'Hogar Provincial';

  @override
  String get scheduleDurationNoEnd => 'no end time';

  @override
  String get trainingZoneNone => 'No zone';

  @override
  String get scheduleGroupNoZone => 'Els Oms · no zone';

  @override
  String get scheduleGroupOthers => 'Other';

  @override
  String get trainingZoneWhole => 'Whole pitch';

  @override
  String get trainingZoneLabel => 'Zone';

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
  String get bootGreetingChristmas => 'Merry Christmas!';

  @override
  String bootGreetingNewYear(String year) {
    return 'Happy $year!';
  }

  @override
  String get bootGreetingKings => 'Happy Three Kings\' Day!';

  @override
  String get bootGreetingSummer => 'Happy summer!';

  @override
  String get bootGreetingValencianDay => 'Happy Valencian Community Day!';

  @override
  String get bootGreetingMoorsChristians =>
      'Happy Moors and Christians Festival!';

  @override
  String get bootGreetingBreastCancer => 'Together against breast cancer';

  @override
  String get holidayThemeLabel => 'App theme';

  @override
  String get holidayThemeNone => 'None';

  @override
  String get holidayThemeChristmas => 'Christmas';

  @override
  String get holidayThemeNewYear => 'New Year';

  @override
  String get holidayThemeKings => 'Three Kings\' Day';

  @override
  String get holidayThemeSummer => 'Summer';

  @override
  String get holidayThemeValencianDay => 'Valencian Community Day';

  @override
  String get holidayThemeMoorsChristians => 'Moors and Christians';

  @override
  String get holidayThemeBreastCancer => 'Breast cancer day';

  @override
  String get holidayOnlyThemeLabel =>
      'Theme only (removes no training and sends no notice)';

  @override
  String get holidayOnlyThemeBadge => 'Theme only';

  @override
  String get holidayThemeHelp =>
      'While the period lasts, the app\'s start screen shows decorations for that time of year. Turn on \"Theme only\" for dates when training carries on as normal.';

  @override
  String get holidayOnlyThemeSaved =>
      'Period saved. No training session changes.';

  @override
  String get matchStatusSuspended => 'Postponed';

  @override
  String get matchSuspendedPendingDate => 'Awaiting a new date';

  @override
  String get matchModePlayed => 'Played';

  @override
  String get matchModeSuspended => 'Postponed';

  @override
  String get matchSuspendReasonLabel => 'Reason (optional)';

  @override
  String get matchSuspendReasonHelp =>
      'Everyone will see it. Do not include names or personal details.';

  @override
  String get matchSuspendNotifyLabel => 'Notify the team';

  @override
  String get matchSuspendNotifyHelp =>
      'Players, families and coaching staff will get a notification.';

  @override
  String get matchSuspendButton => 'Mark as postponed';

  @override
  String get matchSuspendedSaved => 'Match marked as postponed.';

  @override
  String get matchSuspendRemoveButton => 'Remove postponement';

  @override
  String get matchSuspendRemoved => 'Postponement removed.';

  @override
  String get matchSuspendDiscardTitle => 'Discard the goals?';

  @override
  String get matchSuspendDiscardMessage =>
      'If you mark the match as postponed, the goals you typed and have not saved will be lost.';

  @override
  String get matchSuspendDiscardConfirm => 'Discard';

  @override
  String get matchSuspendMenuAction => 'Postpone match';

  @override
  String get matchSuspendDialogTitle => 'Postpone match';

  @override
  String get matchSuspendChangeDateWarning =>
      'If you change the date, the match will no longer be postponed.';

  @override
  String get matchSuspendedShareLabel => 'POSTPONED';

  @override
  String get weekendSuspended => 'Postponed';

  @override
  String get clubPageThemes => 'Themes';

  @override
  String get clubPageThemesDesc => 'Start screen decorations by date';

  @override
  String get themesTitle => 'App themes';

  @override
  String themesTodayActive(Object nombre) {
    return 'App theme today: $nombre';
  }

  @override
  String get themesTodayNone => 'App theme today: none';

  @override
  String get themesEmpty =>
      'There are no themes yet. Create one so the start screen carries decorations on some dates.';

  @override
  String get themesAdd => 'Add theme';

  @override
  String get themeStateActive => 'Active';

  @override
  String get themeStateNext => 'Upcoming';

  @override
  String get themeStatePast => 'Past';

  @override
  String get themeHiddenBadge => 'Hidden by another theme';

  @override
  String get themeWinsToday => 'Shown today';

  @override
  String get themeFormTitleNew => 'New theme';

  @override
  String get themeFormTitleEdit => 'Edit theme';

  @override
  String get themeNameLabel => 'Name';

  @override
  String get themeNameRequired => 'Enter the theme name.';

  @override
  String get themeSelectLabel => 'Theme';

  @override
  String get themeSelectRequired => 'Choose a theme.';

  @override
  String themeOverlap(Object nombre) {
    return 'It overlaps \"$nombre\". On those days the one that starts later will be shown.';
  }

  @override
  String get themePreview => 'Preview';

  @override
  String get themeEditTooltip => 'Edit theme';

  @override
  String get themeDeleteTooltip => 'Delete theme';

  @override
  String get themeDeleteConfirmTitle => 'Delete the theme?';

  @override
  String get themeDeleteConfirmMessage =>
      'The start screen will stop carrying those decorations on those dates.';

  @override
  String get themeSaved => 'Theme saved.';

  @override
  String get themeDeleted => 'Theme deleted.';
}
