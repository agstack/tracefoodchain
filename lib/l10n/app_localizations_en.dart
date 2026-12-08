// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Trace Foodchains';

  @override
  String get traceTheFoodchain => 'Trace the Foodchain';

  @override
  String get selectRole => 'Select Role';

  @override
  String welcomeMessage(String role) {
    return 'Welcome, $role!';
  }

  @override
  String get actions => 'Actions';

  @override
  String get storage => 'Storage';

  @override
  String get settings => 'Settings';

  @override
  String get farmerActions => 'Farmer Actions';

  @override
  String get farmManagerActions => 'Farm Manager Actions';

  @override
  String get traderActions => 'Trader Actions';

  @override
  String get transporterActions => 'Transporter Actions';

  @override
  String get sellerActions => 'Seller Actions';

  @override
  String get buyerActions => 'Buyer Actions';

  @override
  String get identifyYourselfOnline => 'Identify Yourself';

  @override
  String get startHarvestOffline => 'Start Harvest';

  @override
  String get waitingForData => 'Waiting for Data...';

  @override
  String get handOverHarvestToTrader => 'Hand Over Harvest to Trader';

  @override
  String get scanQrCodeOrNfcTag => 'Scan QR Code or NFC Tag';

  @override
  String get startNewHarvest => 'new Harvest';

  @override
  String get scanTraderTag => 'scan trader tag!';

  @override
  String get scanFarmerTag => 'scan farmer tag!';

  @override
  String get unit => 'unit';

  @override
  String get changeRole => 'change role';

  @override
  String get inTransit => 'in transit';

  @override
  String get delivered => 'delivered';

  @override
  String get completed => 'completed';

  @override
  String get statusUpdatedSuccessfully => 'updated successfully';

  @override
  String get noRole => 'No Role';

  @override
  String get roleFarmer => 'Farmer';

  @override
  String get roleFarmManager => 'Farm Manager';

  @override
  String get roleTrader => 'Trader';

  @override
  String get roleTransporter => 'Transporter';

  @override
  String get roleProcessor => 'Coffee Processor';

  @override
  String get roleImporter => 'EU Importer';

  @override
  String get roleRegistrar => 'Registrar';

  @override
  String get activeImports => 'Current Imports';

  @override
  String get noActiveImports => 'No Current Imports';

  @override
  String get noActiveItems => 'No stock found';

  @override
  String get noImportHistory => 'No Import History';

  @override
  String get importHistory => 'Import History';

  @override
  String get roleSeller => 'Seller';

  @override
  String get roleBuyer => 'Buyer';

  @override
  String get roleSystemAdministrator => 'System Administrator';

  @override
  String get roleDiascaAdmin => 'Diasca Admin';

  @override
  String get roleSuperAdmin => 'Super Administrator';

  @override
  String get roleTfcAdmin => 'TFC Administrator';

  @override
  String get roleRegistrarCoordinator => 'Registrar Coordinator';

  @override
  String get roleVerificationAuthority => 'Verification Authority';

  @override
  String get roleAssignedSuccessfully => 'Role assigned successfully';

  @override
  String get errorAssigningRole => 'Error assigning role';

  @override
  String get userManagement => 'User Management';

  @override
  String get userManagementSubtitle => 'Manage and assign user roles';

  @override
  String get noPermissionForUserManagement =>
      'No permission for user management';

  @override
  String get qcReview => 'QC Review';

  @override
  String get qcReviewSubtitle => 'Review and approve pending registrations';

  @override
  String get userManagementOnlineOnly =>
      'User management is only available online';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get assignRole => 'Assign Role';

  @override
  String get currentRole => 'Current Role';

  @override
  String get newRole => 'New Role';

  @override
  String get reason => 'Reason';

  @override
  String get enterReasonForRoleChange => 'Enter reason for role change';

  @override
  String get enterReason => 'Enter reason for role change';

  @override
  String get cancel => 'Cancel';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmation => 'Are you sure you want to logout?';

  @override
  String get assign => 'Assign';

  @override
  String get userDetails => 'User Details';

  @override
  String get name => 'Name';

  @override
  String get email => 'Email';

  @override
  String get userID => 'User ID';

  @override
  String get manageable => 'Manageable';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get roleManagementDebugInfo => 'Role Management Debug Info';

  @override
  String get firestoreError => 'Firestore Error';

  @override
  String get appUserDocRepairedSuccessfully =>
      'appUserDoc successfully repaired';

  @override
  String get repairFailed => 'Repair failed';

  @override
  String get repairAppUserDoc => 'Repair appUserDoc';

  @override
  String get notManageable => 'Not manageable';

  @override
  String get possibleReasons =>
      'Possible reasons:\n• No manageable users found\n• Filter too restrictive\n• Missing permissions';

  @override
  String get noAvailableRolesForPermission =>
      'No available roles for your permission';

  @override
  String usersCount(int filtered, int total) {
    return '$filtered of $total users';
  }

  @override
  String get showUserDetails => 'Show user details';

  @override
  String get editRole => 'Edit role';

  @override
  String get superadminSecurityError =>
      'SECURITY ERROR: SUPERADMIN roles cannot be changed';

  @override
  String get superadminSecurityInfo =>
      'SUPERADMIN users are protected by security policies';

  @override
  String get superadminCannotBeAssigned => 'SUPERADMIN role cannot be assigned';

  @override
  String get superadminCannotBeChanged => 'SUPERADMIN role cannot be changed';

  @override
  String get searchUsers => 'Search Users';

  @override
  String get filterByRole => 'Filter by Role';

  @override
  String get allRoles => 'All Roles';

  @override
  String get roleSuccessfullyAssigned => 'Role successfully assigned';

  @override
  String get errorWhileAssigningRole => 'Error while assigning role';

  @override
  String get reasonForRoleChange => 'Reason for role change';

  @override
  String get enterNewFarmerID => 'Enter new Farmer ID';

  @override
  String get enterNewFarmID => 'Enter new Farm ID';

  @override
  String scannedCode(String code) {
    return 'Scanned Code: $code';
  }

  @override
  String get confirm => 'Confirm';

  @override
  String get errorIncorrectData => 'ERROR: The received data are not valid!';

  @override
  String get provideValidSellerTag => 'Please provide a valid seller tag.';

  @override
  String get confirmTransfer =>
      'Did the buyer receive the information correctly?';

  @override
  String get peerTransfer => 'Peer Transfer';

  @override
  String get generateTransferData => 'Generate Transfer Data';

  @override
  String get startScanning => 'Start Scanning';

  @override
  String get stopScanning => 'Stop Scanning';

  @override
  String get startPresenting => 'Start Presenting';

  @override
  String get stopPresenting => 'Stop Presenting';

  @override
  String get transferDataGenerated => 'Transfer Data Generated';

  @override
  String get dataReceived => 'Data Received';

  @override
  String get ok => 'OK';

  @override
  String get feedbackEmailSubject => 'Feedback for TraceFoodchain App';

  @override
  String get feedbackEmailBody => 'Please enter your feedback here:';

  @override
  String get unableToLaunchEmail => 'Unable to launch email client';

  @override
  String get activeItems => 'Active Items';

  @override
  String get pastItems => 'Past Items';

  @override
  String get changeFarmerId => 'Change Farmer ID';

  @override
  String get changeFarm => 'Change Farm';

  @override
  String get associateWithDifferentFarm => 'Associate with a Different Farm';

  @override
  String get manageFarmEmployees => 'Manage Farm Employees';

  @override
  String get manageHarvests => 'Manage Harvests';

  @override
  String get manageContainers => 'Manage Containers';

  @override
  String get buyHarvest => 'Buy Harvest';

  @override
  String get sellHarvest => 'Sell Harvest';

  @override
  String get manageInventory => 'Manage Inventory';

  @override
  String get addEmployee => 'Add Employee';

  @override
  String get editEmployee => 'Edit Employee';

  @override
  String get addHarvest => 'Add Harvest';

  @override
  String get harvestDetails => 'Harvest Details';

  @override
  String get addContainer => 'Add Container';

  @override
  String get containerQRCode => 'Container QR Code';

  @override
  String get notImplementedYet => 'This functionality is not implemented yet';

  @override
  String get add => 'Add';

  @override
  String get save => 'Save';

  @override
  String get buy => 'Buy';

  @override
  String get sell => 'Sell';

  @override
  String get invalidInput => 'Invalid input. Please enter valid numbers.';

  @override
  String get editInventoryItem => 'Edit Inventory Item';

  @override
  String get filterByCropType => 'Filter by crop type';

  @override
  String get sortBy => 'Sort by';

  @override
  String get cropType => 'Crop Type';

  @override
  String get quantity => 'Quantity';

  @override
  String get transactionHistory => 'Transaction History';

  @override
  String get price => 'Price';

  @override
  String get activeDeliveries => 'Active Deliveries';

  @override
  String get deliveryHistory => 'Delivery History';

  @override
  String get updateStatus => 'Update Status';

  @override
  String get updateDeliveryStatus => 'Update Delivery Status';

  @override
  String get noDeliveryHistory => 'No delivery history';

  @override
  String get noActiveDeliveries => 'No active deliveries';

  @override
  String get listProducts => 'List Products';

  @override
  String get manageOrders => 'Manage Orders';

  @override
  String get salesHistory => 'Sales History';

  @override
  String get goToActions => 'Go to Actions';

  @override
  String get setPrice => 'Set Price';

  @override
  String get browseProducts => 'Browse Products';

  @override
  String get orderHistory => 'Order History';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get noDataAvailable => 'No data available';

  @override
  String get total => 'Total';

  @override
  String get syncData => 'Sync Data';

  @override
  String get startSync => 'Start Sync';

  @override
  String get syncSuccess => 'Data synchronized successfully';

  @override
  String get syncError => 'Error synchronizing data';

  @override
  String get nfcNotAvailable => 'NFC not available';

  @override
  String get scanningForNfcTags => 'Scanning for NFC tags';

  @override
  String get nfcScanStopped => 'NFC scan stopped';

  @override
  String get qrCode => 'QR code';

  @override
  String get nfcTag => 'NFC tag';

  @override
  String get nfcScanError => 'Error during NFC scan';

  @override
  String get multiTagFoundIOS => 'Multiple tags found!';

  @override
  String get scanInfoMessageIOS => 'Scan your tag';

  @override
  String get addEmptyItem => 'Add Empty Item';

  @override
  String get maxCapacity => 'Maximum Capacity';

  @override
  String get uid => 'UID';

  @override
  String get bag => 'Bag';

  @override
  String get container => 'Container';

  @override
  String get building => 'Building';

  @override
  String get transportVehicle => 'Transport Vehicle';

  @override
  String get pleaseCompleteAllFields => 'Please complete all fields';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get invalidNumber => 'Please enter a valid number';

  @override
  String get geolocation => 'Geolocation';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get useCurrentLocation => 'Use Current Location';

  @override
  String get locationError => 'Error getting location';

  @override
  String get invalidLatitude => 'Invalid latitude';

  @override
  String get invalidLongitude => 'Invalid longitude';

  @override
  String get sellOnline => 'Sell Online';

  @override
  String get recipientEmail => 'Email of recipient';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get userNotFound => 'User not found';

  @override
  String get saleCompleted => 'Sale completed successfully';

  @override
  String get saleError => 'An error occurred during the sale';

  @override
  String get newTransferNotificationTitle => 'New Transfer';

  @override
  String get newTransferNotificationBody =>
      'You have received a new item transfer';

  @override
  String get coffee => 'Coffee';

  @override
  String get amount2 => 'Amount';

  @override
  String speciesLabel(String species) {
    return 'Species: $species';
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
    return 'Bought on: $date';
  }

  @override
  String fromPlot(String plotId) {
    return 'From plot: $plotId';
  }

  @override
  String get noPlotFound => 'No plot found';

  @override
  String errorWithParam(String error) {
    return 'Error: $error';
  }

  @override
  String get loadingData => 'Loading data...';

  @override
  String get pdfGenerationError => 'Error generating PDF';

  @override
  String containerIsEmpty(String containerType, String id) {
    return '$containerType $id is empty';
  }

  @override
  String idWithBrackets(String id) {
    return '(ID: $id)';
  }

  @override
  String get buyCoffee => 'Buy coffee';

  @override
  String get sellOffline => 'Sell offline';

  @override
  String get changeProcessingState => 'Change processing/quality state';

  @override
  String get changeLocation => 'Change location';

  @override
  String get selectQualityCriteria => 'Select quality criteria';

  @override
  String get selectProcessingState => 'Select processing state';

  @override
  String pdfError(String error) {
    return 'PDF error: $error';
  }

  @override
  String get errorSendingEmailWithError => 'Error sending email';

  @override
  String get signOut => 'Sign out';

  @override
  String get resendEmail => 'Resend email!';

  @override
  String get waitingForEmailVerification =>
      'Waiting for email verification. Please check your inbox and confirm your email.';

  @override
  String get emailVerification => 'Email verification';

  @override
  String get securityError => 'Security error';

  @override
  String get securityErrorMessage =>
      'We could not generate the setup for digital signage. Please try again later making sure you have internet connection.';

  @override
  String get closeApp => 'Close App';

  @override
  String get activateAppFirstTime =>
      'To activate the app the first time, please connect to the internet for authentication!';

  @override
  String get localizationConfigError => 'Localization Configuration Error';

  @override
  String get localizationErrorCannotSend =>
      'Localization error - cannot send verification email';

  @override
  String get localizationErrorAppLocalizationsDelegateIsMissing =>
      'AppLocalizations.delegate is missing in main.dart\nlocalizationsDelegates configuration';

  @override
  String get poweredByOpenRAL => 'powered by openRAL by permarobotics';

  @override
  String get debugUploadingUserProfile =>
      'DEBUG: Uploading user profile to the cloud...';

  @override
  String get uidAlreadyExists =>
      'This ID already exists, please chose another one';

  @override
  String get selectItemToSell => 'Please select an item to sell';

  @override
  String get debugDeleteContainer => 'Delete container (Debug)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageGerman => 'German';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languageFrench => 'French';

  @override
  String get selectAll => 'Select All';

  @override
  String get generateDDS => 'Generate DDS';

  @override
  String get ddsGenerationDemo =>
      'DDS generation is only available in demo mode';

  @override
  String get sampleOperator => 'Sample Operator';

  @override
  String get sampleAddress => 'Sample Address';

  @override
  String get sampleEori => 'Sample EORI';

  @override
  String get sampleHsCode => 'Sample HS Code';

  @override
  String get sampleDescription => 'Sample Description';

  @override
  String get sampleTradeName => 'Sample Trade Name';

  @override
  String get sampleScientificName => 'Sample Scientific Name';

  @override
  String get sampleQuantity => 'Sample Quantity';

  @override
  String get sampleCountry => 'Sample Country';

  @override
  String get sampleName => 'Sample Name';

  @override
  String get sampleFunction => 'Sample Function';

  @override
  String get scanQRCode => 'Scan QR Code';

  @override
  String get errorLabel => 'Error';

  @override
  String get welcomeToApp => 'Welcome to TraceFoodChain';

  @override
  String get signInMessage =>
      'Please sign in or sign up to ensure the security and integrity of our food chain tracking system.';

  @override
  String get password => 'Password';

  @override
  String get pleaseEnterEmail => 'Please enter your email';

  @override
  String get pleaseEnterPassword => 'Please enter your password';

  @override
  String get signInSignUp => 'Sign In / Sign Up';

  @override
  String get helpButtonTooltip => 'Open Help';

  @override
  String get errorOpeningUrl => 'Could not open help page';

  @override
  String get weakPasswordError => 'The password provided is too weak.';

  @override
  String get emailAlreadyInUseError =>
      'An account already exists for that email.';

  @override
  String get invalidEmailError => 'The email address is not valid.';

  @override
  String get userDisabledError => 'This user has been disabled.';

  @override
  String get wrongPasswordError => 'Wrong password provided for that user.';

  @override
  String get undefinedError => 'An undefined error happened.';

  @override
  String get error => 'Error';

  @override
  String get aggregateItems => 'Aggregate items';

  @override
  String get addNewEmptyItem => 'Add new empty item';

  @override
  String get selectBuyCoffeeOption => 'Select Buy Coffee Option';

  @override
  String get selectSellCoffeeOption => 'Select Sell Coffee Option';

  @override
  String get deviceToCloud => 'Device-to-cloud';

  @override
  String get deviceToDevice => 'Device-to-device';

  @override
  String get ciatFirstSale => 'CIAT first sale';

  @override
  String get buyCoffeeDeviceToDevice => 'Buy Coffee (device-to-device)';

  @override
  String get scanSelectFutureContainer => 'Scan/select target container';

  @override
  String get scanContainerInstructions =>
      'Use QR-Code/NFC or select manually to specify where the coffee will be stored.';

  @override
  String get presentInfoToSeller => 'Present information to seller';

  @override
  String get presentInfoToSellerInstructions =>
      'Show the QR code or NFC tag to the seller to initiate the transaction.';

  @override
  String get receiveDataFromSeller => 'Receive data from seller';

  @override
  String get receiveDataFromSellerInstructions =>
      'Scan the QR code or NFC tag from the seller\'s device to complete the transaction.';

  @override
  String get present => 'PRESENT';

  @override
  String get receive => 'RECEIVE';

  @override
  String get back => 'BACK';

  @override
  String get next => 'NEXT';

  @override
  String get buyCoffeeCiatFirstSale => 'Buy Coffee (CIAT First Sale)';

  @override
  String get scanSellerTag => 'Scan tag provided by seller';

  @override
  String get scanSellerTagInstructions =>
      'Use QR-Code or NFC from seller to specify the coffee that you are about to buy.';

  @override
  String get enterCoffeeInfo => 'Enter coffee information';

  @override
  String get enterCoffeeInfoInstructions =>
      'Provide details about the coffee being purchased.';

  @override
  String get scanReceivingContainer =>
      'Scan tag of the receiving container (sack, storage, building, truck...)';

  @override
  String get scanReceivingContainerInstructions =>
      'Specify where the coffee is transferred to.';

  @override
  String get coffeeInformation => 'Coffee Information';

  @override
  String get countryOfOrigin => 'Country of Origin';

  @override
  String get selectCountry => 'Select Country';

  @override
  String get selectSpecies => 'Select Species';

  @override
  String get enterQuantity => 'Enter quantity';

  @override
  String get start => 'START!';

  @override
  String get scan => 'SCAN!';

  @override
  String get species => 'Species';

  @override
  String get processingState => 'Processing State';

  @override
  String get qualityReductionCriteria => 'Quality Reduction Criteria';

  @override
  String get sellCoffeeDeviceToDevice => 'Sell Coffee (device-to-device)';

  @override
  String get scanBuyerInfo => 'Scan information provided by buyer';

  @override
  String get scanBuyerInfoInstructions =>
      'Use your smartphone camera or NFC to read initial information from buyer';

  @override
  String get presentInfoToBuyer =>
      'Present information to the buyer to finish sale';

  @override
  String get presentInfoToBuyerInstructions =>
      'Specify where the coffee is transferred to.';

  @override
  String get selectFromDatabase => 'Select from database';

  @override
  String get notSynced => 'Not synced to cloud';

  @override
  String get synced => 'Synced with cloud';

  @override
  String get inbox => 'Inbox';

  @override
  String get sendFeedback => 'Send Feedback';

  @override
  String get fillInReminder => 'Please fill all fields correctly';

  @override
  String get manual => 'Manual entry';

  @override
  String get selectCountryFirst => 'Please select country first!';

  @override
  String get inputOfAdditionalInformation =>
      'Input of additional information is mandatory!';

  @override
  String get provideValidContainer =>
      'Please provide a valid receiving container tag.';

  @override
  String get buttonNext => 'NEXT';

  @override
  String get buttonScan => 'SCAN!';

  @override
  String get buttonStart => 'START!';

  @override
  String get buttonBack => 'BACK';

  @override
  String get locationPermissionsDenied => 'Location permissions are denied';

  @override
  String get locationPermissionsPermanentlyDenied =>
      'Location permissions are permanently denied';

  @override
  String get errorSyncToCloud => 'Error syncing data to cloud';

  @override
  String get errorBadRequest =>
      'Server Error: Bad Request - Invalid data or incorrect digital signature';

  @override
  String get errorMergeConflict =>
      'Server Error: Merge Conflict - Data exists in different versions';

  @override
  String get errorServiceUnavailable => 'Server Error: Service Unavailable';

  @override
  String get errorUnauthorized => 'Server Error: Unauthorized';

  @override
  String get errorForbidden => 'Server Error: Forbidden';

  @override
  String get errorNotFound => 'Server Error: Not Found';

  @override
  String get errorInternalServerError => 'Server Error: Internal Server Error';

  @override
  String get errorGatewayTimeout => 'Server Error: Gateway Timeout';

  @override
  String get errorUnknown => 'Unknown error';

  @override
  String get errorNoCloudConnectionProperties =>
      'No cloud connection properties found';

  @override
  String get syncToCloudSuccessful => 'Sync to cloud successful';

  @override
  String get testModeActive => 'Test mode active';

  @override
  String get dataMode => 'Data mode';

  @override
  String get testMode => 'Test mode';

  @override
  String get realMode => 'Production mode';

  @override
  String get nologoutpossible =>
      'Logout only possible when connected to the internet';

  @override
  String get manuallySyncingWith => 'Manually syncing with';

  @override
  String get syncingWith => 'Syncing with';

  @override
  String get syncCheckingLocalData => 'Checking local data';

  @override
  String get syncInProgress => 'Synchronization in progress...';

  @override
  String get newKeypairNeeded =>
      'No private key found - generating new keypair...';

  @override
  String get failedToInitializeKeyManagement =>
      'WARNING: Failed to initialize key management!';

  @override
  String get newUserProfileNeeded =>
      'User profile not found in local database - creating new one...';

  @override
  String get coffeeIsBought => 'Coffee is bought';

  @override
  String get coffeeIsSold => 'Coffee is sold';

  @override
  String get generatingItem => 'Generating item...';

  @override
  String get processing => 'Processing data...';

  @override
  String get setItemName => 'Set item name';

  @override
  String get unnamedObject => 'Unnamed object';

  @override
  String get capacity => 'Capacity';

  @override
  String get freeCapacity => 'Free capacity';

  @override
  String get selectContainerForItems => 'Select container for items';

  @override
  String get selectContainer => 'Select container';

  @override
  String get enterUIDhere => 'Enter UID here';

  @override
  String get excelFileDownloaded => 'Excel file downloaded';

  @override
  String get excelFileSavedAt => 'Excel file saved at';

  @override
  String get failedToGenerateExcelFile => 'Failed to generate Excel file';

  @override
  String get downloadGeoJSON => 'Download GeoJSON';

  @override
  String get downloadKML => 'Download KML';

  @override
  String get copyGeoId => 'Copy Geo ID';

  @override
  String get fieldCoordinatesDownloaded => 'Field coordinates downloaded';

  @override
  String get noCoordinatesAvailable =>
      'No coordinates available for this field';

  @override
  String get editEntry => 'Edit';

  @override
  String get editFarmerTitle => 'Edit Farmer';

  @override
  String get editFarmTitle => 'Edit Farm';

  @override
  String get changesSaved => 'Changes saved successfully';

  @override
  String get editWindowExpired => 'Edit window expired (24 h)';

  @override
  String within24hEdit(int hours) {
    return 'Editable for $hours more hours';
  }

  @override
  String get exportUsersCsv => 'Export as CSV';

  @override
  String get noUsersToExport => 'No users to export';

  @override
  String usersExportedCsv(int count) {
    return '$count users exported';
  }

  @override
  String get errorExportingUsers => 'Error exporting users';

  @override
  String get exportToExcel => 'Export to Excel';

  @override
  String get resetPasswordEmailSent => 'Reset password email sent';

  @override
  String get forgotPasswordQuestion => 'Forgot your password?';

  @override
  String get weightEquivalentGreenBeanKg =>
      'weight equivalent in kg green beans';

  @override
  String get login => 'Login';

  @override
  String get pleaseEnterEmailAndPassword => 'Please enter email and password';

  @override
  String get loggingIn => 'Logging in...';

  @override
  String get loginFailed => 'Login failed';

  @override
  String get gettingAuthorityToken => 'Getting authority token...';

  @override
  String get fieldRegistry => 'Field Registry';

  @override
  String get fieldRegistryTitle => 'Registered Fields';

  @override
  String get fieldName => 'Field Name';

  @override
  String get geoId => 'Geo ID';

  @override
  String get area => 'Area';

  @override
  String get registerNewFields => 'Register New Fields';

  @override
  String get uploadCsv => 'Upload CSV';

  @override
  String get fastUpload => 'Fast Upload';

  @override
  String get fastUploadTitle => 'Fast Upload – Bulk Field Registration';

  @override
  String get fastUploadCsvSection => 'CSV / Excel File';

  @override
  String get fastUploadPickCsv => 'Select CSV / Excel File';

  @override
  String get fastUploadActionSection => 'Action';

  @override
  String get fastUploadProcess => 'Process & Upload';

  @override
  String get fastUploadProcessing => 'Processing…';

  @override
  String get fastUploadReset => 'Reset';

  @override
  String get fastUploadFormatHint => 'Supported Formats';

  @override
  String fastUploadSaveGeoIds(int count) {
    return 'Save GeoIDs ($count)';
  }

  @override
  String get fastUploadDryRun => 'Dry-Run Preview';

  @override
  String get fastUploadPersisting => 'Persisting…';

  @override
  String get fastUploadPersistenceComplete => 'Persistence complete';

  @override
  String fastUploadPersistToDb(int count) {
    return 'Persist to DB ($count)';
  }

  @override
  String get fastUploadFormatHintBody =>
      'CSV columns:\nname, dni, polygon\n\nPolygon format:\n[-88.36,14.79];\n[-88.37,14.79];...\n\nXLSX columns:\nsite, lat, lon, GeoID,\nassignedPersonName,\nMunicipality, Community,\nIntermediary, Buyer,\nproductiveCoffeeArea\nLastHarvestInHectares\n\nXLSX builds a pseudo\npolygon from centroid\n+ area.';

  @override
  String get fuLogOpeningFilePicker => 'Opening file picker…';

  @override
  String get fuLogCancelled => 'Cancelled – no file selected.';

  @override
  String fuLogFileSelected(String name, String size) {
    return 'File: $name  ($size)';
  }

  @override
  String get fuLogWebPlatform => 'Web platform detected – reading via stream…';

  @override
  String fuLogBytesReceived(String size) {
    return '$size bytes received';
  }

  @override
  String get fuLogNativePlatform =>
      'Native platform detected – reading via file…';

  @override
  String fuLogBytesRead(String size) {
    return '$size bytes read';
  }

  @override
  String get fuLogCsvLoaded => 'CSV loaded successfully';

  @override
  String fuLogTotalLines(int count) {
    return 'Total lines : $count';
  }

  @override
  String fuLogTotalChars(int count) {
    return 'Total chars : $count';
  }

  @override
  String get fuLogFirst120 => 'First 120 characters:';

  @override
  String get fuLogCsvReady => 'CSV ready. Click \"Process & Upload\".';

  @override
  String fuLogFileLoadError(String error) {
    return 'ERROR loading file: $error';
  }

  @override
  String get fuLogNoCsvLoaded =>
      'No CSV file loaded – please select a file first.';

  @override
  String get fuLogUploadStarted => 'Fast Upload started';

  @override
  String get fuLogStep1 => 'STEP 1: PARSE CSV';

  @override
  String get fuLogNoPolygons => 'No valid polygons found – aborting.';

  @override
  String fuLogPolygonsExtracted(int count) {
    return '$count polygon(s) successfully extracted';
  }

  @override
  String fuLogFieldNamesCached(int count) {
    return 'Field names cached (for result correlation): $count';
  }

  @override
  String get fuLogStep2 => 'STEP 2: CREATE GEOJSON';

  @override
  String get fuLogFeatureCollectionCreated => 'FeatureCollection created';

  @override
  String fuLogFeatures(int count) {
    return 'Features : $count';
  }

  @override
  String fuLogSize(String size) {
    return 'Size    : $size';
  }

  @override
  String fuLogFeature0Points(int count) {
    return 'Feature 0: $count coordinate points';
  }

  @override
  String get fuLogStep3 => 'STEP 3: AUTHENTICATION';

  @override
  String get fuLogCredentialsMissing => 'API credentials missing in .env file!';

  @override
  String fuLogCredentialsNeeded(String key) {
    return 'Required: $key';
  }

  @override
  String fuLogEmail(String email) {
    return 'E-mail: $email';
  }

  @override
  String get fuLogConnecting => 'Connecting to AgStack User Registry…';

  @override
  String get fuLogServiceInitialized => 'Service initialized';

  @override
  String get fuLogLoginFailed => 'Login failed – check credentials.';

  @override
  String get fuLogLoginSuccess => 'Login successful';

  @override
  String fuLogTokenPreview(String preview) {
    return 'Bearer token (first 20 chars): $preview…';
  }

  @override
  String get fuLogStep4 => 'STEP 4: UPLOAD (MULTIPART)';

  @override
  String get fuLogSendingMultipart => 'Sending multipart/form-data…';

  @override
  String fuLogPolygonCount(int count) {
    return 'Polygons : $count';
  }

  @override
  String fuLogTimeout(String label, int seconds, int count) {
    return 'Timeout  : $label  (${seconds}s = $count × 2s + 60s buffer)';
  }

  @override
  String get fuLogWaitingForServer => 'Waiting for server response…';

  @override
  String get fuLogStep5 => 'STEP 5: SERVER RESPONSE';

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
    return 'Response size: $size';
  }

  @override
  String fuLogUploadSuccess(int code) {
    return 'Upload successful (HTTP $code)';
  }

  @override
  String fuLogServerError(int code) {
    return 'Server error (HTTP $code)';
  }

  @override
  String get fuLogLoggedOut => 'Logged out from User Registry';

  @override
  String get fuLogLogoutFailed => 'Logout failed (ignored)';

  @override
  String fuLogException(String error) {
    return 'EXCEPTION: $error';
  }

  @override
  String get fuLogProcessDone => 'Process complete';

  @override
  String fuLogSavingGeoIds(int count, String filename) {
    return 'Saving $count GeoIDs as \"$filename\"…';
  }

  @override
  String fuLogGeoIdsSaved(String filename) {
    return 'File saved/downloaded: $filename';
  }

  @override
  String fuLogSaveError(String error) {
    return 'Error saving: $error';
  }

  @override
  String get fuLogRawPreview => 'JSON RESPONSE (RAW PREVIEW)';

  @override
  String get fuLogDetailedAnalysis => 'DETAILED RESULT ANALYSIS';

  @override
  String get fuLogNotJsonObject =>
      'Response is not a JSON object – raw display:';

  @override
  String fuLogServerMessage(String msg) {
    return 'Server message: $msg';
  }

  @override
  String get fuLogNoResultsArray => 'No \"results\" array in response.';

  @override
  String get fuLogFullResponse => 'Full response (formatted):';

  @override
  String fuLogTotalResults(int count) {
    return 'Total results: $count';
  }

  @override
  String fuLogEntryNotObject(int index, String value) {
    return 'Entry $index is not an object: $value';
  }

  @override
  String get fuLogStatusNew => '✅ NEWLY REGISTERED';

  @override
  String get fuLogStatusExisting => 'ℹ️  ALREADY EXISTS';

  @override
  String fuLogStatusError(String status) {
    return '❌ ERROR ($status)';
  }

  @override
  String fuLogGeoIdSource(String id, String src) {
    return 'Geo-ID  : $id  (field: $src)';
  }

  @override
  String get fuLogGeoIdMissing => 'Geo-ID  : (not available)';

  @override
  String fuLogApiMessage(String msg) {
    return 'Message : $msg';
  }

  @override
  String fuLogCoordPoints(int count) {
    return 'Points  : $count coordinate points in polygon';
  }

  @override
  String get fuLogSummary => 'SUMMARY';

  @override
  String fuLogSummaryTotal(int count) {
    return 'Total                   : $count';
  }

  @override
  String fuLogSummaryNew(int count) {
    return '✅ Newly registered      : $count';
  }

  @override
  String fuLogSummaryExisting(int count) {
    return 'ℹ️  Already exists        : $count';
  }

  @override
  String fuLogSummaryErrors(int count) {
    return '❌ Errors                : $count';
  }

  @override
  String get fuLogErrorDetails => 'Error details:';

  @override
  String fuLogGeoIdsReadyForExport(int count) {
    return '$count GeoIDs ready for export';
  }

  @override
  String get fuLogClickSaveButton =>
      '→ Click \"Save GeoIDs\" button in the left panel';

  @override
  String fuLogParseError(String error) {
    return 'Error parsing response: $error';
  }

  @override
  String get fuLogRawText => 'Raw response text:';

  @override
  String fuLogDelimiterDetected(String delimiter, int semicolons, int commas) {
    return 'Delimiter detected: \"$delimiter\" ($semicolons semicolons vs. $commas commas outside quotes)';
  }

  @override
  String get fuLogEolWindows => 'Line ending: Windows (\\r\\n)';

  @override
  String get fuLogEolMac => 'Line ending: Mac OS Classic (\\r)';

  @override
  String get fuLogEolUnix => 'Line ending: Unix/macOS (\\n)';

  @override
  String fuLogParsedRows(int count) {
    return 'Parsed rows: $count (incl. header)';
  }

  @override
  String get fuLogNoCsvDataRows => 'CSV contains no data rows';

  @override
  String fuLogHeaderColumns(String cols) {
    return 'Header columns: $cols';
  }

  @override
  String get fuLogNoPolygonColumn =>
      'No \"polygon\"/\"coordinates\"/\"koordinaten\" column found';

  @override
  String fuLogAvailableColumns(String cols) {
    return 'Available columns: $cols';
  }

  @override
  String fuLogPolygonColumn(int index, String name) {
    return 'Polygon column  : index $index (name: \"$name\")';
  }

  @override
  String fuLogNameColumn(int index, String name) {
    return 'Name column     : index $index (name: \"$name\")';
  }

  @override
  String get fuLogNoNameColumn =>
      'Name column     : not found – generated name will be used';

  @override
  String fuLogRowTooShort(int row, int count, int need) {
    return 'Row $row: only $count columns present (need > $need) → skipped';
  }

  @override
  String fuLogEmptyCoords(int row, String name) {
    return 'Row $row \"$name\": coordinate cell is empty → skipped';
  }

  @override
  String fuLogTooFewPoints(int row, String name) {
    return 'Row $row \"$name\": fewer than 4 polygon points → skipped';
  }

  @override
  String fuLogRowParsed(int row, String name, int count) {
    return '✔ Row $row  \"$name\"  →  $count points';
  }

  @override
  String fuLogSkipped(int count) {
    return '$count row(s) skipped';
  }

  @override
  String fuLogParseSummary(int features, int skipped) {
    return 'Successfully parsed: $features features, skipped: $skipped';
  }

  @override
  String get fuLogEncodingUtf8 => 'Encoding: UTF-8';

  @override
  String get fuLogEncodingLatin1 => 'Encoding: Latin-1 (ISO-8859-1)';

  @override
  String get fuLogEncodingFallback =>
      'Encoding: UTF-8 (allow malformed – fallback)';

  @override
  String fuLogPersistHeader(int count) {
    return 'DATABASE PERSISTENCE ($count fields)';
  }

  @override
  String get fuLogPersistSubtitle =>
      'Running in background – upload results are being saved to DB';

  @override
  String fuLogDryRunHeader(int count) {
    return '🔍 DRY-RUN PREVIEW ($count fields) – NO DB CHANGES';
  }

  @override
  String get fuLogDryRunSubtitle =>
      'Shows what would be persisted. No database interaction.';

  @override
  String get fuLogDryRunWouldCreate =>
      '   🔍 [DRY-RUN] Would create via generateDigitalSibling';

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
    return '      Coordinates : $count points (first: $first)';
  }

  @override
  String fuLogDryRunQuerying(String geoId) {
    return '   🔍 [DRY-RUN] Querying Firebase for GeoID: $geoId';
  }

  @override
  String get fuLogDryRunNotFound => '      DB result   : ⚠️  No entry found';

  @override
  String get fuLogDryRunWouldCreateNew =>
      '      Action      : → would create via generateDigitalSibling';

  @override
  String get fuLogDryRunFound => '      DB result   : ✅ Entry found';

  @override
  String fuLogDryRunDbName(String name) {
    return '      DB name     : $name';
  }

  @override
  String fuLogDryRunFlags(String b, String d, String o) {
    return '      hasBoundaries: $b  |  hasStartDate: $d  |  hasOwner: $o';
  }

  @override
  String get fuLogDryRunNoChange => '      Action      : ℹ️  No changes needed';

  @override
  String fuLogDryRunActions(String actions) {
    return '      Action      : → $actions';
  }

  @override
  String fuLogDryRunAddOwner(String uid) {
    return 'Add owner ($uid)';
  }

  @override
  String get fuLogDryRunSetBoundaries => 'Set boundaries';

  @override
  String get fuLogDryRunSetStartDate => 'Set existenceStarts';

  @override
  String fuLogDryRunSetName(String name) {
    return 'Set name → $name';
  }

  @override
  String fuLogPersistedNew(String geoId) {
    return '   ✅ Created  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedUpdated(String geoId) {
    return '   ✅ Updated  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedAlreadyFull(String geoId) {
    return '   ℹ️  Already complete  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedNewFromExisting(String geoId) {
    return '   ✅ Created (was already registered at API)  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistError(String error) {
    return '   ❌ Error: $error';
  }

  @override
  String get fuLogPersistDone => 'PERSISTENCE COMPLETE';

  @override
  String fuLogPersistSummaryNew(int count) {
    return '   ✅ Created     : $count';
  }

  @override
  String fuLogPersistSummaryUpdated(int count) {
    return '   ✅ Updated     : $count';
  }

  @override
  String get fuLogDryRunDone => 'DRY-RUN COMPLETE – nothing was written';

  @override
  String fuLogDryRunSummaryNew(int count) {
    return '   🔍 Would create  : $count';
  }

  @override
  String fuLogDryRunSummaryUpdated(int count) {
    return '   🔍 Would update  : $count';
  }

  @override
  String fuLogPersistSummaryErrors(int count) {
    return '   ❌ Errors        : $count';
  }

  @override
  String get selectCsvFile => 'Select CSV File';

  @override
  String get csvUploadSuccess => 'CSV uploaded successfully';

  @override
  String get csvUploadError => 'Error uploading CSV';

  @override
  String get registering => 'Registering...';

  @override
  String get registrationComplete => 'Registration complete';

  @override
  String get registrationError => 'Registration error';

  @override
  String get fieldAlreadyExists => 'Field already exists';

  @override
  String get noFieldsRegistered => 'No fields registered';

  @override
  String get csvFormatInfo => 'CSV Format: Name, Description, Coordinates';

  @override
  String get invalidCsvFormat => 'Invalid CSV format';

  @override
  String get fieldRegisteredSuccessfully => 'Field registered successfully';

  @override
  String get progressStep1InitializingServices =>
      'Step 1: Initializing services...';

  @override
  String get progressStep1UserRegistryLogin => 'Step 1: User Registry login...';

  @override
  String get progressStep2RegisteringField =>
      'Step 2: Registering field with Asset Registry...';

  @override
  String get progressStep2FieldRegisteredSuccessfully =>
      'Step 2: Field successfully registered, extracting GeoID...';

  @override
  String get progressStep2FieldAlreadyExists =>
      'Step 2: Field already exists, extracting GeoID...';

  @override
  String progressStep3CheckingCentralDatabase(String geoId) {
    return 'Step 3: Checking central database (GeoID: $geoId)...';
  }

  @override
  String get progressStep3FieldNotFoundInCentralDb =>
      'Step 3: Field not found in central database - proceeding with local registration...';

  @override
  String get processingCsvFile => 'Processing CSV file...';

  @override
  String get fieldRegistrationInProgress => 'Field registration in progress...';

  @override
  String fieldXOfTotal(String current, String total) {
    return 'Field $current of $total';
  }

  @override
  String get loadingConnectingCloud => 'Connecting to cloud database...';

  @override
  String loadingProcessingFields(String count) {
    return '$count fields received, processing data...';
  }

  @override
  String loadingFieldDetailsProgress(
      String current, String total, String name) {
    return 'Loading details: $current / $total – $name';
  }

  @override
  String get loadingSortingFields => 'Sorting fields by date...';

  @override
  String currentField(String fieldName) {
    return 'Current field: $fieldName';
  }

  @override
  String fieldRegistrationSuccessMessage(String fieldName) {
    return '✅ Field \"$fieldName\" successfully registered!';
  }

  @override
  String fieldRegistrationErrorMessage(String fieldName, String error) {
    return '❌ Error with \"$fieldName\": $error';
  }

  @override
  String fieldAlreadyExistsGeoIdExtracted(String geoId) {
    return '✅ Field already exists - GeoID successfully extracted: $geoId';
  }

  @override
  String fieldAlreadyExistsGeoIdFailed(String error) {
    return '⚠️ Field already exists - Failed to extract GeoID: $error';
  }

  @override
  String get fieldNameDiscrepancyTitle => 'Field Name Discrepancy';

  @override
  String fieldNameDiscrepancyMessage(String existingName, String newName) {
    return 'The GeoID already exists in the database with the name \"$existingName\", but is being uploaded as \"$newName\". Which name should be used?';
  }

  @override
  String fieldNameDiscrepancyKeepExisting(String existingName) {
    return 'Keep existing ($existingName)';
  }

  @override
  String fieldNameDiscrepancyUseNew(String newName) {
    return 'Use new ($newName)';
  }

  @override
  String get fieldNameDiscrepancyCancel => 'Cancel import';

  @override
  String fieldRegistrationNewGeoIdExtracted(String geoId) {
    return '✅ New field registered - GeoID successfully extracted: $geoId';
  }

  @override
  String fieldRegistrationNewGeoIdFailed(String error) {
    return '⚠️ New field registered - Failed to extract GeoID: $error';
  }

  @override
  String get csvProcessingComplete => 'CSV Processing Complete';

  @override
  String get fieldsSuccessfullyRegistered => 'fields successfully registered';

  @override
  String get fieldsAlreadyExisted => 'fields already existed';

  @override
  String get fieldsWithErrors => 'fields had errors';

  @override
  String get unnamedField => 'Unnamed Field';

  @override
  String get unknown => 'Unknown';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysAgo(String days) {
    return '$days days ago';
  }

  @override
  String weeksAgo(String weeks, String plural) {
    return '$weeks week$plural ago';
  }

  @override
  String monthsAgo(String months, String plural) {
    return '$months month$plural ago';
  }

  @override
  String yearsAgo(String years, String plural) {
    return '$years year$plural ago';
  }

  @override
  String get allFields => 'All Fields';

  @override
  String get registeredToday => 'Registered Today';

  @override
  String get lastWeek => 'Last Week';

  @override
  String get lastMonth => 'Last Month';

  @override
  String get lastYear => 'Last Year';

  @override
  String get filterByRegistrationDate => 'Filter by registration date';

  @override
  String get registrationErrors => 'Registration Errors';

  @override
  String get noFieldsForSelectedTimeframe =>
      'No fields for the selected timeframe';

  @override
  String get searchFields => 'Search fields...';

  @override
  String noFieldsForSearch(String query) {
    return 'No fields found for \"$query\"';
  }

  @override
  String get loadMore => 'Load More';

  @override
  String get loadAll => 'Load All';

  @override
  String get loadAllFieldsTitle => 'Load All Fields';

  @override
  String get loadAllFieldsWarning =>
      'Loading all fields in the selected timeframe may take a very long time (several minutes). Do you want to continue?';

  @override
  String registeredOn(String date) {
    return 'Registered on';
  }

  @override
  String fieldsCountSorted(String count, String total, String totalSingular) {
    String _temp0 = intl.Intl.selectLogic(
      totalSingular,
      {
        '1': 'field',
        'other': 'fields',
      },
    );
    return '$count of $total $_temp0 (sorted by date)';
  }

  @override
  String csvLineError(String line, String error) {
    return 'Line $line: $error';
  }

  @override
  String csvLineNameCoordinatesRequired(String line) {
    return 'Line $line: Name and coordinates are required';
  }

  @override
  String csvLineRegistrationError(String line, String error) {
    return 'Line $line: Registration error - $error';
  }

  @override
  String get registeredOnLabel => 'Registered on';

  @override
  String get specificDateLabel => 'Specific Date';

  @override
  String get archiveContainer => 'Archive Container';

  @override
  String get containerSuccessfullyArchived =>
      'Container was successfully archived.';

  @override
  String get showArchivedContainers => 'Show also archived containers';

  @override
  String get archivedContainersVisible => 'Archived containers are shown';

  @override
  String get archivedContainersHidden => 'Archived containers are hidden';

  @override
  String get searchContainers => 'Search containers...';

  @override
  String get sort => 'Sort';

  @override
  String get sortByNameAsc => 'Name (A-Z)';

  @override
  String get sortByNameDesc => 'Name (Z-A)';

  @override
  String get sortByIdAsc => 'ID (ascending)';

  @override
  String get sortByIdDesc => 'ID (descending)';

  @override
  String get sortByDateAsc => 'Date (oldest first)';

  @override
  String get sortByDateDesc => 'Date (newest first)';

  @override
  String noSearchResults(Object searchTerm) {
    return 'No containers found matching \"$searchTerm\"';
  }

  @override
  String get profileSetup => 'Complete Profile';

  @override
  String get welcomeCompleteProfile => 'Welcome! Complete your profile';

  @override
  String get profileSetupDescription =>
      'Please provide some additional information to complete your profile.';

  @override
  String get profilePicture => 'Profile Picture';

  @override
  String get tapToAddPhoto => 'Tap here to add a photo';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get nationality => 'Nationality';

  @override
  String get role => 'Role';

  @override
  String get pleaseEnterFirstName => 'Please enter your first name';

  @override
  String get pleaseEnterLastName => 'Please enter your last name';

  @override
  String get pleaseSelectRole => 'Please select a role';

  @override
  String get saving => 'Saving...';

  @override
  String get completeProfile => 'Complete Profile';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get userProfile => 'User Profile';

  @override
  String get viewAndEditProfile => 'View and edit profile';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get roleAndLocation => 'Role & Location';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get yourAssignedRole => 'Your assigned role';

  @override
  String get roleRequestedWaitingApproval =>
      'Role requested - waiting for admin approval';

  @override
  String get rolesLoading => 'Loading roles...';

  @override
  String get requestDesiredRole => 'Request desired role';

  @override
  String get roleRequestMustBeApproved =>
      'Your role request must be approved by an admin';

  @override
  String get cropImage => 'Crop Image';

  @override
  String get selectImageSource => 'Select Image Source';

  @override
  String get fromCamera => 'Camera';

  @override
  String get fromGallery => 'Gallery';

  @override
  String get imageUploadError => 'Error uploading image. Please try again.';

  @override
  String get uploadingFile => 'Uploading your file...';

  @override
  String uploadProgress(String progress) {
    return '$progress% uploaded';
  }

  @override
  String get uploadSuccess => 'Upload successful';

  @override
  String get uploadFailed => 'Upload failed. Please try again.';

  @override
  String get uploadCanceled => 'Upload canceled';

  @override
  String imageProcessingError(String error) {
    return 'Error processing image: $error';
  }

  @override
  String get pleaseSelectCountry => 'Please select your country.';

  @override
  String profileSaveError(String error) {
    return 'Error saving profile: $error';
  }

  @override
  String get plotRegistrationNotPossible => 'Plot registration is not possible';

  @override
  String get deviceHasNoGps =>
      'This device has no GPS, please use another device';

  @override
  String get gpsDisabledMessage =>
      'Please switch on GPS and allow this device to access GPS data';

  @override
  String get enableGpsButton => 'Enable GPS & Permissions';

  @override
  String get openSettingsButton => 'Open Settings';

  @override
  String get registerFarmFarmer => 'Register Farm/Farmer';

  @override
  String get registerFarm => 'Register Farm';

  @override
  String get registerAdditionalFarm => 'Register Additional Farm';

  @override
  String get registerFarmer => 'Register Farmer';

  @override
  String get registerField => 'Register Field';

  @override
  String get addFarmToFarmer => 'Add Farm';

  @override
  String get addFieldToFarm => 'Add Field';

  @override
  String get recordFieldBoundary => 'Record Field Boundary';

  @override
  String get fieldMustBeLinkedToFarm => 'Field must be linked to a farm';

  @override
  String get noFarmsRegisteredYet => 'No farms registered yet';

  @override
  String get startRecording => 'Start Recording';

  @override
  String get stopRecording => 'Stop Recording';

  @override
  String get addPoint => 'Add Point';

  @override
  String pointsRecorded(int count) {
    return '$count points recorded';
  }

  @override
  String estimatedArea(String area) {
    return 'Estimated area: $area ha';
  }

  @override
  String get qcPending => 'Pending Approval';

  @override
  String get qcApproved => 'Approved';

  @override
  String get qcRejected => 'Rejected';

  @override
  String get approveRegistration => 'Approve';

  @override
  String get rejectRegistration => 'Reject';

  @override
  String get reviewRegistration => 'Review Registration';

  @override
  String get reviewPendingRegistrations => 'Review Pending Registrations';

  @override
  String get farmerDetails => 'Farmer Details';

  @override
  String get farmDetails => 'Farm Details';

  @override
  String get fieldDetails => 'Field Details';

  @override
  String get nationalID => 'National ID';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get fieldArea => 'Field Area (ha)';

  @override
  String get polygonNotClosed => 'Polygon is not closed';

  @override
  String get minimumPointsRequired => 'At least 3 points required';

  @override
  String get farmerInformation => 'Farmer Information';

  @override
  String get farmInformation => 'Farm Information';

  @override
  String get fieldInformation => 'Field Information';

  @override
  String get reviewAllData => 'Review All Data';

  @override
  String get farmName => 'Farm Name';

  @override
  String get farmNameRequired => 'Farm name is required';

  @override
  String get farmAddress => 'Farm Address';

  @override
  String get addAnotherField => 'Add Another Field';

  @override
  String get completeRegistration => 'Complete Registration';

  @override
  String get registrationSuccessful => 'Registration successful';

  @override
  String get registrationFailed => 'Registration failed';

  @override
  String get gpsRequired => 'GPS must be enabled for registration';

  @override
  String get pleaseEnableGps => 'Please enable GPS to continue';

  @override
  String get waitingForGps => 'Waiting for GPS signal...';

  @override
  String get recordingInProgress => 'Recording in progress...';

  @override
  String get statusSavingFarmer => 'Saving farmer data locally...';

  @override
  String get statusSavingFarm => 'Saving farm data locally...';

  @override
  String get statusSigningFarmer => 'Signing & syncing farmer record...';

  @override
  String get statusSigningFarm => 'Signing & syncing farm record...';

  @override
  String get statusSigningImage => 'Signing & syncing image record...';

  @override
  String statusUploadingPhoto(String photoName) {
    return 'Uploading photo: $photoName';
  }

  @override
  String get statusSyncingCloud => 'Syncing with cloud...';

  @override
  String get statusSaved => 'Saved locally.';

  @override
  String get cancelRegistration => 'Leave Registration?';

  @override
  String get cancelRegistrationMessage =>
      'Do you want to leave the field registration?';

  @override
  String get continueRegistration => 'Continue';

  @override
  String get saveAndExit => 'Save and Exit';

  @override
  String get discardData => 'Discard';

  @override
  String get tapToAddPoint => 'Tap button or walk to add points';

  @override
  String minimumDistanceWarning(int meters) {
    return 'Point too close to previous point (min ${meters}m)';
  }

  @override
  String get clearPolygon => 'Clear Polygon';

  @override
  String get undoLastPoint => 'Undo Last Point';

  @override
  String get deletePoint => 'Delete Point?';

  @override
  String deletePointConfirmation(int index) {
    return 'Remove point $index from polygon?';
  }

  @override
  String get delete => 'Delete';

  @override
  String get recordedPoints => 'Recorded Points:';

  @override
  String get current => 'Current';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get closeAutomatically => 'Close automatically?';

  @override
  String get cityName => 'Village/Community';

  @override
  String get municipalityName => 'Municipality';

  @override
  String get stateName => 'State/Department';

  @override
  String get noPendingRegistrations => 'No pending registrations';

  @override
  String get registrationApproved => 'Registration approved';

  @override
  String get registrationRejected => 'Registration rejected';

  @override
  String get rejectionReason => 'Rejection Reason';

  @override
  String get approvalNotes => 'Approval Notes';

  @override
  String assetRegistryRegistrationFailed(String error) {
    return 'Initial Asset Registry registration failed calling API: $error';
  }

  @override
  String get assetRegistryWillBeAttempted =>
      'Note: This field will be registered with the Asset Registry to obtain a GeoID.';

  @override
  String fieldsCount(int count) {
    return '$count field(s)';
  }

  @override
  String get registeredBy => 'Registered by';

  @override
  String get registrationDate => 'Registration Date';

  @override
  String pendingCount(int count) {
    return '$count pending';
  }

  @override
  String get todaysRegistrations => 'Today\'s Registrations';

  @override
  String get registrarDashboard => 'Registrar Dashboard';

  @override
  String get welcome => 'Welcome';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get todaysStatistics => 'Today\'s Statistics';

  @override
  String get registered => 'Registered';

  @override
  String get verified => 'Verified';

  @override
  String get pending => 'Pending';

  @override
  String get continueOrStartNew => 'Continue or start new?';

  @override
  String get unfinishedFieldRecordings =>
      'There are unfinished field recordings:';

  @override
  String get points => 'points';

  @override
  String get startNewField => 'Start new field';

  @override
  String get pinchToZoom => 'Pinch to zoom, long press to edit';

  @override
  String get point => 'Point';

  @override
  String get optionalNotes =>
      'Optional notes (e.g., checked documents, quality assessment)';

  @override
  String get pleaseProvideReason => 'Please provide a reason for rejection';

  @override
  String get objectNotFound => 'Object not found';

  @override
  String get invalidObjectData => 'Invalid object data';

  @override
  String get errorLoadingDetails => 'Error loading details';

  @override
  String get tapToEnlarge => 'Tap to enlarge';

  @override
  String get tapToEnlargeMap => 'Tap to enlarge map';

  @override
  String get nationalIDPhoto => 'National ID Photo';

  @override
  String get errorLoadingImage => 'Error loading image';

  @override
  String get unnamed => 'Unnamed';

  @override
  String get mapView => 'Map View';

  @override
  String get mapTypeLabel => 'Map Type';

  @override
  String get mapTypeNormal => 'Standard';

  @override
  String get mapTypeSatellite => 'Satellite';

  @override
  String get mapTypeHybrid => 'Hybrid';

  @override
  String get mapTypeTerrain => 'Terrain';

  @override
  String get debugDeleteAllObjects => 'DEBUG: Delete All Displayed Objects';

  @override
  String confirmDeleteAllObjects(int count) {
    return 'Are you sure you want to delete all $count displayed objects? This action cannot be undone!';
  }

  @override
  String objectsDeleted(int count) {
    return '$count object(s) deleted';
  }

  @override
  String get errorDeleting => 'Error deleting';

  @override
  String get uidCopiedToClipboard => 'UID copied to clipboard';

  @override
  String get status => 'Status';

  @override
  String get type => 'Type';

  @override
  String get created => 'Created';

  @override
  String get all => 'All';

  @override
  String get farms => 'Farms';

  @override
  String get farmers => 'Farmers';

  @override
  String get fields => 'Fields';

  @override
  String get totalArea => 'Total Area';

  @override
  String get owner => 'Owner';

  @override
  String get country => 'Country';

  @override
  String get polygonPoints => 'Polygon Points';

  @override
  String get gpsQualityAverage => 'GPS Quality (Avg)';

  @override
  String get gpsQualityRange => 'GPS Quality (Range)';

  @override
  String get gpsQualityWarning => 'Poor GPS quality detected (>10m accuracy)';

  @override
  String get qcShowMapView => 'Show all polygons on one map';

  @override
  String get qcShowListView => 'Show list';

  @override
  String get qcMapNoPolygons => 'No field polygons in the current selection';

  @override
  String qcMapVisibleCount(int visible, int total) {
    return '$visible of $total polygons in view';
  }

  @override
  String qcMapCapped(int max) {
    return 'Only the $max least accurate ones are drawn - zoom in for the rest';
  }

  @override
  String get qcMapFitAll => 'Fit all polygons';

  @override
  String get qcMapWorstAccuracy => 'Worst GPS accuracy';

  @override
  String get gpsQualityUnknown => 'No accuracy data';

  @override
  String get gpsQualityManual => 'Manually corrected';

  @override
  String get qcEditPolygon => 'Edit polygon';

  @override
  String get qcEditPolygonHint =>
      'Drag a corner to move it, tap a corner to delete it, tap the field area or one of its edges to add a corner there.';

  @override
  String get qcEditPolygonUndo => 'Undo';

  @override
  String get qcEditPolygonReset => 'Discard changes';

  @override
  String qcEditPolygonSummary(int moved, int added, int deleted) {
    return '$moved moved, $added added, $deleted deleted';
  }

  @override
  String get qcEditPolygonNoChanges => 'No changes to save';

  @override
  String get qcEditPolygonTapTooFar =>
      'Tap closer to the field boundary to add a corner there';

  @override
  String get qcEditPolygonSelfIntersect =>
      'The edges cross each other. Check the polygon - a stray corner makes the area smaller, not larger.';

  @override
  String qcEditPolygonAreaBefore(String area) {
    return 'Before the correction: $area ha';
  }

  @override
  String get qcEditPolygonSaveTitle => 'Save polygon change?';

  @override
  String qcEditPolygonSaveMessage(String area) {
    return 'The corrected field covers $area ha. The change is recorded in the object history and digitally signed.';
  }

  @override
  String get qcEditPolygonDiscardTitle => 'Discard changes?';

  @override
  String get qcEditPolygonDiscardMessage =>
      'The polygon corrections have not been saved and will be lost.';

  @override
  String get qcDeleteCornerTitle => 'Delete corner?';

  @override
  String qcDeleteCornerMessage(int index) {
    return 'Corner $index will be removed from the polygon.';
  }

  @override
  String get qcMinThreeCorners => 'A polygon needs at least three corners';

  @override
  String get qcPolygonSaving => 'Saving polygon change and signing it...';

  @override
  String get qcPolygonSaved => 'Polygon change saved';

  @override
  String get qcPolygonSaveFailed => 'Could not save the polygon change';

  @override
  String get gpsQualityLegend => 'GPS Quality';

  @override
  String get gpsQualityExcellent => 'Excellent';

  @override
  String get gpsQualityGood => 'Good';

  @override
  String get gpsQualityMedium => 'Medium';

  @override
  String get gpsQualityPoor => 'Poor';

  @override
  String get takeIDPhoto => 'Take ID Photo';

  @override
  String get retakeIDPhoto => 'Retake ID Photo';

  @override
  String get farmID => 'Farm ID';

  @override
  String get estimatedCoffeeAreaQuestion => 'Estimated coffee-planted area';

  @override
  String get areaUnit => 'Unit';

  @override
  String get nationalIDPhotoRequired => 'National ID Photo is required';

  @override
  String get idPhotoTaken => 'ID Photo taken successfully';

  @override
  String get placeIDCardInFrame => 'Place ID card within the frame';

  @override
  String get capture => 'Capture';

  @override
  String get errorLoadingUserData =>
      'Error loading user data. Please log out and log in again.';

  @override
  String get gpsSignalExcellent => 'GPS Signal: Excellent';

  @override
  String get gpsSignalGood => 'GPS Signal: Good';

  @override
  String get gpsSignalPoor => 'GPS Signal: Poor';

  @override
  String get viewHistory => 'View History';

  @override
  String get registrationHistory => 'Registration History';

  @override
  String get noRegistrationsFound => 'No registrations found';

  @override
  String get farm => 'Farm';

  @override
  String get farmer => 'Farmer';

  @override
  String get field => 'Field';

  @override
  String get consentFormPhoto => 'Consent Form Photo';

  @override
  String get dataUsageConsent => 'Data Usage Consent';

  @override
  String get dataUsageConsentDetails =>
      'Please take a photo of the signed data usage consent form';

  @override
  String get consentFormPhotoRequired => 'Consent Form Photo is required';

  @override
  String get consentPhotoTaken => 'Consent form photo taken successfully';

  @override
  String get takeConsentFormPhoto => 'Take Consent Form Photo';

  @override
  String get retakeConsentFormPhoto => 'Retake Consent Form Photo';

  @override
  String get consentFormPhoto2 => 'Consent Form Photo 2 (back side)';

  @override
  String get consentFormPhoto2Optional =>
      'Optional: Take a second photo (e.g. back of form)';

  @override
  String get takeConsentFormPhoto2 => 'Take 2nd Consent Photo';

  @override
  String get retakeConsentFormPhoto2 => 'Retake 2nd Consent Photo';

  @override
  String get consentPhoto2Taken => 'Second consent photo taken successfully';

  @override
  String get placeConsentFormInFrame =>
      'Place signed consent form within the frame';

  @override
  String get fieldPhoto => 'Field Photo';

  @override
  String get takeFieldPhoto => 'Take Field Photo';

  @override
  String get retakeFieldPhoto => 'Retake Field Photo';

  @override
  String get fieldPhotoRequired =>
      'A field photo is required to complete the registration';

  @override
  String get fieldPhotoTaken => 'Field photo taken successfully';

  @override
  String get photoTaken => 'Photo taken successfully';

  @override
  String get pleasePhotoField =>
      'Please take a photo of the field before completing the recording';

  @override
  String get fieldPhotoNotInPolygon =>
      'Photo was not taken within the field! Please retake the photo inside the field boundaries (tolerance: 50m).';

  @override
  String get fieldPhotoInvalid => 'Photo location is INVALID!';

  @override
  String get areaUnitSetting => 'Area Unit';

  @override
  String get areaUnitSettingSubtitle => 'Unit for displaying field size';

  @override
  String get unitHectares => 'Hectares (ha)';

  @override
  String get unitManzanas => 'Manzanas (mz)';

  @override
  String get unitAcres => 'Acres (ac)';

  @override
  String get areaCompletionOverlayTitle => 'Calculated Field Area';

  @override
  String get tapToSwitchUnit => 'Tap to switch unit';

  @override
  String get polygonPreviewTitle => 'Verify Polygon';

  @override
  String get polygonPreviewDescription =>
      'Does the captured polygon look correct? If not, you can redo the entire capture.';

  @override
  String get polygonPreviewConfirm => 'Looks correct';

  @override
  String get polygonPreviewRedo => 'Redo capture';

  @override
  String get noEmail => 'No email';

  @override
  String get noValidAdminRole => 'No valid administrator role';

  @override
  String noPermissionForRole(String role) {
    return 'No permission to manage role: $role';
  }

  @override
  String get noValidUserRoleFound => 'No valid user role found';

  @override
  String noPermissionForCurrentRole(String role) {
    return 'No permission to manage current role: $role';
  }

  @override
  String get onlySuperadminCanUpdateEmail =>
      'Only SUPERADMIN can add email addresses';

  @override
  String get emailUpdateOnlineOnly => 'Email update is only available online';

  @override
  String get addEmailTitle => 'Add email';

  @override
  String get emailRequired => 'Email address is required';

  @override
  String emailSaved(String email) {
    return 'Email saved: $email';
  }

  @override
  String uidCopied(String uid) {
    return 'UID copied: $uid';
  }

  @override
  String errorChangingRole(String error) {
    return 'Error changing role: $error';
  }

  @override
  String errorLoadingUser(String error) {
    return 'Error loading user: $error';
  }

  @override
  String errorUpdatingEmail(String error) {
    return 'Error updating email: $error';
  }

  @override
  String noPermissionForUserManagementWithRole(String role) {
    return 'No permission for user management. Your role: $role';
  }

  @override
  String whispMissingGeoJsonWarning(String fields) {
    return 'The following fields have no valid GeoJSON boundary and will be skipped in the deforestation analysis. They will be marked accordingly in the PDF: $fields';
  }

  @override
  String get whispNoGeoJsonLabel => 'No boundary data available';

  @override
  String get whispAnalysisInProgress => 'Analyzing deforestation risk…';

  @override
  String get ddsGeneratingPdf => 'Generating PDF…';

  @override
  String get copy => 'Copy';

  @override
  String whispAnalysisError(String error) {
    return 'Deforestation analysis failed: $error';
  }

  @override
  String get ihcafeDirectoryTitle => 'IHCafé producer directory';

  @override
  String get ihcafeNotAvailable =>
      'Not available on this device yet. Get the IHCafé export file while you are online (about 33 MB) and import it here. Afterwards you can search and select producers completely offline.';

  @override
  String get ihcafeProducersLabel => 'Producers';

  @override
  String get ihcafeDepartamentoLabel => 'Departamento';

  @override
  String get ihcafeProjectLabel => 'Project';

  @override
  String get ihcafeExportedLabel => 'Exported';

  @override
  String get ihcafeImportedLabel => 'Imported';

  @override
  String get ihcafeStoredSizeLabel => 'Stored size';

  @override
  String get ihcafeImportFile => 'Import file';

  @override
  String get ihcafeReplaceFile => 'Replace file';

  @override
  String get ihcafeDeleteTitle => 'Delete IHCafé directory?';

  @override
  String get ihcafeDeleteBody =>
      'The producer list will be removed from this device. You need to import it again to select producers offline.';

  @override
  String get ihcafeMissingTitle => 'IHCafé directory missing';

  @override
  String get ihcafeMissingBody =>
      'The producer list has not been imported on this device yet. Import it once while you are online, then it works offline.';

  @override
  String get ihcafeSelectProducerTitle => 'Select producer from IHCafé';

  @override
  String get ihcafeSelectProducerButton => 'Select producer from IHCafé list';

  @override
  String get ihcafeSearchLabel => 'Name, identidad or clave';

  @override
  String get ihcafeSearchHint => 'e.g. JUAN PEREZ or 0719-1993';

  @override
  String get ihcafeOnlyVigente => 'Only vigente';

  @override
  String get ihcafeTypeToSearch => 'Type at least two characters to search.';

  @override
  String get ihcafeNoProducerFound => 'No producer found.';

  @override
  String ihcafeProducerCount(int count) {
    return '$count producers';
  }

  @override
  String get ihcafeWhichFincaTitle => 'Which finca?';

  @override
  String ihcafeWhichFincaBody(String name, int count) {
    return '$name has $count fincas at IHCafé. Pick the one this farm corresponds to - its finca_id is stored on the farm.';
  }

  @override
  String get ihcafeSkip => 'Skip';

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
  String get ihcafeRemoveLink => 'Remove link to IHCafé record';

  @override
  String get syncSectionTitle => 'Synchronization';

  @override
  String get pauseUploads => 'Pause uploads';

  @override
  String get uploadsPausedHint =>
      'Uploads paused - data is captured locally only';

  @override
  String get uploadsActiveHint => 'Uploads active';

  @override
  String get syncNowButton => 'Sync now';

  @override
  String itemsWaitingForUpload(int count) {
    return '$count item(s) waiting for upload';
  }

  @override
  String get allItemsSynced => 'Everything synchronized';

  @override
  String lastSuccessfulSyncLabel(String time) {
    return 'Last successful sync: $time';
  }

  @override
  String get lastSyncNever => 'never';

  @override
  String get toolsAndSettings => 'Tools & settings';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusOffline => 'Offline';

  @override
  String get gpsNoFix => 'No GPS';

  @override
  String get gpsSearching => 'Searching';

  @override
  String pendingUploadsShort(int count) {
    return '$count open';
  }

  @override
  String get syncedShort => 'Synced';

  @override
  String get uploadPausedShort => 'Paused';

  @override
  String syncResultPushed(int count) {
    return '$count uploaded';
  }

  @override
  String get syncResultNothingToDo => 'Nothing to upload';

  @override
  String syncResultFailed(int count) {
    return '$count failed - will be retried';
  }

  @override
  String syncResultConflicts(int count) {
    return '$count with merge conflict';
  }

  @override
  String get syncAlreadyRunning => 'A synchronization is already running';

  @override
  String syncNextRetry(String time) {
    return 'Next attempt: $time';
  }

  @override
  String syncLastError(String error) {
    return 'Last error: $error';
  }

  @override
  String get pendingItemsTitle => 'Waiting items';

  @override
  String get pendingItemConflict => 'Merge conflict';

  @override
  String get syncPhaseMedia => 'Uploading photos';

  @override
  String get syncPhasePush => 'Uploading data';

  @override
  String get syncPhasePull => 'Downloading data';

  @override
  String get photoNotUploadedYet =>
      'Photo not uploaded yet\n(still on the registrar\'s device)';

  @override
  String get qcSearchHint => 'Search name, DNI/ID, place or registrar...';

  @override
  String get qcAllRegistrars => 'All registrars';

  @override
  String get qcNoMatches => 'No registrations match the filter';

  @override
  String get sortByRegistrar => 'Registrar (A-Z)';

  @override
  String get sortByType => 'Type';

  @override
  String qcResultCount(int count, int total) {
    return '$count of $total shown';
  }

  @override
  String get qcDateOrderUnavailable =>
      'Sorted by load order: the server cannot order the queue by date right now, so the newest entries may not be at the top.';

  @override
  String qcLoadedOfTotal(int loaded, int total) {
    return '$loaded of $total loaded';
  }

  @override
  String get qcLoadMoreAll => 'Load all remaining';

  @override
  String get qcLoadingRegistrations => 'Loading pending registrations...';

  @override
  String qcLoadingDetails(int done, int total) {
    return 'Loading date and registrar... $done/$total';
  }

  @override
  String get qcRegisteringInAssetRegistry =>
      'Registering field in the Asset Registry...';

  @override
  String get qcSavingDecision =>
      'Saving decision and syncing with the cloud...';

  @override
  String get qcUpdatingPhotos => 'Updating linked photos...';

  @override
  String itemsLostForUpload(int count) {
    return '$count item(s) cannot be uploaded';
  }

  @override
  String get pendingItemLost => 'Local copy lost';

  @override
  String get checkCloudButton => 'Check cloud';

  @override
  String checkingCloud(int done, int total) {
    return 'Checking cloud... $done/$total';
  }

  @override
  String cloudCheckResult(int ok, int missing) {
    return '$ok in cloud, $missing missing';
  }

  @override
  String cloudCheckAllOk(int count) {
    return 'All $count entries are in the cloud';
  }

  @override
  String resyncMissing(int count) {
    return 'Re-sync $count missing';
  }

  @override
  String get inCloud => 'In cloud';

  @override
  String get notInCloud => 'Not in cloud';

  @override
  String resyncQueued(int count) {
    return '$count method(s) queued for upload';
  }

  @override
  String get qcOpenReview => 'Open review';

  @override
  String qcFieldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fields to review',
      one: '1 field to review',
      zero: 'no fields to review',
    );
    return '$_temp0';
  }

  @override
  String qcChecklistProgress(int done, int total) {
    return '$done of $total checks';
  }

  @override
  String get qcChecklistIncomplete => 'Tick all checks to approve the farm.';

  @override
  String get qcNoLinkedFarm => 'No linked farm found for this registration.';

  @override
  String get qcNotPartOfReview =>
      'Already decided - shown for context only, not part of this review.';

  @override
  String get qcNoPhotoDocumentation =>
      'No photo documentation on record (e.g. imported data).';

  @override
  String get qcCheckNationalId =>
      'ID document checked: photo present, legible and matching the farmer\'s data';

  @override
  String get qcCheckConsentForm =>
      'Consent form checked: photo present and document correct';

  @override
  String get qcCheckConsentForm2 => 'Consent form, second photo checked';

  @override
  String get qcCheckFieldPhoto =>
      'Field photo checked: present and matching the field';

  @override
  String get qcCheckPolygon => 'Polygon geometry checked and approved';

  @override
  String get qcCheckPhotoUnavailable =>
      'Photo not available - cannot be confirmed';

  @override
  String get fieldRegistryMyFields => 'My fields';

  @override
  String get fieldRegistryQcApproved => 'QC approved';

  @override
  String qcApprovedFieldsTotal(String count) {
    return '$count QC-approved fields in total';
  }

  @override
  String get qcApprovedByYouHint => 'Fields you approved in QC';

  @override
  String qcApprovedInAreaTotal(String count, String area) {
    return '$count QC-approved fields in your area ($area)';
  }

  @override
  String qcApprovedInAreaHint(String area) {
    return 'QC-approved fields in your area ($area)';
  }

  @override
  String get qcApprovedPerReviewer =>
      'Approved per reviewer in the selected period - tap to filter';

  @override
  String qcApprovedBy(String name) {
    return 'QC approved by $name';
  }

  @override
  String get noFarmAssigned => 'No farm assigned';

  @override
  String get noFarmerAssigned => 'No farmer assigned';

  @override
  String get loadingFarmAssignments => 'Loading farm and farmer assignments...';

  @override
  String get trustLabelTitle => 'Trust & quality';

  @override
  String get trustLevelHigh => 'High';

  @override
  String get trustLevelMedium => 'Medium';

  @override
  String get trustLevelLow => 'Low';

  @override
  String get trustLevelExplanation =>
      'High: approved in QC, surveyed boundary, GeoID, farm and farmer. Medium: approved in QC with a boundary, but something is missing. Low: not approved in QC or no boundary.';

  @override
  String get trustCriterionQcApproved => 'Approved in QC';

  @override
  String get trustCriterionQcSigned =>
      'Approval documented as a signed QC record';

  @override
  String get trustCriterionGeoId => 'GeoID from the Asset Registry';

  @override
  String get trustCriterionPolygon => 'Field boundary (polygon) available';

  @override
  String get trustCriterionSurveyedPolygon =>
      'Boundary surveyed, not constructed from a centre point';

  @override
  String get trustCriterionArea => 'Area specified';

  @override
  String get trustCriterionFarm => 'Assigned to a farm';

  @override
  String get trustCriterionFarmer => 'Farm has a farmer';

  @override
  String get trustCriterionPhoto => 'Registration photo linked';

  @override
  String get sortByRegistrationDateDesc => 'Registration date (newest first)';

  @override
  String get sortByRegistrationDateAsc => 'Registration date (oldest first)';

  @override
  String get sortByFarm => 'Farm (A-Z)';

  @override
  String get sortByFarmer => 'Farmer (A-Z)';

  @override
  String get sortByTrustLowFirst => 'Trust & quality (lowest first)';

  @override
  String get sortByTrustHighFirst => 'Trust & quality (highest first)';

  @override
  String sortAppliesToLoadedFields(String count) {
    return 'Only the $count loaded fields are sorted - use \"Load all\" to sort every field.';
  }

  @override
  String get countryManagement => 'Countries';

  @override
  String get countryManagementSubtitle =>
      'Configure countries for farm registration';

  @override
  String get addCountry => 'Add country';

  @override
  String get editCountry => 'Edit country';

  @override
  String get countryReload => 'Reload from cloud';

  @override
  String get countryCode => 'ISO code';

  @override
  String get countryName => 'Name';

  @override
  String get countryActive => 'Active';

  @override
  String get countryInactive => 'Inactive';

  @override
  String get countryActiveHint =>
      'Only active countries can be assigned to users.';

  @override
  String get countryBuiltInNotSaved =>
      'App default, not saved to the cloud yet';

  @override
  String get countryLegacyNames => 'Earlier spellings';

  @override
  String get countryLegacyNamesHelp =>
      'Comma-separated. Registrations that store the country under one of these names still count as this country.';

  @override
  String get countryAreaUnits => 'Area units';

  @override
  String get countryAreaUnitName => 'Name';

  @override
  String get countryAreaUnitSymbol => 'Symbol';

  @override
  String get countryAreaUnitFactor => 'Hectares per unit';

  @override
  String get countryAddAreaUnit => 'Add unit';

  @override
  String get countryDefaultAreaUnit => 'Default unit';

  @override
  String get countryRegionsSection => 'Regions';

  @override
  String countryRegionLevelLabel(int level) {
    return 'Name of level $level';
  }

  @override
  String get countryRegionLevelHelp =>
      'In the local language, e.g. Departamento, Municipio, Aldea';

  @override
  String get countryRegionList => 'Regions (one per line)';

  @override
  String get countryRegionListHelp =>
      'Top administrative level, e.g. the departments or counties.';

  @override
  String countryRegionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regions',
      one: '1 region',
      zero: 'no regions',
    );
    return '$_temp0';
  }

  @override
  String get countryIntegrations => 'Checks and registers';

  @override
  String get countryWhispCode => 'WHISP national code';

  @override
  String get countryWhispCodeHelp =>
      'Two lowercase letters, e.g. hn. Leave empty if WHISP has no national data for this country.';

  @override
  String get countryProducerRegistry => 'Producer register matching';

  @override
  String get countryProducerRegistryNone => 'None';

  @override
  String get countryProducerRegistryIhcafe => 'IHCafé (Honduras)';

  @override
  String get countrySaved => 'Country saved';

  @override
  String countrySaveFailed(String error) {
    return 'Could not save the country: $error';
  }

  @override
  String get countryOnlineOnly => 'Countries can only be changed while online.';

  @override
  String get countryNoPermission => 'Only a super admin can manage countries.';

  @override
  String get countryLoadFailed =>
      'Could not reach the cloud. Showing the countries stored on this device.';

  @override
  String get countryFieldRequired => 'Required';

  @override
  String get countryInvalidFactor => 'Enter a number greater than 0';

  @override
  String get countryDuplicateSymbol => 'Symbol used twice';

  @override
  String get countryAtLeastOneUnit => 'Add at least one area unit.';

  @override
  String get countryInvalidWhispCode => 'Use two lowercase letters';

  @override
  String get roleCountryCoordinator => 'Country Coordinator';

  @override
  String get scopeTitle => 'Territory';

  @override
  String get scopeWholeCountry => 'Whole country';

  @override
  String get scopeWholeCountryHint =>
      'No region selected means the whole country.';

  @override
  String get scopeSelectRegion => 'Select at least one region';

  @override
  String get scopeNoCountries =>
      'No countries available. A super admin must first activate countries.';

  @override
  String get scopeTeam => 'Team';

  @override
  String get scopeNoTeam => 'No team';

  @override
  String get scopeOwnTeam => 'Own team';

  @override
  String get scopeInMyTeam => 'In my team';

  @override
  String get scopeAddToMyTeam => 'Add to my team';

  @override
  String get scopeAddedToTeam => 'Added to your team';

  @override
  String get scopeRequired => 'Assign at least one country.';

  @override
  String scopeCountryInactive(String country) {
    return 'Country $country is not active.';
  }

  @override
  String get scopeOutsideOwn =>
      'Territory can only be assigned within your own territory.';

  @override
  String get scopeOnlyOwnTeam =>
      'Registrars can only be added to your own team.';

  @override
  String get scopeCoordinatorMismatch =>
      'The coordinator\'s territory must include this territory.';

  @override
  String get manageUserNotAuthorized =>
      'Your role does not allow managing users.';

  @override
  String get manageUserCannotManageSelf =>
      'Your own role cannot be changed here.';

  @override
  String get manageUserOutsideTerritory =>
      'This user is outside your territory.';

  @override
  String get manageUserOtherTeam =>
      'This registrar belongs to another coordinator\'s team.';

  @override
  String get qcMyTeamOnly => 'Only my team';

  @override
  String qcTerritoryInfo(String territory) {
    return 'Registrations from your territory: $territory';
  }

  @override
  String get qcNoTerritory =>
      'No territory has been assigned to you yet. Please ask your coordinator.';

  @override
  String get gpsFixTitle => 'Determining GPS position';

  @override
  String gpsFixHint(int meters) {
    return 'Please wait outdoors with a clear view of the sky. Required accuracy: $meters m or better.';
  }

  @override
  String gpsFixFailed(int meters) {
    return 'No sufficiently accurate GPS position (±$meters m) could be determined. Move outdoors, away from buildings and dense trees, and try again.';
  }

  @override
  String get gpsSaveBlocked => 'Not saved: a valid GPS position is required.';

  @override
  String get gpsPhotoDiscarded =>
      'Photo discarded: a valid GPS position is required. Please take the photo again.';

  @override
  String get qcCorrectData => 'Correct data';

  @override
  String qcCorrectionTitle(String name) {
    return 'Correct: $name';
  }

  @override
  String get qcCorrectionInfo =>
      'Every change is saved as a digitally signed record with your name, the time, the reason and the old and new values.';

  @override
  String qcCorrectionPreviousValue(String value) {
    return 'Previously: $value';
  }

  @override
  String get qcCorrectionReason => 'Reason for the change (required)';

  @override
  String get qcCorrectionReasonHint =>
      'e.g. spelling as on the national ID card';

  @override
  String get qcPhotoSelected => 'New photo selected';

  @override
  String get qcPhotoOnRecord => 'On record';

  @override
  String get qcPhotoNotOnRecord => 'Missing';

  @override
  String get qcPhotoReplace => 'Replace';

  @override
  String get qcPhotoUpload => 'Upload';

  @override
  String get qcPhotoMissing => 'Photo missing - upload it before approving';

  @override
  String get qcCorrectionSaving => 'Saving correction...';

  @override
  String get qcCorrectionUploadingPhotos => 'Uploading photos...';

  @override
  String get qcCorrectionSaved => 'Correction saved';

  @override
  String get qcCorrectionSaveFailed => 'Could not save the correction';

  @override
  String get qcReplacePolygonButton => 'Replace with QGIS polygon';

  @override
  String qcReplacePolygonTitle(String name) {
    return 'Replace boundary: $name';
  }

  @override
  String get qcReplacePolygonApply => 'Apply';

  @override
  String get qcReplacePolygonInfo =>
      'Choose a GeoJSON file with the corrected boundary (exported from QGIS in EPSG:4326). The current boundary stays on record in the signed change.';

  @override
  String get qcReplacePolygonChooseFile => 'Choose GeoJSON file';

  @override
  String get qcReplacePolygonInvalidFile => 'The file is not valid GeoJSON.';

  @override
  String get qcReplacePolygonNoUsable => 'The file contains no usable polygon.';

  @override
  String get qcReplacePolygonFeature => 'Polygon from the file';

  @override
  String get qcReplacePolygonCurrent => 'Current';

  @override
  String get qcReplacePolygonNew => 'New';

  @override
  String get qcReplacePolygonDeviation => 'Change';

  @override
  String qcReplacePolygonCorners(int count) {
    return '$count corners';
  }

  @override
  String get qcReplacePolygonLargeAreaChange =>
      'The area changes by more than 50 %. Check that this is the right polygon.';

  @override
  String get qcReplacePolygonFarAway =>
      'The new polygon is more than 200 m away from the current one. Check that this is the right polygon.';

  @override
  String get qcReplacePolygonReasonHint =>
      'e.g. boundary corrected on orthophoto';

  @override
  String get qcReplacePolygonCorrectedBy => 'Corrected by (required)';

  @override
  String get qcReplacePolygonTool => 'Tool';

  @override
  String get qcReplacePolygonMethod => 'Method';

  @override
  String get qcReplacePolygonMethodHint =>
      'e.g. manual digitizing on Sentinel-2 imagery';

  @override
  String get qcReplacePolygonCorrectedAt => 'Date of correction';

  @override
  String qcReplacePolygonSkipped(int count) {
    return '$count features in the file skipped';
  }

  @override
  String get qcReplacePolygonRejectNotPolygon => 'Not a polygon';

  @override
  String get qcReplacePolygonRejectMultiPart =>
      'Consists of several separate areas';

  @override
  String get qcReplacePolygonRejectHoles => 'Contains holes';

  @override
  String get qcReplacePolygonRejectNotWgs84 =>
      'Not in WGS84 - export from QGIS as EPSG:4326';

  @override
  String get qcReplacePolygonRejectTooFewCorners => 'Fewer than 3 corners';

  @override
  String get qcFilterCountry => 'Country';

  @override
  String get qcFilterAllCountries => 'All countries';

  @override
  String get qcFilterRegion => 'Region';

  @override
  String get qcFilterAllRegions => 'All';

  @override
  String get qcIndexUnavailable =>
      'The search index is not available - search and filters only cover registrations already loaded.';

  @override
  String qcAreaStatsTitle(String area) {
    return 'Plots in $area';
  }

  @override
  String get qcAreaStatsAllAreas => 'all areas';

  @override
  String qcAreaStatsRegistered(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString registered';
  }

  @override
  String qcAreaStatsApproved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString QC-approved';
  }

  @override
  String qcAreaStatsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString pending QC';
  }

  @override
  String get qcAreaStatsHint =>
      'Registered = QC-approved + pending QC, independent of search and registrar filter. Rejected plots and plots not yet synced from the devices are not included.';

  @override
  String get qcAreaStatsHintPendingOnly =>
      'Plots pending QC, independent of search and registrar filter. QC-approved plots are only counted for countries linked to a producer registry (IHCafé).';

  @override
  String get qcRebuildIndex => 'Build search index';

  @override
  String get qcRebuildIndexInfo =>
      'Indexes all pending registrations so that search and filters also find registrations that are not loaded yet. Needed once after the update; afterwards the cloud keeps the index up to date. This can take a few minutes.';

  @override
  String get qcRebuildIndexStart => 'Start';

  @override
  String qcRebuildIndexProgress(int count) {
    return 'Building search index... $count registrations';
  }

  @override
  String qcRebuildIndexDone(int count) {
    return 'Search index built ($count registrations)';
  }

  @override
  String get qcRebuildIndexFailed => 'Could not build the search index';

  @override
  String get ihmTitle => 'IHCafé matching (experimental)';

  @override
  String get ihmIntro =>
      'Matches QC-approved farms against the IHCafé export and sets the IHCafé IDs as alternateIDs (farmer: clave + productor_id, farm: finca_id). The dry run writes nothing and logs every decision.';

  @override
  String get ihmStepSource => '1 · IHCafé export';

  @override
  String get ihmLoadFile => 'Load file (.zip/.json)';

  @override
  String get ihmUseStored => 'Use stored directory';

  @override
  String get ihmSourceNone => 'Nothing loaded yet';

  @override
  String ihmSourceLoaded(int count, String source) {
    return '$count producers · $source';
  }

  @override
  String get ihmInMemoryOnly => 'in memory only, not stored';

  @override
  String get ihmStepFarms => '2 · QC-approved farms';

  @override
  String get ihmLoadFarms => 'Load farms';

  @override
  String ihmFarmsLoaded(int count) {
    return '$count farms loaded';
  }

  @override
  String get ihmStepRun => '3 · Matching';

  @override
  String get ihmRunMatching => 'Run matching';

  @override
  String get ihmDryRun => 'Dry run (write nothing)';

  @override
  String get ihmApplyLevels => 'Write for:';

  @override
  String ihmApply(int count) {
    return 'Write $count matches';
  }

  @override
  String ihmRecordResults(int count) {
    return 'Report $count results';
  }

  @override
  String get ihmRecordResultsHint =>
      'Reports every result of this run to the IHCafé sync (also \"no match\" and unresolved cases), without writing any IDs. Writing matches reports them automatically.';

  @override
  String get ihmRebuildSync => 'Rebuild IHCafé sync index';

  @override
  String get ihmApplyConfirmTitle => 'Write IHCafé IDs?';

  @override
  String ihmApplyConfirmBody(int matches, int objects) {
    return '$matches matches are written as signed changeObjectData jobs ($objects objects). This cannot be undone automatically.';
  }

  @override
  String get ihmTabLog => 'Log';

  @override
  String get ihmTabResults => 'Results';

  @override
  String get ihmExportLog => 'Export log';

  @override
  String get ihmExportCsv => 'Export results as CSV';

  @override
  String get ihmStop => 'Stop';

  @override
  String get ihmAllLevels => 'All';

  @override
  String get ihmNoResults => 'Nothing here yet.';

  @override
  String get ihmWillWrite => 'writes';

  @override
  String get ihmNothingToWrite => 'nothing to write';

  @override
  String get ihmLevelAlreadyLinked => 'Already linked';

  @override
  String get ihmLevelDni => 'DNI';

  @override
  String get ihmLevelDniNameMismatch => 'DNI, name differs';

  @override
  String get ihmLevelNameMunicipio => 'Name + municipio';

  @override
  String get ihmLevelNameFuzzy => 'Similar name';

  @override
  String get ihmLevelNameFinca => 'Name + finca';

  @override
  String get ihmLevelNameOnly => 'Name only';

  @override
  String get ihmLevelConflict => 'Conflict';

  @override
  String get ihmLevelAmbiguous => 'Ambiguous';

  @override
  String get ihmLevelDuplicate => 'Duplicate';

  @override
  String get ihmLevelOutOfScope => 'Outside export';

  @override
  String get ihmLevelNone => 'No match';

  @override
  String get qcPreviewTapForMap =>
      'Preview without map · tap for satellite map';

  @override
  String get qcFarmOverviewTitle => 'Farm overview';

  @override
  String get qcLoadSatelliteMap => 'Load satellite map';

  @override
  String get qcFieldDecisionApprove => 'Approve';

  @override
  String get qcFieldDecisionDefer => 'Defer';

  @override
  String get qcFieldDecisionReject => 'Reject';

  @override
  String get qcFieldDeferredHint =>
      'This plot stays in the queue and can be corrected and approved later. Farmer, farm and the other plots are decided without it.';

  @override
  String get qcFieldRejectedHint =>
      'This plot is rejected for good and its area is removed from the farm. Only use this if it cannot be corrected (duplicate, wrong farm, not a coffee plot). For mapping errors, defer it or replace the polygon.';

  @override
  String qcDecisionSummary(int approve, int defer, int reject) {
    return 'Plots: $approve approve · $defer defer · $reject reject';
  }

  @override
  String get qcSaveDecision => 'Save decision';

  @override
  String get qcRejectAll => 'Reject all';

  @override
  String get qcFieldsReason => 'Reason for deferred or rejected plots';

  @override
  String get qcNothingToDecide =>
      'Nothing to save - farmer and farm are already approved and all plots are deferred.';

  @override
  String get qcPartialDecisionSaved =>
      'Decision saved. Deferred plots stay in the queue.';

  @override
  String get qcPrecheckTitle => 'Automatic precheck';

  @override
  String get qcPrecheckRun => 'Run precheck';

  @override
  String get qcPrecheckRerun => 'Check again';

  @override
  String qcPrecheckRunAll(int count) {
    return 'Precheck shown ($count)';
  }

  @override
  String qcPrecheckRunAllConfirm(int count) {
    return 'The photos of $count registrations will be analysed by AI (Google Gemini Decisions API; processing is not limited to EU servers) - without metadata and without the entered data. ID card photos are not sent to the AI. Results are only hints; you still decide and sign. Continue?';
  }

  @override
  String get qcPrecheckRunning => 'Precheck running...';

  @override
  String qcPrecheckProgress(int done, int total) {
    return 'Precheck: $done of $total';
  }

  @override
  String get qcPrecheckFailed => 'Precheck failed';

  @override
  String get qcPrecheckNotRun => 'not run yet';

  @override
  String get qcPrecheckGreen => 'Precheck green';

  @override
  String get qcPrecheckYellow => 'Precheck: check hints';

  @override
  String get qcPrecheckRed => 'Precheck: problems found';

  @override
  String get qcPrecheckCheckOk => 'Precheck: no findings';

  @override
  String qcPrecheckAdoptGreen(int count) {
    return 'Tick $count green checks';
  }

  @override
  String get qcPrecheckOnlyGreen => 'Precheck green only';

  @override
  String get qcPrecheckRulesOnly =>
      'Rules only - the AI part is not configured.';

  @override
  String get qcPrecheckDisclaimer =>
      'The precheck only shows where to look closely. You decide and sign.';

  @override
  String get qcPrNameMissing => 'First or last name missing';

  @override
  String get qcPrIdMissing => 'ID number missing';

  @override
  String get qcPrIdWrongLength => 'ID number does not have 13 digits';

  @override
  String get qcPrIdImplausible =>
      'ID number looks unusual (municipality code or year)';

  @override
  String get qcPrPhotoMissing => 'Photo missing';

  @override
  String get qcPrPhotoNotUploaded => 'Photo not uploaded yet';

  @override
  String get qcPrAiUnavailable => 'Photo not checked by AI';

  @override
  String get qcPrPhotoUnusable => 'Photo could not be loaded';

  @override
  String get qcPrNotAnIdCard => 'Photo does not show an ID card';

  @override
  String get qcPrIdBackSide =>
      'Photo shows the back of the ID card, not the front';

  @override
  String get qcPrPhotoUnreadable => 'Photo hard to read';

  @override
  String get qcPrIdUnreadable => 'ID number on the photo not legible';

  @override
  String get qcPrIdTypo =>
      'ID number differs from the photo in 1-2 digits (typo?)';

  @override
  String get qcPrIdMismatch => 'ID number does not match the photo';

  @override
  String get qcPrNamesUnreadable => 'Names on the photo not legible';

  @override
  String get qcPrNameMismatch => 'Names do not match the ID card';

  @override
  String get qcPrNamePartialMatch => 'Only some of the names match the ID card';

  @override
  String get qcPrConsentBackMissing => 'Back of the consent form missing';

  @override
  String get qcPrConsentPagesIdentical =>
      'Both consent photos show the same page';

  @override
  String get qcPrNotConsentForm => 'Photo does not show the consent form';

  @override
  String get qcPrCheckboxesNotFound => 'No acceptance checkboxes found';

  @override
  String get qcPrCheckboxesNotTicked =>
      'Not all acceptance checkboxes are ticked';

  @override
  String get qcPrSignatureMissing => 'No signature or fingerprint found';

  @override
  String get qcPrIdCardManualCheck =>
      'ID card photo is not checked by AI - please check it yourself';

  @override
  String get qcPrConsentNotAllYes =>
      'Not all required consent questions (1-4b) answered \"Sí\"';

  @override
  String get qcPrConsentDeclined =>
      'A required consent question is answered \"No\"';

  @override
  String get qcPrContactDeclined => 'Future contact (question 5) declined';

  @override
  String get qcPrConsentAnswerUnclear =>
      'Answer to a consent question unclear or missing';

  @override
  String get qcPrProducerNameMissing => 'Farmer\'s name missing on the form';

  @override
  String get qcPrConsentDateMissing => 'Date missing in the farmer\'s block';

  @override
  String get qcPrEnumeratorSignatureMissing =>
      'Enumerator\'s signature missing';

  @override
  String get qcPrPolygonMissing => 'No usable field boundary';

  @override
  String get qcPrPolygonSelfIntersecting => 'Field boundary intersects itself';

  @override
  String get qcPrPolygonTiny => 'Field is smaller than 0.01 ha';

  @override
  String get qcPrPhotoWithoutLocation => 'Field photo has no location';

  @override
  String get qcPrPhotoFarFromPlot =>
      'Field photo taken more than 300 m from the plot';

  @override
  String get qcPrPhotoNearPlot => 'Field photo taken 50-300 m from the plot';

  @override
  String get qcPrNoCrop => 'Photo does not show a plot with crop';

  @override
  String get qcPrCoffeeNotRecognized => 'Coffee plants not recognised';

  @override
  String get qcPrPrecheckFailed => 'Precheck failed for this item';

  @override
  String get nationalIdRequired => 'National ID number required';

  @override
  String get nationalIdWrongLength =>
      'The ID number must have exactly 13 digits (hyphens and spaces are ignored).';

  @override
  String get nationalIdImplausible =>
      'This ID number looks unusual (municipality code or year). Please compare it with the ID card.';

  @override
  String get idCheckTitle => 'Please check the ID';

  @override
  String get idOcrNoNumber =>
      'No ID number could be read from the photo. Is the front of the card sharp and fully visible?';

  @override
  String idOcrMismatch(String typed, String read) {
    return 'Entered: $typed - the photo seems to show: $read.';
  }

  @override
  String get idOcrNameMismatch =>
      'The entered first and last name were not found on the ID photo.';

  @override
  String get idOcrUseRead => 'Use number from photo';

  @override
  String get idOcrKeep => 'Keep entry';

  @override
  String get idOcrRetake => 'Retake photo';

  @override
  String get consentFormPhoto2Required =>
      'Please also photograph the back of the consent form.';

  @override
  String qcRegisteringFieldsProgress(int done, int total) {
    return 'Registering plots in the Asset Registry ($done/$total)...';
  }

  @override
  String get qcConfirmingInCloud =>
      'Waiting for the cloud to confirm the decision...';

  @override
  String get qcNotConfirmedTitle => 'Not confirmed by the cloud';

  @override
  String qcNotConfirmedBody(int count) {
    return 'The decision is saved on this device, but the cloud has not yet confirmed it for $count objects, so the registration stays in the queue. Please do not close the app or reload the page. On the start page, tap the sync indicator and then \"Sync now\". If the registration is still in the queue afterwards, please contact support.';
  }

  @override
  String get logoutPendingTitle => 'Not everything has been uploaded yet';

  @override
  String logoutPendingBody(int count) {
    return '$count items on this device have not reached the cloud yet. Logging out does not delete them, but they stay only in this browser or on this device and are uploaded only when you sign in here again. Please sync first.';
  }

  @override
  String get logoutAnyway => 'Log out anyway';
}
