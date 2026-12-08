// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Lebensmittelketten verfolgen';

  @override
  String get traceTheFoodchain => 'Verfolge die Lebensmittelkette';

  @override
  String get selectRole => 'Rolle auswählen';

  @override
  String welcomeMessage(String role) {
    return 'Willkommen, $role!';
  }

  @override
  String get actions => 'Aktionen';

  @override
  String get storage => 'Lager';

  @override
  String get settings => 'Einstellungen';

  @override
  String get farmerActions => 'Landwirt-Aktionen';

  @override
  String get farmManagerActions => 'Hofmanager-Aktionen';

  @override
  String get traderActions => 'Händler-Aktionen';

  @override
  String get transporterActions => 'Transporteur-Aktionen';

  @override
  String get sellerActions => 'Verkäufer-Aktionen';

  @override
  String get buyerActions => 'Käufer-Aktionen';

  @override
  String get identifyYourselfOnline => 'Identifiziere dich';

  @override
  String get startHarvestOffline => 'Ernte starten';

  @override
  String get waitingForData => 'Warte auf Daten...';

  @override
  String get handOverHarvestToTrader => 'Übergebe Ernte an Händler';

  @override
  String get scanQrCodeOrNfcTag => 'QR-Code oder NFC-Tag scannen';

  @override
  String get startNewHarvest => 'Neue Ernte';

  @override
  String get scanTraderTag => 'Händler-Tag scannen!';

  @override
  String get scanFarmerTag => 'Landwirt-Tag scannen!';

  @override
  String get unit => 'Einheit';

  @override
  String get changeRole => 'Rolle ändern';

  @override
  String get inTransit => 'in Transit';

  @override
  String get delivered => 'geliefert';

  @override
  String get completed => 'abgeschlossen';

  @override
  String get statusUpdatedSuccessfully => 'erfolgreich aktualisiert';

  @override
  String get noRole => 'Keine Rolle';

  @override
  String get roleFarmer => 'Landwirt';

  @override
  String get roleFarmManager => 'Hofmanager';

  @override
  String get roleTrader => 'Händler';

  @override
  String get roleTransporter => 'Transporteur';

  @override
  String get roleProcessor => 'Verarbeiter';

  @override
  String get roleImporter => 'EU-Importeur';

  @override
  String get roleRegistrar => 'Registrar';

  @override
  String get activeImports => 'Aktuelle Importe';

  @override
  String get noActiveImports => 'Keine aktuellen Importe';

  @override
  String get noActiveItems => 'Keine Lagerbestände gefunden';

  @override
  String get noImportHistory => 'Keine Importe im Verlauf';

  @override
  String get importHistory => 'Import Verlauf';

  @override
  String get roleSeller => 'Verkäufer';

  @override
  String get roleBuyer => 'Käufer';

  @override
  String get roleSystemAdministrator => 'System Administrator';

  @override
  String get roleDiascaAdmin => 'Diasca-Administrator';

  @override
  String get roleSuperAdmin => 'Super Administrator';

  @override
  String get roleTfcAdmin => 'TFC Administrator';

  @override
  String get roleRegistrarCoordinator => 'Registrar Koordinator';

  @override
  String get roleVerificationAuthority => 'Verifizierungsbehörde';

  @override
  String get roleAssignedSuccessfully => 'Rolle erfolgreich zugewiesen';

  @override
  String get errorAssigningRole => 'Fehler beim Zuweisen der Rolle';

  @override
  String get userManagement => 'Benutzerverwaltung';

  @override
  String get userManagementSubtitle => 'Benutzerrollen verwalten und zuweisen';

  @override
  String get noPermissionForUserManagement =>
      'Keine Berechtigung für Benutzerverwaltung';

  @override
  String get qcReview => 'QC-Überprüfung';

  @override
  String get qcReviewSubtitle =>
      'Ausstehende Registrierungen überprüfen und genehmigen';

  @override
  String get userManagementOnlineOnly =>
      'Benutzerverwaltung ist nur online verfügbar';

  @override
  String get noUsersFound => 'Keine Benutzer gefunden';

  @override
  String get assignRole => 'Rolle zuweisen';

  @override
  String get currentRole => 'Aktuelle Rolle';

  @override
  String get newRole => 'Neue Rolle';

  @override
  String get reason => 'Grund';

  @override
  String get enterReasonForRoleChange => 'Grund für Rollenänderung eingeben';

  @override
  String get enterReason => 'Grund für Rollenänderung eingeben';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get logout => 'Abmelden';

  @override
  String get logoutConfirmation => 'Möchten Sie sich wirklich abmelden?';

  @override
  String get assign => 'Zuweisen';

  @override
  String get userDetails => 'Benutzerdetails';

  @override
  String get name => 'Name';

  @override
  String get email => 'E-Mail';

  @override
  String get userID => 'Benutzer-ID';

  @override
  String get manageable => 'Verwaltbar';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get close => 'Schließen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get roleManagementDebugInfo => 'Rollenverwaltung Debug Info';

  @override
  String get firestoreError => 'Firestore Fehler';

  @override
  String get appUserDocRepairedSuccessfully =>
      'appUserDoc erfolgreich repariert';

  @override
  String get repairFailed => 'Reparatur fehlgeschlagen';

  @override
  String get repairAppUserDoc => 'appUserDoc reparieren';

  @override
  String get notManageable => 'Nicht verwaltbar';

  @override
  String get possibleReasons =>
      'Mögliche Gründe:\n• Keine verwaltbaren Benutzer gefunden\n• Filter zu restriktiv\n• Fehlende Berechtigungen';

  @override
  String get noAvailableRolesForPermission =>
      'Keine verfügbaren Rollen für Ihre Berechtigung';

  @override
  String usersCount(int filtered, int total) {
    return '$filtered von $total Benutzern';
  }

  @override
  String get showUserDetails => 'User-Details anzeigen';

  @override
  String get editRole => 'Rolle bearbeiten';

  @override
  String get superadminSecurityError =>
      'SICHERHEITSFEHLER: SUPERADMIN-Rollen können nicht geändert werden';

  @override
  String get superadminSecurityInfo =>
      'SUPERADMIN-Benutzer sind durch Sicherheitsrichtlinien geschützt';

  @override
  String get superadminCannotBeAssigned =>
      'SUPERADMIN-Rolle kann nicht zugewiesen werden';

  @override
  String get superadminCannotBeChanged =>
      'SUPERADMIN-Rolle kann nicht geändert werden';

  @override
  String get searchUsers => 'Benutzer suchen';

  @override
  String get filterByRole => 'Nach Rolle filtern';

  @override
  String get allRoles => 'Alle Rollen';

  @override
  String get roleSuccessfullyAssigned => 'Rolle erfolgreich zugewiesen';

  @override
  String get errorWhileAssigningRole => 'Fehler beim Zuweisen der Rolle';

  @override
  String get reasonForRoleChange => 'Grund für Rollenänderung';

  @override
  String get enterNewFarmerID => 'Geben Sie Ihre Landwirt-ID ein';

  @override
  String get enterNewFarmID => 'Geben Sie eine neue Betriebs-ID ein';

  @override
  String scannedCode(String code) {
    return 'Gescannter Code: $code';
  }

  @override
  String get confirm => 'Bestätigen';

  @override
  String get errorIncorrectData =>
      'FEHLER: Die empfangenen Daten sind ungültig!';

  @override
  String get provideValidSellerTag =>
      'Bitte geben Sie ein gültiges Verkäufer-Tag an.';

  @override
  String get confirmTransfer =>
      'Hat der Käufer die Informationen korrekt erhalten?';

  @override
  String get peerTransfer => 'Peer-Übertragung';

  @override
  String get generateTransferData => 'Übertragungsdaten generieren';

  @override
  String get startScanning => 'Scannen starten';

  @override
  String get stopScanning => 'Scannen stoppen';

  @override
  String get startPresenting => 'Präsentieren starten';

  @override
  String get stopPresenting => 'Präsentieren stoppen';

  @override
  String get transferDataGenerated => 'Übertragungsdaten generiert';

  @override
  String get dataReceived => 'Daten empfangen';

  @override
  String get ok => 'OK';

  @override
  String get feedbackEmailSubject => 'Feedback für die TraceFoodchain App';

  @override
  String get feedbackEmailBody => 'Bitte gib hier dein Feedback ein:';

  @override
  String get unableToLaunchEmail =>
      'E-Mail-Client konnte nicht geöffnet werden';

  @override
  String get activeItems => 'Aktive Artikel';

  @override
  String get pastItems => 'Vergangene Artikel';

  @override
  String get changeFarmerId => 'Landwirt-ID ändern';

  @override
  String get changeFarm => 'Farm ändern';

  @override
  String get associateWithDifferentFarm => 'Mit anderem Hof verknüpfen';

  @override
  String get manageFarmEmployees => 'Hofmitarbeiter verwalten';

  @override
  String get manageHarvests => 'Ernten verwalten';

  @override
  String get manageContainers => 'Container verwalten';

  @override
  String get buyHarvest => 'Ernte kaufen';

  @override
  String get sellHarvest => 'Ernte verkaufen';

  @override
  String get manageInventory => 'Inventar verwalten';

  @override
  String get addEmployee => 'Mitarbeiter hinzufügen';

  @override
  String get editEmployee => 'Mitarbeiter bearbeiten';

  @override
  String get addHarvest => 'Ernte hinzufügen';

  @override
  String get harvestDetails => 'Erntedetails';

  @override
  String get addContainer => 'Container hinzufügen';

  @override
  String get containerQRCode => 'Container QR-Code';

  @override
  String get notImplementedYet => 'Diese Funktion ist noch nicht implementiert';

  @override
  String get add => 'Hinzufügen';

  @override
  String get save => 'Speichern';

  @override
  String get buy => 'Kaufen';

  @override
  String get sell => 'Verkaufen';

  @override
  String get invalidInput => 'Ungültige Eingabe. Bitte gib gültige Zahlen ein.';

  @override
  String get editInventoryItem => 'Inventarartikel bearbeiten';

  @override
  String get filterByCropType => 'Nach Erntetyp filtern';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get cropType => 'Erntetyp';

  @override
  String get quantity => 'Menge';

  @override
  String get transactionHistory => 'Transaktionsverlauf';

  @override
  String get price => 'Preis';

  @override
  String get activeDeliveries => 'Aktive Lieferungen';

  @override
  String get deliveryHistory => 'Lieferverlauf';

  @override
  String get updateStatus => 'Status aktualisieren';

  @override
  String get updateDeliveryStatus => 'Lieferstatus aktualisieren';

  @override
  String get noDeliveryHistory => 'Kein Lieferverlauf';

  @override
  String get noActiveDeliveries => 'Keine aktiven Lieferungen';

  @override
  String get listProducts => 'Produkte auflisten';

  @override
  String get manageOrders => 'Bestellungen verwalten';

  @override
  String get salesHistory => 'Verkaufsverlauf';

  @override
  String get goToActions => 'Zu Aktionen gehen';

  @override
  String get setPrice => 'Preis festlegen';

  @override
  String get browseProducts => 'Produkte durchsuchen';

  @override
  String get orderHistory => 'Bestellverlauf';

  @override
  String get addToCart => 'Zum Warenkorb hinzufügen';

  @override
  String get noDataAvailable => 'Keine Daten verfügbar';

  @override
  String get total => 'Gesamt';

  @override
  String get syncData => 'Daten synchronisieren';

  @override
  String get startSync => 'Synchronisation starten';

  @override
  String get syncSuccess => 'Daten erfolgreich synchronisiert';

  @override
  String get syncError => 'Fehler bei der Datensynchronisation';

  @override
  String get nfcNotAvailable => 'NFC nicht verfügbar';

  @override
  String get scanningForNfcTags => 'Suche nach NFC Tags';

  @override
  String get nfcScanStopped => 'NFC Scan unterbrochen';

  @override
  String get qrCode => 'QR-Code';

  @override
  String get nfcTag => 'NFC-Tag';

  @override
  String get nfcScanError => 'Fehler beim NFC-Scan';

  @override
  String get multiTagFoundIOS => 'Mehrere Tags gefunden!';

  @override
  String get scanInfoMessageIOS => 'Scanne dein Tag';

  @override
  String get addEmptyItem => 'Leeren Gegenstand hinzufügen';

  @override
  String get maxCapacity => 'Maximale Kapazität';

  @override
  String get uid => 'UID';

  @override
  String get bag => 'Sack';

  @override
  String get container => 'Container';

  @override
  String get building => 'Gebäude';

  @override
  String get transportVehicle => 'Transportfahrzeug';

  @override
  String get pleaseCompleteAllFields => 'Bitte füllen Sie alle Felder aus';

  @override
  String get fieldRequired => 'Dieses Feld ist erforderlich';

  @override
  String get invalidNumber => 'Bitte geben Sie eine gültige Zahl ein';

  @override
  String get geolocation => 'Geolokalisierung';

  @override
  String get latitude => 'Breitengrad';

  @override
  String get longitude => 'Längengrad';

  @override
  String get useCurrentLocation => 'Aktuellen Standort verwenden';

  @override
  String get locationError => 'Fehler beim Abrufen des Standorts';

  @override
  String get invalidLatitude => 'Ungültiger Breitengrad';

  @override
  String get invalidLongitude => 'Ungültiger Längengrad';

  @override
  String get sellOnline => 'Online verkaufen';

  @override
  String get recipientEmail => 'E-Mail des Empfängers';

  @override
  String get invalidEmail => 'Ungültige E-Mail-Adresse';

  @override
  String get userNotFound => 'Benutzer nicht gefunden';

  @override
  String get saleCompleted => 'Verkauf erfolgreich abgeschlossen';

  @override
  String get saleError => 'Während des Verkaufs ist ein Fehler aufgetreten';

  @override
  String get newTransferNotificationTitle => 'Neue Übertragung';

  @override
  String get newTransferNotificationBody =>
      'Sie haben eine neue Artikelübertragung erhalten';

  @override
  String get coffee => 'Kaffee';

  @override
  String get amount2 => 'Menge';

  @override
  String speciesLabel(String species) {
    return 'Art: $species';
  }

  @override
  String amount(String value, String unit) {
    return '$value $unit';
  }

  @override
  String processingStep(String step) {
    return '$step';
  }

  @override
  String boughtOn(String date) {
    return 'Gekauft am: $date';
  }

  @override
  String fromPlot(String plotId) {
    return 'Von Parzelle: $plotId';
  }

  @override
  String get noPlotFound => 'Keine Parzelle gefunden';

  @override
  String errorWithParam(String error) {
    return 'Fehler: $error';
  }

  @override
  String get loadingData => 'Lade Daten...';

  @override
  String get pdfGenerationError => 'Fehler bei der PDF-Generierung';

  @override
  String containerIsEmpty(String containerType, String id) {
    return '$containerType $id ist leer';
  }

  @override
  String idWithBrackets(String id) {
    return '(ID: $id)';
  }

  @override
  String get buyCoffee => 'Kaffee kaufen';

  @override
  String get sellOffline => 'Offline verkaufen';

  @override
  String get changeProcessingState => 'Verarbeitungs-/Qualitätszustand ändern';

  @override
  String get changeLocation => 'Standort ändern';

  @override
  String get selectQualityCriteria => 'Qualitätskriterien auswählen';

  @override
  String get selectProcessingState => 'Verarbeitungszustand auswählen';

  @override
  String pdfError(String error) {
    return 'PDF-Fehler: $error';
  }

  @override
  String get errorSendingEmailWithError => 'Fehler beim E-Mail-Versand';

  @override
  String get signOut => 'Abmelden';

  @override
  String get resendEmail => 'E-Mail erneut senden!';

  @override
  String get waitingForEmailVerification =>
      'Warte auf E-Mail-Bestätigung. Bitte prüfen Sie Ihren Posteingang und bestätigen Sie Ihre E-Mail.';

  @override
  String get emailVerification => 'E-Mail-Bestätigung';

  @override
  String get securityError => 'Sicherheitsfehler';

  @override
  String get securityErrorMessage =>
      'Die Sicherheitseinstellungen für Digitale Unterschriften konnten nicht generiert werden. Bitte versuchen Sie es später erneut und stellen Sie sicher, dass Sie eine Internetverbindung haben.';

  @override
  String get closeApp => 'App schließen';

  @override
  String get activateAppFirstTime =>
      'Um die App zum ersten Mal zu aktivieren, verbinden Sie sich bitte mit dem Internet zur Authentifizierung!';

  @override
  String get localizationConfigError => 'Lokalisierungskonfigurationsfehler';

  @override
  String get localizationErrorCannotSend =>
      'Lokalisierungsfehler - E-Mail kann nicht gesendet werden';

  @override
  String get localizationErrorAppLocalizationsDelegateIsMissing =>
      'AppLocalizations.delegate fehlt in main.dart\nlocalizationsDelegates Konfiguration';

  @override
  String get poweredByOpenRAL => 'basiert auf openRAL von permarobotics';

  @override
  String get debugUploadingUserProfile =>
      'DEBUG: Benutzerprofil wird in die Cloud hochgeladen...';

  @override
  String get uidAlreadyExists =>
      'Diese ID existiert bereits, bitte wählen Sie eine andere!';

  @override
  String get selectItemToSell =>
      'Bitte wählen Sie einen Artikel zum Verkaufen aus';

  @override
  String get debugDeleteContainer => 'Container löschen (Debug)';

  @override
  String get languageEnglish => 'Englisch';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageSpanish => 'Spanisch';

  @override
  String get languageFrench => 'Französisch';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get generateDDS => 'DDS generieren';

  @override
  String get ddsGenerationDemo =>
      'DDS-Generierung ist nur im Demo-Modus verfügbar';

  @override
  String get sampleOperator => 'Beispiel-Betreiber';

  @override
  String get sampleAddress => 'Beispiel-Adresse';

  @override
  String get sampleEori => 'Beispiel-EORI';

  @override
  String get sampleHsCode => 'Beispiel-HS-Code';

  @override
  String get sampleDescription => 'Beispiel-Beschreibung';

  @override
  String get sampleTradeName => 'Beispiel-Handelsname';

  @override
  String get sampleScientificName => 'Beispiel-Wissenschaftlicher Name';

  @override
  String get sampleQuantity => 'Beispiel-Menge';

  @override
  String get sampleCountry => 'Beispiel-Land';

  @override
  String get sampleName => 'Beispiel-Name';

  @override
  String get sampleFunction => 'Beispiel-Funktion';

  @override
  String get scanQRCode => 'QR-Code scannen';

  @override
  String get errorLabel => 'Fehler';

  @override
  String get welcomeToApp => 'Willkommen bei TraceFoodChain';

  @override
  String get signInMessage =>
      'Bitte melden Sie sich an oder registrieren Sie sich, um die Sicherheit und Integrität unseres Lebensmittelketten-Tracking-Systems zu gewährleisten.';

  @override
  String get password => 'Passwort';

  @override
  String get pleaseEnterEmail => 'Bitte geben Sie Ihre E-Mail-Adresse ein';

  @override
  String get pleaseEnterPassword => 'Bitte geben Sie Ihr Passwort ein';

  @override
  String get signInSignUp => 'Anmelden / Registrieren';

  @override
  String get helpButtonTooltip => 'Hilfe öffnen';

  @override
  String get errorOpeningUrl => 'Hilfeseite konnte nicht geöffnet werden';

  @override
  String get weakPasswordError => 'Das eingegebene Passwort ist zu schwach.';

  @override
  String get emailAlreadyInUseError =>
      'Ein Konto mit dieser E-Mail existiert bereits.';

  @override
  String get invalidEmailError => 'Die E-Mail-Adresse ist ungültig.';

  @override
  String get userDisabledError => 'Dieser Benutzer wurde deaktiviert.';

  @override
  String get wrongPasswordError => 'Falsches Passwort für diesen Benutzer.';

  @override
  String get undefinedError => 'Ein unbekannter Fehler ist aufgetreten.';

  @override
  String get error => 'Fehler';

  @override
  String get aggregateItems => 'Artikel zusammenfassen';

  @override
  String get addNewEmptyItem => 'Neuen leeren Artikel hinzufügen';

  @override
  String get selectBuyCoffeeOption => 'Kaffee-Kaufoption wählen';

  @override
  String get selectSellCoffeeOption => 'Kaffee-Verkaufsoption wählen';

  @override
  String get deviceToCloud => 'Gerät-zu-Cloud';

  @override
  String get deviceToDevice => 'Gerät-zu-Gerät';

  @override
  String get ciatFirstSale => 'CIAT Erstverkauf';

  @override
  String get buyCoffeeDeviceToDevice => 'Kaffee kaufen (Gerät-zu-Gerät)';

  @override
  String get scanSelectFutureContainer => 'Zielbehälter scannen/auswählen';

  @override
  String get scanContainerInstructions =>
      'Verwenden Sie QR-Code/NFC oder wählen Sie manuell aus, wo der Kaffee gelagert werden soll.';

  @override
  String get presentInfoToSeller => 'Informationen dem Verkäufer präsentieren';

  @override
  String get presentInfoToSellerInstructions =>
      'Zeigen Sie dem Verkäufer den QR-Code oder NFC-Tag, um die Transaktion zu starten.';

  @override
  String get receiveDataFromSeller => 'Daten vom Verkäufer empfangen';

  @override
  String get receiveDataFromSellerInstructions =>
      'Scannen Sie den QR-Code oder NFC-Tag vom Gerät des Verkäufers, um die Transaktion abzuschließen.';

  @override
  String get present => 'PRÄSENTIEREN';

  @override
  String get receive => 'EMPFANGEN';

  @override
  String get back => 'ZURÜCK';

  @override
  String get next => 'WEITER';

  @override
  String get buyCoffeeCiatFirstSale => 'Kaffee kaufen (CIAT Erstverkauf)';

  @override
  String get scanSellerTag => 'Verkäufer-Tag scannen';

  @override
  String get scanSellerTagInstructions =>
      'Verwenden Sie QR-Code oder NFC vom Verkäufer, um den zu kaufenden Kaffee zu spezifizieren.';

  @override
  String get enterCoffeeInfo => 'Kaffee-Informationen eingeben';

  @override
  String get enterCoffeeInfoInstructions =>
      'Geben Sie Details zum gekauften Kaffee an.';

  @override
  String get scanReceivingContainer =>
      'Tag des Empfangsbehälters scannen (Sack, Lager, Gebäude, LKW...)';

  @override
  String get scanReceivingContainerInstructions =>
      'Geben Sie an, wohin der Kaffee transferiert wird.';

  @override
  String get coffeeInformation => 'Kaffee-Informationen';

  @override
  String get countryOfOrigin => 'Herkunftsland';

  @override
  String get selectCountry => 'Land auswählen';

  @override
  String get selectSpecies => 'Art auswählen';

  @override
  String get enterQuantity => 'Menge eingeben';

  @override
  String get start => 'START!';

  @override
  String get scan => 'SCANNEN!';

  @override
  String get species => 'Art';

  @override
  String get processingState => 'Verarbeitungsstatus';

  @override
  String get qualityReductionCriteria => 'Qualitätsminderungskriterien';

  @override
  String get sellCoffeeDeviceToDevice => 'Kaffee verkaufen (Gerät-zu-Gerät)';

  @override
  String get scanBuyerInfo =>
      'Vom Käufer bereitgestellte Informationen scannen';

  @override
  String get scanBuyerInfoInstructions =>
      'Verwenden Sie Ihre Smartphone-Kamera oder NFC, um die Ausgangsinformationen vom Käufer zu lesen';

  @override
  String get presentInfoToBuyer =>
      'Informationen dem Käufer präsentieren, um den Verkauf abzuschließen';

  @override
  String get presentInfoToBuyerInstructions =>
      'Geben Sie an, wohin der Kaffee transferiert wird.';

  @override
  String get selectFromDatabase => 'Aus Datenbank auswählen';

  @override
  String get notSynced => 'Nicht mit Cloud synchronisiert';

  @override
  String get synced => 'Mit Cloud synchronisiert';

  @override
  String get inbox => 'Posteingang';

  @override
  String get sendFeedback => 'Feedback senden';

  @override
  String get fillInReminder => 'Bitte füllen Sie alle Felder korrekt aus';

  @override
  String get manual => 'Manuelle Eingabe';

  @override
  String get selectCountryFirst => 'Bitte wählen Sie zuerst ein Land aus!';

  @override
  String get inputOfAdditionalInformation =>
      'Zusätzliche Informationen sind erforderlich!';

  @override
  String get provideValidContainer =>
      'Bitte geben Sie einen gültigen Tag für den Empfangsbehälter an.';

  @override
  String get buttonNext => 'WEITER';

  @override
  String get buttonScan => 'SCAN!';

  @override
  String get buttonStart => 'START!';

  @override
  String get buttonBack => 'ZURÜCK';

  @override
  String get locationPermissionsDenied =>
      'Standortberechtigungen sind verweigert';

  @override
  String get locationPermissionsPermanentlyDenied =>
      'Standortberechtigungen sind dauerhaft verweigert';

  @override
  String get errorSyncToCloud =>
      'Fehler beim Synchronisieren der Daten mit der Cloud';

  @override
  String get errorBadRequest => 'Serverfehler: Ungültige Anfrage';

  @override
  String get errorMergeConflict =>
      'Serverfehler: Merge-Konflikt - Daten existieren in unterschiedlichen Versionen';

  @override
  String get errorServiceUnavailable => 'Serverfehler: Dienst nicht verfügbar';

  @override
  String get errorUnauthorized => 'Serverfehler: Nicht autorisiert';

  @override
  String get errorForbidden => 'Serverfehler: Verboten';

  @override
  String get errorNotFound => 'Serverfehler: Nicht gefunden';

  @override
  String get errorInternalServerError => 'Serverfehler: Interner Serverfehler';

  @override
  String get errorGatewayTimeout => 'Serverfehler: Gateway-Timeout';

  @override
  String get errorUnknown => 'Unbekannter Fehler';

  @override
  String get errorNoCloudConnectionProperties =>
      'Keine Cloud-Verbindungsdaten gefunden';

  @override
  String get syncToCloudSuccessful =>
      'Synchronisierung mit der Cloud erfolgreich';

  @override
  String get testModeActive => 'Testmodus aktiv';

  @override
  String get dataMode => 'Datenmodus';

  @override
  String get testMode => 'Testmodus';

  @override
  String get realMode => 'Produktionsmodus';

  @override
  String get nologoutpossible =>
      'Abmelden ist nur möglich, wenn eine Internetverbindung besteht';

  @override
  String get manuallySyncingWith => 'Synchronisiere manuell mit';

  @override
  String get syncingWith => 'Synchronisiere mit';

  @override
  String get syncCheckingLocalData => 'Prüfe lokale Daten';

  @override
  String get syncInProgress => 'Synchronisierung läuft...';

  @override
  String get newKeypairNeeded =>
      'Kein privater Schlüssel gefunden - Erzeuge neues Schlüsselpaar...';

  @override
  String get failedToInitializeKeyManagement =>
      'WARNUNG: Fehler bei der Initialisierung der Schlüsselverwaltung!';

  @override
  String get newUserProfileNeeded =>
      'Kein Benutzerprofil in der lokalen Datenbank gefunden - erstelle ein neues Profil...';

  @override
  String get coffeeIsBought => 'Kaffee wird gekauft';

  @override
  String get coffeeIsSold => 'Kaffee wird verkauft';

  @override
  String get generatingItem => 'Artikel wird generiert...';

  @override
  String get processing => 'Daten werden verarbeitet...';

  @override
  String get setItemName => 'Namen festlegen';

  @override
  String get unnamedObject => 'Unbenanntes Objekt';

  @override
  String get capacity => 'Kapazität';

  @override
  String get freeCapacity => 'Freie Kapazität';

  @override
  String get selectContainerForItems =>
      'Bitte wählen Sie Behälter\nfür die Artikel aus';

  @override
  String get selectContainer => 'Behälter auswählen';

  @override
  String get enterUIDhere => 'UID hier eingeben';

  @override
  String get excelFileDownloaded => 'Excel-Datei heruntergeladen';

  @override
  String get excelFileSavedAt => 'Excel-Datei gespeichert unter';

  @override
  String get failedToGenerateExcelFile =>
      'Fehler beim Generieren der Excel-Datei';

  @override
  String get downloadGeoJSON => 'GeoJSON herunterladen';

  @override
  String get downloadKML => 'KML herunterladen';

  @override
  String get copyGeoId => 'Geo-ID kopieren';

  @override
  String get fieldCoordinatesDownloaded => 'Feldkoordinaten heruntergeladen';

  @override
  String get noCoordinatesAvailable =>
      'Keine Koordinaten für dieses Feld verfügbar';

  @override
  String get editEntry => 'Bearbeiten';

  @override
  String get editFarmerTitle => 'Landwirt bearbeiten';

  @override
  String get editFarmTitle => 'Betrieb bearbeiten';

  @override
  String get changesSaved => 'Änderungen erfolgreich gespeichert';

  @override
  String get editWindowExpired => 'Bearbeitungsfenster abgelaufen (24 Std.)';

  @override
  String within24hEdit(int hours) {
    return 'Noch $hours Std. bearbeitbar';
  }

  @override
  String get exportUsersCsv => 'Als CSV exportieren';

  @override
  String get noUsersToExport => 'Keine Nutzer zum Exportieren';

  @override
  String usersExportedCsv(int count) {
    return '$count Nutzer exportiert';
  }

  @override
  String get errorExportingUsers => 'Fehler beim Exportieren der Nutzer';

  @override
  String get exportToExcel => 'Exportieren nach Excel';

  @override
  String get resetPasswordEmailSent => 'Passwort zurücksetzen E-Mail gesendet';

  @override
  String get forgotPasswordQuestion => 'Passwort vergessen?';

  @override
  String get weightEquivalentGreenBeanKg => 'Äquivalent in grünen Bohnen (kg)';

  @override
  String get login => 'Anmelden';

  @override
  String get pleaseEnterEmailAndPassword =>
      'Bitte E-Mail und Passwort eingeben';

  @override
  String get loggingIn => 'Anmeldung läuft...';

  @override
  String get loginFailed => 'Anmeldung fehlgeschlagen';

  @override
  String get gettingAuthorityToken => 'Authority Token wird abgerufen...';

  @override
  String get fieldRegistry => 'Feld-Registry';

  @override
  String get fieldRegistryTitle => 'Registrierte Felder';

  @override
  String get fieldName => 'Feld-Name';

  @override
  String get geoId => 'Geo-ID';

  @override
  String get area => 'Fläche';

  @override
  String get registerNewFields => 'Neue Felder registrieren';

  @override
  String get uploadCsv => 'CSV hochladen';

  @override
  String get fastUpload => 'Fast Upload';

  @override
  String get fastUploadTitle => 'Fast Upload – Massenregistrierung von Feldern';

  @override
  String get fastUploadCsvSection => 'CSV-/Excel-Datei';

  @override
  String get fastUploadPickCsv => 'CSV-/Excel-Datei auswählen';

  @override
  String get fastUploadActionSection => 'Aktion';

  @override
  String get fastUploadProcess => 'Verarbeiten & Hochladen';

  @override
  String get fastUploadProcessing => 'Wird verarbeitet …';

  @override
  String get fastUploadReset => 'Zurücksetzen';

  @override
  String get fastUploadFormatHint => 'Unterstützte Formate';

  @override
  String fastUploadSaveGeoIds(int count) {
    return 'GeoIDs speichern ($count)';
  }

  @override
  String get fastUploadDryRun => 'Dry-Run Vorschau';

  @override
  String get fastUploadPersisting => 'Persistiere …';

  @override
  String get fastUploadPersistenceComplete => 'Persistierung abgeschlossen';

  @override
  String fastUploadPersistToDb(int count) {
    return 'In DB persistieren ($count)';
  }

  @override
  String get fastUploadFormatHintBody =>
      'CSV-Spalten:\nname, dni, polygon\n\nPolygon-Format:\n[-88.36,14.79];\n[-88.37,14.79];...\n\nXLSX-Spalten:\nsite, lat, lon, GeoID,\nassignedPersonName,\nMunicipality, Community,\nIntermediary, Buyer,\nproductiveCoffeeArea\nLastHarvestInHectares\n\nXLSX erzeugt ein Pseudo-\nPolygon aus Centroid\n+ Fläche.';

  @override
  String get fuLogOpeningFilePicker => 'Datei-Auswahl wird geöffnet …';

  @override
  String get fuLogCancelled => 'Abgebrochen – keine Datei ausgewählt.';

  @override
  String fuLogFileSelected(String name, String size) {
    return 'Datei: $name  ($size)';
  }

  @override
  String get fuLogWebPlatform => 'Web-Plattform erkannt – lese via Stream …';

  @override
  String fuLogBytesReceived(String size) {
    return '$size Bytes empfangen';
  }

  @override
  String get fuLogNativePlatform =>
      'Native Plattform erkannt – lese via File …';

  @override
  String fuLogBytesRead(String size) {
    return '$size Bytes gelesen';
  }

  @override
  String get fuLogCsvLoaded => 'CSV erfolgreich geladen';

  @override
  String fuLogTotalLines(int count) {
    return 'Zeilen gesamt : $count';
  }

  @override
  String fuLogTotalChars(int count) {
    return 'Zeichen gesamt: $count';
  }

  @override
  String get fuLogFirst120 => 'Erste 120 Zeichen:';

  @override
  String get fuLogCsvReady =>
      'CSV bereit. Klicke auf \\\"Verarbeiten & Hochladen\\\".';

  @override
  String fuLogFileLoadError(String error) {
    return 'FEHLER beim Laden der Datei: $error';
  }

  @override
  String get fuLogNoCsvLoaded =>
      'Keine CSV-Datei geladen – bitte zuerst eine Datei auswählen.';

  @override
  String get fuLogUploadStarted => 'Fast-Upload gestartet';

  @override
  String get fuLogStep1 => 'SCHRITT 1: CSV PARSEN';

  @override
  String get fuLogNoPolygons => 'Keine gültigen Polygone gefunden – Abbruch.';

  @override
  String fuLogPolygonsExtracted(int count) {
    return '$count Polygon(e) erfolgreich extrahiert';
  }

  @override
  String fuLogFieldNamesCached(int count) {
    return 'Feldnamen gespeichert (für Ergebnis-Korrelation): $count';
  }

  @override
  String get fuLogStep2 => 'SCHRITT 2: GEOJSON ERSTELLEN';

  @override
  String get fuLogFeatureCollectionCreated => 'FeatureCollection erstellt';

  @override
  String fuLogFeatures(int count) {
    return 'Features : $count';
  }

  @override
  String fuLogSize(String size) {
    return 'Größe    : $size';
  }

  @override
  String fuLogFeature0Points(int count) {
    return 'Feature 0: $count Koordinatenpunkte';
  }

  @override
  String get fuLogStep3 => 'SCHRITT 3: AUTHENTIFIZIERUNG';

  @override
  String get fuLogCredentialsMissing =>
      'API-Zugangsdaten fehlen in der .env-Datei!';

  @override
  String fuLogCredentialsNeeded(String key) {
    return 'Benötigt: $key';
  }

  @override
  String fuLogEmail(String email) {
    return 'E-Mail: $email';
  }

  @override
  String get fuLogConnecting => 'Verbinde mit AgStack User Registry …';

  @override
  String get fuLogServiceInitialized => 'Service initialisiert';

  @override
  String get fuLogLoginFailed => 'Login fehlgeschlagen – Zugangsdaten prüfen.';

  @override
  String get fuLogLoginSuccess => 'Login erfolgreich';

  @override
  String fuLogTokenPreview(String preview) {
    return 'Bearer-Token (erste 20 Zeichen): $preview…';
  }

  @override
  String get fuLogStep4 => 'SCHRITT 4: HOCHLADEN (MULTIPART)';

  @override
  String get fuLogSendingMultipart => 'Sende multipart/form-data …';

  @override
  String fuLogPolygonCount(int count) {
    return 'Polygone : $count';
  }

  @override
  String fuLogTimeout(String label, int seconds, int count) {
    return 'Timeout  : $label  (${seconds}s = $count × 2s + 60s Puffer)';
  }

  @override
  String get fuLogWaitingForServer => 'Warte auf Server-Antwort …';

  @override
  String get fuLogStep5 => 'SCHRITT 5: SERVER-ANTWORT';

  @override
  String fuLogHttpStatus(int code, String text) {
    return 'HTTP Status   : $code $text';
  }

  @override
  String fuLogContentType(String type) {
    return 'Content-Type : $type';
  }

  @override
  String fuLogResponseSize(String size) {
    return 'Antwort-Größe: $size';
  }

  @override
  String fuLogUploadSuccess(int code) {
    return 'Upload erfolgreich (HTTP $code)';
  }

  @override
  String fuLogServerError(int code) {
    return 'Server-Fehler (HTTP $code)';
  }

  @override
  String get fuLogLoggedOut => 'Abgemeldet von User Registry';

  @override
  String get fuLogLogoutFailed => 'Logout fehlgeschlagen (ignoriert)';

  @override
  String fuLogException(String error) {
    return 'AUSNAHME: $error';
  }

  @override
  String get fuLogProcessDone => 'Prozess abgeschlossen';

  @override
  String fuLogSavingGeoIds(int count, String filename) {
    return 'Speichere $count GeoIDs als \\\"$filename\\\" …';
  }

  @override
  String fuLogGeoIdsSaved(String filename) {
    return 'Datei erfolgreich gespeichert/heruntergeladen: $filename';
  }

  @override
  String fuLogSaveError(String error) {
    return 'Fehler beim Speichern: $error';
  }

  @override
  String get fuLogRawPreview => 'JSON-ANTWORT (RAW PREVIEW)';

  @override
  String get fuLogDetailedAnalysis => 'DETAILLIERTE ERGEBNIS-ANALYSE';

  @override
  String get fuLogNotJsonObject => 'Antwort ist kein JSON-Objekt – Rohanzeige:';

  @override
  String fuLogServerMessage(String msg) {
    return 'Server-Nachricht: $msg';
  }

  @override
  String get fuLogNoResultsArray =>
      'Kein \\\"results\\\"-Array in der Antwort.';

  @override
  String get fuLogFullResponse => 'Vollständige Antwort (formatiert):';

  @override
  String fuLogTotalResults(int count) {
    return 'Ergebnisse gesamt: $count';
  }

  @override
  String fuLogEntryNotObject(int index, String value) {
    return 'Eintrag $index ist kein Objekt: $value';
  }

  @override
  String get fuLogStatusNew => '✅ NEU REGISTRIERT';

  @override
  String get fuLogStatusExisting => 'ℹ️  BEREITS VORHANDEN';

  @override
  String fuLogStatusError(String status) {
    return '❌ FEHLER ($status)';
  }

  @override
  String fuLogGeoIdSource(String id, String src) {
    return 'Geo-ID  : $id  (Feld: $src)';
  }

  @override
  String get fuLogGeoIdMissing => 'Geo-ID  : (nicht vorhanden)';

  @override
  String fuLogApiMessage(String msg) {
    return 'Nachricht: $msg';
  }

  @override
  String fuLogCoordPoints(int count) {
    return 'Punkte  : $count Koordinatenpunkte im Polygon';
  }

  @override
  String get fuLogSummary => 'ZUSAMMENFASSUNG';

  @override
  String fuLogSummaryTotal(int count) {
    return 'Gesamt                  : $count';
  }

  @override
  String fuLogSummaryNew(int count) {
    return '✅ Neu registriert       : $count';
  }

  @override
  String fuLogSummaryExisting(int count) {
    return 'ℹ️  Bereits vorhanden     : $count';
  }

  @override
  String fuLogSummaryErrors(int count) {
    return '❌ Fehler                : $count';
  }

  @override
  String get fuLogErrorDetails => 'Fehler-Details:';

  @override
  String fuLogGeoIdsReadyForExport(int count) {
    return '$count GeoIDs bereit zum Export';
  }

  @override
  String get fuLogClickSaveButton =>
      '→ \\\"GeoIDs speichern\\\"-Button im linken Panel klicken';

  @override
  String fuLogParseError(String error) {
    return 'Fehler beim Parsen der Antwort: $error';
  }

  @override
  String get fuLogRawText => 'Rohtext der Antwort:';

  @override
  String fuLogDelimiterDetected(String delimiter, int semicolons, int commas) {
    return 'Trennzeichen erkannt: \\\"$delimiter\\\" ($semicolons Semikola vs. $commas Kommas außerhalb Anführungszeichen)';
  }

  @override
  String get fuLogEolWindows => 'Zeilen-Ende: Windows (\\r\\n)';

  @override
  String get fuLogEolMac => 'Zeilen-Ende: Mac OS Classic (\\r)';

  @override
  String get fuLogEolUnix => 'Zeilen-Ende: Unix/macOS (\\n)';

  @override
  String fuLogParsedRows(int count) {
    return 'Geparste Zeilen: $count (inkl. Header)';
  }

  @override
  String get fuLogNoCsvDataRows => 'CSV enthält keine Datenzeilen';

  @override
  String fuLogHeaderColumns(String cols) {
    return 'Header-Spalten: $cols';
  }

  @override
  String get fuLogNoPolygonColumn =>
      'Keine \\\"polygon\\\"/\\\"coordinates\\\"/\\\"koordinaten\\\"-Spalte gefunden';

  @override
  String fuLogAvailableColumns(String cols) {
    return 'Verfügbare Spalten: $cols';
  }

  @override
  String fuLogPolygonColumn(int index, String name) {
    return 'Polygon-Spalte  : Index $index (Spaltenname: \\\"$name\\\")';
  }

  @override
  String fuLogNameColumn(int index, String name) {
    return 'Namen-Spalte    : Index $index (Spaltenname: \\\"$name\\\")';
  }

  @override
  String get fuLogNoNameColumn =>
      'Namen-Spalte    : nicht gefunden – generierter Name wird verwendet';

  @override
  String fuLogRowTooShort(int row, int count, int need) {
    return 'Zeile $row: nur $count Spalten vorhanden (benötigt > $need) → übersprungen';
  }

  @override
  String fuLogEmptyCoords(int row, String name) {
    return 'Zeile $row \\\"$name\\\": Koordinatenzelle ist leer → übersprungen';
  }

  @override
  String fuLogTooFewPoints(int row, String name) {
    return 'Zeile $row \\\"$name\\\": weniger als 4 Polygon-Punkte → übersprungen';
  }

  @override
  String fuLogRowParsed(int row, String name, int count) {
    return '✔ Zeile $row  \\\"$name\\\"  →  $count Punkte';
  }

  @override
  String fuLogSkipped(int count) {
    return '$count Zeile(n) übersprungen';
  }

  @override
  String fuLogParseSummary(int features, int skipped) {
    return 'Erfolgreich geparst: $features Features, übersprungen: $skipped';
  }

  @override
  String get fuLogEncodingUtf8 => 'Encoding: UTF-8';

  @override
  String get fuLogEncodingLatin1 => 'Encoding: Latin-1 (ISO-8859-1)';

  @override
  String get fuLogEncodingFallback =>
      'Encoding: UTF-8 (allow malformed – Fallback)';

  @override
  String fuLogPersistHeader(int count) {
    return 'DATENBANK-PERSISTIERUNG ($count Felder)';
  }

  @override
  String get fuLogPersistSubtitle =>
      'Läuft im Hintergrund – Upload-Ergebnisse werden in DB gespeichert';

  @override
  String fuLogDryRunHeader(int count) {
    return '🔍 DRY-RUN VORSCHAU ($count Felder) – KEINE DB-Änderungen';
  }

  @override
  String get fuLogDryRunSubtitle =>
      'Zeigt an, was persistiert werden würde. Keine Datenbank-Interaktion.';

  @override
  String get fuLogDryRunWouldCreate =>
      '   🔍 [DRY-RUN] Würde neu anlegen via generateDigitalSibling';

  @override
  String fuLogDryRunName(String name) {
    return '      Name        : $name';
  }

  @override
  String fuLogDryRunGeoId(String geoId) {
    return '      GeoID       : $geoId';
  }

  @override
  String fuLogDryRunOwner(String uid) {
    return '      Owner UID   : $uid';
  }

  @override
  String fuLogDryRunCoords(int count, String first) {
    return '      Koordinaten : $count Punkte (erster: $first)';
  }

  @override
  String fuLogDryRunQuerying(String geoId) {
    return '   🔍 [DRY-RUN] Abfrage Firebase für GeoID: $geoId';
  }

  @override
  String get fuLogDryRunNotFound =>
      '      DB-Befund   : ⚠️  Kein Eintrag gefunden';

  @override
  String get fuLogDryRunWouldCreateNew =>
      '      Aktion      : → würde neu anlegen via generateDigitalSibling';

  @override
  String get fuLogDryRunFound => '      DB-Befund   : ✅ Eintrag gefunden';

  @override
  String fuLogDryRunDbName(String name) {
    return '      DB-Name     : $name';
  }

  @override
  String fuLogDryRunFlags(String b, String d, String o) {
    return '      hasBoundaries  : $b  |  hasStartDate: $d  |  hasOwner: $o';
  }

  @override
  String get fuLogDryRunNoChange =>
      '      Aktion      : ℹ️  Keine Änderung nötig';

  @override
  String fuLogDryRunActions(String actions) {
    return '      Aktion      : → $actions';
  }

  @override
  String fuLogDryRunAddOwner(String uid) {
    return 'Owner hinzufügen ($uid)';
  }

  @override
  String get fuLogDryRunSetBoundaries => 'Boundaries setzen';

  @override
  String get fuLogDryRunSetStartDate => 'existenceStarts setzen';

  @override
  String fuLogDryRunSetName(String name) {
    return 'Name → $name';
  }

  @override
  String fuLogPersistedNew(String geoId) {
    return '   ✅ Neu angelegt  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedUpdated(String geoId) {
    return '   ✅ Aktualisiert  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedAlreadyFull(String geoId) {
    return '   ℹ️  Bereits vollständig  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedNewFromExisting(String geoId) {
    return '   ✅ Neu angelegt (war bereits bei API registriert)  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistError(String error) {
    return '   ❌ Fehler: $error';
  }

  @override
  String get fuLogPersistDone => 'PERSISTIERUNG ABGESCHLOSSEN';

  @override
  String fuLogPersistSummaryNew(int count) {
    return '   ✅ Neu angelegt      : $count';
  }

  @override
  String fuLogPersistSummaryUpdated(int count) {
    return '   ✅ Aktualisiert      : $count';
  }

  @override
  String get fuLogDryRunDone =>
      'DRY-RUN ABGESCHLOSSEN – nichts wurde geschrieben';

  @override
  String fuLogDryRunSummaryNew(int count) {
    return '   🔍 Würde neu anlegen  : $count';
  }

  @override
  String fuLogDryRunSummaryUpdated(int count) {
    return '   🔍 Würde aktualisieren: $count';
  }

  @override
  String fuLogPersistSummaryErrors(int count) {
    return '   ❌ Fehler            : $count';
  }

  @override
  String get selectCsvFile => 'CSV-Datei auswählen';

  @override
  String get csvUploadSuccess => 'CSV erfolgreich hochgeladen';

  @override
  String get csvUploadError => 'Fehler beim CSV-Upload';

  @override
  String get registering => 'Registriere...';

  @override
  String get registrationComplete => 'Registrierung abgeschlossen';

  @override
  String get registrationError => 'Fehler bei der Registrierung';

  @override
  String get fieldAlreadyExists => 'Feld bereits vorhanden';

  @override
  String get noFieldsRegistered => 'Keine Felder registriert';

  @override
  String get csvFormatInfo => 'CSV-Format: Name, Beschreibung, Koordinaten';

  @override
  String get invalidCsvFormat => 'Ungültiges CSV-Format';

  @override
  String get fieldRegisteredSuccessfully => 'Feld erfolgreich registriert';

  @override
  String get progressStep1InitializingServices =>
      'Schritt 1: Initialisiere Services...';

  @override
  String get progressStep1UserRegistryLogin =>
      'Schritt 1: Anmeldung bei User Registry...';

  @override
  String get progressStep2RegisteringField =>
      'Schritt 2: Registriere Feld bei Asset Registry...';

  @override
  String get progressStep2FieldRegisteredSuccessfully =>
      'Schritt 2: Feld erfolgreich registriert, extrahiere GeoID...';

  @override
  String get progressStep2FieldAlreadyExists =>
      'Schritt 2: Feld existiert bereits, extrahiere GeoID...';

  @override
  String progressStep3CheckingCentralDatabase(String geoId) {
    return 'Schritt 3: Prüfe zentrale Datenbank (GeoID: $geoId)...';
  }

  @override
  String get progressStep3FieldNotFoundInCentralDb =>
      'Schritt 3: Feld nicht in zentraler Datenbank gefunden - lokale Registrierung...';

  @override
  String get processingCsvFile => 'CSV-Datei wird verarbeitet...';

  @override
  String get fieldRegistrationInProgress => 'Feldregistrierung läuft...';

  @override
  String fieldXOfTotal(String current, String total) {
    return 'Feld $current von $total';
  }

  @override
  String get loadingConnectingCloud => 'Verbinde mit Cloud-Datenbank...';

  @override
  String loadingProcessingFields(String count) {
    return '$count Felder empfangen, verarbeite Daten...';
  }

  @override
  String loadingFieldDetailsProgress(
      String current, String total, String name) {
    return 'Lade Details: $current / $total – $name';
  }

  @override
  String get loadingSortingFields => 'Sortiere Felder nach Datum...';

  @override
  String currentField(String fieldName) {
    return 'Aktuelles Feld: $fieldName';
  }

  @override
  String fieldRegistrationSuccessMessage(String fieldName) {
    return '✅ Feld \"$fieldName\" erfolgreich registriert!';
  }

  @override
  String fieldRegistrationErrorMessage(String fieldName, String error) {
    return '❌ Fehler bei \"$fieldName\": $error';
  }

  @override
  String fieldAlreadyExistsGeoIdExtracted(String geoId) {
    return '✅ Feld existiert bereits - GeoID erfolgreich extrahiert: $geoId';
  }

  @override
  String fieldAlreadyExistsGeoIdFailed(String error) {
    return '⚠️ Feld existiert bereits - Fehler beim Extrahieren der GeoID: $error';
  }

  @override
  String get fieldNameDiscrepancyTitle => 'Feldname-Diskrepanz';

  @override
  String fieldNameDiscrepancyMessage(String existingName, String newName) {
    return 'Die GeoID existiert bereits in der Datenbank unter dem Namen \"$existingName\", wird aber als \"$newName\" hochgeladen. Welcher Name soll verwendet werden?';
  }

  @override
  String fieldNameDiscrepancyKeepExisting(String existingName) {
    return 'Bestehenden behalten ($existingName)';
  }

  @override
  String fieldNameDiscrepancyUseNew(String newName) {
    return 'Neuen verwenden ($newName)';
  }

  @override
  String get fieldNameDiscrepancyCancel => 'Import abbrechen';

  @override
  String fieldRegistrationNewGeoIdExtracted(String geoId) {
    return '✅ Neues Feld registriert - GeoID erfolgreich extrahiert: $geoId';
  }

  @override
  String fieldRegistrationNewGeoIdFailed(String error) {
    return '⚠️ Neues Feld registriert - Fehler beim Extrahieren der GeoID: $error';
  }

  @override
  String get csvProcessingComplete => 'CSV-Verarbeitung abgeschlossen';

  @override
  String get fieldsSuccessfullyRegistered => 'Felder erfolgreich registriert';

  @override
  String get fieldsAlreadyExisted => 'Felder existierten bereits';

  @override
  String get fieldsWithErrors => 'Felder mit Fehlern';

  @override
  String get unnamedField => 'Unbenanntes Feld';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String daysAgo(String days) {
    return 'vor $days Tagen';
  }

  @override
  String weeksAgo(String weeks, String plural) {
    return 'vor $weeks Woche$plural';
  }

  @override
  String monthsAgo(String months, String plural) {
    return 'vor $months Monat$plural';
  }

  @override
  String yearsAgo(String years, String plural) {
    return 'vor $years Jahr$plural';
  }

  @override
  String get allFields => 'Alle Felder';

  @override
  String get registeredToday => 'Heute registriert';

  @override
  String get lastWeek => 'Letzte Woche';

  @override
  String get lastMonth => 'Letzter Monat';

  @override
  String get lastYear => 'Letztes Jahr';

  @override
  String get filterByRegistrationDate => 'Nach Registrierungsdatum filtern';

  @override
  String get registrationErrors => 'Registrierungsfehler';

  @override
  String get noFieldsForSelectedTimeframe =>
      'Keine Felder für den gewählten Zeitraum';

  @override
  String get searchFields => 'Felder suchen...';

  @override
  String noFieldsForSearch(String query) {
    return 'Keine Felder für \"$query\" gefunden';
  }

  @override
  String get loadMore => 'Weitere laden';

  @override
  String get loadAll => 'Alle laden';

  @override
  String get loadAllFieldsTitle => 'Alle Felder laden';

  @override
  String get loadAllFieldsWarning =>
      'Das Laden aller Felder im gewählten Zeitraum kann sehr lange dauern (mehrere Minuten). Möchten Sie fortfahren?';

  @override
  String registeredOn(String date) {
    return 'Registriert am';
  }

  @override
  String fieldsCountSorted(String count, String total, String totalSingular) {
    String _temp0 = intl.Intl.selectLogic(
      totalSingular,
      {
        '1': 'Feld',
        'other': 'Felder',
      },
    );
    return '$count von $total $_temp0 (nach Datum sortiert)';
  }

  @override
  String csvLineError(String line, String error) {
    return 'Zeile $line: $error';
  }

  @override
  String csvLineNameCoordinatesRequired(String line) {
    return 'Zeile $line: Name und Koordinaten sind erforderlich';
  }

  @override
  String csvLineRegistrationError(String line, String error) {
    return 'Zeile $line: Registrierungsfehler - $error';
  }

  @override
  String get registeredOnLabel => 'Registriert am';

  @override
  String get specificDateLabel => 'Spezifisches Datum';

  @override
  String get archiveContainer => 'Container archivieren';

  @override
  String get containerSuccessfullyArchived =>
      'Container wurde erfolgreich archiviert.';

  @override
  String get showArchivedContainers => 'Zeige auch archivierte Container';

  @override
  String get archivedContainersVisible =>
      'Archivierte Container werden angezeigt';

  @override
  String get archivedContainersHidden =>
      'Archivierte Container sind ausgeblendet';

  @override
  String get searchContainers => 'Container suchen...';

  @override
  String get sort => 'Sortieren';

  @override
  String get sortByNameAsc => 'Name (A-Z)';

  @override
  String get sortByNameDesc => 'Name (Z-A)';

  @override
  String get sortByIdAsc => 'ID (aufsteigend)';

  @override
  String get sortByIdDesc => 'ID (absteigend)';

  @override
  String get sortByDateAsc => 'Datum (älteste zuerst)';

  @override
  String get sortByDateDesc => 'Datum (neueste zuerst)';

  @override
  String noSearchResults(Object searchTerm) {
    return 'Keine Container gefunden für \"$searchTerm\"';
  }

  @override
  String get profileSetup => 'Profil vervollständigen';

  @override
  String get welcomeCompleteProfile =>
      'Willkommen! Vervollständigen Sie Ihr Profil';

  @override
  String get profileSetupDescription =>
      'Bitte geben Sie einige zusätzliche Informationen an, um Ihr Profil zu vervollständigen.';

  @override
  String get profilePicture => 'Profilbild';

  @override
  String get tapToAddPhoto => 'Tippen Sie hier, um ein Foto hinzuzufügen';

  @override
  String get personalInformation => 'Persönliche Informationen';

  @override
  String get firstName => 'Vorname';

  @override
  String get lastName => 'Nachname';

  @override
  String get nationality => 'Nationalität';

  @override
  String get role => 'Rolle';

  @override
  String get pleaseEnterFirstName => 'Bitte geben Sie Ihren Vornamen ein';

  @override
  String get pleaseEnterLastName => 'Bitte geben Sie Ihren Nachnamen ein';

  @override
  String get pleaseSelectRole => 'Bitte wählen Sie eine Rolle aus';

  @override
  String get saving => 'Wird gespeichert...';

  @override
  String get completeProfile => 'Profil vervollständigen';

  @override
  String get skipForNow => 'Später vervollständigen';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get userProfile => 'Benutzerprofil';

  @override
  String get viewAndEditProfile => 'Profil anzeigen und bearbeiten';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get roleAndLocation => 'Rolle & Standort';

  @override
  String get notSpecified => 'Nicht angegeben';

  @override
  String get yourAssignedRole => 'Ihre zugewiesene Rolle';

  @override
  String get roleRequestedWaitingApproval =>
      'Rolle beantragt - wartet auf Admin-Freigabe';

  @override
  String get rolesLoading => 'Rollen werden geladen...';

  @override
  String get requestDesiredRole => 'Gewünschte Rolle beantragen';

  @override
  String get roleRequestMustBeApproved =>
      'Ihre Rollenanfrage muss von einem Admin genehmigt werden';

  @override
  String get cropImage => 'Bild zuschneiden';

  @override
  String get selectImageSource => 'Bildquelle auswählen';

  @override
  String get fromCamera => 'Kamera';

  @override
  String get fromGallery => 'Galerie';

  @override
  String get imageUploadError =>
      'Fehler beim Hochladen des Bildes. Bitte versuchen Sie es erneut.';

  @override
  String get uploadingFile => 'Datei wird hochgeladen...';

  @override
  String uploadProgress(String progress) {
    return '$progress% hochgeladen';
  }

  @override
  String get uploadSuccess => 'Upload erfolgreich';

  @override
  String get uploadFailed => 'Upload fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get uploadCanceled => 'Upload abgebrochen';

  @override
  String imageProcessingError(String error) {
    return 'Fehler beim Verarbeiten des Bildes: $error';
  }

  @override
  String get pleaseSelectCountry => 'Bitte wählen Sie Ihr Land aus.';

  @override
  String profileSaveError(String error) {
    return 'Fehler beim Speichern des Profils: $error';
  }

  @override
  String get plotRegistrationNotPossible =>
      'Feldregistrierung ist nicht möglich';

  @override
  String get deviceHasNoGps =>
      'Dieses Gerät hat kein GPS, bitte verwenden Sie ein anderes Gerät';

  @override
  String get gpsDisabledMessage =>
      'Bitte schalten Sie GPS ein und erlauben Sie diesem Gerät den Zugriff auf GPS-Daten';

  @override
  String get enableGpsButton => 'GPS & Berechtigungen aktivieren';

  @override
  String get openSettingsButton => 'Einstellungen öffnen';

  @override
  String get registerFarmFarmer => 'Farm/Landwirt registrieren';

  @override
  String get registerFarm => 'Farm registrieren';

  @override
  String get registerAdditionalFarm => 'Zusätzliche Farm registrieren';

  @override
  String get registerFarmer => 'Landwirt registrieren';

  @override
  String get registerField => 'Feld registrieren';

  @override
  String get addFarmToFarmer => 'Farm hinzufügen';

  @override
  String get addFieldToFarm => 'Feld hinzufügen';

  @override
  String get recordFieldBoundary => 'Feldgrenzen aufzeichnen';

  @override
  String get fieldMustBeLinkedToFarm =>
      'Feld muss mit einer Farm verknüpft sein';

  @override
  String get noFarmsRegisteredYet => 'Noch keine Farmen registriert';

  @override
  String get startRecording => 'Aufzeichnung starten';

  @override
  String get stopRecording => 'Aufzeichnung stoppen';

  @override
  String get addPoint => 'Punkt hinzufügen';

  @override
  String pointsRecorded(int count) {
    return '$count Punkte aufgezeichnet';
  }

  @override
  String estimatedArea(String area) {
    return 'Geschätzte Fläche: $area ha';
  }

  @override
  String get qcPending => 'Genehmigung ausstehend';

  @override
  String get qcApproved => 'Genehmigt';

  @override
  String get qcRejected => 'Abgelehnt';

  @override
  String get approveRegistration => 'Genehmigen';

  @override
  String get rejectRegistration => 'Ablehnen';

  @override
  String get reviewRegistration => 'Registrierung prüfen';

  @override
  String get reviewPendingRegistrations => 'Ausstehende Registrierungen prüfen';

  @override
  String get farmerDetails => 'Landwirt-Details';

  @override
  String get farmDetails => 'Farm-Details';

  @override
  String get fieldDetails => 'Feld-Details';

  @override
  String get nationalID => 'Personalausweis';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get fieldArea => 'Feldfläche (ha)';

  @override
  String get polygonNotClosed => 'Polygon ist nicht geschlossen';

  @override
  String get minimumPointsRequired => 'Mindestens 3 Punkte erforderlich';

  @override
  String get farmerInformation => 'Landwirt-Informationen';

  @override
  String get farmInformation => 'Farm-Informationen';

  @override
  String get fieldInformation => 'Feld-Informationen';

  @override
  String get reviewAllData => 'Alle Daten überprüfen';

  @override
  String get farmName => 'Farm-Name';

  @override
  String get farmNameRequired => 'Farm-Name ist erforderlich';

  @override
  String get farmAddress => 'Farm-Adresse';

  @override
  String get addAnotherField => 'Weiteres Feld hinzufügen';

  @override
  String get completeRegistration => 'Registrierung abschließen';

  @override
  String get registrationSuccessful => 'Registrierung erfolgreich';

  @override
  String get registrationFailed => 'Registrierung fehlgeschlagen';

  @override
  String get gpsRequired => 'GPS muss für Registrierung aktiviert sein';

  @override
  String get pleaseEnableGps => 'Bitte GPS aktivieren, um fortzufahren';

  @override
  String get waitingForGps => 'Warte auf GPS-Signal...';

  @override
  String get recordingInProgress => 'Aufzeichnung läuft...';

  @override
  String get statusSavingFarmer =>
      'Landwirtschaftsdaten werden lokal gespeichert...';

  @override
  String get statusSavingFarm => 'Farmdaten werden lokal gespeichert...';

  @override
  String get statusSigningFarmer =>
      'Landwirt-Datensatz wird signiert & synchronisiert...';

  @override
  String get statusSigningFarm =>
      'Farm-Datensatz wird signiert & synchronisiert...';

  @override
  String get statusSigningImage =>
      'Bild-Datensatz wird signiert & synchronisiert...';

  @override
  String statusUploadingPhoto(String photoName) {
    return 'Foto wird hochgeladen: $photoName';
  }

  @override
  String get statusSyncingCloud => 'Mit Cloud synchronisieren...';

  @override
  String get statusSaved => 'Lokal gespeichert.';

  @override
  String get cancelRegistration => 'Registrierung verlassen?';

  @override
  String get cancelRegistrationMessage =>
      'Möchten Sie die Feldregistrierung verlassen?';

  @override
  String get continueRegistration => 'Fortfahren';

  @override
  String get saveAndExit => 'Verlassen und speichern';

  @override
  String get discardData => 'Verwerfen';

  @override
  String get tapToAddPoint =>
      'Button drücken oder laufen, um Punkte hinzuzufügen';

  @override
  String minimumDistanceWarning(int meters) {
    return 'Punkt zu nahe am vorherigen Punkt (mind. ${meters}m)';
  }

  @override
  String get clearPolygon => 'Polygon löschen';

  @override
  String get undoLastPoint => 'Letzten Punkt rückgängig';

  @override
  String get deletePoint => 'Punkt löschen?';

  @override
  String deletePointConfirmation(int index) {
    return 'Punkt $index aus dem Polygon entfernen?';
  }

  @override
  String get delete => 'Löschen';

  @override
  String get recordedPoints => 'Aufgezeichnete Punkte:';

  @override
  String get current => 'Aktuell';

  @override
  String get accuracy => 'Genauigkeit';

  @override
  String get closeAutomatically => 'Automatisch schließen?';

  @override
  String get cityName => 'Dorf/Gemeinschaft';

  @override
  String get municipalityName => 'Gemeinde';

  @override
  String get stateName => 'Bundesland/Departamento';

  @override
  String get noPendingRegistrations => 'Keine ausstehenden Registrierungen';

  @override
  String get registrationApproved => 'Registrierung genehmigt';

  @override
  String get registrationRejected => 'Registrierung abgelehnt';

  @override
  String get rejectionReason => 'Ablehnungsgrund';

  @override
  String get approvalNotes => 'Genehmigungsnotizen';

  @override
  String assetRegistryRegistrationFailed(String error) {
    return 'Initiale Asset Registry Registrierung fehlgeschlagen beim Aufruf der API: $error';
  }

  @override
  String get assetRegistryWillBeAttempted =>
      'Hinweis: Dieses Feld wird im Asset Registry registriert, um eine GeoID zu erhalten.';

  @override
  String fieldsCount(int count) {
    return '$count Feld(er)';
  }

  @override
  String get registeredBy => 'Registriert von';

  @override
  String get registrationDate => 'Registrierungsdatum';

  @override
  String pendingCount(int count) {
    return '$count ausstehend';
  }

  @override
  String get todaysRegistrations => 'Heutige Registrierungen';

  @override
  String get registrarDashboard => 'Registrar Dashboard';

  @override
  String get welcome => 'Willkommen';

  @override
  String get quickActions => 'Schnellaktionen';

  @override
  String get todaysStatistics => 'Heutige Statistiken';

  @override
  String get registered => 'Registriert';

  @override
  String get verified => 'Verifiziert';

  @override
  String get pending => 'Ausstehend';

  @override
  String get continueOrStartNew => 'Fortsetzen oder neu starten?';

  @override
  String get unfinishedFieldRecordings =>
      'Es gibt unfertige Feldaufzeichnungen:';

  @override
  String get points => 'Punkte';

  @override
  String get startNewField => 'Neues Feld beginnen';

  @override
  String get pinchToZoom => 'Pinch zum Zoomen, lange drücken zum Bearbeiten';

  @override
  String get point => 'Punkt';

  @override
  String get optionalNotes =>
      'Optionale Notizen (z.B. geprüfte Dokumente, Qualitätsbewertung)';

  @override
  String get pleaseProvideReason =>
      'Bitte geben Sie einen Grund für die Ablehnung an';

  @override
  String get objectNotFound => 'Objekt nicht gefunden';

  @override
  String get invalidObjectData => 'Ungültige Objektdaten';

  @override
  String get errorLoadingDetails => 'Fehler beim Laden der Details';

  @override
  String get tapToEnlarge => 'Tippen zum Vergrößern';

  @override
  String get tapToEnlargeMap => 'Tippen zum Vergrößern der Karte';

  @override
  String get nationalIDPhoto => 'Ausweis-Foto';

  @override
  String get errorLoadingImage => 'Fehler beim Laden des Bildes';

  @override
  String get unnamed => 'Unbenannt';

  @override
  String get mapView => 'Kartenansicht';

  @override
  String get mapTypeLabel => 'Kartenansicht';

  @override
  String get mapTypeNormal => 'Standard';

  @override
  String get mapTypeSatellite => 'Satellit';

  @override
  String get mapTypeHybrid => 'Hybrid';

  @override
  String get mapTypeTerrain => 'Gelände';

  @override
  String get debugDeleteAllObjects => 'DEBUG: Alle angezeigten Objekte löschen';

  @override
  String confirmDeleteAllObjects(int count) {
    return 'Möchten Sie wirklich alle $count angezeigten Objekte löschen? Diese Aktion kann nicht rückgängig gemacht werden!';
  }

  @override
  String objectsDeleted(int count) {
    return '$count Objekt(e) gelöscht';
  }

  @override
  String get errorDeleting => 'Fehler beim Löschen';

  @override
  String get uidCopiedToClipboard => 'UID in Zwischenablage kopiert';

  @override
  String get status => 'Status';

  @override
  String get type => 'Typ';

  @override
  String get created => 'Erstellt';

  @override
  String get all => 'Alle';

  @override
  String get farms => 'Farmen';

  @override
  String get farmers => 'Bauern';

  @override
  String get fields => 'Felder';

  @override
  String get totalArea => 'Gesamtfläche';

  @override
  String get owner => 'Eigentümer';

  @override
  String get country => 'Land';

  @override
  String get polygonPoints => 'Polygonpunkte';

  @override
  String get gpsQualityAverage => 'GPS-Qualität (Durchschn.)';

  @override
  String get gpsQualityRange => 'GPS-Qualität (Bereich)';

  @override
  String get gpsQualityWarning =>
      'Schlechte GPS-Qualität erkannt (>10m Genauigkeit)';

  @override
  String get qcShowMapView => 'Alle Polygone auf einer Karte anzeigen';

  @override
  String get qcShowListView => 'Liste anzeigen';

  @override
  String get qcMapNoPolygons => 'Keine Feld-Polygone in der aktuellen Auswahl';

  @override
  String qcMapVisibleCount(int visible, int total) {
    return '$visible von $total Polygonen im Ausschnitt';
  }

  @override
  String qcMapCapped(int max) {
    return 'Nur die $max ungenauesten werden gezeichnet - für den Rest hineinzoomen';
  }

  @override
  String get qcMapFitAll => 'Alle Polygone einpassen';

  @override
  String get qcMapWorstAccuracy => 'Schlechteste GPS-Genauigkeit';

  @override
  String get gpsQualityUnknown => 'Keine Genauigkeitsdaten';

  @override
  String get gpsQualityManual => 'Manuell korrigiert';

  @override
  String get qcEditPolygon => 'Polygon bearbeiten';

  @override
  String get qcEditPolygonHint =>
      'Ecke ziehen zum Verschieben, Ecke antippen zum Löschen, auf die Fläche oder eine Kante tippen setzt dort eine neue Ecke.';

  @override
  String get qcEditPolygonUndo => 'Rückgängig';

  @override
  String get qcEditPolygonReset => 'Änderungen verwerfen';

  @override
  String qcEditPolygonSummary(int moved, int added, int deleted) {
    return '$moved verschoben, $added hinzugefügt, $deleted gelöscht';
  }

  @override
  String get qcEditPolygonNoChanges => 'Keine Änderungen zum Speichern';

  @override
  String get qcEditPolygonTapTooFar =>
      'Zum Setzen einer Ecke näher an die Feldgrenze tippen';

  @override
  String get qcEditPolygonSelfIntersect =>
      'Die Kanten überschneiden sich. Bitte das Polygon prüfen - eine versehentliche Ecke macht die Fläche kleiner, nicht größer.';

  @override
  String qcEditPolygonAreaBefore(String area) {
    return 'Vor der Korrektur: $area ha';
  }

  @override
  String get qcEditPolygonSaveTitle => 'Polygonänderung speichern?';

  @override
  String qcEditPolygonSaveMessage(String area) {
    return 'Das korrigierte Feld umfasst $area ha. Die Änderung wird in der Objekthistorie festgehalten und digital signiert.';
  }

  @override
  String get qcEditPolygonDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get qcEditPolygonDiscardMessage =>
      'Die Polygonkorrekturen wurden nicht gespeichert und gehen verloren.';

  @override
  String get qcDeleteCornerTitle => 'Ecke löschen?';

  @override
  String qcDeleteCornerMessage(int index) {
    return 'Ecke $index wird aus dem Polygon entfernt.';
  }

  @override
  String get qcMinThreeCorners => 'Ein Polygon braucht mindestens drei Ecken';

  @override
  String get qcPolygonSaving =>
      'Polygonänderung wird gespeichert und signiert...';

  @override
  String get qcPolygonSaved => 'Polygonänderung gespeichert';

  @override
  String get qcPolygonSaveFailed =>
      'Polygonänderung konnte nicht gespeichert werden';

  @override
  String get gpsQualityLegend => 'GPS-Qualität';

  @override
  String get gpsQualityExcellent => 'Ausgezeichnet';

  @override
  String get gpsQualityGood => 'Gut';

  @override
  String get gpsQualityMedium => 'Mittel';

  @override
  String get gpsQualityPoor => 'Schlecht';

  @override
  String get takeIDPhoto => 'Ausweis-Foto aufnehmen';

  @override
  String get retakeIDPhoto => 'Ausweis-Foto erneut aufnehmen';

  @override
  String get farmID => 'Farm-ID';

  @override
  String get estimatedCoffeeAreaQuestion => 'Geschätzte Kaffeeanbaufläche';

  @override
  String get areaUnit => 'Einheit';

  @override
  String get nationalIDPhotoRequired => 'Ausweis-Foto ist erforderlich';

  @override
  String get idPhotoTaken => 'Ausweis-Foto erfolgreich aufgenommen';

  @override
  String get placeIDCardInFrame => 'Platzieren Sie die Ausweiskarte im Rahmen';

  @override
  String get capture => 'Aufnehmen';

  @override
  String get errorLoadingUserData =>
      'Fehler beim Laden der Benutzerdaten. Bitte melden Sie sich ab und erneut an.';

  @override
  String get gpsSignalExcellent => 'GPS-Signal: Ausgezeichnet';

  @override
  String get gpsSignalGood => 'GPS-Signal: Gut';

  @override
  String get gpsSignalPoor => 'GPS-Signal: Schwach';

  @override
  String get viewHistory => 'Verlauf anzeigen';

  @override
  String get registrationHistory => 'Registrierungsverlauf';

  @override
  String get noRegistrationsFound => 'Keine Registrierungen gefunden';

  @override
  String get farm => 'Farm';

  @override
  String get farmer => 'Bauer';

  @override
  String get field => 'Feld';

  @override
  String get consentFormPhoto => 'Einverständniserklärung Foto';

  @override
  String get dataUsageConsent => 'Datennutzungseinwilligung';

  @override
  String get dataUsageConsentDetails =>
      'Bitte machen Sie ein Foto der unterschriebenen Datennutzungseinwilligung';

  @override
  String get consentFormPhotoRequired =>
      'Foto der Einverständniserklärung ist erforderlich';

  @override
  String get consentPhotoTaken =>
      'Foto der Einverständniserklärung erfolgreich aufgenommen';

  @override
  String get takeConsentFormPhoto => 'Einverständniserklärung fotografieren';

  @override
  String get retakeConsentFormPhoto =>
      'Einverständniserklärung erneut fotografieren';

  @override
  String get consentFormPhoto2 => 'Einverständniserklärung Foto 2 (Rückseite)';

  @override
  String get consentFormPhoto2Optional =>
      'Optional: Zweites Foto aufnehmen (z.B. Rückseite des Formulars)';

  @override
  String get takeConsentFormPhoto2 => '2. Einverständnisfoto aufnehmen';

  @override
  String get retakeConsentFormPhoto2 =>
      '2. Einverständnisfoto erneut aufnehmen';

  @override
  String get consentPhoto2Taken =>
      'Zweites Einverständnisfoto erfolgreich aufgenommen';

  @override
  String get placeConsentFormInFrame =>
      'Platzieren Sie die unterschriebene Einverständniserklärung im Rahmen';

  @override
  String get fieldPhoto => 'Feld-Foto';

  @override
  String get takeFieldPhoto => 'Feld-Foto aufnehmen';

  @override
  String get retakeFieldPhoto => 'Feld-Foto erneut aufnehmen';

  @override
  String get fieldPhotoRequired =>
      'Ein Feld-Foto ist erforderlich, um die Registrierung abzuschließen';

  @override
  String get fieldPhotoTaken => 'Feld-Foto erfolgreich aufgenommen';

  @override
  String get photoTaken => 'Foto erfolgreich aufgenommen';

  @override
  String get pleasePhotoField =>
      'Bitte machen Sie ein Foto vom Feld bevor Sie die Aufzeichnung abschließen';

  @override
  String get fieldPhotoNotInPolygon =>
      'Foto wurde nicht innerhalb des Feldes aufgenommen! Bitte machen Sie das Foto innerhalb der Feldgrenzen (Toleranz: 50m).';

  @override
  String get fieldPhotoInvalid => 'Foto-Position ist UNGÜLTIG!';

  @override
  String get areaUnitSetting => 'Flächeneinheit';

  @override
  String get areaUnitSettingSubtitle => 'Einheit für die Anzeige der Feldgröße';

  @override
  String get unitHectares => 'Hektar (ha)';

  @override
  String get unitManzanas => 'Manzanas (mz)';

  @override
  String get unitAcres => 'Acres (ac)';

  @override
  String get areaCompletionOverlayTitle => 'Berechnete Feldfläche';

  @override
  String get tapToSwitchUnit => 'Tippen zum Einheitenwechsel';

  @override
  String get polygonPreviewTitle => 'Polygon überprüfen';

  @override
  String get polygonPreviewDescription =>
      'Sieht das erfasste Polygon korrekt aus? Falls nicht, können Sie die gesamte Aufnahme von vorne beginnen.';

  @override
  String get polygonPreviewConfirm => 'Sieht korrekt aus';

  @override
  String get polygonPreviewRedo => 'Erneut aufnehmen';

  @override
  String get noEmail => 'Keine E-Mail';

  @override
  String get noValidAdminRole => 'Keine gültige Administratorrolle';

  @override
  String noPermissionForRole(String role) {
    return 'Keine Berechtigung zur Verwaltung der Rolle: $role';
  }

  @override
  String get noValidUserRoleFound => 'Keine gültige Benutzerrolle gefunden';

  @override
  String noPermissionForCurrentRole(String role) {
    return 'Keine Berechtigung zur Verwaltung der aktuellen Rolle: $role';
  }

  @override
  String get onlySuperadminCanUpdateEmail =>
      'Nur SUPERADMIN kann E-Mail-Adressen nachtragen';

  @override
  String get emailUpdateOnlineOnly =>
      'E-Mail-Aktualisierung ist nur online verfügbar';

  @override
  String get addEmailTitle => 'E-Mail nachtragen';

  @override
  String get emailRequired => 'E-Mail-Adresse ist erforderlich';

  @override
  String emailSaved(String email) {
    return 'E-Mail gespeichert: $email';
  }

  @override
  String uidCopied(String uid) {
    return 'UID kopiert: $uid';
  }

  @override
  String errorChangingRole(String error) {
    return 'Fehler beim Ändern der Benutzerrolle: $error';
  }

  @override
  String errorLoadingUser(String error) {
    return 'Fehler beim Laden des Benutzers: $error';
  }

  @override
  String errorUpdatingEmail(String error) {
    return 'Fehler beim Aktualisieren der E-Mail: $error';
  }

  @override
  String noPermissionForUserManagementWithRole(String role) {
    return 'Keine Berechtigung für Benutzerverwaltung. Ihre Rolle: $role';
  }

  @override
  String whispMissingGeoJsonWarning(String fields) {
    return 'Die folgenden Felder haben keine gültige GeoJSON-Grenze und werden bei der Entwaldungsanalyse übersprungen. Sie werden im PDF entsprechend gekennzeichnet: $fields';
  }

  @override
  String get whispNoGeoJsonLabel => 'Keine Grenzdaten verfügbar';

  @override
  String get whispAnalysisInProgress => 'Entwaldungsrisiko wird analysiert…';

  @override
  String get ddsGeneratingPdf => 'PDF wird erstellt…';

  @override
  String get copy => 'Kopieren';

  @override
  String whispAnalysisError(String error) {
    return 'Entwaldungsanalyse fehlgeschlagen: $error';
  }

  @override
  String get ihcafeDirectoryTitle => 'IHCafé-Produzentenverzeichnis';

  @override
  String get ihcafeNotAvailable =>
      'Auf diesem Gerät noch nicht vorhanden. Lade die IHCafé-Exportdatei im Online-Zustand herunter (ca. 33 MB) und importiere sie hier. Danach kannst du Produzenten vollständig offline suchen und auswählen.';

  @override
  String get ihcafeProducersLabel => 'Produzenten';

  @override
  String get ihcafeDepartamentoLabel => 'Departamento';

  @override
  String get ihcafeProjectLabel => 'Projekt';

  @override
  String get ihcafeExportedLabel => 'Exportiert';

  @override
  String get ihcafeImportedLabel => 'Importiert';

  @override
  String get ihcafeStoredSizeLabel => 'Belegter Speicher';

  @override
  String get ihcafeImportFile => 'Datei importieren';

  @override
  String get ihcafeReplaceFile => 'Datei ersetzen';

  @override
  String get ihcafeDeleteTitle => 'IHCafé-Verzeichnis löschen?';

  @override
  String get ihcafeDeleteBody =>
      'Die Produzentenliste wird von diesem Gerät entfernt. Für die Offline-Auswahl musst du sie erneut importieren.';

  @override
  String get ihcafeMissingTitle => 'IHCafé-Verzeichnis fehlt';

  @override
  String get ihcafeMissingBody =>
      'Die Produzentenliste wurde auf diesem Gerät noch nicht importiert. Importiere sie einmalig im Online-Zustand, danach funktioniert sie offline.';

  @override
  String get ihcafeSelectProducerTitle => 'Produzent aus IHCafé wählen';

  @override
  String get ihcafeSelectProducerButton => 'Produzent aus IHCafé-Liste wählen';

  @override
  String get ihcafeSearchLabel => 'Name, identidad oder clave';

  @override
  String get ihcafeSearchHint => 'z.B. JUAN PEREZ oder 0719-1993';

  @override
  String get ihcafeOnlyVigente => 'Nur vigente';

  @override
  String get ihcafeTypeToSearch =>
      'Gib mindestens zwei Zeichen ein, um zu suchen.';

  @override
  String get ihcafeNoProducerFound => 'Kein Produzent gefunden.';

  @override
  String ihcafeProducerCount(int count) {
    return '$count Produzenten';
  }

  @override
  String get ihcafeWhichFincaTitle => 'Welche Finca?';

  @override
  String ihcafeWhichFincaBody(String name, int count) {
    return '$name hat $count Fincas bei IHCafé. Wähle die, der diese Farm entspricht - ihre finca_id wird an der Farm gespeichert.';
  }

  @override
  String get ihcafeSkip => 'Überspringen';

  @override
  String ihcafeFincaLabel(String id) {
    return 'Finca $id';
  }

  @override
  String ihcafeClaveLabel(String clave) {
    return 'clave $clave';
  }

  @override
  String get ihcafeNotVigente => 'no vigente';

  @override
  String get ihcafeRemoveLink => 'Verknüpfung zum IHCafé-Datensatz entfernen';

  @override
  String get syncSectionTitle => 'Synchronisierung';

  @override
  String get pauseUploads => 'Upload pausieren';

  @override
  String get uploadsPausedHint =>
      'Upload pausiert - Daten werden nur lokal gespeichert';

  @override
  String get uploadsActiveHint => 'Upload aktiv';

  @override
  String get syncNowButton => 'Jetzt synchronisieren';

  @override
  String itemsWaitingForUpload(int count) {
    return '$count Element(e) warten auf den Upload';
  }

  @override
  String get allItemsSynced => 'Alles synchronisiert';

  @override
  String lastSuccessfulSyncLabel(String time) {
    return 'Letzte erfolgreiche Synchronisierung: $time';
  }

  @override
  String get lastSyncNever => 'nie';

  @override
  String get toolsAndSettings => 'Werkzeuge & Einstellungen';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusOffline => 'Offline';

  @override
  String get gpsNoFix => 'Kein GPS';

  @override
  String get gpsSearching => 'Suche';

  @override
  String pendingUploadsShort(int count) {
    return '$count offen';
  }

  @override
  String get syncedShort => 'Synchron';

  @override
  String get uploadPausedShort => 'Pausiert';

  @override
  String syncResultPushed(int count) {
    return '$count hochgeladen';
  }

  @override
  String get syncResultNothingToDo => 'Nichts hochzuladen';

  @override
  String syncResultFailed(int count) {
    return '$count fehlgeschlagen - wird wiederholt';
  }

  @override
  String syncResultConflicts(int count) {
    return '$count mit Merge-Konflikt';
  }

  @override
  String get syncAlreadyRunning => 'Eine Synchronisierung läuft bereits';

  @override
  String syncNextRetry(String time) {
    return 'Nächster Versuch: $time';
  }

  @override
  String syncLastError(String error) {
    return 'Letzter Fehler: $error';
  }

  @override
  String get pendingItemsTitle => 'Wartende Elemente';

  @override
  String get pendingItemConflict => 'Merge-Konflikt';

  @override
  String get syncPhaseMedia => 'Fotos werden hochgeladen';

  @override
  String get syncPhasePush => 'Daten werden hochgeladen';

  @override
  String get syncPhasePull => 'Daten werden geladen';

  @override
  String get photoNotUploadedYet =>
      'Foto noch nicht hochgeladen\n(liegt noch auf dem Gerät des Registrars)';

  @override
  String get qcSearchHint => 'Name, DNI/ID, Ort oder Registrar suchen...';

  @override
  String get qcAllRegistrars => 'Alle Registrare';

  @override
  String get qcNoMatches => 'Keine Registrierungen passen zum Filter';

  @override
  String get sortByRegistrar => 'Registrar (A-Z)';

  @override
  String get sortByType => 'Typ';

  @override
  String qcResultCount(int count, int total) {
    return '$count von $total angezeigt';
  }

  @override
  String get qcDateOrderUnavailable =>
      'Reihenfolge nach Ladevorgang: Die Warteschlange kann serverseitig gerade nicht nach Datum sortiert werden, die neuesten Einträge stehen daher womöglich nicht oben.';

  @override
  String qcLoadedOfTotal(int loaded, int total) {
    return '$loaded von $total geladen';
  }

  @override
  String get qcLoadMoreAll => 'Rest komplett laden';

  @override
  String get qcLoadingRegistrations => 'Lade ausstehende Registrierungen...';

  @override
  String qcLoadingDetails(int done, int total) {
    return 'Lade Datum und Registrar... $done/$total';
  }

  @override
  String get qcRegisteringInAssetRegistry =>
      'Registriere Feld in der Asset Registry...';

  @override
  String get qcSavingDecision => 'Speichere Entscheidung und synchronisiere...';

  @override
  String get qcUpdatingPhotos => 'Aktualisiere verknüpfte Fotos...';

  @override
  String itemsLostForUpload(int count) {
    return '$count Element(e) können nicht hochgeladen werden';
  }

  @override
  String get pendingItemLost => 'Lokale Kopie verloren';

  @override
  String get checkCloudButton => 'Cloud prüfen';

  @override
  String checkingCloud(int done, int total) {
    return 'Prüfe Cloud... $done/$total';
  }

  @override
  String cloudCheckResult(int ok, int missing) {
    return '$ok in der Cloud, $missing fehlen';
  }

  @override
  String cloudCheckAllOk(int count) {
    return 'Alle $count Einträge sind in der Cloud';
  }

  @override
  String resyncMissing(int count) {
    return '$count fehlende erneut senden';
  }

  @override
  String get inCloud => 'In der Cloud';

  @override
  String get notInCloud => 'Nicht in der Cloud';

  @override
  String resyncQueued(int count) {
    return '$count Methode(n) zum Upload vorgemerkt';
  }

  @override
  String get qcOpenReview => 'Zur Prüfung';

  @override
  String qcFieldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder zu prüfen',
      one: '1 Feld zu prüfen',
      zero: 'keine Felder zu prüfen',
    );
    return '$_temp0';
  }

  @override
  String qcChecklistProgress(int done, int total) {
    return '$done von $total Prüfpunkten';
  }

  @override
  String get qcChecklistIncomplete => 'Zum Freigeben alle Prüfpunkte abhaken.';

  @override
  String get qcNoLinkedFarm =>
      'Zu dieser Registrierung wurde keine verknüpfte Farm gefunden.';

  @override
  String get qcNotPartOfReview =>
      'Bereits entschieden - nur zur Information, nicht Teil dieser Prüfung.';

  @override
  String get qcNoPhotoDocumentation =>
      'Keine Fotodokumentation hinterlegt (z. B. importierte Daten).';

  @override
  String get qcCheckNationalId =>
      'Ausweis geprüft: Foto vorhanden, lesbar und passend zu den Angaben des Farmers';

  @override
  String get qcCheckConsentForm =>
      'Einverständniserklärung geprüft: Foto vorhanden und Dokument korrekt';

  @override
  String get qcCheckConsentForm2 =>
      'Einverständniserklärung, zweite Aufnahme geprüft';

  @override
  String get qcCheckFieldPhoto =>
      'Feld-Foto geprüft: vorhanden und passend zum Feld';

  @override
  String get qcCheckPolygon => 'Polygongeometrie geprüft und freigegeben';

  @override
  String get qcCheckPhotoUnavailable =>
      'Foto nicht verfügbar - kann nicht bestätigt werden';

  @override
  String get fieldRegistryMyFields => 'Meine Felder';

  @override
  String get fieldRegistryQcApproved => 'QC-geprüft';

  @override
  String qcApprovedFieldsTotal(String count) {
    return '$count QC-geprüfte Felder insgesamt';
  }

  @override
  String get qcApprovedByYouHint => 'Von dir in der QC freigegebene Felder';

  @override
  String qcApprovedInAreaTotal(String count, String area) {
    return '$count QC-geprüfte Felder in deinem Gebiet ($area)';
  }

  @override
  String qcApprovedInAreaHint(String area) {
    return 'QC-geprüfte Felder in deinem Gebiet ($area)';
  }

  @override
  String get qcApprovedPerReviewer =>
      'Freigaben je Prüfer im gewählten Zeitraum - antippen zum Filtern';

  @override
  String qcApprovedBy(String name) {
    return 'In der QC freigegeben von $name';
  }

  @override
  String get noFarmAssigned => 'Keine Farm zugeordnet';

  @override
  String get noFarmerAssigned => 'Kein Farmer zugeordnet';

  @override
  String get loadingFarmAssignments => 'Lade Farm- und Farmer-Zuordnungen...';

  @override
  String get trustLabelTitle => 'Vertrauen & Qualität';

  @override
  String get trustLevelHigh => 'Hoch';

  @override
  String get trustLevelMedium => 'Mittel';

  @override
  String get trustLevelLow => 'Niedrig';

  @override
  String get trustLevelExplanation =>
      'Hoch: in der QC freigegeben, vermessene Grenze, GeoID, Farm und Farmer. Mittel: in der QC freigegeben und mit Grenze, aber etwas fehlt. Niedrig: nicht in der QC freigegeben oder ohne Grenze.';

  @override
  String get trustCriterionQcApproved => 'In der QC freigegeben';

  @override
  String get trustCriterionQcSigned =>
      'Freigabe als signierter QC-Nachweis dokumentiert';

  @override
  String get trustCriterionGeoId => 'GeoID aus der Asset Registry';

  @override
  String get trustCriterionPolygon => 'Feldgrenze (Polygon) vorhanden';

  @override
  String get trustCriterionSurveyedPolygon =>
      'Grenze vermessen, nicht aus einem Mittelpunkt konstruiert';

  @override
  String get trustCriterionArea => 'Fläche angegeben';

  @override
  String get trustCriterionFarm => 'Einer Farm zugeordnet';

  @override
  String get trustCriterionFarmer => 'Farm hat einen Farmer';

  @override
  String get trustCriterionPhoto => 'Registrierungsfoto verknüpft';

  @override
  String get sortByRegistrationDateDesc => 'Registrierdatum (neueste zuerst)';

  @override
  String get sortByRegistrationDateAsc => 'Registrierdatum (älteste zuerst)';

  @override
  String get sortByFarm => 'Farm (A-Z)';

  @override
  String get sortByFarmer => 'Farmer (A-Z)';

  @override
  String get sortByTrustLowFirst => 'Vertrauen & Qualität (niedrigste zuerst)';

  @override
  String get sortByTrustHighFirst => 'Vertrauen & Qualität (höchste zuerst)';

  @override
  String sortAppliesToLoadedFields(String count) {
    return 'Sortiert sind nur die $count geladenen Felder – für alle Felder „Alle laden“ nutzen.';
  }

  @override
  String get countryManagement => 'Länder';

  @override
  String get countryManagementSubtitle =>
      'Länder für die Farm-Registrierung konfigurieren';

  @override
  String get addCountry => 'Land hinzufügen';

  @override
  String get editCountry => 'Land bearbeiten';

  @override
  String get countryReload => 'Aus der Cloud neu laden';

  @override
  String get countryCode => 'ISO-Code';

  @override
  String get countryName => 'Name';

  @override
  String get countryActive => 'Aktiv';

  @override
  String get countryInactive => 'Inaktiv';

  @override
  String get countryActiveHint =>
      'Nur aktive Länder können Nutzern zugewiesen werden.';

  @override
  String get countryBuiltInNotSaved =>
      'App-Standard, noch nicht in der Cloud gespeichert';

  @override
  String get countryLegacyNames => 'Frühere Schreibweisen';

  @override
  String get countryLegacyNamesHelp =>
      'Durch Komma getrennt. Registrierungen, die das Land unter einem dieser Namen speichern, zählen weiterhin zu diesem Land.';

  @override
  String get countryAreaUnits => 'Flächeneinheiten';

  @override
  String get countryAreaUnitName => 'Name';

  @override
  String get countryAreaUnitSymbol => 'Symbol';

  @override
  String get countryAreaUnitFactor => 'Hektar pro Einheit';

  @override
  String get countryAddAreaUnit => 'Einheit hinzufügen';

  @override
  String get countryDefaultAreaUnit => 'Standardeinheit';

  @override
  String get countryRegionsSection => 'Regionen';

  @override
  String countryRegionLevelLabel(int level) {
    return 'Bezeichnung Ebene $level';
  }

  @override
  String get countryRegionLevelHelp =>
      'In Landessprache, z. B. Departamento, Municipio, Aldea';

  @override
  String get countryRegionList => 'Regionen (eine pro Zeile)';

  @override
  String get countryRegionListHelp =>
      'Oberste Verwaltungsebene, z. B. die Departamentos oder Counties.';

  @override
  String countryRegionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Regionen',
      one: '1 Region',
      zero: 'keine Regionen',
    );
    return '$_temp0';
  }

  @override
  String get countryIntegrations => 'Prüfungen und Register';

  @override
  String get countryWhispCode => 'WHISP-Ländercode';

  @override
  String get countryWhispCodeHelp =>
      'Zwei Kleinbuchstaben, z. B. hn. Leer lassen, wenn WHISP für das Land keine nationalen Daten hat.';

  @override
  String get countryProducerRegistry => 'Abgleich mit Produzentenregister';

  @override
  String get countryProducerRegistryNone => 'Keiner';

  @override
  String get countryProducerRegistryIhcafe => 'IHCafé (Honduras)';

  @override
  String get countrySaved => 'Land gespeichert';

  @override
  String countrySaveFailed(String error) {
    return 'Land konnte nicht gespeichert werden: $error';
  }

  @override
  String get countryOnlineOnly => 'Länder können nur online geändert werden.';

  @override
  String get countryNoPermission => 'Nur ein Superadmin kann Länder verwalten.';

  @override
  String get countryLoadFailed =>
      'Cloud nicht erreichbar. Angezeigt werden die auf diesem Gerät gespeicherten Länder.';

  @override
  String get countryFieldRequired => 'Pflichtfeld';

  @override
  String get countryInvalidFactor => 'Zahl größer als 0 eingeben';

  @override
  String get countryDuplicateSymbol => 'Symbol doppelt vergeben';

  @override
  String get countryAtLeastOneUnit => 'Mindestens eine Flächeneinheit anlegen.';

  @override
  String get countryInvalidWhispCode => 'Zwei Kleinbuchstaben verwenden';

  @override
  String get roleCountryCoordinator => 'Länderkoordinator';

  @override
  String get scopeTitle => 'Gebiet';

  @override
  String get scopeWholeCountry => 'Ganzes Land';

  @override
  String get scopeWholeCountryHint =>
      'Keine Region ausgewählt heißt: das ganze Land.';

  @override
  String get scopeSelectRegion => 'Mindestens eine Region auswählen';

  @override
  String get scopeNoCountries =>
      'Keine Länder verfügbar. Ein Superadmin muss zuerst Länder aktivieren.';

  @override
  String get scopeTeam => 'Team';

  @override
  String get scopeNoTeam => 'Kein Team';

  @override
  String get scopeOwnTeam => 'Eigenes Team';

  @override
  String get scopeInMyTeam => 'Im eigenen Team';

  @override
  String get scopeAddToMyTeam => 'Ins eigene Team holen';

  @override
  String get scopeAddedToTeam => 'Zum eigenen Team hinzugefügt';

  @override
  String get scopeRequired => 'Mindestens ein Land zuweisen.';

  @override
  String scopeCountryInactive(String country) {
    return 'Land $country ist nicht aktiv.';
  }

  @override
  String get scopeOutsideOwn =>
      'Gebiete sind nur innerhalb des eigenen Gebiets zuweisbar.';

  @override
  String get scopeOnlyOwnTeam => 'Registrare sind nur ins eigene Team holbar.';

  @override
  String get scopeCoordinatorMismatch =>
      'Das Gebiet des Koordinators muss dieses Gebiet enthalten.';

  @override
  String get manageUserNotAuthorized =>
      'Die eigene Rolle erlaubt keine Benutzerverwaltung.';

  @override
  String get manageUserCannotManageSelf =>
      'Die eigene Rolle ist hier nicht änderbar.';

  @override
  String get manageUserOutsideTerritory =>
      'Dieser Nutzer liegt außerhalb des eigenen Gebiets.';

  @override
  String get manageUserOtherTeam =>
      'Dieser Registrar gehört zum Team eines anderen Koordinators.';

  @override
  String get qcMyTeamOnly => 'Nur mein Team';

  @override
  String qcTerritoryInfo(String territory) {
    return 'Registrierungen aus dem eigenen Gebiet: $territory';
  }

  @override
  String get qcNoTerritory =>
      'Noch kein Gebiet zugewiesen. Bitte beim zuständigen Koordinator nachfragen.';

  @override
  String get gpsFixTitle => 'GPS-Position wird bestimmt';

  @override
  String gpsFixHint(int meters) {
    return 'Bitte im Freien mit freier Sicht zum Himmel warten. Erforderliche Genauigkeit: $meters m oder besser.';
  }

  @override
  String gpsFixFailed(int meters) {
    return 'Es konnte keine ausreichend genaue GPS-Position (±$meters m) bestimmt werden. Bitte ins Freie gehen, weg von Gebäuden und dichten Bäumen, und erneut versuchen.';
  }

  @override
  String get gpsSaveBlocked =>
      'Nicht gespeichert: Eine gültige GPS-Position ist erforderlich.';

  @override
  String get gpsPhotoDiscarded =>
      'Foto verworfen: Eine gültige GPS-Position ist erforderlich. Bitte das Foto erneut aufnehmen.';

  @override
  String get qcCorrectData => 'Daten korrigieren';

  @override
  String qcCorrectionTitle(String name) {
    return 'Korrigieren: $name';
  }

  @override
  String get qcCorrectionInfo =>
      'Jede Änderung wird als digital signierter Vorgang gespeichert - mit Ihrem Namen, dem Zeitpunkt, dem Grund sowie altem und neuem Wert.';

  @override
  String qcCorrectionPreviousValue(String value) {
    return 'Bisher: $value';
  }

  @override
  String get qcCorrectionReason => 'Grund der Änderung (Pflichtfeld)';

  @override
  String get qcCorrectionReasonHint => 'z. B. Schreibweise laut Ausweis';

  @override
  String get qcPhotoSelected => 'Neues Foto ausgewählt';

  @override
  String get qcPhotoOnRecord => 'Vorhanden';

  @override
  String get qcPhotoNotOnRecord => 'Fehlt';

  @override
  String get qcPhotoReplace => 'Ersetzen';

  @override
  String get qcPhotoUpload => 'Hochladen';

  @override
  String get qcPhotoMissing => 'Foto fehlt - vor der Freigabe hochladen';

  @override
  String get qcCorrectionSaving => 'Korrektur wird gespeichert...';

  @override
  String get qcCorrectionUploadingPhotos => 'Fotos werden hochgeladen...';

  @override
  String get qcCorrectionSaved => 'Korrektur gespeichert';

  @override
  String get qcCorrectionSaveFailed =>
      'Korrektur konnte nicht gespeichert werden';

  @override
  String get qcReplacePolygonButton => 'Durch QGIS-Polygon ersetzen';

  @override
  String qcReplacePolygonTitle(String name) {
    return 'Feldgrenze ersetzen: $name';
  }

  @override
  String get qcReplacePolygonApply => 'Übernehmen';

  @override
  String get qcReplacePolygonInfo =>
      'GeoJSON-Datei mit der korrigierten Feldgrenze wählen (aus QGIS in EPSG:4326 exportiert). Die bisherige Grenze bleibt im signierten Vorgang erhalten.';

  @override
  String get qcReplacePolygonChooseFile => 'GeoJSON-Datei wählen';

  @override
  String get qcReplacePolygonInvalidFile =>
      'Die Datei ist kein gültiges GeoJSON.';

  @override
  String get qcReplacePolygonNoUsable =>
      'Die Datei enthält kein übernehmbares Polygon.';

  @override
  String get qcReplacePolygonFeature => 'Polygon aus der Datei';

  @override
  String get qcReplacePolygonCurrent => 'Bisher';

  @override
  String get qcReplacePolygonNew => 'Neu';

  @override
  String get qcReplacePolygonDeviation => 'Abweichung';

  @override
  String qcReplacePolygonCorners(int count) {
    return '$count Ecken';
  }

  @override
  String get qcReplacePolygonLargeAreaChange =>
      'Die Fläche ändert sich um mehr als 50 %. Bitte prüfen, ob es das richtige Polygon ist.';

  @override
  String get qcReplacePolygonFarAway =>
      'Das neue Polygon liegt mehr als 200 m vom bisherigen entfernt. Bitte prüfen, ob es das richtige Polygon ist.';

  @override
  String get qcReplacePolygonReasonHint =>
      'z. B. Grenze am Orthofoto korrigiert';

  @override
  String get qcReplacePolygonCorrectedBy => 'Korrigiert von (Pflichtfeld)';

  @override
  String get qcReplacePolygonTool => 'Werkzeug';

  @override
  String get qcReplacePolygonMethod => 'Methode';

  @override
  String get qcReplacePolygonMethodHint =>
      'z. B. manuelle Digitalisierung auf Sentinel-2-Bildern';

  @override
  String get qcReplacePolygonCorrectedAt => 'Datum der Korrektur';

  @override
  String qcReplacePolygonSkipped(int count) {
    return '$count Features in der Datei übersprungen';
  }

  @override
  String get qcReplacePolygonRejectNotPolygon => 'Kein Polygon';

  @override
  String get qcReplacePolygonRejectMultiPart =>
      'Besteht aus mehreren getrennten Flächen';

  @override
  String get qcReplacePolygonRejectHoles => 'Enthält Löcher';

  @override
  String get qcReplacePolygonRejectNotWgs84 =>
      'Nicht in WGS84 - aus QGIS als EPSG:4326 exportieren';

  @override
  String get qcReplacePolygonRejectTooFewCorners => 'Weniger als 3 Ecken';

  @override
  String get qcFilterCountry => 'Land';

  @override
  String get qcFilterAllCountries => 'Alle Länder';

  @override
  String get qcFilterRegion => 'Region';

  @override
  String get qcFilterAllRegions => 'Alle';

  @override
  String get qcIndexUnavailable =>
      'Der Suchindex ist nicht verfügbar - Suche und Filter erfassen nur bereits geladene Registrierungen.';

  @override
  String qcAreaStatsTitle(String area) {
    return 'Polygone in $area';
  }

  @override
  String get qcAreaStatsAllAreas => 'allen Gebieten';

  @override
  String qcAreaStatsRegistered(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString registriert';
  }

  @override
  String qcAreaStatsApproved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString QC-freigegeben';
  }

  @override
  String qcAreaStatsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString in QC offen';
  }

  @override
  String get qcAreaStatsHint =>
      'Registriert = QC-freigegeben + in QC offen, unabhängig von Suche und Registrar-Filter. Abgelehnte Polygone und solche, die noch nicht von den Geräten synchronisiert wurden, zählen nicht mit.';

  @override
  String get qcAreaStatsHintPendingOnly =>
      'Polygone in der QC, unabhängig von Suche und Registrar-Filter. QC-freigegebene Polygone werden nur für Länder mit Produzentenregister (IHCafé) gezählt.';

  @override
  String get qcRebuildIndex => 'Suchindex aufbauen';

  @override
  String get qcRebuildIndexInfo =>
      'Erfasst alle offenen Registrierungen im Suchindex, damit Suche und Filter auch noch nicht geladene Registrierungen finden. Einmal nach dem Update nötig, danach hält die Cloud den Index selbst aktuell. Das kann einige Minuten dauern.';

  @override
  String get qcRebuildIndexStart => 'Starten';

  @override
  String qcRebuildIndexProgress(int count) {
    return 'Suchindex wird aufgebaut... $count Registrierungen';
  }

  @override
  String qcRebuildIndexDone(int count) {
    return 'Suchindex aufgebaut ($count Registrierungen)';
  }

  @override
  String get qcRebuildIndexFailed => 'Suchindex konnte nicht aufgebaut werden';

  @override
  String get ihmTitle => 'IHCafé-Abgleich (experimentell)';

  @override
  String get ihmIntro =>
      'Gleicht QC-freigegebene Farmen mit dem IHCafé-Export ab und setzt die IHCafé-Kennungen als alternateIDs (Farmer: clave + productor_id, Farm: finca_id). Der Probelauf schreibt nichts und protokolliert jede Entscheidung.';

  @override
  String get ihmStepSource => '1 · IHCafé-Export';

  @override
  String get ihmLoadFile => 'Datei laden (.zip/.json)';

  @override
  String get ihmUseStored => 'Gespeichertes Verzeichnis nutzen';

  @override
  String get ihmSourceNone => 'Noch nichts geladen';

  @override
  String ihmSourceLoaded(int count, String source) {
    return '$count Produzenten · $source';
  }

  @override
  String get ihmInMemoryOnly => 'nur im Speicher, nicht abgelegt';

  @override
  String get ihmStepFarms => '2 · QC-freigegebene Farmen';

  @override
  String get ihmLoadFarms => 'Farmen laden';

  @override
  String ihmFarmsLoaded(int count) {
    return '$count Farmen geladen';
  }

  @override
  String get ihmStepRun => '3 · Abgleich';

  @override
  String get ihmRunMatching => 'Abgleich starten';

  @override
  String get ihmDryRun => 'Probelauf (nichts schreiben)';

  @override
  String get ihmApplyLevels => 'Schreiben für:';

  @override
  String ihmApply(int count) {
    return '$count Treffer schreiben';
  }

  @override
  String ihmRecordResults(int count) {
    return '$count Ergebnisse melden';
  }

  @override
  String get ihmRecordResultsHint =>
      'Meldet alle Ergebnisse dieses Laufs an den IHCafé-Sync (auch \"kein Treffer\" und ungeklärte Fälle), ohne Kennungen zu schreiben. Beim Schreiben von Treffern geschieht das automatisch.';

  @override
  String get ihmRebuildSync => 'IHCafé-Sync-Index aufbauen';

  @override
  String get ihmApplyConfirmTitle => 'IHCafé-Kennungen schreiben?';

  @override
  String ihmApplyConfirmBody(int matches, int objects) {
    return '$matches Treffer werden als signierte changeObjectData-Jobs geschrieben ($objects Objekte). Das lässt sich nicht automatisch rückgängig machen.';
  }

  @override
  String get ihmTabLog => 'Log';

  @override
  String get ihmTabResults => 'Ergebnisse';

  @override
  String get ihmExportLog => 'Log exportieren';

  @override
  String get ihmExportCsv => 'Ergebnisse als CSV exportieren';

  @override
  String get ihmStop => 'Stopp';

  @override
  String get ihmAllLevels => 'Alle';

  @override
  String get ihmNoResults => 'Noch nichts vorhanden.';

  @override
  String get ihmWillWrite => 'schreibt';

  @override
  String get ihmNothingToWrite => 'nichts zu schreiben';

  @override
  String get ihmLevelAlreadyLinked => 'Bereits verknüpft';

  @override
  String get ihmLevelDni => 'DNI';

  @override
  String get ihmLevelDniNameMismatch => 'DNI, Name abweichend';

  @override
  String get ihmLevelNameMunicipio => 'Name + Municipio';

  @override
  String get ihmLevelNameFuzzy => 'Ähnlicher Name';

  @override
  String get ihmLevelNameFinca => 'Name + Finca';

  @override
  String get ihmLevelNameOnly => 'Nur Name';

  @override
  String get ihmLevelConflict => 'Widerspruch';

  @override
  String get ihmLevelAmbiguous => 'Mehrdeutig';

  @override
  String get ihmLevelDuplicate => 'Doppelt';

  @override
  String get ihmLevelOutOfScope => 'Außerhalb des Exports';

  @override
  String get ihmLevelNone => 'Kein Treffer';

  @override
  String get qcPreviewTapForMap =>
      'Vorschau ohne Karte · Tippen für Satellitenkarte';

  @override
  String get qcFarmOverviewTitle => 'Lage der Farm';

  @override
  String get qcLoadSatelliteMap => 'Satellitenkarte laden';

  @override
  String get qcFieldDecisionApprove => 'Freigeben';

  @override
  String get qcFieldDecisionDefer => 'Zurückstellen';

  @override
  String get qcFieldDecisionReject => 'Ablehnen';

  @override
  String get qcFieldDeferredHint =>
      'Dieses Feld bleibt in der Warteschlange und kann später korrigiert und freigegeben werden. Farmer, Farm und die übrigen Felder werden ohne es entschieden.';

  @override
  String get qcFieldRejectedHint =>
      'Dieses Feld wird endgültig abgelehnt, seine Fläche wird von der Farm abgezogen. Nur verwenden, wenn es nicht korrigierbar ist (Duplikat, falsche Farm, kein Kaffee). Bei Kartierfehlern zurückstellen oder das Polygon ersetzen.';

  @override
  String qcDecisionSummary(int approve, int defer, int reject) {
    return 'Felder: $approve freigeben · $defer zurückstellen · $reject ablehnen';
  }

  @override
  String get qcSaveDecision => 'Entscheidung speichern';

  @override
  String get qcRejectAll => 'Alles ablehnen';

  @override
  String get qcFieldsReason =>
      'Grund für zurückgestellte oder abgelehnte Felder';

  @override
  String get qcNothingToDecide =>
      'Nichts zu speichern - Farmer und Farm sind bereits freigegeben und alle Felder zurückgestellt.';

  @override
  String get qcPartialDecisionSaved =>
      'Entscheidung gespeichert. Zurückgestellte Felder bleiben in der Warteschlange.';

  @override
  String get qcPrecheckTitle => 'Automatische Vorprüfung';

  @override
  String get qcPrecheckRun => 'Vorprüfung starten';

  @override
  String get qcPrecheckRerun => 'Neu prüfen';

  @override
  String qcPrecheckRunAll(int count) {
    return 'Angezeigte vorprüfen ($count)';
  }

  @override
  String qcPrecheckRunAllConfirm(int count) {
    return 'Die Fotos von $count Registrierungen werden per KI ausgewertet (Google Gemini Decisions API; Verarbeitung nicht auf EU-Server beschränkt) - ohne Metadaten und ohne die erfassten Daten. Ausweisfotos gehen nicht an die KI. Die Ergebnisse sind nur Hinweise; entscheiden und signieren tust weiterhin du. Fortfahren?';
  }

  @override
  String get qcPrecheckRunning => 'Vorprüfung läuft...';

  @override
  String qcPrecheckProgress(int done, int total) {
    return 'Vorprüfung: $done von $total';
  }

  @override
  String get qcPrecheckFailed => 'Vorprüfung fehlgeschlagen';

  @override
  String get qcPrecheckNotRun => 'noch nicht gelaufen';

  @override
  String get qcPrecheckGreen => 'Vorprüfung grün';

  @override
  String get qcPrecheckYellow => 'Vorprüfung: Hinweise prüfen';

  @override
  String get qcPrecheckRed => 'Vorprüfung: Probleme gefunden';

  @override
  String get qcPrecheckCheckOk => 'Vorprüfung: ohne Befund';

  @override
  String qcPrecheckAdoptGreen(int count) {
    return '$count grüne Prüfpunkte abhaken';
  }

  @override
  String get qcPrecheckOnlyGreen => 'Nur Vorprüfung grün';

  @override
  String get qcPrecheckRulesOnly =>
      'Nur Regeln - der KI-Teil ist nicht eingerichtet.';

  @override
  String get qcPrecheckDisclaimer =>
      'Die Vorprüfung zeigt nur, wo genau hinzusehen ist. Entscheiden und signieren tust du.';

  @override
  String get qcPrNameMissing => 'Vor- oder Nachname fehlt';

  @override
  String get qcPrIdMissing => 'Ausweisnummer fehlt';

  @override
  String get qcPrIdWrongLength => 'Ausweisnummer hat nicht 13 Ziffern';

  @override
  String get qcPrIdImplausible =>
      'Ausweisnummer ungewöhnlich (Gemeindecode oder Jahr)';

  @override
  String get qcPrPhotoMissing => 'Foto fehlt';

  @override
  String get qcPrPhotoNotUploaded => 'Foto noch nicht hochgeladen';

  @override
  String get qcPrAiUnavailable => 'Foto nicht per KI geprüft';

  @override
  String get qcPrPhotoUnusable => 'Foto ließ sich nicht laden';

  @override
  String get qcPrNotAnIdCard => 'Foto zeigt keinen Ausweis';

  @override
  String get qcPrIdBackSide =>
      'Foto zeigt die Rückseite des Ausweises, nicht die Vorderseite';

  @override
  String get qcPrPhotoUnreadable => 'Foto schwer lesbar';

  @override
  String get qcPrIdUnreadable => 'Ausweisnummer auf dem Foto nicht lesbar';

  @override
  String get qcPrIdTypo =>
      'Ausweisnummer weicht in 1-2 Ziffern vom Foto ab (Tippfehler?)';

  @override
  String get qcPrIdMismatch => 'Ausweisnummer passt nicht zum Foto';

  @override
  String get qcPrNamesUnreadable => 'Namen auf dem Foto nicht lesbar';

  @override
  String get qcPrNameMismatch => 'Namen passen nicht zum Ausweis';

  @override
  String get qcPrNamePartialMatch => 'Nur ein Teil der Namen passt zum Ausweis';

  @override
  String get qcPrConsentBackMissing => 'Rückseite der Einwilligung fehlt';

  @override
  String get qcPrConsentPagesIdentical =>
      'Beide Einwilligungsfotos zeigen dieselbe Seite';

  @override
  String get qcPrNotConsentForm => 'Foto zeigt keine Einwilligung';

  @override
  String get qcPrCheckboxesNotFound => 'Keine Zustimmungs-Kästchen gefunden';

  @override
  String get qcPrCheckboxesNotTicked =>
      'Nicht alle Zustimmungs-Kästchen angekreuzt';

  @override
  String get qcPrSignatureMissing =>
      'Keine Unterschrift und kein Fingerabdruck gefunden';

  @override
  String get qcPrIdCardManualCheck =>
      'Ausweisfoto wird nicht per KI geprüft - bitte selbst prüfen';

  @override
  String get qcPrConsentNotAllYes =>
      'Nicht alle Pflichtfragen der Einwilligung (1-4b) mit \"Sí\" beantwortet';

  @override
  String get qcPrConsentDeclined =>
      'Eine Pflichtfrage der Einwilligung ist mit \"No\" beantwortet';

  @override
  String get qcPrContactDeclined =>
      'Künftige Kontaktaufnahme (Frage 5) abgelehnt';

  @override
  String get qcPrConsentAnswerUnclear =>
      'Antwort auf eine Einwilligungsfrage unklar oder fehlt';

  @override
  String get qcPrProducerNameMissing =>
      'Name des Produzenten fehlt auf dem Formular';

  @override
  String get qcPrConsentDateMissing => 'Datum im Block des Produzenten fehlt';

  @override
  String get qcPrEnumeratorSignatureMissing =>
      'Unterschrift des Erhebers (enumerador) fehlt';

  @override
  String get qcPrPolygonMissing => 'Keine verwendbare Feldgrenze';

  @override
  String get qcPrPolygonSelfIntersecting => 'Feldgrenze schneidet sich selbst';

  @override
  String get qcPrPolygonTiny => 'Feld ist kleiner als 0,01 ha';

  @override
  String get qcPrPhotoWithoutLocation => 'Feldfoto ohne Standort';

  @override
  String get qcPrPhotoFarFromPlot =>
      'Feldfoto mehr als 300 m vom Feld entfernt aufgenommen';

  @override
  String get qcPrPhotoNearPlot =>
      'Feldfoto 50-300 m vom Feld entfernt aufgenommen';

  @override
  String get qcPrNoCrop => 'Foto zeigt kein Feld mit Kultur';

  @override
  String get qcPrCoffeeNotRecognized => 'Kaffeepflanzen nicht erkannt';

  @override
  String get qcPrPrecheckFailed => 'Vorprüfung für diesen Punkt fehlgeschlagen';

  @override
  String get nationalIdRequired => 'Ausweisnummer erforderlich';

  @override
  String get nationalIdWrongLength =>
      'Die Ausweisnummer muss genau 13 Ziffern haben (Bindestriche und Leerzeichen zählen nicht).';

  @override
  String get nationalIdImplausible =>
      'Diese Ausweisnummer sieht ungewöhnlich aus (Gemeindecode oder Jahr). Bitte mit dem Ausweis vergleichen.';

  @override
  String get idCheckTitle => 'Bitte Ausweis prüfen';

  @override
  String get idOcrNoNumber =>
      'Auf dem Foto ließ sich keine Ausweisnummer lesen. Ist die Vorderseite scharf und vollständig zu sehen?';

  @override
  String idOcrMismatch(String typed, String read) {
    return 'Eingegeben: $typed - auf dem Foto steht offenbar: $read.';
  }

  @override
  String get idOcrNameMismatch =>
      'Der eingegebene Vor- und Nachname wurde auf dem Ausweisfoto nicht gefunden.';

  @override
  String get idOcrUseRead => 'Nummer vom Foto übernehmen';

  @override
  String get idOcrKeep => 'Eingabe behalten';

  @override
  String get idOcrRetake => 'Foto neu aufnehmen';

  @override
  String get consentFormPhoto2Required =>
      'Bitte auch die Rückseite der Einwilligung fotografieren.';

  @override
  String qcRegisteringFieldsProgress(int done, int total) {
    return 'Registriere Felder in der Asset Registry ($done/$total)...';
  }

  @override
  String get qcConfirmingInCloud =>
      'Warte auf Bestätigung der Entscheidung durch die Cloud...';

  @override
  String get qcNotConfirmedTitle => 'Von der Cloud nicht bestätigt';

  @override
  String qcNotConfirmedBody(int count) {
    return 'Die Entscheidung ist auf diesem Gerät gespeichert, aber die Cloud hat sie für $count Objekte noch nicht bestätigt. Die Registrierung bleibt deshalb in der Prüfliste. Bitte die App nicht schließen und die Seite nicht neu laden. Auf der Startseite die Sync-Anzeige antippen und dann „Jetzt synchronisieren“ wählen. Steht die Registrierung danach immer noch in der Prüfliste, bitte den Support kontaktieren.';
  }

  @override
  String get logoutPendingTitle => 'Noch nicht alles hochgeladen';

  @override
  String logoutPendingBody(int count) {
    return '$count Einträge auf diesem Gerät sind noch nicht in der Cloud. Abmelden löscht sie nicht, aber sie bleiben dann nur in diesem Browser bzw. auf diesem Gerät und werden erst hochgeladen, wenn du dich hier wieder anmeldest. Bitte zuerst synchronisieren.';
  }

  @override
  String get logoutAnyway => 'Trotzdem abmelden';
}
