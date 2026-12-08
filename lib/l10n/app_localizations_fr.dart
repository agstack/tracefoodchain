// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Tracer les Chaînes Alimentaires';

  @override
  String get traceTheFoodchain => 'Tracer la Chaîne Alimentaire';

  @override
  String get selectRole => 'Sélectionner le rôle';

  @override
  String welcomeMessage(String role) {
    return 'Bienvenue, $role !';
  }

  @override
  String get actions => 'Actions';

  @override
  String get storage => 'Stockage';

  @override
  String get settings => 'Paramètres';

  @override
  String get farmerActions => 'Actions de l\'\'Agriculteur';

  @override
  String get farmManagerActions => 'Actions du Gestionnaire de Ferme';

  @override
  String get traderActions => 'Actions du Négociant';

  @override
  String get transporterActions => 'Actions du Transporteur';

  @override
  String get sellerActions => 'Actions du Vendeur';

  @override
  String get buyerActions => 'Actions de l\'\'Acheteur';

  @override
  String get identifyYourselfOnline => 'Identifiez-vous';

  @override
  String get startHarvestOffline => 'Commencer la Récolte';

  @override
  String get waitingForData => 'En Attente de Données...';

  @override
  String get handOverHarvestToTrader => 'Remettre la Récolte au Négociant';

  @override
  String get scanQrCodeOrNfcTag => 'Scannez le Code QR ou l\'\'Étiquette NFC';

  @override
  String get startNewHarvest => 'Nouvelle Récolte';

  @override
  String get scanTraderTag => 'Scannez l\'\'étiquette du négociant !';

  @override
  String get scanFarmerTag => 'Scannez l\'étiquette de l\'agriculteur !';

  @override
  String get unit => 'unité';

  @override
  String get changeRole => 'changer de rôle';

  @override
  String get inTransit => 'en transit';

  @override
  String get delivered => 'livré';

  @override
  String get completed => 'terminé';

  @override
  String get statusUpdatedSuccessfully => 'mis à jour avec succès';

  @override
  String get noRole => 'Aucun Rôle';

  @override
  String get roleFarmer => 'Agriculteur';

  @override
  String get roleFarmManager => 'Gestionnaire de Ferme';

  @override
  String get roleTrader => 'Négociant';

  @override
  String get roleTransporter => 'Transporteur';

  @override
  String get roleProcessor => 'Transformateur de café';

  @override
  String get roleImporter => 'Importateur de l\'\'UE';

  @override
  String get roleRegistrar => 'Registraire';

  @override
  String get activeImports => 'Importations en cours';

  @override
  String get noActiveImports => 'Aucune importation en cours';

  @override
  String get noActiveItems => 'Aucun stock trouvé';

  @override
  String get noImportHistory => 'Aucun historique d\'\'importation';

  @override
  String get importHistory => 'Historique des importations';

  @override
  String get roleSeller => 'Vendeur';

  @override
  String get roleBuyer => 'Acheteur';

  @override
  String get roleSystemAdministrator => 'Administrateur Système';

  @override
  String get roleDiascaAdmin => 'Administrateur Diasca';

  @override
  String get roleSuperAdmin => 'Super Administrator';

  @override
  String get roleTfcAdmin => 'TFC Administrator';

  @override
  String get roleRegistrarCoordinator => 'Registrar Coordinator';

  @override
  String get roleVerificationAuthority => 'Autorité de Vérification';

  @override
  String get roleAssignedSuccessfully => 'Rôle assigné avec succès';

  @override
  String get errorAssigningRole => 'Erreur lors de l\'\'attribution du rôle';

  @override
  String get userManagement => 'Gestion des Utilisateurs';

  @override
  String get userManagementSubtitle =>
      'Gérer et attribuer les rôles d\'\'utilisateur';

  @override
  String get noPermissionForUserManagement =>
      'Aucune autorisation pour la gestion des utilisateurs';

  @override
  String get qcReview => 'Révision QC';

  @override
  String get qcReviewSubtitle =>
      'Examiner et approuver les enregistrements en attente';

  @override
  String get userManagementOnlineOnly =>
      'La gestion des utilisateurs n\'\'est disponible qu\'\'en ligne';

  @override
  String get noUsersFound => 'Aucun utilisateur trouvé';

  @override
  String get assignRole => 'Attribuer un Rôle';

  @override
  String get currentRole => 'Rôle Actuel';

  @override
  String get newRole => 'Nouveau Rôle';

  @override
  String get reason => 'Raison';

  @override
  String get enterReasonForRoleChange =>
      'Entrez la raison du changement de rôle';

  @override
  String get enterReason => 'Entrez la raison du changement de rôle';

  @override
  String get cancel => 'Annuler';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutConfirmation => 'Êtes-vous sûr de vouloir vous déconnecter?';

  @override
  String get assign => 'Attribuer';

  @override
  String get userDetails => 'Détails de l\'\'Utilisateur';

  @override
  String get name => 'Nom';

  @override
  String get email => 'E-mail';

  @override
  String get userID => 'ID Utilisateur';

  @override
  String get manageable => 'Gérable';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get close => 'Fermer';

  @override
  String get retry => 'Réessayer';

  @override
  String get roleManagementDebugInfo => 'Info de Débogage de Gestion des Rôles';

  @override
  String get firestoreError => 'Erreur Firestore';

  @override
  String get appUserDocRepairedSuccessfully => 'appUserDoc réparé avec succès';

  @override
  String get repairFailed => 'Réparation échouée';

  @override
  String get repairAppUserDoc => 'Réparer appUserDoc';

  @override
  String get notManageable => 'Non gérable';

  @override
  String get possibleReasons =>
      'Raisons possibles:\n• Aucun utilisateur gérable trouvé\n• Filtre trop restrictif\n• Permissions manquantes';

  @override
  String get noAvailableRolesForPermission =>
      'Aucun rôle disponible pour votre permission';

  @override
  String usersCount(int filtered, int total) {
    return '$filtered sur $total utilisateurs';
  }

  @override
  String get showUserDetails => 'Afficher les détails de l\'utilisateur';

  @override
  String get editRole => 'Éditer le rôle';

  @override
  String get superadminSecurityError =>
      'ERREUR DE SÉCURITÉ: Les rôles SUPERADMIN ne peuvent pas être modifiés';

  @override
  String get superadminSecurityInfo =>
      'Les utilisateurs SUPERADMIN sont protégés par les politiques de sécurité';

  @override
  String get superadminCannotBeAssigned =>
      'Le rôle SUPERADMIN ne peut pas être assigné';

  @override
  String get superadminCannotBeChanged =>
      'Le rôle SUPERADMIN ne peut pas être modifié';

  @override
  String get searchUsers => 'Rechercher des Utilisateurs';

  @override
  String get filterByRole => 'Filtrer par Rôle';

  @override
  String get allRoles => 'Tous les Rôles';

  @override
  String get roleSuccessfullyAssigned => 'Rôle assigné avec succès';

  @override
  String get errorWhileAssigningRole =>
      'Erreur lors de l\'\'attribution du rôle';

  @override
  String get reasonForRoleChange => 'Raison du changement de rôle';

  @override
  String get enterNewFarmerID => 'Entrez un nouvel identifiant de ferme';

  @override
  String get enterNewFarmID => 'Entrez un nouvel identifiant d\'\'agriculteur';

  @override
  String scannedCode(String code) {
    return 'Code Scanné : $code';
  }

  @override
  String get confirm => 'Confirmer';

  @override
  String get errorIncorrectData =>
      'ERREUR : Les données reçues ne sont pas valides !';

  @override
  String get provideValidSellerTag =>
      'Veuillez fournir une étiquette de vendeur valide.';

  @override
  String get confirmTransfer =>
      'L\'acheteur a-t-il reçu correctement les informations ?';

  @override
  String get peerTransfer => 'Transfert entre Pairs';

  @override
  String get generateTransferData => 'Générer les Données de Transfert';

  @override
  String get startScanning => 'Commencer le Scan';

  @override
  String get stopScanning => 'Arrêter le Scan';

  @override
  String get startPresenting => 'Commencer la Présentation';

  @override
  String get stopPresenting => 'Arrêter la Présentation';

  @override
  String get transferDataGenerated => 'Données de Transfert Générées';

  @override
  String get dataReceived => 'Données Reçues';

  @override
  String get ok => 'OK';

  @override
  String get feedbackEmailSubject =>
      'Retour d\'expérience pour l\'App TraceFoodchain';

  @override
  String get feedbackEmailBody => 'Veuillez saisir votre retour ici :';

  @override
  String get unableToLaunchEmail =>
      'Impossible d\'\'ouvrir le client de messagerie';

  @override
  String get activeItems => 'Articles Actifs';

  @override
  String get pastItems => 'Articles Passés';

  @override
  String get changeFarmerId => 'Changer l\'ID de l\'Agriculteur';

  @override
  String get changeFarm => 'Changer la Ferme';

  @override
  String get associateWithDifferentFarm => 'Associer à une Autre Ferme';

  @override
  String get manageFarmEmployees => 'Gérer les Employés de la Ferme';

  @override
  String get manageHarvests => 'Gérer les Récoltes';

  @override
  String get manageContainers => 'Gérer les Conteneurs';

  @override
  String get buyHarvest => 'Acheter la Récolte';

  @override
  String get sellHarvest => 'Vendre la Récolte';

  @override
  String get manageInventory => 'Gérer l\'\'Inventaire';

  @override
  String get addEmployee => 'Ajouter un Employé';

  @override
  String get editEmployee => 'Modifier un Employé';

  @override
  String get addHarvest => 'Ajouter une Récolte';

  @override
  String get harvestDetails => 'Détails de la Récolte';

  @override
  String get addContainer => 'Ajouter un Conteneur';

  @override
  String get containerQRCode => 'Code QR du Conteneur';

  @override
  String get notImplementedYet =>
      'Cette fonctionnalité n\'\'est pas encore implémentée';

  @override
  String get add => 'Ajouter';

  @override
  String get save => 'Enregistrer';

  @override
  String get buy => 'Acheter';

  @override
  String get sell => 'Vendre';

  @override
  String get invalidInput =>
      'Saisie invalide. Veuillez entrer des nombres valides.';

  @override
  String get editInventoryItem => 'Modifier l\'Article d\'Inventaire';

  @override
  String get filterByCropType => 'Filtrer par type de culture';

  @override
  String get sortBy => 'Trier par';

  @override
  String get cropType => 'Type de Culture';

  @override
  String get quantity => 'Quantité';

  @override
  String get transactionHistory => 'Historique des Transactions';

  @override
  String get price => 'Prix';

  @override
  String get activeDeliveries => 'Livraisons Actives';

  @override
  String get deliveryHistory => 'Historique des Livraisons';

  @override
  String get updateStatus => 'Mettre à Jour le Statut';

  @override
  String get updateDeliveryStatus => 'Mettre à Jour le Statut de Livraison';

  @override
  String get noDeliveryHistory => 'Aucun historique de livraison';

  @override
  String get noActiveDeliveries => 'Aucune livraison active';

  @override
  String get listProducts => 'Lister les Produits';

  @override
  String get manageOrders => 'Gérer les Commandes';

  @override
  String get salesHistory => 'Historique des Ventes';

  @override
  String get goToActions => 'Aller aux Actions';

  @override
  String get setPrice => 'Définir le Prix';

  @override
  String get browseProducts => 'Parcourir les Produits';

  @override
  String get orderHistory => 'Historique des Commandes';

  @override
  String get addToCart => 'Ajouter au Panier';

  @override
  String get noDataAvailable => 'Aucune donnée disponible';

  @override
  String get total => 'Total';

  @override
  String get syncData => 'Synchroniser les Données';

  @override
  String get startSync => 'Démarrer la Synchronisation';

  @override
  String get syncSuccess => 'Données synchronisées avec succès';

  @override
  String get syncError => 'Erreur lors de la synchronisation des données';

  @override
  String get nfcNotAvailable => 'NFC non disponible';

  @override
  String get scanningForNfcTags => 'Recherche de balises NFC';

  @override
  String get nfcScanStopped => 'Balayage NFC arrêté';

  @override
  String get qrCode => 'Code QR';

  @override
  String get nfcTag => 'Balise NFC';

  @override
  String get nfcScanError => 'Erreur lors de la numérisation NFC';

  @override
  String get multiTagFoundIOS => 'Plusieurs balises trouvées!';

  @override
  String get scanInfoMessageIOS => 'Scannez votre balise';

  @override
  String get addEmptyItem => 'Ajouter un article vide';

  @override
  String get maxCapacity => 'Capacité maximale';

  @override
  String get uid => 'UID';

  @override
  String get bag => 'Sac';

  @override
  String get container => 'Conteneur';

  @override
  String get building => 'Bâtiment';

  @override
  String get transportVehicle => 'Véhicule de transport';

  @override
  String get pleaseCompleteAllFields => 'Veuillez remplir tous les champs';

  @override
  String get fieldRequired => 'Ce champ est obligatoire';

  @override
  String get invalidNumber => 'Veuillez entrer un nombre valide';

  @override
  String get geolocation => 'Géolocalisation';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get useCurrentLocation => 'Utiliser la position actuelle';

  @override
  String get locationError =>
      'Erreur lors de l\'\'obtention de la localisation';

  @override
  String get invalidLatitude => 'Latitude invalide';

  @override
  String get invalidLongitude => 'Longitude invalide';

  @override
  String get sellOnline => 'Vendre en ligne';

  @override
  String get recipientEmail => 'E-mail du destinataire';

  @override
  String get invalidEmail => 'Adresse e-mail invalide';

  @override
  String get userNotFound => 'Utilisateur non trouvé';

  @override
  String get saleCompleted => 'Vente effectuée avec succès';

  @override
  String get saleError => 'Une erreur s\'\'est produite lors de la vente';

  @override
  String get newTransferNotificationTitle => 'Nouveau transfert';

  @override
  String get newTransferNotificationBody =>
      'Vous avez reçu un nouveau transfert d\'\'article';

  @override
  String get coffee => 'Café';

  @override
  String get amount2 => 'Quantité';

  @override
  String speciesLabel(String species) {
    return 'Espèce: $species';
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
    return 'Acheté le: $date';
  }

  @override
  String fromPlot(String plotId) {
    return 'De la parcelle: $plotId';
  }

  @override
  String get noPlotFound => 'Aucune parcelle trouvée';

  @override
  String errorWithParam(String error) {
    return 'Erreur: $error';
  }

  @override
  String get loadingData => 'Chargement des données...';

  @override
  String get pdfGenerationError => 'Erreur lors de la génération du PDF';

  @override
  String containerIsEmpty(String containerType, String id) {
    return '$containerType $id est vide';
  }

  @override
  String idWithBrackets(String id) {
    return '(ID: $id)';
  }

  @override
  String get buyCoffee => 'Acheter du café';

  @override
  String get sellOffline => 'Vendre hors ligne';

  @override
  String get changeProcessingState => 'Modifier l\'état de traitement/qualité';

  @override
  String get changeLocation => 'Changer l\'emplacement';

  @override
  String get selectQualityCriteria => 'Sélectionner les critères de qualité';

  @override
  String get selectProcessingState => 'Sélectionner l\'état de traitement';

  @override
  String pdfError(String error) {
    return 'Erreur PDF: $error';
  }

  @override
  String get errorSendingEmailWithError =>
      'Erreur lors de l\'envoi de l\'e-mail';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get resendEmail => 'Renvoyer l\'e-mail !';

  @override
  String get waitingForEmailVerification =>
      'En attente de vérification de l\'e-mail. Veuillez vérifier votre boîte de réception et confirmer votre e-mail.';

  @override
  String get emailVerification => 'Vérification de l\'e-mail';

  @override
  String get securityError => 'Erreur de sécurité';

  @override
  String get securityErrorMessage =>
      'Les paramètres de sécurité pour les signatures numériques n\'ont pas pu être générés. Veuillez réessayer plus tard et assurez-vous d\'avoir une connexion Internet.';

  @override
  String get closeApp => 'Fermer l\'application';

  @override
  String get activateAppFirstTime =>
      'Pour activer l\'application pour la première fois, veuillez vous connecter à Internet pour l\'authentification !';

  @override
  String get localizationConfigError =>
      'Erreur de configuration de localisation';

  @override
  String get localizationErrorCannotSend =>
      'Erreur de localisation - impossible d\'envoyer l\'e-mail de vérification';

  @override
  String get localizationErrorAppLocalizationsDelegateIsMissing =>
      'AppLocalizations.delegate manque dans main.dart\nconfiguration localizationsDelegates';

  @override
  String get poweredByOpenRAL => 'propulsé par openRAL de permarobotics';

  @override
  String get debugUploadingUserProfile =>
      'DEBUG : Téléchargement du profil utilisateur vers le cloud...';

  @override
  String get uidAlreadyExists =>
      'Cet identifiant existe déjà, veuillez en choisir un autre';

  @override
  String get selectItemToSell => 'Veuillez sélectionner un article à vendre';

  @override
  String get debugDeleteContainer => 'Supprimer le conteneur (Debug)';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageGerman => 'Allemand';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get languageFrench => 'Français';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get generateDDS => 'Générer DDS';

  @override
  String get ddsGenerationDemo =>
      'La génération DDS n\'est disponible qu\'en mode démo';

  @override
  String get sampleOperator => 'Opérateur exemple';

  @override
  String get sampleAddress => 'Adresse exemple';

  @override
  String get sampleEori => 'EORI exemple';

  @override
  String get sampleHsCode => 'Code HS exemple';

  @override
  String get sampleDescription => 'Description exemple';

  @override
  String get sampleTradeName => 'Nom commercial exemple';

  @override
  String get sampleScientificName => 'Nom scientifique exemple';

  @override
  String get sampleQuantity => 'Quantité exemple';

  @override
  String get sampleCountry => 'Pays exemple';

  @override
  String get sampleName => 'Nom exemple';

  @override
  String get sampleFunction => 'Fonction exemple';

  @override
  String get scanQRCode => 'Scanner le code QR';

  @override
  String get errorLabel => 'Erreur';

  @override
  String get welcomeToApp => 'Bienvenue sur TraceFoodChain';

  @override
  String get signInMessage =>
      'Veuillez vous connecter ou vous inscrire pour assurer la sécurité et l\'intégrité de notre système de traçabilité alimentaire.';

  @override
  String get password => 'Mot de passe';

  @override
  String get pleaseEnterEmail => 'Veuillez entrer votre e-mail';

  @override
  String get pleaseEnterPassword => 'Veuillez entrer votre mot de passe';

  @override
  String get signInSignUp => 'Se connecter / S\'inscrire';

  @override
  String get helpButtonTooltip => 'Ouvrir l\'aide';

  @override
  String get errorOpeningUrl => 'Impossible d\'ouvrir la page d\'aide';

  @override
  String get weakPasswordError => 'Le mot de passe fourni est trop faible.';

  @override
  String get emailAlreadyInUseError => 'Un compte existe déjà avec cet e-mail.';

  @override
  String get invalidEmailError => 'L\'adresse e-mail n\'est pas valide.';

  @override
  String get userDisabledError => 'Cet utilisateur a été désactivé.';

  @override
  String get wrongPasswordError =>
      'Mot de passe incorrect pour cet utilisateur.';

  @override
  String get undefinedError => 'Une erreur indéfinie s\'est produite.';

  @override
  String get error => 'Erreur';

  @override
  String get aggregateItems => 'Agréger les articles';

  @override
  String get addNewEmptyItem => 'Ajouter un nouvel article vide';

  @override
  String get selectBuyCoffeeOption => 'Sélectionner l\'option d\'achat de café';

  @override
  String get selectSellCoffeeOption =>
      'Sélectionner l\'option de vente de café';

  @override
  String get deviceToCloud => 'Appareil vers cloud';

  @override
  String get deviceToDevice => 'Appareil à appareil';

  @override
  String get ciatFirstSale => 'Première vente CIAT';

  @override
  String get buyCoffeeDeviceToDevice => 'Acheter du café (appareil à appareil)';

  @override
  String get scanSelectFutureContainer =>
      'Scanner/Sélectionner le futur conteneur';

  @override
  String get scanContainerInstructions =>
      'Utilisez le QR-Code/NFC ou sélectionnez manuellement pour spécifier où le café sera stocké.';

  @override
  String get presentInfoToSeller => 'Présenter les informations au vendeur';

  @override
  String get presentInfoToSellerInstructions =>
      'Montrez le code QR ou le tag NFC au vendeur pour initier la transaction.';

  @override
  String get receiveDataFromSeller => 'Recevoir les données du vendeur';

  @override
  String get receiveDataFromSellerInstructions =>
      'Scannez le code QR ou le tag NFC de l\'appareil du vendeur pour finaliser la transaction.';

  @override
  String get present => 'PRÉSENTER';

  @override
  String get receive => 'RECEVOIR';

  @override
  String get back => 'RETOUR';

  @override
  String get next => 'SUIVANT';

  @override
  String get buyCoffeeCiatFirstSale => 'Acheter du café (Première vente CIAT)';

  @override
  String get scanSellerTag => 'Scanner l\'étiquette fournie par le vendeur';

  @override
  String get scanSellerTagInstructions =>
      'Utilisez le code QR ou NFC du vendeur pour spécifier le café que vous allez acheter.';

  @override
  String get enterCoffeeInfo => 'Saisir les informations du café';

  @override
  String get enterCoffeeInfoInstructions =>
      'Fournissez les détails sur le café acheté.';

  @override
  String get scanReceivingContainer =>
      'Scanner l\'étiquette du conteneur de réception (sac, entrepôt, bâtiment, camion...)';

  @override
  String get scanReceivingContainerInstructions =>
      'Précisez où le café sera transféré.';

  @override
  String get coffeeInformation => 'Informations sur le Café';

  @override
  String get countryOfOrigin => 'Pays d\'origine';

  @override
  String get selectCountry => 'Sélectionner le pays';

  @override
  String get selectSpecies => 'Sélectionner l\'espèce';

  @override
  String get enterQuantity => 'Saisir la quantité';

  @override
  String get start => 'DÉMARRER!';

  @override
  String get scan => 'SCANNER';

  @override
  String get species => 'Espèce';

  @override
  String get processingState => 'État de traitement';

  @override
  String get qualityReductionCriteria => 'Critères de réduction de qualité';

  @override
  String get sellCoffeeDeviceToDevice => 'Vendre du café (appareil à appareil)';

  @override
  String get scanBuyerInfo => 'Scanner les informations de l\'acheteur';

  @override
  String get scanBuyerInfoInstructions =>
      'Scannez le code QR ou le tag NFC de l\'acheteur pour initier la transaction.';

  @override
  String get presentInfoToBuyer => 'Présenter les informations à l\'acheteur';

  @override
  String get presentInfoToBuyerInstructions =>
      'Montrez le code QR ou le tag NFC à l\'acheteur pour finaliser la transaction.';

  @override
  String get selectFromDatabase => 'Sélectionner depuis la base de données';

  @override
  String get notSynced => 'Non synchronisé avec le cloud';

  @override
  String get synced => 'Synchronisé avec le cloud';

  @override
  String get inbox => 'Boîte de réception';

  @override
  String get sendFeedback => 'Envoyer un Retour';

  @override
  String get fillInReminder => 'Veuillez remplir correctement tous les champs';

  @override
  String get manual => 'Saisie manuelle';

  @override
  String get selectCountryFirst => 'Veuillez d\'abord sélectionner un pays !';

  @override
  String get inputOfAdditionalInformation =>
      'La saisie d\'informations supplémentaires est obligatoire !';

  @override
  String get provideValidContainer =>
      'Veuillez fournir une étiquette valide du conteneur de réception.';

  @override
  String get buttonNext => 'SUIVANT';

  @override
  String get buttonScan => 'SCANNER !';

  @override
  String get buttonStart => 'DÉMARRER !';

  @override
  String get buttonBack => 'RETOUR';

  @override
  String get locationPermissionsDenied =>
      'Les permissions de localisation sont refusées';

  @override
  String get locationPermissionsPermanentlyDenied =>
      'Les permissions de localisation sont refusées de façon permanente';

  @override
  String get errorSyncToCloud =>
      'Erreur lors de la synchronisation des données vers le cloud';

  @override
  String get errorBadRequest => 'Erreur serveur : Mauvaise requête';

  @override
  String get errorMergeConflict =>
      'Erreur du serveur : Conflit de fusion - Les données existent dans différentes versions';

  @override
  String get errorServiceUnavailable =>
      'Erreur du serveur : Service indisponible';

  @override
  String get errorUnauthorized => 'Erreur serveur : Non autorisé';

  @override
  String get errorForbidden => 'Erreur serveur : Interdit';

  @override
  String get errorNotFound => 'Erreur serveur : Introuvable';

  @override
  String get errorInternalServerError => 'Erreur serveur : Erreur interne';

  @override
  String get errorGatewayTimeout =>
      'Erreur serveur : Délai d\'attente de la passerelle';

  @override
  String get errorUnknown => 'Erreur inconnue';

  @override
  String get errorNoCloudConnectionProperties =>
      'Aucune propriété de connexion au cloud trouvée';

  @override
  String get syncToCloudSuccessful => 'Synchronisation vers le cloud réussie';

  @override
  String get testModeActive => 'Mode test activé';

  @override
  String get dataMode => 'Mode de données';

  @override
  String get testMode => 'Mode test';

  @override
  String get realMode => 'Mode de production';

  @override
  String get nologoutpossible =>
      'Déconnexion possible uniquement lorsqu\'une connexion Internet est établie';

  @override
  String get manuallySyncingWith => 'Synchronisation manuelle avec';

  @override
  String get syncingWith => 'Synchronisation avec';

  @override
  String get syncCheckingLocalData => 'Vérification des données locales';

  @override
  String get syncInProgress => 'Synchronisation en cours...';

  @override
  String get newKeypairNeeded =>
      'Aucune clé privée trouvée - génération d\'une nouvelle paire de clés...';

  @override
  String get failedToInitializeKeyManagement =>
      'ATTENTION : Échec de l\'initialisation de la gestion des clés !';

  @override
  String get newUserProfileNeeded =>
      'Profil utilisateur non trouvé dans la base de données locale - création d\'un nouveau...';

  @override
  String get coffeeIsBought => 'Le café est acheté';

  @override
  String get coffeeIsSold => 'Le café est vendu';

  @override
  String get generatingItem => 'Génération de l\'article...';

  @override
  String get processing => 'Traitement des données...';

  @override
  String get setItemName => 'Définir le nom';

  @override
  String get unnamedObject => 'Objet sans nom';

  @override
  String get capacity => 'Capacité';

  @override
  String get freeCapacity => 'Capacité libre';

  @override
  String get selectContainerForItems =>
      'Sélectionner conteneurs\npour les articles';

  @override
  String get selectContainer => 'Sélectionner un conteneur';

  @override
  String get enterUIDhere => 'Entrez l\'UID ici';

  @override
  String get excelFileDownloaded => 'Fichier Excel téléchargé';

  @override
  String get excelFileSavedAt => 'Fichier Excel enregistré à';

  @override
  String get failedToGenerateExcelFile =>
      'Échec de la génération du fichier Excel';

  @override
  String get downloadGeoJSON => 'Télécharger GeoJSON';

  @override
  String get downloadKML => 'Télécharger KML';

  @override
  String get copyGeoId => 'Copier le Geo ID';

  @override
  String get fieldCoordinatesDownloaded => 'Coordonnées du champ téléchargées';

  @override
  String get noCoordinatesAvailable =>
      'Aucune coordonnée disponible pour ce champ';

  @override
  String get editEntry => 'Modifier';

  @override
  String get editFarmerTitle => 'Modifier agriculteur';

  @override
  String get editFarmTitle => 'Modifier la ferme';

  @override
  String get changesSaved => 'Modifications enregistrées avec succès';

  @override
  String get editWindowExpired => 'Fenêtre de modification expirée (24 h)';

  @override
  String within24hEdit(int hours) {
    return 'Modifiable encore $hours heures';
  }

  @override
  String get exportUsersCsv => 'Exporter en CSV';

  @override
  String get noUsersToExport => 'Aucun utilisateur à exporter';

  @override
  String usersExportedCsv(int count) {
    return '$count utilisateurs exportés';
  }

  @override
  String get errorExportingUsers =>
      'Erreur lors de l\'exportation des utilisateurs';

  @override
  String get exportToExcel => 'Exporter vers Excel';

  @override
  String get resetPasswordEmailSent =>
      'E-mail de réinitialisation du mot de passe envoyé';

  @override
  String get forgotPasswordQuestion => 'Mot de passe oublié?';

  @override
  String get weightEquivalentGreenBeanKg =>
      'Équivalent en poids de café vert (kg)';

  @override
  String get login => 'Connexion';

  @override
  String get pleaseEnterEmailAndPassword =>
      'Veuillez saisir l\'e-mail et le mot de passe';

  @override
  String get loggingIn => 'Connexion en cours...';

  @override
  String get loginFailed => 'Échec de la connexion';

  @override
  String get gettingAuthorityToken => 'Obtention du jeton d\'autorité...';

  @override
  String get fieldRegistry => 'Registre des Champs';

  @override
  String get fieldRegistryTitle => 'Champs Enregistrés';

  @override
  String get fieldName => 'Nom de la parcelle';

  @override
  String get geoId => 'ID Géographique';

  @override
  String get area => 'Surface';

  @override
  String get registerNewFields => 'Enregistrer de Nouveaux Champs';

  @override
  String get uploadCsv => 'Télécharger CSV';

  @override
  String get fastUpload => 'Chargement Rapide';

  @override
  String get fastUploadTitle =>
      'Chargement Rapide – Enregistrement des champs en masse';

  @override
  String get fastUploadCsvSection => 'Fichier CSV / Excel';

  @override
  String get fastUploadPickCsv => 'Sélectionner fichier CSV / Excel';

  @override
  String get fastUploadActionSection => 'Action';

  @override
  String get fastUploadProcess => 'Traiter et envoyer';

  @override
  String get fastUploadProcessing => 'Traitement en cours…';

  @override
  String get fastUploadReset => 'Réinitialiser';

  @override
  String get fastUploadFormatHint => 'Formats pris en charge';

  @override
  String fastUploadSaveGeoIds(int count) {
    return 'Enregistrer GeoIDs ($count)';
  }

  @override
  String get fastUploadDryRun => 'Aperçu Dry-Run';

  @override
  String get fastUploadPersisting => 'Persistance en cours…';

  @override
  String get fastUploadPersistenceComplete => 'Persistance terminée';

  @override
  String fastUploadPersistToDb(int count) {
    return 'Persister en BD ($count)';
  }

  @override
  String get fastUploadFormatHintBody =>
      'Colonnes CSV:\nname, dni, polygon\n\nFormat polygone:\n[-88.36,14.79];\n[-88.37,14.79];...\n\nColonnes XLSX:\nsite, lat, lon, GeoID,\nassignedPersonName,\nMunicipality, Community,\nIntermediary, Buyer,\nproductiveCoffeeArea\nLastHarvestInHectares\n\nXLSX crée un pseudo-\npolygone depuis centroïde\n+ surface.';

  @override
  String get fuLogOpeningFilePicker => 'Ouverture du sélecteur de fichiers…';

  @override
  String get fuLogCancelled => 'Annulé – aucun fichier sélectionné.';

  @override
  String fuLogFileSelected(String name, String size) {
    return 'Fichier: $name  ($size)';
  }

  @override
  String get fuLogWebPlatform =>
      'Plateforme web détectée – lecture via stream…';

  @override
  String fuLogBytesReceived(String size) {
    return '$size octets reçus';
  }

  @override
  String get fuLogNativePlatform =>
      'Plateforme native détectée – lecture via fichier…';

  @override
  String fuLogBytesRead(String size) {
    return '$size octets lus';
  }

  @override
  String get fuLogCsvLoaded => 'CSV chargé avec succès';

  @override
  String fuLogTotalLines(int count) {
    return 'Total lignes : $count';
  }

  @override
  String fuLogTotalChars(int count) {
    return 'Total caractères: $count';
  }

  @override
  String get fuLogFirst120 => '120 premiers caractères:';

  @override
  String get fuLogCsvReady =>
      'CSV prêt. Cliquez sur \\\"Traiter et envoyer\\\".';

  @override
  String fuLogFileLoadError(String error) {
    return 'ERREUR chargement fichier: $error';
  }

  @override
  String get fuLogNoCsvLoaded =>
      'Aucun CSV chargé – veuillez d\'abord sélectionner un fichier.';

  @override
  String get fuLogUploadStarted => 'Chargement rapide démarré';

  @override
  String get fuLogStep1 => 'ÉTAPE 1: ANALYSER CSV';

  @override
  String get fuLogNoPolygons => 'Aucun polygone valide trouvé – abandon.';

  @override
  String fuLogPolygonsExtracted(int count) {
    return '$count polygone(s) extraits avec succès';
  }

  @override
  String fuLogFieldNamesCached(int count) {
    return 'Noms de champs enregistrés (pour corrélation): $count';
  }

  @override
  String get fuLogStep2 => 'ÉTAPE 2: CRÉER GEOJSON';

  @override
  String get fuLogFeatureCollectionCreated => 'FeatureCollection créée';

  @override
  String fuLogFeatures(int count) {
    return 'Features : $count';
  }

  @override
  String fuLogSize(String size) {
    return 'Taille   : $size';
  }

  @override
  String fuLogFeature0Points(int count) {
    return 'Feature 0: $count points de coordonnées';
  }

  @override
  String get fuLogStep3 => 'ÉTAPE 3: AUTHENTIFICATION';

  @override
  String get fuLogCredentialsMissing =>
      'Identifiants API manquants dans le fichier .env!';

  @override
  String fuLogCredentialsNeeded(String key) {
    return 'Requis: $key';
  }

  @override
  String fuLogEmail(String email) {
    return 'E-mail: $email';
  }

  @override
  String get fuLogConnecting => 'Connexion au AgStack User Registry…';

  @override
  String get fuLogServiceInitialized => 'Service initialisé';

  @override
  String get fuLogLoginFailed =>
      'Connexion échouée – vérifiez les identifiants.';

  @override
  String get fuLogLoginSuccess => 'Connexion réussie';

  @override
  String fuLogTokenPreview(String preview) {
    return 'Token Bearer (20 premiers chars): $preview…';
  }

  @override
  String get fuLogStep4 => 'ÉTAPE 4: ENVOI (MULTIPART)';

  @override
  String get fuLogSendingMultipart => 'Envoi multipart/form-data…';

  @override
  String fuLogPolygonCount(int count) {
    return 'Polygones : $count';
  }

  @override
  String fuLogTimeout(String label, int seconds, int count) {
    return 'Timeout  : $label  (${seconds}s = $count × 2s + 60s buffer)';
  }

  @override
  String get fuLogWaitingForServer => 'En attente de la réponse du serveur…';

  @override
  String get fuLogStep5 => 'ÉTAPE 5: RÉPONSE DU SERVEUR';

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
    return 'Taille réponse: $size';
  }

  @override
  String fuLogUploadSuccess(int code) {
    return 'Envoi réussi (HTTP $code)';
  }

  @override
  String fuLogServerError(int code) {
    return 'Erreur serveur (HTTP $code)';
  }

  @override
  String get fuLogLoggedOut => 'Déconnecté du User Registry';

  @override
  String get fuLogLogoutFailed => 'Déconnexion échouée (ignorée)';

  @override
  String fuLogException(String error) {
    return 'EXCEPTION: $error';
  }

  @override
  String get fuLogProcessDone => 'Processus terminé';

  @override
  String fuLogSavingGeoIds(int count, String filename) {
    return 'Enregistrement de $count GeoIDs sous \\\"$filename\\\"…';
  }

  @override
  String fuLogGeoIdsSaved(String filename) {
    return 'Fichier enregistré/téléchargé: $filename';
  }

  @override
  String fuLogSaveError(String error) {
    return 'Erreur lors de l\'enregistrement: $error';
  }

  @override
  String get fuLogRawPreview => 'RÉPONSE JSON (APERÇU RAW)';

  @override
  String get fuLogDetailedAnalysis => 'ANALYSE DÉTAILLÉE DES RÉSULTATS';

  @override
  String get fuLogNotJsonObject =>
      'La réponse n\'est pas un objet JSON – affichage brut:';

  @override
  String fuLogServerMessage(String msg) {
    return 'Message du serveur: $msg';
  }

  @override
  String get fuLogNoResultsArray =>
      'Pas de tableau \\\"results\\\" dans la réponse.';

  @override
  String get fuLogFullResponse => 'Réponse complète (formatée):';

  @override
  String fuLogTotalResults(int count) {
    return 'Résultats totaux: $count';
  }

  @override
  String fuLogEntryNotObject(int index, String value) {
    return 'Entrée $index n\'est pas un objet: $value';
  }

  @override
  String get fuLogStatusNew => '✅ NOUVELLEMENT ENREGISTRÉ';

  @override
  String get fuLogStatusExisting => 'ℹ️  DÉJÀ EXISTANT';

  @override
  String fuLogStatusError(String status) {
    return '❌ ERREUR ($status)';
  }

  @override
  String fuLogGeoIdSource(String id, String src) {
    return 'Geo-ID  : $id  (champ: $src)';
  }

  @override
  String get fuLogGeoIdMissing => 'Geo-ID  : (non disponible)';

  @override
  String fuLogApiMessage(String msg) {
    return 'Message : $msg';
  }

  @override
  String fuLogCoordPoints(int count) {
    return 'Points  : $count points de coordonnées dans le polygone';
  }

  @override
  String get fuLogSummary => 'RÉSUMÉ';

  @override
  String fuLogSummaryTotal(int count) {
    return 'Total                   : $count';
  }

  @override
  String fuLogSummaryNew(int count) {
    return '✅ Nouveaux enregistrés  : $count';
  }

  @override
  String fuLogSummaryExisting(int count) {
    return 'ℹ️  Déjà existants         : $count';
  }

  @override
  String fuLogSummaryErrors(int count) {
    return '❌ Erreurs               : $count';
  }

  @override
  String get fuLogErrorDetails => 'Détails des erreurs:';

  @override
  String fuLogGeoIdsReadyForExport(int count) {
    return '$count GeoIDs prêts à l\'export';
  }

  @override
  String get fuLogClickSaveButton =>
      '→ Cliquer sur \\\"Enregistrer GeoIDs\\\" dans le panneau gauche';

  @override
  String fuLogParseError(String error) {
    return 'Erreur d\'analyse de la réponse: $error';
  }

  @override
  String get fuLogRawText => 'Texte brut de la réponse:';

  @override
  String fuLogDelimiterDetected(String delimiter, int semicolons, int commas) {
    return 'Délimiteur détecté: \\\"$delimiter\\\" ($semicolons points-virgules vs. $commas virgules hors guillemets)';
  }

  @override
  String get fuLogEolWindows => 'Fin de ligne: Windows (\\r\\n)';

  @override
  String get fuLogEolMac => 'Fin de ligne: Mac OS Classic (\\r)';

  @override
  String get fuLogEolUnix => 'Fin de ligne: Unix/macOS (\\n)';

  @override
  String fuLogParsedRows(int count) {
    return 'Lignes analysées: $count (incl. en-tête)';
  }

  @override
  String get fuLogNoCsvDataRows =>
      'Le CSV ne contient pas de lignes de données';

  @override
  String fuLogHeaderColumns(String cols) {
    return 'Colonnes d\'en-tête: $cols';
  }

  @override
  String get fuLogNoPolygonColumn =>
      'Aucune colonne \\\"polygon\\\"/\\\"coordinates\\\"/\\\"koordinaten\\\" trouvée';

  @override
  String fuLogAvailableColumns(String cols) {
    return 'Colonnes disponibles: $cols';
  }

  @override
  String fuLogPolygonColumn(int index, String name) {
    return 'Colonne polygone  : index $index (nom: \\\"$name\\\")';
  }

  @override
  String fuLogNameColumn(int index, String name) {
    return 'Colonne nom       : index $index (nom: \\\"$name\\\")';
  }

  @override
  String get fuLogNoNameColumn =>
      'Colonne nom       : non trouvée – nom généré sera utilisé';

  @override
  String fuLogRowTooShort(int row, int count, int need) {
    return 'Ligne $row: seulement $count colonnes (besoin > $need) → ignorée';
  }

  @override
  String fuLogEmptyCoords(int row, String name) {
    return 'Ligne $row \\\"$name\\\": cellule de coordonnées vide → ignorée';
  }

  @override
  String fuLogTooFewPoints(int row, String name) {
    return 'Ligne $row \\\"$name\\\": moins de 4 points de polygone → ignorée';
  }

  @override
  String fuLogRowParsed(int row, String name, int count) {
    return '✔ Ligne $row  \\\"$name\\\"  →  $count points';
  }

  @override
  String fuLogSkipped(int count) {
    return '$count ligne(s) ignorée(s)';
  }

  @override
  String fuLogParseSummary(int features, int skipped) {
    return 'Analysés avec succès: $features features, ignorés: $skipped';
  }

  @override
  String get fuLogEncodingUtf8 => 'Encodage: UTF-8';

  @override
  String get fuLogEncodingLatin1 => 'Encodage: Latin-1 (ISO-8859-1)';

  @override
  String get fuLogEncodingFallback =>
      'Encodage: UTF-8 (allow malformed – fallback)';

  @override
  String fuLogPersistHeader(int count) {
    return 'PERSISTANCE EN BASE DE DONNÉES ($count champs)';
  }

  @override
  String get fuLogPersistSubtitle =>
      'S\'exécute en arrière-plan – résultats en cours de sauvegarde en BD';

  @override
  String fuLogDryRunHeader(int count) {
    return '🔍 APERÇU DRY-RUN ($count champs) – AUCUN CHANGEMENT EN BD';
  }

  @override
  String get fuLogDryRunSubtitle =>
      'Montre ce qui serait persisté. Aucune interaction avec la base de données.';

  @override
  String get fuLogDryRunWouldCreate =>
      '   🔍 [DRY-RUN] Créerait via generateDigitalSibling';

  @override
  String fuLogDryRunName(String name) {
    return '      Nom         : $name';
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
    return '      Coordonnées : $count points (premier: $first)';
  }

  @override
  String fuLogDryRunQuerying(String geoId) {
    return '   🔍 [DRY-RUN] Requête Firebase pour GeoID: $geoId';
  }

  @override
  String get fuLogDryRunNotFound =>
      '      Résultat BD : ⚠️  Aucune entrée trouvée';

  @override
  String get fuLogDryRunWouldCreateNew =>
      '      Action      : → créerait via generateDigitalSibling';

  @override
  String get fuLogDryRunFound => '      Résultat BD : ✅ Entrée trouvée';

  @override
  String fuLogDryRunDbName(String name) {
    return '      Nom BD      : $name';
  }

  @override
  String fuLogDryRunFlags(String b, String d, String o) {
    return '      hasBoundaries: $b  |  hasStartDate: $d  |  hasOwner: $o';
  }

  @override
  String get fuLogDryRunNoChange =>
      '      Action      : ℹ️  Aucun changement nécessaire';

  @override
  String fuLogDryRunActions(String actions) {
    return '      Action      : → $actions';
  }

  @override
  String fuLogDryRunAddOwner(String uid) {
    return 'Ajouter owner ($uid)';
  }

  @override
  String get fuLogDryRunSetBoundaries => 'Définir boundaries';

  @override
  String get fuLogDryRunSetStartDate => 'Définir existenceStarts';

  @override
  String fuLogDryRunSetName(String name) {
    return 'Nom → $name';
  }

  @override
  String fuLogPersistedNew(String geoId) {
    return '   ✅ Créé  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedUpdated(String geoId) {
    return '   ✅ Mis à jour  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedAlreadyFull(String geoId) {
    return '   ℹ️  Déjà complet  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedNewFromExisting(String geoId) {
    return '   ✅ Créé (déjà enregistré à l\'API)  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistError(String error) {
    return '   ❌ Erreur: $error';
  }

  @override
  String get fuLogPersistDone => 'PERSISTANCE TERMINÉE';

  @override
  String fuLogPersistSummaryNew(int count) {
    return '   ✅ Créés        : $count';
  }

  @override
  String fuLogPersistSummaryUpdated(int count) {
    return '   ✅ Mis à jour   : $count';
  }

  @override
  String get fuLogDryRunDone => 'DRY-RUN TERMINÉ – rien n\'a été écrit';

  @override
  String fuLogDryRunSummaryNew(int count) {
    return '   🔍 Créerait   : $count';
  }

  @override
  String fuLogDryRunSummaryUpdated(int count) {
    return '   🔍 Mettrait à jour: $count';
  }

  @override
  String fuLogPersistSummaryErrors(int count) {
    return '   ❌ Erreurs      : $count';
  }

  @override
  String get selectCsvFile => 'Sélectionner Fichier CSV';

  @override
  String get csvUploadSuccess => 'CSV téléchargé avec succès';

  @override
  String get csvUploadError => 'Erreur lors du téléchargement CSV';

  @override
  String get registering => 'Enregistrement...';

  @override
  String get registrationComplete => 'Enregistrement terminé';

  @override
  String get registrationError => 'Erreur d\'enregistrement';

  @override
  String get fieldAlreadyExists => 'Le champ existe déjà';

  @override
  String get noFieldsRegistered => 'Aucun champ enregistré';

  @override
  String get csvFormatInfo => 'Format CSV: Nom, Description, Coordonnées';

  @override
  String get invalidCsvFormat => 'Format CSV invalide';

  @override
  String get fieldRegisteredSuccessfully => 'Champ enregistré avec succès';

  @override
  String get progressStep1InitializingServices =>
      'Étape 1: Initialisation des services...';

  @override
  String get progressStep1UserRegistryLogin =>
      'Étape 1: Connexion au User Registry...';

  @override
  String get progressStep2RegisteringField =>
      'Étape 2: Enregistrement du champ avec Asset Registry...';

  @override
  String get progressStep2FieldRegisteredSuccessfully =>
      'Étape 2: Champ enregistré avec succès, extraction du GeoID...';

  @override
  String get progressStep2FieldAlreadyExists =>
      'Étape 2: Le champ existe déjà, extraction du GeoID...';

  @override
  String progressStep3CheckingCentralDatabase(String geoId) {
    return 'Étape 3: Vérification de la base de données centrale (GeoID: $geoId)...';
  }

  @override
  String get progressStep3FieldNotFoundInCentralDb =>
      'Étape 3: Champ non trouvé dans la base de données centrale - procédure d\'enregistrement local...';

  @override
  String get processingCsvFile => 'Traitement du fichier CSV...';

  @override
  String get fieldRegistrationInProgress =>
      'Enregistrement du champ en cours...';

  @override
  String fieldXOfTotal(String current, String total) {
    return 'Champ $current de $total';
  }

  @override
  String get loadingConnectingCloud =>
      'Connexion à la base de données cloud...';

  @override
  String loadingProcessingFields(String count) {
    return '$count champs reçus, traitement des données...';
  }

  @override
  String loadingFieldDetailsProgress(
      String current, String total, String name) {
    return 'Chargement des détails: $current / $total – $name';
  }

  @override
  String get loadingSortingFields => 'Tri des champs par date...';

  @override
  String currentField(String fieldName) {
    return 'Champ actuel: $fieldName';
  }

  @override
  String fieldRegistrationSuccessMessage(String fieldName) {
    return '✅ Champ \"$fieldName\" enregistré avec succès!';
  }

  @override
  String fieldRegistrationErrorMessage(String fieldName, String error) {
    return '❌ Erreur avec \"$fieldName\": $error';
  }

  @override
  String fieldAlreadyExistsGeoIdExtracted(String geoId) {
    return '✅ Le champ existe déjà - GeoID extrait avec succès : $geoId';
  }

  @override
  String fieldAlreadyExistsGeoIdFailed(String error) {
    return '⚠️ Le champ existe déjà - Échec de l\'extraction de la GeoID : $error';
  }

  @override
  String get fieldNameDiscrepancyTitle => 'Divergence de nom de champ';

  @override
  String fieldNameDiscrepancyMessage(String existingName, String newName) {
    return 'La GeoID existe déjà dans la base de données sous le nom \"$existingName\", mais est importée sous \"$newName\". Quel nom doit être utilisé ?';
  }

  @override
  String fieldNameDiscrepancyKeepExisting(String existingName) {
    return 'Garder existant ($existingName)';
  }

  @override
  String fieldNameDiscrepancyUseNew(String newName) {
    return 'Utiliser le nouveau ($newName)';
  }

  @override
  String get fieldNameDiscrepancyCancel => 'Annuler l\'importation';

  @override
  String fieldRegistrationNewGeoIdExtracted(String geoId) {
    return '✅ Nouveau champ enregistré - GeoID extrait avec succès : $geoId';
  }

  @override
  String fieldRegistrationNewGeoIdFailed(String error) {
    return '⚠️ Nouveau champ enregistré - Échec de l\'extraction de la GeoID : $error';
  }

  @override
  String get csvProcessingComplete => 'Traitement CSV Terminé';

  @override
  String get fieldsSuccessfullyRegistered => 'champs enregistrés avec succès';

  @override
  String get fieldsAlreadyExisted => 'champs existaient déjà';

  @override
  String get fieldsWithErrors => 'champs avec des erreurs';

  @override
  String get unnamedField => 'Champ Sans Nom';

  @override
  String get unknown => 'Inconnu';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String daysAgo(String days) {
    return 'il y a $days jours';
  }

  @override
  String weeksAgo(String weeks, String plural) {
    return 'il y a $weeks semaine$plural';
  }

  @override
  String monthsAgo(String months, String plural) {
    return 'il y a $months mois';
  }

  @override
  String yearsAgo(String years, String plural) {
    return 'il y a $years an$plural';
  }

  @override
  String get allFields => 'Tous les Champs';

  @override
  String get registeredToday => 'Enregistrés Aujourd\'hui';

  @override
  String get lastWeek => 'Semaine Dernière';

  @override
  String get lastMonth => 'Mois Dernier';

  @override
  String get lastYear => 'Année Dernière';

  @override
  String get filterByRegistrationDate => 'Filtrer par date d\'enregistrement';

  @override
  String get registrationErrors => 'Erreurs d\'Enregistrement';

  @override
  String get noFieldsForSelectedTimeframe =>
      'Aucun champ pour la période sélectionnée';

  @override
  String get searchFields => 'Rechercher des champs...';

  @override
  String noFieldsForSearch(String query) {
    return 'Aucun champ trouvé pour \"$query\"';
  }

  @override
  String get loadMore => 'Charger plus';

  @override
  String get loadAll => 'Tout charger';

  @override
  String get loadAllFieldsTitle => 'Charger tous les champs';

  @override
  String get loadAllFieldsWarning =>
      'Le chargement de tous les champs de la période sélectionnée peut prendre très longtemps (plusieurs minutes). Voulez-vous continuer?';

  @override
  String registeredOn(String date) {
    return 'Enregistré le';
  }

  @override
  String fieldsCountSorted(String count, String total, String totalSingular) {
    String _temp0 = intl.Intl.selectLogic(
      totalSingular,
      {
        '1': 'champ',
        'other': 'champs',
      },
    );
    return '$count sur $total $_temp0 (triés par date)';
  }

  @override
  String csvLineError(String line, String error) {
    return 'Ligne $line : $error';
  }

  @override
  String csvLineNameCoordinatesRequired(String line) {
    return 'Ligne $line : Nom et coordonnées sont requis';
  }

  @override
  String csvLineRegistrationError(String line, String error) {
    return 'Ligne $line : Erreur d\'enregistrement - $error';
  }

  @override
  String get registeredOnLabel => 'Enregistré le';

  @override
  String get specificDateLabel => 'Date spécifique';

  @override
  String get archiveContainer => 'Archiver le Conteneur';

  @override
  String get containerSuccessfullyArchived =>
      'Le conteneur a été archivé avec succès.';

  @override
  String get showArchivedContainers => 'Afficher aussi les conteneurs archivés';

  @override
  String get archivedContainersVisible =>
      'Les conteneurs archivés sont affichés';

  @override
  String get archivedContainersHidden => 'Les conteneurs archivés sont masqués';

  @override
  String get searchContainers => 'Rechercher des conteneurs...';

  @override
  String get sort => 'Trier';

  @override
  String get sortByNameAsc => 'Nom (A-Z)';

  @override
  String get sortByNameDesc => 'Nom (Z-A)';

  @override
  String get sortByIdAsc => 'ID (croissant)';

  @override
  String get sortByIdDesc => 'ID (décroissant)';

  @override
  String get sortByDateAsc => 'Date (plus anciens d\'abord)';

  @override
  String get sortByDateDesc => 'Date (plus récents d\'abord)';

  @override
  String noSearchResults(Object searchTerm) {
    return 'Aucun conteneur trouvé correspondant à \"$searchTerm\"';
  }

  @override
  String get profileSetup => 'Compléter le profil';

  @override
  String get welcomeCompleteProfile => 'Bienvenue ! Complétez votre profil';

  @override
  String get profileSetupDescription =>
      'Veuillez fournir quelques informations supplémentaires pour compléter votre profil.';

  @override
  String get profilePicture => 'Photo de profil';

  @override
  String get tapToAddPhoto => 'Appuyez ici pour ajouter une photo';

  @override
  String get personalInformation => 'Informations personnelles';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom de famille';

  @override
  String get nationality => 'Nationalité';

  @override
  String get role => 'Rôle';

  @override
  String get pleaseEnterFirstName => 'Veuillez entrer votre prénom';

  @override
  String get pleaseEnterLastName => 'Veuillez entrer votre nom de famille';

  @override
  String get pleaseSelectRole => 'Veuillez sélectionner un rôle';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get completeProfile => 'Compléter le profil';

  @override
  String get skipForNow => 'Ignorer pour l\'instant';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get userProfile => 'Profil utilisateur';

  @override
  String get viewAndEditProfile => 'Voir et modifier le profil';

  @override
  String get editProfile => 'Éditer le profil';

  @override
  String get roleAndLocation => 'Rôle et localisation';

  @override
  String get notSpecified => 'Non spécifié';

  @override
  String get yourAssignedRole => 'Votre rôle assigné';

  @override
  String get roleRequestedWaitingApproval =>
      'Rôle demandé - en attente d\'approbation admin';

  @override
  String get rolesLoading => 'Chargement des rôles...';

  @override
  String get requestDesiredRole => 'Demander le rôle souhaité';

  @override
  String get roleRequestMustBeApproved =>
      'Votre demande de rôle doit être approuvée par un administrateur';

  @override
  String get cropImage => 'Recadrer l\'image';

  @override
  String get selectImageSource => 'Sélectionner la source de l\'image';

  @override
  String get fromCamera => 'Caméra';

  @override
  String get fromGallery => 'Galerie';

  @override
  String get imageUploadError =>
      'Erreur lors du téléchargement de l\'image. Veuillez réessayer.';

  @override
  String get uploadingFile => 'Téléchargement du fichier en cours...';

  @override
  String uploadProgress(String progress) {
    return '$progress% téléchargé';
  }

  @override
  String get uploadSuccess => 'Téléchargement réussi';

  @override
  String get uploadFailed => 'Échec du téléchargement. Veuillez réessayer.';

  @override
  String get uploadCanceled => 'Téléchargement annulé';

  @override
  String imageProcessingError(String error) {
    return 'Erreur lors du traitement de l\'image : $error';
  }

  @override
  String get pleaseSelectCountry => 'Veuillez sélectionner votre pays.';

  @override
  String profileSaveError(String error) {
    return 'Erreur lors de l\'enregistrement du profil : $error';
  }

  @override
  String get plotRegistrationNotPossible =>
      'L\'enregistrement de la parcelle n\'est pas possible';

  @override
  String get deviceHasNoGps =>
      'Cet appareil n\'a pas de GPS, veuillez utiliser un autre appareil';

  @override
  String get gpsDisabledMessage =>
      'Veuillez activer le GPS et permettre à cet appareil d\'accéder aux données GPS';

  @override
  String get enableGpsButton => 'Activer le GPS et les autorisations';

  @override
  String get openSettingsButton => 'Ouvrir les paramètres';

  @override
  String get registerFarmFarmer => 'Enregistrer Ferme/Agriculteur';

  @override
  String get registerFarm => 'Enregistrer Ferme';

  @override
  String get registerAdditionalFarm => 'Enregistrer une ferme supplémentaire';

  @override
  String get registerFarmer => 'Enregistrer Agriculteur';

  @override
  String get registerField => 'Enregistrer Parcelle';

  @override
  String get addFarmToFarmer => 'Ajouter une ferme';

  @override
  String get addFieldToFarm => 'Ajouter une parcelle';

  @override
  String get recordFieldBoundary => 'Enregistrer Limites de Parcelle';

  @override
  String get fieldMustBeLinkedToFarm => 'Le champ doit être lié à une ferme';

  @override
  String get noFarmsRegisteredYet => 'Aucune ferme enregistrée pour le moment';

  @override
  String get startRecording => 'Démarrer l\'enregistrement';

  @override
  String get stopRecording => 'Arrêter l\'enregistrement';

  @override
  String get addPoint => 'Ajouter un point';

  @override
  String pointsRecorded(int count) {
    return '$count points enregistrés';
  }

  @override
  String estimatedArea(String area) {
    return 'Surface estimée: $area ha';
  }

  @override
  String get qcPending => 'En attente d\'approbation';

  @override
  String get qcApproved => 'Approuvé';

  @override
  String get qcRejected => 'Rejeté';

  @override
  String get approveRegistration => 'Approuver';

  @override
  String get rejectRegistration => 'Rejeter';

  @override
  String get reviewRegistration => 'Examiner l\'enregistrement';

  @override
  String get reviewPendingRegistrations =>
      'Examiner les enregistrements en attente';

  @override
  String get farmerDetails => 'Détails de l\'agriculteur';

  @override
  String get farmDetails => 'Détails de la ferme';

  @override
  String get fieldDetails => 'Détails de la parcelle';

  @override
  String get nationalID => 'Carte d\'identité nationale';

  @override
  String get phoneNumber => 'Numéro de téléphone';

  @override
  String get fieldArea => 'Surface de la parcelle (ha)';

  @override
  String get polygonNotClosed => 'Le polygone n\'est pas fermé';

  @override
  String get minimumPointsRequired => 'Au moins 3 points requis';

  @override
  String get farmerInformation => 'Informations sur l\'agriculteur';

  @override
  String get farmInformation => 'Informations sur la ferme';

  @override
  String get fieldInformation => 'Informations sur la parcelle';

  @override
  String get reviewAllData => 'Examiner toutes les données';

  @override
  String get farmName => 'Nom de la ferme';

  @override
  String get farmNameRequired => 'Le nom de la ferme est obligatoire';

  @override
  String get farmAddress => 'Adresse de la ferme';

  @override
  String get addAnotherField => 'Ajouter une autre parcelle';

  @override
  String get completeRegistration => 'Terminer l\'enregistrement';

  @override
  String get registrationSuccessful => 'Enregistrement réussi';

  @override
  String get registrationFailed => 'Échec de l\'enregistrement';

  @override
  String get gpsRequired => 'Le GPS doit être activé pour l\'enregistrement';

  @override
  String get pleaseEnableGps => 'Veuillez activer le GPS pour continuer';

  @override
  String get waitingForGps => 'En attente du signal GPS...';

  @override
  String get recordingInProgress => 'Enregistrement en cours...';

  @override
  String get statusSavingFarmer =>
      'Enregistrement local des données de l\'agriculteur...';

  @override
  String get statusSavingFarm =>
      'Enregistrement local des données de la ferme...';

  @override
  String get statusSigningFarmer =>
      'Signature et synchronisation du dossier agriculteur...';

  @override
  String get statusSigningFarm =>
      'Signature et synchronisation du dossier ferme...';

  @override
  String get statusSigningImage =>
      'Signature et synchronisation du dossier image...';

  @override
  String statusUploadingPhoto(String photoName) {
    return 'Téléversement de la photo : $photoName';
  }

  @override
  String get statusSyncingCloud => 'Synchronisation avec le cloud...';

  @override
  String get statusSaved => 'Enregistré localement.';

  @override
  String get cancelRegistration => 'Quitter l\'enregistrement?';

  @override
  String get cancelRegistrationMessage =>
      'Voulez-vous quitter l\'enregistrement de champ?';

  @override
  String get continueRegistration => 'Continuer';

  @override
  String get saveAndExit => 'Enregistrer et Quitter';

  @override
  String get discardData => 'Abandonner';

  @override
  String get tapToAddPoint =>
      'Appuyez sur le bouton ou marchez pour ajouter des points';

  @override
  String minimumDistanceWarning(int meters) {
    return 'Point trop proche du point précédent (min ${meters}m)';
  }

  @override
  String get clearPolygon => 'Effacer le polygone';

  @override
  String get undoLastPoint => 'Annuler le dernier point';

  @override
  String get deletePoint => 'Supprimer le point?';

  @override
  String deletePointConfirmation(int index) {
    return 'Supprimer le point $index du polygone?';
  }

  @override
  String get delete => 'Supprimer';

  @override
  String get recordedPoints => 'Points Enregistrés:';

  @override
  String get current => 'Actuel';

  @override
  String get accuracy => 'Précision';

  @override
  String get closeAutomatically => 'Fermer automatiquement?';

  @override
  String get cityName => 'Village/Communaute';

  @override
  String get municipalityName => 'Municipalite';

  @override
  String get stateName => 'État/Département';

  @override
  String get noPendingRegistrations => 'Aucun enregistrement en attente';

  @override
  String get registrationApproved => 'Enregistrement approuvé';

  @override
  String get registrationRejected => 'Enregistrement rejeté';

  @override
  String get rejectionReason => 'Motif du rejet';

  @override
  String get approvalNotes => 'Notes d\'approbation';

  @override
  String assetRegistryRegistrationFailed(String error) {
    return 'L\'enregistrement initial dans Asset Registry a échoué lors de l\'appel de l\'API: $error';
  }

  @override
  String get assetRegistryWillBeAttempted =>
      'Note : Cette parcelle sera enregistrée dans Asset Registry pour obtenir un GeoID.';

  @override
  String fieldsCount(int count) {
    return '$count parcelle(s)';
  }

  @override
  String get registeredBy => 'Enregistré par';

  @override
  String get registrationDate => 'Date d\'enregistrement';

  @override
  String pendingCount(int count) {
    return '$count en attente';
  }

  @override
  String get todaysRegistrations => 'Enregistrements d\'aujourd\'hui';

  @override
  String get registrarDashboard => 'Tableau de bord de l\'enregistreur';

  @override
  String get welcome => 'Bienvenue';

  @override
  String get quickActions => 'Actions Rapides';

  @override
  String get todaysStatistics => 'Statistiques d\'aujourd\'hui';

  @override
  String get registered => 'Enregistré';

  @override
  String get verified => 'Vérifié';

  @override
  String get pending => 'En attente';

  @override
  String get continueOrStartNew => 'Continuer ou recommencer?';

  @override
  String get unfinishedFieldRecordings =>
      'Il y a des enregistrements de champs inachevés:';

  @override
  String get points => 'points';

  @override
  String get startNewField => 'Commencer nouveau champ';

  @override
  String get pinchToZoom => 'Pincez pour zoomer, appui long pour éditer';

  @override
  String get point => 'Point';

  @override
  String get optionalNotes =>
      'Notes facultatives (par ex., documents vérifiés, évaluation de qualité)';

  @override
  String get pleaseProvideReason => 'Veuillez fournir une raison pour le rejet';

  @override
  String get objectNotFound => 'Objet introuvable';

  @override
  String get invalidObjectData => 'Données d\'objet invalides';

  @override
  String get errorLoadingDetails => 'Erreur lors du chargement des détails';

  @override
  String get tapToEnlarge => 'Appuyez pour agrandir';

  @override
  String get tapToEnlargeMap => 'Appuyez pour agrandir la carte';

  @override
  String get nationalIDPhoto => 'Photo de Pièce d\'Identité';

  @override
  String get errorLoadingImage => 'Erreur lors du chargement de l\'image';

  @override
  String get unnamed => 'Sans nom';

  @override
  String get mapView => 'Vue de la Carte';

  @override
  String get mapTypeLabel => 'Type de Carte';

  @override
  String get mapTypeNormal => 'Standard';

  @override
  String get mapTypeSatellite => 'Satellite';

  @override
  String get mapTypeHybrid => 'Hybride';

  @override
  String get mapTypeTerrain => 'Relief';

  @override
  String get debugDeleteAllObjects =>
      'DEBUG: Supprimer Tous les Objets Affichés';

  @override
  String confirmDeleteAllObjects(int count) {
    return 'Êtes-vous sûr de vouloir supprimer tous les $count objets affichés ? Cette action ne peut pas être annulée !';
  }

  @override
  String objectsDeleted(int count) {
    return '$count objet(s) supprimé(s)';
  }

  @override
  String get errorDeleting => 'Erreur lors de la suppression';

  @override
  String get uidCopiedToClipboard => 'UID copié dans le presse-papiers';

  @override
  String get status => 'Statut';

  @override
  String get type => 'Type';

  @override
  String get created => 'Créé';

  @override
  String get all => 'Tous';

  @override
  String get farms => 'Fermes';

  @override
  String get farmers => 'Agriculteurs';

  @override
  String get fields => 'Champs';

  @override
  String get totalArea => 'Superficie Totale';

  @override
  String get owner => 'Propriétaire';

  @override
  String get country => 'Pays';

  @override
  String get polygonPoints => 'Points du Polygone';

  @override
  String get gpsQualityAverage => 'Qualité GPS (Moy.)';

  @override
  String get gpsQualityRange => 'Qualité GPS (Plage)';

  @override
  String get gpsQualityWarning =>
      'Mauvaise qualité GPS détectée (précision >10m)';

  @override
  String get qcShowMapView => 'Afficher tous les polygones sur une carte';

  @override
  String get qcShowListView => 'Afficher la liste';

  @override
  String get qcMapNoPolygons =>
      'Aucun polygone de parcelle dans la sélection actuelle';

  @override
  String qcMapVisibleCount(int visible, int total) {
    return '$visible des $total polygones dans la vue';
  }

  @override
  String qcMapCapped(int max) {
    return 'Seuls les $max les moins précis sont dessinés - zoomez pour le reste';
  }

  @override
  String get qcMapFitAll => 'Ajuster tous les polygones';

  @override
  String get qcMapWorstAccuracy => 'Pire précision GPS';

  @override
  String get gpsQualityUnknown => 'Pas de données de précision';

  @override
  String get gpsQualityManual => 'Corrigé manuellement';

  @override
  String get qcEditPolygon => 'Modifier le polygone';

  @override
  String get qcEditPolygonHint =>
      'Faites glisser un sommet pour le déplacer, touchez-le pour le supprimer ; touchez la surface ou un bord pour y ajouter un sommet.';

  @override
  String get qcEditPolygonUndo => 'Annuler';

  @override
  String get qcEditPolygonReset => 'Abandonner les modifications';

  @override
  String qcEditPolygonSummary(int moved, int added, int deleted) {
    return '$moved déplacés, $added ajoutés, $deleted supprimés';
  }

  @override
  String get qcEditPolygonNoChanges => 'Aucune modification à enregistrer';

  @override
  String get qcEditPolygonTapTooFar =>
      'Touchez plus près de la limite pour ajouter un sommet';

  @override
  String get qcEditPolygonSelfIntersect =>
      'Les bords se croisent. Vérifiez le polygone : un sommet accidentel réduit la surface au lieu de l\'augmenter.';

  @override
  String qcEditPolygonAreaBefore(String area) {
    return 'Avant la correction : $area ha';
  }

  @override
  String get qcEditPolygonSaveTitle =>
      'Enregistrer la modification du polygone ?';

  @override
  String qcEditPolygonSaveMessage(String area) {
    return 'La parcelle corrigée couvre $area ha. La modification est consignée dans l\'historique de l\'objet et signée numériquement.';
  }

  @override
  String get qcEditPolygonDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get qcEditPolygonDiscardMessage =>
      'Les corrections du polygone n\'ont pas été enregistrées et seront perdues.';

  @override
  String get qcDeleteCornerTitle => 'Supprimer le sommet ?';

  @override
  String qcDeleteCornerMessage(int index) {
    return 'Le sommet $index sera retiré du polygone.';
  }

  @override
  String get qcMinThreeCorners =>
      'Un polygone doit avoir au moins trois sommets';

  @override
  String get qcPolygonSaving =>
      'Enregistrement et signature de la modification...';

  @override
  String get qcPolygonSaved => 'Modification du polygone enregistrée';

  @override
  String get qcPolygonSaveFailed =>
      'Impossible d\'enregistrer la modification du polygone';

  @override
  String get gpsQualityLegend => 'Qualité GPS';

  @override
  String get gpsQualityExcellent => 'Excellente';

  @override
  String get gpsQualityGood => 'Bonne';

  @override
  String get gpsQualityMedium => 'Moyenne';

  @override
  String get gpsQualityPoor => 'Faible';

  @override
  String get takeIDPhoto => 'Prendre une Photo d\'Identité';

  @override
  String get retakeIDPhoto => 'Reprendre une Photo d\'Identité';

  @override
  String get farmID => 'ID de la Ferme';

  @override
  String get estimatedCoffeeAreaQuestion =>
      'Superficie estimée plantée en café';

  @override
  String get areaUnit => 'Unité';

  @override
  String get nationalIDPhotoRequired => 'Photo d\'identité nationale requise';

  @override
  String get idPhotoTaken => 'Photo d\'identité prise avec succès';

  @override
  String get placeIDCardInFrame => 'Placez la carte d\'identité dans le cadre';

  @override
  String get capture => 'Capturer';

  @override
  String get errorLoadingUserData =>
      'Erreur lors du chargement des données utilisateur. Veuillez vous déconnecter et vous reconnecter.';

  @override
  String get gpsSignalExcellent => 'Signal GPS: Excellent';

  @override
  String get gpsSignalGood => 'Signal GPS: Bon';

  @override
  String get gpsSignalPoor => 'Signal GPS: Faible';

  @override
  String get viewHistory => 'Voir l\'Historique';

  @override
  String get registrationHistory => 'Historique des Enregistrements';

  @override
  String get noRegistrationsFound => 'Aucun enregistrement trouvé';

  @override
  String get farm => 'Ferme';

  @override
  String get farmer => 'Agriculteur';

  @override
  String get field => 'Champ';

  @override
  String get consentFormPhoto => 'Photo du Formulaire de Consentement';

  @override
  String get dataUsageConsent => 'Consentement d\'Utilisation des Données';

  @override
  String get dataUsageConsentDetails =>
      'Veuillez prendre une photo du formulaire de consentement d\'utilisation des données signé';

  @override
  String get consentFormPhotoRequired =>
      'La photo du formulaire de consentement est requise';

  @override
  String get consentPhotoTaken =>
      'Photo du formulaire de consentement prise avec succès';

  @override
  String get takeConsentFormPhoto =>
      'Prendre une Photo du Formulaire de Consentement';

  @override
  String get retakeConsentFormPhoto =>
      'Reprendre une Photo du Formulaire de Consentement';

  @override
  String get consentFormPhoto2 =>
      'Photo du Formulaire de Consentement 2 (verso)';

  @override
  String get consentFormPhoto2Optional =>
      'Optionnel : Prenez une deuxième photo (ex. verso du formulaire)';

  @override
  String get takeConsentFormPhoto2 => 'Prendre la 2e Photo de Consentement';

  @override
  String get retakeConsentFormPhoto2 => 'Reprendre la 2e Photo de Consentement';

  @override
  String get consentPhoto2Taken =>
      'Deuxième photo de consentement prise avec succès';

  @override
  String get placeConsentFormInFrame =>
      'Placez le formulaire de consentement signé dans le cadre';

  @override
  String get fieldPhoto => 'Photo du Champ';

  @override
  String get takeFieldPhoto => 'Prendre une Photo du Champ';

  @override
  String get retakeFieldPhoto => 'Reprendre une Photo du Champ';

  @override
  String get fieldPhotoRequired =>
      'Une photo du champ est requise pour compléter l\'enregistrement';

  @override
  String get fieldPhotoTaken => 'Photo du champ prise avec succès';

  @override
  String get photoTaken => 'Photo prise avec succès';

  @override
  String get pleasePhotoField =>
      'Veuillez prendre une photo du champ avant de compléter l\'enregistrement';

  @override
  String get fieldPhotoNotInPolygon =>
      'La photo n\'a pas été prise dans le champ! Veuillez reprendre la photo à l\'intérieur des limites du champ (tolérance: 50m).';

  @override
  String get fieldPhotoInvalid => 'La position de la photo est INVALIDE!';

  @override
  String get areaUnitSetting => 'Unité de surface';

  @override
  String get areaUnitSettingSubtitle =>
      'Unité pour afficher la taille du champ';

  @override
  String get unitHectares => 'Hectares (ha)';

  @override
  String get unitManzanas => 'Manzanas (mz)';

  @override
  String get unitAcres => 'Acres (ac)';

  @override
  String get areaCompletionOverlayTitle => 'Surface calculée du champ';

  @override
  String get tapToSwitchUnit => 'Appuyez pour changer d\'unité';

  @override
  String get polygonPreviewTitle => 'Vérifier le polygone';

  @override
  String get polygonPreviewDescription =>
      'Le polygone capturé semble-t-il correct ? Sinon, vous pouvez recommencer la capture complète.';

  @override
  String get polygonPreviewConfirm => 'Semble correct';

  @override
  String get polygonPreviewRedo => 'Recapturer';

  @override
  String get noEmail => 'Aucun e-mail';

  @override
  String get noValidAdminRole => 'Aucun rôle d\'administrateur valide';

  @override
  String noPermissionForRole(String role) {
    return 'Aucune autorisation pour gérer le rôle : $role';
  }

  @override
  String get noValidUserRoleFound => 'Aucun rôle d\'utilisateur valide trouvé';

  @override
  String noPermissionForCurrentRole(String role) {
    return 'Aucune autorisation pour gérer le rôle actuel : $role';
  }

  @override
  String get onlySuperadminCanUpdateEmail =>
      'Seul SUPERADMIN peut ajouter des adresses e-mail';

  @override
  String get emailUpdateOnlineOnly =>
      'La mise à jour de l\'e-mail n\'est disponible qu\'en ligne';

  @override
  String get addEmailTitle => 'Ajouter un e-mail';

  @override
  String get emailRequired => 'L\'adresse e-mail est obligatoire';

  @override
  String emailSaved(String email) {
    return 'E-mail enregistré : $email';
  }

  @override
  String uidCopied(String uid) {
    return 'UID copié : $uid';
  }

  @override
  String errorChangingRole(String error) {
    return 'Erreur lors du changement de rôle : $error';
  }

  @override
  String errorLoadingUser(String error) {
    return 'Erreur lors du chargement de l\'utilisateur : $error';
  }

  @override
  String errorUpdatingEmail(String error) {
    return 'Erreur lors de la mise à jour de l\'e-mail : $error';
  }

  @override
  String noPermissionForUserManagementWithRole(String role) {
    return 'Aucune autorisation pour la gestion des utilisateurs. Votre rôle : $role';
  }

  @override
  String whispMissingGeoJsonWarning(String fields) {
    return 'Les champs suivants n\'ont pas de limite GeoJSON valide et seront ignorés dans l\'analyse de déforestation. Ils seront signalés dans le PDF : $fields';
  }

  @override
  String get whispNoGeoJsonLabel => 'Aucune donnée de limite disponible';

  @override
  String get whispAnalysisInProgress => 'Analyse du risque de déforestation…';

  @override
  String get ddsGeneratingPdf => 'Génération du PDF…';

  @override
  String get copy => 'Copier';

  @override
  String whispAnalysisError(String error) {
    return 'Échec de l\'analyse de déforestation : $error';
  }

  @override
  String get ihcafeDirectoryTitle => 'Répertoire des producteurs IHCafé';

  @override
  String get ihcafeNotAvailable =>
      'Pas encore disponible sur cet appareil. Téléchargez le fichier d’export IHCafé en étant en ligne (environ 33 Mo) et importez-le ici. Vous pourrez ensuite rechercher et sélectionner des producteurs entièrement hors ligne.';

  @override
  String get ihcafeProducersLabel => 'Producteurs';

  @override
  String get ihcafeDepartamentoLabel => 'Departamento';

  @override
  String get ihcafeProjectLabel => 'Projet';

  @override
  String get ihcafeExportedLabel => 'Exporté';

  @override
  String get ihcafeImportedLabel => 'Importé';

  @override
  String get ihcafeStoredSizeLabel => 'Taille stockée';

  @override
  String get ihcafeImportFile => 'Importer le fichier';

  @override
  String get ihcafeReplaceFile => 'Remplacer le fichier';

  @override
  String get ihcafeDeleteTitle => 'Supprimer le répertoire IHCafé ?';

  @override
  String get ihcafeDeleteBody =>
      'La liste des producteurs sera supprimée de cet appareil. Vous devrez la réimporter pour sélectionner des producteurs hors ligne.';

  @override
  String get ihcafeMissingTitle => 'Répertoire IHCafé manquant';

  @override
  String get ihcafeMissingBody =>
      'La liste des producteurs n’a pas encore été importée sur cet appareil. Importez-la une fois en étant en ligne, elle fonctionnera ensuite hors ligne.';

  @override
  String get ihcafeSelectProducerTitle => 'Sélectionner un producteur IHCafé';

  @override
  String get ihcafeSelectProducerButton =>
      'Sélectionner un producteur dans la liste IHCafé';

  @override
  String get ihcafeSearchLabel => 'Nom, identidad ou clave';

  @override
  String get ihcafeSearchHint => 'p. ex. JUAN PEREZ ou 0719-1993';

  @override
  String get ihcafeOnlyVigente => 'Seulement vigente';

  @override
  String get ihcafeTypeToSearch =>
      'Saisissez au moins deux caractères pour rechercher.';

  @override
  String get ihcafeNoProducerFound => 'Aucun producteur trouvé.';

  @override
  String ihcafeProducerCount(int count) {
    return '$count producteurs';
  }

  @override
  String get ihcafeWhichFincaTitle => 'Quelle finca ?';

  @override
  String ihcafeWhichFincaBody(String name, int count) {
    return '$name a $count fincas chez IHCafé. Choisissez celle qui correspond à cette ferme - son finca_id est enregistré sur la ferme.';
  }

  @override
  String get ihcafeSkip => 'Ignorer';

  @override
  String ihcafeFincaLabel(String id) {
    return 'finca $id';
  }

  @override
  String ihcafeClaveLabel(String clave) {
    return 'clave $clave';
  }

  @override
  String get ihcafeNotVigente => 'no vigente';

  @override
  String get ihcafeRemoveLink =>
      'Supprimer le lien vers l’enregistrement IHCafé';

  @override
  String get syncSectionTitle => 'Synchronisation';

  @override
  String get pauseUploads => 'Suspendre l\'envoi';

  @override
  String get uploadsPausedHint =>
      'Envoi suspendu - les données sont enregistrées uniquement en local';

  @override
  String get uploadsActiveHint => 'Envoi actif';

  @override
  String get syncNowButton => 'Synchroniser maintenant';

  @override
  String itemsWaitingForUpload(int count) {
    return '$count élément(s) en attente d\'envoi';
  }

  @override
  String get allItemsSynced => 'Tout est synchronisé';

  @override
  String lastSuccessfulSyncLabel(String time) {
    return 'Dernière synchronisation réussie : $time';
  }

  @override
  String get lastSyncNever => 'jamais';

  @override
  String get toolsAndSettings => 'Outils et paramètres';

  @override
  String get statusOnline => 'En ligne';

  @override
  String get statusOffline => 'Hors ligne';

  @override
  String get gpsNoFix => 'Pas de GPS';

  @override
  String get gpsSearching => 'Recherche';

  @override
  String pendingUploadsShort(int count) {
    return '$count en att.';
  }

  @override
  String get syncedShort => 'À jour';

  @override
  String get uploadPausedShort => 'En pause';

  @override
  String syncResultPushed(int count) {
    return '$count envoyé(s)';
  }

  @override
  String get syncResultNothingToDo => 'Rien à envoyer';

  @override
  String syncResultFailed(int count) {
    return '$count échec(s) - nouvelle tentative prévue';
  }

  @override
  String syncResultConflicts(int count) {
    return '$count avec conflit de fusion';
  }

  @override
  String get syncAlreadyRunning => 'Une synchronisation est déjà en cours';

  @override
  String syncNextRetry(String time) {
    return 'Prochaine tentative : $time';
  }

  @override
  String syncLastError(String error) {
    return 'Dernière erreur : $error';
  }

  @override
  String get pendingItemsTitle => 'Éléments en attente';

  @override
  String get pendingItemConflict => 'Conflit de fusion';

  @override
  String get syncPhaseMedia => 'Envoi des photos';

  @override
  String get syncPhasePush => 'Envoi des données';

  @override
  String get syncPhasePull => 'Téléchargement des données';

  @override
  String get photoNotUploadedYet =>
      'Photo pas encore envoyée\n(toujours sur l\'appareil de l\'agent)';

  @override
  String get qcSearchHint => 'Rechercher nom, DNI/ID, lieu ou agent...';

  @override
  String get qcAllRegistrars => 'Tous les agents';

  @override
  String get qcNoMatches => 'Aucune inscription ne correspond au filtre';

  @override
  String get sortByRegistrar => 'Agent (A-Z)';

  @override
  String get sortByType => 'Type';

  @override
  String qcResultCount(int count, int total) {
    return '$count sur $total affichés';
  }

  @override
  String get qcDateOrderUnavailable =>
      'Ordre de chargement : le serveur ne peut pas trier la file par date pour l\'instant, les entrées les plus récentes ne sont donc pas forcément en haut.';

  @override
  String qcLoadedOfTotal(int loaded, int total) {
    return '$loaded sur $total chargés';
  }

  @override
  String get qcLoadMoreAll => 'Charger tout le reste';

  @override
  String get qcLoadingRegistrations =>
      'Chargement des inscriptions en attente...';

  @override
  String qcLoadingDetails(int done, int total) {
    return 'Chargement date et agent... $done/$total';
  }

  @override
  String get qcRegisteringInAssetRegistry =>
      'Enregistrement de la parcelle dans l\'Asset Registry...';

  @override
  String get qcSavingDecision =>
      'Enregistrement de la décision et synchronisation...';

  @override
  String get qcUpdatingPhotos => 'Mise à jour des photos liées...';

  @override
  String itemsLostForUpload(int count) {
    return '$count élément(s) ne peuvent pas être envoyés';
  }

  @override
  String get pendingItemLost => 'Copie locale perdue';

  @override
  String get checkCloudButton => 'Vérifier le cloud';

  @override
  String checkingCloud(int done, int total) {
    return 'Vérification du cloud... $done/$total';
  }

  @override
  String cloudCheckResult(int ok, int missing) {
    return '$ok dans le cloud, $missing manquant(s)';
  }

  @override
  String cloudCheckAllOk(int count) {
    return 'Les $count entrées sont dans le cloud';
  }

  @override
  String resyncMissing(int count) {
    return 'Renvoyer $count manquant(s)';
  }

  @override
  String get inCloud => 'Dans le cloud';

  @override
  String get notInCloud => 'Absent du cloud';

  @override
  String resyncQueued(int count) {
    return '$count méthode(s) en attente d\'envoi';
  }

  @override
  String get qcOpenReview => 'Ouvrir la vérification';

  @override
  String qcFieldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parcelles à vérifier',
      one: '1 parcelle à vérifier',
      zero: 'aucune parcelle à vérifier',
    );
    return '$_temp0';
  }

  @override
  String qcChecklistProgress(int done, int total) {
    return '$done sur $total points de contrôle';
  }

  @override
  String get qcChecklistIncomplete =>
      'Cochez tous les points de contrôle pour approuver la ferme.';

  @override
  String get qcNoLinkedFarm =>
      'Aucune ferme liée trouvée pour cet enregistrement.';

  @override
  String get qcNotPartOfReview =>
      'Déjà décidé - affiché pour information, ne fait pas partie de cette vérification.';

  @override
  String get qcNoPhotoDocumentation =>
      'Aucune documentation photo enregistrée (p. ex. données importées).';

  @override
  String get qcCheckNationalId =>
      'Pièce d\'identité vérifiée : photo présente, lisible et conforme aux données du producteur';

  @override
  String get qcCheckConsentForm =>
      'Formulaire de consentement vérifié : photo présente et document correct';

  @override
  String get qcCheckConsentForm2 =>
      'Formulaire de consentement, deuxième photo vérifiée';

  @override
  String get qcCheckFieldPhoto =>
      'Photo de la parcelle vérifiée : présente et correspondant à la parcelle';

  @override
  String get qcCheckPolygon => 'Géométrie du polygone vérifiée et approuvée';

  @override
  String get qcCheckPhotoUnavailable =>
      'Photo non disponible - impossible de confirmer';

  @override
  String get fieldRegistryMyFields => 'Mes champs';

  @override
  String get fieldRegistryQcApproved => 'Validés QC';

  @override
  String qcApprovedFieldsTotal(String count) {
    return '$count champs validés QC au total';
  }

  @override
  String get qcApprovedByYouHint => 'Champs que vous avez validés en QC';

  @override
  String qcApprovedInAreaTotal(String count, String area) {
    return '$count champs validés QC dans votre zone ($area)';
  }

  @override
  String qcApprovedInAreaHint(String area) {
    return 'Champs validés QC dans votre zone ($area)';
  }

  @override
  String get qcApprovedPerReviewer =>
      'Validés par contrôleur sur la période choisie - toucher pour filtrer';

  @override
  String qcApprovedBy(String name) {
    return 'Validé en QC par $name';
  }

  @override
  String get noFarmAssigned => 'Aucune ferme associée';

  @override
  String get noFarmerAssigned => 'Aucun agriculteur associé';

  @override
  String get loadingFarmAssignments =>
      'Chargement des fermes et agriculteurs associés...';

  @override
  String get trustLabelTitle => 'Confiance et qualité';

  @override
  String get trustLevelHigh => 'Élevée';

  @override
  String get trustLevelMedium => 'Moyenne';

  @override
  String get trustLevelLow => 'Faible';

  @override
  String get trustLevelExplanation =>
      'Élevée : validé en QC, limite relevée, GeoID, ferme et agriculteur. Moyenne : validé en QC avec une limite, mais il manque quelque chose. Faible : non validé en QC ou sans limite.';

  @override
  String get trustCriterionQcApproved => 'Validé en QC';

  @override
  String get trustCriterionQcSigned =>
      'Validation documentée par un enregistrement QC signé';

  @override
  String get trustCriterionGeoId => 'GeoID de l\'Asset Registry';

  @override
  String get trustCriterionPolygon => 'Limite du champ (polygone) disponible';

  @override
  String get trustCriterionSurveyedPolygon =>
      'Limite relevée, non construite à partir d\'un point central';

  @override
  String get trustCriterionArea => 'Surface indiquée';

  @override
  String get trustCriterionFarm => 'Associé à une ferme';

  @override
  String get trustCriterionFarmer => 'La ferme a un agriculteur';

  @override
  String get trustCriterionPhoto => 'Photo d\'enregistrement liée';

  @override
  String get sortByRegistrationDateDesc =>
      'Date d\'enregistrement (plus récente d\'abord)';

  @override
  String get sortByRegistrationDateAsc =>
      'Date d\'enregistrement (plus ancienne d\'abord)';

  @override
  String get sortByFarm => 'Ferme (A-Z)';

  @override
  String get sortByFarmer => 'Agriculteur (A-Z)';

  @override
  String get sortByTrustLowFirst =>
      'Confiance et qualité (plus faible d\'abord)';

  @override
  String get sortByTrustHighFirst =>
      'Confiance et qualité (plus élevée d\'abord)';

  @override
  String sortAppliesToLoadedFields(String count) {
    return 'Seuls les $count champs chargés sont triés - utilisez « Tout charger » pour trier tous les champs.';
  }

  @override
  String get countryManagement => 'Pays';

  @override
  String get countryManagementSubtitle =>
      'Configurer les pays pour l\'enregistrement des exploitations';

  @override
  String get addCountry => 'Ajouter un pays';

  @override
  String get editCountry => 'Modifier le pays';

  @override
  String get countryReload => 'Recharger depuis le cloud';

  @override
  String get countryCode => 'Code ISO';

  @override
  String get countryName => 'Nom';

  @override
  String get countryActive => 'Actif';

  @override
  String get countryInactive => 'Inactif';

  @override
  String get countryActiveHint =>
      'Seuls les pays actifs peuvent être attribués aux utilisateurs.';

  @override
  String get countryBuiltInNotSaved =>
      'Valeur par défaut de l\'app, pas encore enregistrée dans le cloud';

  @override
  String get countryLegacyNames => 'Anciennes orthographes';

  @override
  String get countryLegacyNamesHelp =>
      'Séparées par des virgules. Les enregistrements qui stockent le pays sous l\'un de ces noms comptent toujours pour ce pays.';

  @override
  String get countryAreaUnits => 'Unités de surface';

  @override
  String get countryAreaUnitName => 'Nom';

  @override
  String get countryAreaUnitSymbol => 'Symbole';

  @override
  String get countryAreaUnitFactor => 'Hectares par unité';

  @override
  String get countryAddAreaUnit => 'Ajouter une unité';

  @override
  String get countryDefaultAreaUnit => 'Unité par défaut';

  @override
  String get countryRegionsSection => 'Régions';

  @override
  String countryRegionLevelLabel(int level) {
    return 'Nom du niveau $level';
  }

  @override
  String get countryRegionLevelHelp =>
      'Dans la langue locale, p. ex. Departamento, Municipio, Aldea';

  @override
  String get countryRegionList => 'Régions (une par ligne)';

  @override
  String get countryRegionListHelp =>
      'Niveau administratif supérieur, p. ex. les départements ou comtés.';

  @override
  String countryRegionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count régions',
      one: '1 région',
      zero: 'aucune région',
    );
    return '$_temp0';
  }

  @override
  String get countryIntegrations => 'Vérifications et registres';

  @override
  String get countryWhispCode => 'Code national WHISP';

  @override
  String get countryWhispCodeHelp =>
      'Deux lettres minuscules, p. ex. hn. Laisser vide si WHISP n\'a pas de données nationales pour ce pays.';

  @override
  String get countryProducerRegistry =>
      'Rapprochement avec le registre des producteurs';

  @override
  String get countryProducerRegistryNone => 'Aucun';

  @override
  String get countryProducerRegistryIhcafe => 'IHCafé (Honduras)';

  @override
  String get countrySaved => 'Pays enregistré';

  @override
  String countrySaveFailed(String error) {
    return 'Impossible d\'enregistrer le pays : $error';
  }

  @override
  String get countryOnlineOnly =>
      'Les pays ne peuvent être modifiés qu\'en ligne.';

  @override
  String get countryNoPermission =>
      'Seul un super administrateur peut gérer les pays.';

  @override
  String get countryLoadFailed =>
      'Cloud injoignable. Affichage des pays enregistrés sur cet appareil.';

  @override
  String get countryFieldRequired => 'Obligatoire';

  @override
  String get countryInvalidFactor => 'Saisissez un nombre supérieur à 0';

  @override
  String get countryDuplicateSymbol => 'Symbole utilisé deux fois';

  @override
  String get countryAtLeastOneUnit => 'Ajoutez au moins une unité de surface.';

  @override
  String get countryInvalidWhispCode => 'Utilisez deux lettres minuscules';

  @override
  String get roleCountryCoordinator => 'Coordinateur pays';

  @override
  String get scopeTitle => 'Territoire';

  @override
  String get scopeWholeCountry => 'Tout le pays';

  @override
  String get scopeWholeCountryHint =>
      'Aucune région sélectionnée signifie tout le pays.';

  @override
  String get scopeSelectRegion => 'Sélectionnez au moins une région';

  @override
  String get scopeNoCountries =>
      'Aucun pays disponible. Un super administrateur doit d\'abord activer des pays.';

  @override
  String get scopeTeam => 'Équipe';

  @override
  String get scopeNoTeam => 'Aucune équipe';

  @override
  String get scopeOwnTeam => 'Propre équipe';

  @override
  String get scopeInMyTeam => 'Dans mon équipe';

  @override
  String get scopeAddToMyTeam => 'Ajouter à mon équipe';

  @override
  String get scopeAddedToTeam => 'Ajouté à votre équipe';

  @override
  String get scopeRequired => 'Attribuez au moins un pays.';

  @override
  String scopeCountryInactive(String country) {
    return 'Le pays $country n\'est pas actif.';
  }

  @override
  String get scopeOutsideOwn =>
      'Un territoire ne peut être attribué qu\'à l\'intérieur de votre propre territoire.';

  @override
  String get scopeOnlyOwnTeam =>
      'Les enregistreurs ne peuvent être ajoutés qu\'à votre propre équipe.';

  @override
  String get scopeCoordinatorMismatch =>
      'Le territoire du coordinateur doit inclure ce territoire.';

  @override
  String get manageUserNotAuthorized =>
      'Votre rôle ne permet pas de gérer les utilisateurs.';

  @override
  String get manageUserCannotManageSelf =>
      'Votre propre rôle ne peut pas être modifié ici.';

  @override
  String get manageUserOutsideTerritory =>
      'Cet utilisateur est en dehors de votre territoire.';

  @override
  String get manageUserOtherTeam =>
      'Cet enregistreur fait partie de l\'équipe d\'un autre coordinateur.';

  @override
  String get qcMyTeamOnly => 'Seulement mon équipe';

  @override
  String qcTerritoryInfo(String territory) {
    return 'Enregistrements de votre territoire : $territory';
  }

  @override
  String get qcNoTerritory =>
      'Aucun territoire ne vous a encore été attribué. Veuillez demander à votre coordinateur.';

  @override
  String get gpsFixTitle => 'Détermination de la position GPS';

  @override
  String gpsFixHint(int meters) {
    return 'Veuillez patienter à l\'extérieur avec une vue dégagée du ciel. Précision requise : $meters m ou mieux.';
  }

  @override
  String gpsFixFailed(int meters) {
    return 'Aucune position GPS suffisamment précise (±$meters m) n\'a pu être déterminée. Allez à l\'extérieur, loin des bâtiments et des arbres denses, puis réessayez.';
  }

  @override
  String get gpsSaveBlocked =>
      'Non enregistré : une position GPS valide est requise.';

  @override
  String get gpsPhotoDiscarded =>
      'Photo supprimée : une position GPS valide est requise. Veuillez reprendre la photo.';

  @override
  String get qcCorrectData => 'Corriger les données';

  @override
  String qcCorrectionTitle(String name) {
    return 'Corriger : $name';
  }

  @override
  String get qcCorrectionInfo =>
      'Chaque modification est enregistrée comme opération signée numériquement, avec votre nom, l\'heure, le motif ainsi que l\'ancienne et la nouvelle valeur.';

  @override
  String qcCorrectionPreviousValue(String value) {
    return 'Avant : $value';
  }

  @override
  String get qcCorrectionReason => 'Motif de la modification (obligatoire)';

  @override
  String get qcCorrectionReasonHint =>
      'p. ex. orthographe selon la pièce d\'identité';

  @override
  String get qcPhotoSelected => 'Nouvelle photo sélectionnée';

  @override
  String get qcPhotoOnRecord => 'Enregistrée';

  @override
  String get qcPhotoNotOnRecord => 'Manquante';

  @override
  String get qcPhotoReplace => 'Remplacer';

  @override
  String get qcPhotoUpload => 'Téléverser';

  @override
  String get qcPhotoMissing =>
      'Photo manquante - à téléverser avant l\'approbation';

  @override
  String get qcCorrectionSaving => 'Enregistrement de la correction...';

  @override
  String get qcCorrectionUploadingPhotos => 'Téléversement des photos...';

  @override
  String get qcCorrectionSaved => 'Correction enregistrée';

  @override
  String get qcCorrectionSaveFailed =>
      'Impossible d\'enregistrer la correction';

  @override
  String get qcReplacePolygonButton => 'Remplacer par un polygone QGIS';

  @override
  String qcReplacePolygonTitle(String name) {
    return 'Remplacer la limite : $name';
  }

  @override
  String get qcReplacePolygonApply => 'Appliquer';

  @override
  String get qcReplacePolygonInfo =>
      'Choisissez un fichier GeoJSON avec la limite corrigée (exporté depuis QGIS en EPSG:4326). La limite actuelle reste enregistrée dans la modification signée.';

  @override
  String get qcReplacePolygonChooseFile => 'Choisir un fichier GeoJSON';

  @override
  String get qcReplacePolygonInvalidFile =>
      'Le fichier n\'est pas un GeoJSON valide.';

  @override
  String get qcReplacePolygonNoUsable =>
      'Le fichier ne contient aucun polygone utilisable.';

  @override
  String get qcReplacePolygonFeature => 'Polygone du fichier';

  @override
  String get qcReplacePolygonCurrent => 'Actuel';

  @override
  String get qcReplacePolygonNew => 'Nouveau';

  @override
  String get qcReplacePolygonDeviation => 'Écart';

  @override
  String qcReplacePolygonCorners(int count) {
    return '$count sommets';
  }

  @override
  String get qcReplacePolygonLargeAreaChange =>
      'La surface change de plus de 50 %. Vérifiez qu\'il s\'agit du bon polygone.';

  @override
  String get qcReplacePolygonFarAway =>
      'Le nouveau polygone est à plus de 200 m de l\'actuel. Vérifiez qu\'il s\'agit du bon polygone.';

  @override
  String get qcReplacePolygonReasonHint =>
      'p. ex. limite corrigée sur orthophoto';

  @override
  String get qcReplacePolygonCorrectedBy => 'Corrigé par (obligatoire)';

  @override
  String get qcReplacePolygonTool => 'Outil';

  @override
  String get qcReplacePolygonMethod => 'Méthode';

  @override
  String get qcReplacePolygonMethodHint =>
      'p. ex. numérisation manuelle sur images Sentinel-2';

  @override
  String get qcReplacePolygonCorrectedAt => 'Date de la correction';

  @override
  String qcReplacePolygonSkipped(int count) {
    return '$count entités du fichier ignorées';
  }

  @override
  String get qcReplacePolygonRejectNotPolygon => 'N\'est pas un polygone';

  @override
  String get qcReplacePolygonRejectMultiPart =>
      'Composé de plusieurs surfaces séparées';

  @override
  String get qcReplacePolygonRejectHoles => 'Contient des trous';

  @override
  String get qcReplacePolygonRejectNotWgs84 =>
      'N\'est pas en WGS84 - exporter depuis QGIS en EPSG:4326';

  @override
  String get qcReplacePolygonRejectTooFewCorners => 'Moins de 3 sommets';

  @override
  String get qcFilterCountry => 'Pays';

  @override
  String get qcFilterAllCountries => 'Tous les pays';

  @override
  String get qcFilterRegion => 'Région';

  @override
  String get qcFilterAllRegions => 'Tous';

  @override
  String get qcIndexUnavailable =>
      'L\'index de recherche n\'est pas disponible - la recherche et les filtres ne couvrent que les enregistrements déjà chargés.';

  @override
  String qcAreaStatsTitle(String area) {
    return 'Parcelles dans $area';
  }

  @override
  String get qcAreaStatsAllAreas => 'toutes les zones';

  @override
  String qcAreaStatsRegistered(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString enregistrées';
  }

  @override
  String qcAreaStatsApproved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString validées en QC';
  }

  @override
  String qcAreaStatsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString en attente de QC';
  }

  @override
  String get qcAreaStatsHint =>
      'Enregistrées = validées en QC + en attente de QC, indépendamment de la recherche et du filtre d\'agent. Les parcelles rejetées et celles pas encore synchronisées depuis les appareils ne sont pas comptées.';

  @override
  String get qcAreaStatsHintPendingOnly =>
      'Parcelles en attente de QC, indépendamment de la recherche et du filtre d\'agent. Les parcelles validées en QC ne sont comptées que pour les pays reliés à un registre de producteurs (IHCafé).';

  @override
  String get qcRebuildIndex => 'Construire l\'index de recherche';

  @override
  String get qcRebuildIndexInfo =>
      'Indexe tous les enregistrements en attente afin que la recherche et les filtres trouvent aussi ceux qui ne sont pas encore chargés. Nécessaire une fois après la mise à jour ; ensuite le cloud tient l\'index à jour. Cela peut prendre quelques minutes.';

  @override
  String get qcRebuildIndexStart => 'Démarrer';

  @override
  String qcRebuildIndexProgress(int count) {
    return 'Construction de l\'index... $count enregistrements';
  }

  @override
  String qcRebuildIndexDone(int count) {
    return 'Index de recherche construit ($count enregistrements)';
  }

  @override
  String get qcRebuildIndexFailed =>
      'Impossible de construire l\'index de recherche';

  @override
  String get ihmTitle => 'Appariement IHCafé (expérimental)';

  @override
  String get ihmIntro =>
      'Compare les fermes validées par le contrôle qualité avec l\'export IHCafé et enregistre les identifiants IHCafé comme alternateIDs (producteur : clave + productor_id, ferme : finca_id). La simulation n\'écrit rien et journalise chaque décision.';

  @override
  String get ihmStepSource => '1 · Export IHCafé';

  @override
  String get ihmLoadFile => 'Charger un fichier (.zip/.json)';

  @override
  String get ihmUseStored => 'Utiliser l\'annuaire enregistré';

  @override
  String get ihmSourceNone => 'Rien de chargé';

  @override
  String ihmSourceLoaded(int count, String source) {
    return '$count producteurs · $source';
  }

  @override
  String get ihmInMemoryOnly => 'en mémoire uniquement, non enregistré';

  @override
  String get ihmStepFarms => '2 · Fermes validées (CQ)';

  @override
  String get ihmLoadFarms => 'Charger les fermes';

  @override
  String ihmFarmsLoaded(int count) {
    return '$count fermes chargées';
  }

  @override
  String get ihmStepRun => '3 · Appariement';

  @override
  String get ihmRunMatching => 'Lancer l\'appariement';

  @override
  String get ihmDryRun => 'Simulation (ne rien écrire)';

  @override
  String get ihmApplyLevels => 'Écrire pour :';

  @override
  String ihmApply(int count) {
    return 'Écrire $count correspondances';
  }

  @override
  String ihmRecordResults(int count) {
    return 'Signaler $count résultats';
  }

  @override
  String get ihmRecordResultsHint =>
      'Signale tous les résultats de cette exécution à la synchronisation IHCafé (y compris \"aucune correspondance\" et les cas non résolus), sans écrire d\'identifiants. L\'écriture des correspondances les signale automatiquement.';

  @override
  String get ihmRebuildSync =>
      'Reconstruire l\'index de synchronisation IHCafé';

  @override
  String get ihmApplyConfirmTitle => 'Écrire les identifiants IHCafé ?';

  @override
  String ihmApplyConfirmBody(int matches, int objects) {
    return '$matches correspondances seront écrites comme tâches changeObjectData signées ($objects objets). Cela ne peut pas être annulé automatiquement.';
  }

  @override
  String get ihmTabLog => 'Journal';

  @override
  String get ihmTabResults => 'Résultats';

  @override
  String get ihmExportLog => 'Exporter le journal';

  @override
  String get ihmExportCsv => 'Exporter les résultats en CSV';

  @override
  String get ihmStop => 'Arrêter';

  @override
  String get ihmAllLevels => 'Tous';

  @override
  String get ihmNoResults => 'Rien pour l\'instant.';

  @override
  String get ihmWillWrite => 'écrit';

  @override
  String get ihmNothingToWrite => 'rien à écrire';

  @override
  String get ihmLevelAlreadyLinked => 'Déjà lié';

  @override
  String get ihmLevelDni => 'DNI';

  @override
  String get ihmLevelDniNameMismatch => 'DNI, nom différent';

  @override
  String get ihmLevelNameMunicipio => 'Nom + municipio';

  @override
  String get ihmLevelNameFuzzy => 'Nom similaire';

  @override
  String get ihmLevelNameFinca => 'Nom + finca';

  @override
  String get ihmLevelNameOnly => 'Nom seulement';

  @override
  String get ihmLevelConflict => 'Conflit';

  @override
  String get ihmLevelAmbiguous => 'Ambigu';

  @override
  String get ihmLevelDuplicate => 'Doublon';

  @override
  String get ihmLevelOutOfScope => 'Hors de l\'export';

  @override
  String get ihmLevelNone => 'Aucune correspondance';

  @override
  String get qcPreviewTapForMap =>
      'Aperçu sans carte · appuyez pour la carte satellite';

  @override
  String get qcFarmOverviewTitle => 'Vue d\'ensemble de la ferme';

  @override
  String get qcLoadSatelliteMap => 'Charger la carte satellite';

  @override
  String get qcFieldDecisionApprove => 'Approuver';

  @override
  String get qcFieldDecisionDefer => 'Reporter';

  @override
  String get qcFieldDecisionReject => 'Rejeter';

  @override
  String get qcFieldDeferredHint =>
      'Cette parcelle reste dans la file et pourra être corrigée et approuvée plus tard. Le producteur, la ferme et les autres parcelles sont décidés sans elle.';

  @override
  String get qcFieldRejectedHint =>
      'Cette parcelle est rejetée définitivement et sa surface est retirée de la ferme. À utiliser uniquement si elle ne peut pas être corrigée (doublon, mauvaise ferme, pas de café). Pour une erreur de cartographie, reportez-la ou remplacez le polygone.';

  @override
  String qcDecisionSummary(int approve, int defer, int reject) {
    return 'Parcelles : $approve approuver · $defer reporter · $reject rejeter';
  }

  @override
  String get qcSaveDecision => 'Enregistrer la décision';

  @override
  String get qcRejectAll => 'Tout rejeter';

  @override
  String get qcFieldsReason => 'Motif des parcelles reportées ou rejetées';

  @override
  String get qcNothingToDecide =>
      'Rien à enregistrer : le producteur et la ferme sont déjà approuvés et toutes les parcelles sont reportées.';

  @override
  String get qcPartialDecisionSaved =>
      'Décision enregistrée. Les parcelles reportées restent dans la file.';

  @override
  String get qcPrecheckTitle => 'Pré-contrôle automatique';

  @override
  String get qcPrecheckRun => 'Lancer le pré-contrôle';

  @override
  String get qcPrecheckRerun => 'Vérifier à nouveau';

  @override
  String qcPrecheckRunAll(int count) {
    return 'Pré-contrôler les affichés ($count)';
  }

  @override
  String qcPrecheckRunAllConfirm(int count) {
    return 'Les photos de $count enregistrements seront analysées par IA (Google Gemini Decisions API ; le traitement n\'est pas limité aux serveurs de l\'UE), sans métadonnées ni données saisies. Les photos de pièces d\'identité ne sont pas envoyées à l\'IA. Les résultats ne sont que des indications ; vous décidez et signez toujours. Continuer ?';
  }

  @override
  String get qcPrecheckRunning => 'Pré-contrôle en cours...';

  @override
  String qcPrecheckProgress(int done, int total) {
    return 'Pré-contrôle : $done sur $total';
  }

  @override
  String get qcPrecheckFailed => 'Échec du pré-contrôle';

  @override
  String get qcPrecheckNotRun => 'pas encore effectué';

  @override
  String get qcPrecheckGreen => 'Pré-contrôle vert';

  @override
  String get qcPrecheckYellow => 'Pré-contrôle : vérifier les remarques';

  @override
  String get qcPrecheckRed => 'Pré-contrôle : problèmes détectés';

  @override
  String get qcPrecheckCheckOk => 'Pré-contrôle : rien à signaler';

  @override
  String qcPrecheckAdoptGreen(int count) {
    return 'Cocher $count points verts';
  }

  @override
  String get qcPrecheckOnlyGreen => 'Pré-contrôle vert uniquement';

  @override
  String get qcPrecheckRulesOnly =>
      'Règles uniquement - la partie IA n\'est pas configurée.';

  @override
  String get qcPrecheckDisclaimer =>
      'Le pré-contrôle indique seulement où regarder de près. Vous décidez et signez.';

  @override
  String get qcPrNameMissing => 'Prénom ou nom manquant';

  @override
  String get qcPrIdMissing => 'Numéro d\'identité manquant';

  @override
  String get qcPrIdWrongLength => 'Le numéro d\'identité n\'a pas 13 chiffres';

  @override
  String get qcPrIdImplausible =>
      'Numéro d\'identité inhabituel (code de commune ou année)';

  @override
  String get qcPrPhotoMissing => 'Photo manquante';

  @override
  String get qcPrPhotoNotUploaded => 'Photo pas encore téléversée';

  @override
  String get qcPrAiUnavailable => 'Photo non vérifiée par IA';

  @override
  String get qcPrPhotoUnusable => 'Impossible de charger la photo';

  @override
  String get qcPrNotAnIdCard => 'La photo ne montre pas de carte d\'identité';

  @override
  String get qcPrIdBackSide =>
      'La photo montre le verso de la carte, pas le recto';

  @override
  String get qcPrPhotoUnreadable => 'Photo difficile à lire';

  @override
  String get qcPrIdUnreadable => 'Numéro d\'identité illisible sur la photo';

  @override
  String get qcPrIdTypo =>
      'Le numéro diffère de la photo de 1-2 chiffres (faute de frappe ?)';

  @override
  String get qcPrIdMismatch =>
      'Le numéro d\'identité ne correspond pas à la photo';

  @override
  String get qcPrNamesUnreadable => 'Noms illisibles sur la photo';

  @override
  String get qcPrNameMismatch => 'Les noms ne correspondent pas à la carte';

  @override
  String get qcPrNamePartialMatch => 'Seule une partie des noms correspond';

  @override
  String get qcPrConsentBackMissing => 'Verso du consentement manquant';

  @override
  String get qcPrConsentPagesIdentical =>
      'Les deux photos montrent la même page';

  @override
  String get qcPrNotConsentForm => 'La photo ne montre pas le consentement';

  @override
  String get qcPrCheckboxesNotFound => 'Aucune case d\'acceptation trouvée';

  @override
  String get qcPrCheckboxesNotTicked =>
      'Toutes les cases d\'acceptation ne sont pas cochées';

  @override
  String get qcPrSignatureMissing => 'Aucune signature ni empreinte trouvée';

  @override
  String get qcPrIdCardManualCheck =>
      'La photo de la pièce d\'identité n\'est pas vérifiée par IA - vérifiez-la vous-même';

  @override
  String get qcPrConsentNotAllYes =>
      'Toutes les questions obligatoires du consentement (1-4b) n\'ont pas \"Sí\"';

  @override
  String get qcPrConsentDeclined =>
      'Une question obligatoire du consentement a la réponse \"No\"';

  @override
  String get qcPrContactDeclined => 'Contact futur (question 5) refusé';

  @override
  String get qcPrConsentAnswerUnclear =>
      'Réponse à une question du consentement peu claire ou manquante';

  @override
  String get qcPrProducerNameMissing =>
      'Nom du producteur manquant sur le formulaire';

  @override
  String get qcPrConsentDateMissing =>
      'Date manquante dans le bloc du producteur';

  @override
  String get qcPrEnumeratorSignatureMissing =>
      'Signature de l\'enquêteur manquante';

  @override
  String get qcPrPolygonMissing => 'Aucune limite de parcelle utilisable';

  @override
  String get qcPrPolygonSelfIntersecting =>
      'La limite de la parcelle se recoupe';

  @override
  String get qcPrPolygonTiny => 'La parcelle fait moins de 0,01 ha';

  @override
  String get qcPrPhotoWithoutLocation => 'Photo de parcelle sans position';

  @override
  String get qcPrPhotoFarFromPlot =>
      'Photo prise à plus de 300 m de la parcelle';

  @override
  String get qcPrPhotoNearPlot => 'Photo prise à 50-300 m de la parcelle';

  @override
  String get qcPrNoCrop => 'La photo ne montre pas de parcelle cultivée';

  @override
  String get qcPrCoffeeNotRecognized => 'Plants de café non reconnus';

  @override
  String get qcPrPrecheckFailed => 'Le pré-contrôle a échoué pour ce point';

  @override
  String get nationalIdRequired => 'Numéro d\'identité requis';

  @override
  String get nationalIdWrongLength =>
      'Le numéro d\'identité doit comporter exactement 13 chiffres (tirets et espaces ignorés).';

  @override
  String get nationalIdImplausible =>
      'Ce numéro d\'identité semble inhabituel (code de commune ou année). Veuillez le comparer avec la carte.';

  @override
  String get idCheckTitle => 'Veuillez vérifier la pièce d\'identité';

  @override
  String get idOcrNoNumber =>
      'Aucun numéro n\'a pu être lu sur la photo. Le recto est-il net et entièrement visible ?';

  @override
  String idOcrMismatch(String typed, String read) {
    return 'Saisi : $typed - la photo semble indiquer : $read.';
  }

  @override
  String get idOcrNameMismatch =>
      'Le prénom et le nom saisis n\'ont pas été trouvés sur la photo de la carte.';

  @override
  String get idOcrUseRead => 'Utiliser le numéro de la photo';

  @override
  String get idOcrKeep => 'Conserver la saisie';

  @override
  String get idOcrRetake => 'Reprendre la photo';

  @override
  String get consentFormPhoto2Required =>
      'Veuillez aussi photographier le verso du consentement.';

  @override
  String qcRegisteringFieldsProgress(int done, int total) {
    return 'Enregistrement des parcelles dans l\'Asset Registry ($done/$total)...';
  }

  @override
  String get qcConfirmingInCloud =>
      'En attente de la confirmation de la décision par le cloud...';

  @override
  String get qcNotConfirmedTitle => 'Non confirmé par le cloud';

  @override
  String qcNotConfirmedBody(int count) {
    return 'La décision est enregistrée sur cet appareil, mais le cloud ne l\'a pas encore confirmée pour $count objets ; l\'enregistrement reste donc dans la file. Veuillez ne pas fermer l\'application ni recharger la page. Sur la page d\'accueil, touchez l\'indicateur de synchronisation puis « Synchroniser maintenant ». Si l\'enregistrement est toujours dans la file ensuite, contactez le support.';
  }

  @override
  String get logoutPendingTitle => 'Tout n\'a pas encore été envoyé';

  @override
  String logoutPendingBody(int count) {
    return '$count éléments de cet appareil ne sont pas encore dans le cloud. La déconnexion ne les supprime pas, mais ils restent uniquement dans ce navigateur ou sur cet appareil et ne sont envoyés que lorsque vous vous reconnectez ici. Veuillez d\'abord synchroniser.';
  }

  @override
  String get logoutAnyway => 'Se déconnecter quand même';
}
