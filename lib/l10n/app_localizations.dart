import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Trace Foodchains'**
  String get appTitle;

  /// No description provided for @traceTheFoodchain.
  ///
  /// In en, this message translates to:
  /// **'Trace the Foodchain'**
  String get traceTheFoodchain;

  /// No description provided for @selectRole.
  ///
  /// In en, this message translates to:
  /// **'Select Role'**
  String get selectRole;

  /// Welcome message with user role
  ///
  /// In en, this message translates to:
  /// **'Welcome, {role}!'**
  String welcomeMessage(String role);

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @farmerActions.
  ///
  /// In en, this message translates to:
  /// **'Farmer Actions'**
  String get farmerActions;

  /// No description provided for @farmManagerActions.
  ///
  /// In en, this message translates to:
  /// **'Farm Manager Actions'**
  String get farmManagerActions;

  /// No description provided for @traderActions.
  ///
  /// In en, this message translates to:
  /// **'Trader Actions'**
  String get traderActions;

  /// No description provided for @transporterActions.
  ///
  /// In en, this message translates to:
  /// **'Transporter Actions'**
  String get transporterActions;

  /// No description provided for @sellerActions.
  ///
  /// In en, this message translates to:
  /// **'Seller Actions'**
  String get sellerActions;

  /// No description provided for @buyerActions.
  ///
  /// In en, this message translates to:
  /// **'Buyer Actions'**
  String get buyerActions;

  /// No description provided for @identifyYourselfOnline.
  ///
  /// In en, this message translates to:
  /// **'Identify Yourself'**
  String get identifyYourselfOnline;

  /// No description provided for @startHarvestOffline.
  ///
  /// In en, this message translates to:
  /// **'Start Harvest'**
  String get startHarvestOffline;

  /// No description provided for @waitingForData.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Data...'**
  String get waitingForData;

  /// No description provided for @handOverHarvestToTrader.
  ///
  /// In en, this message translates to:
  /// **'Hand Over Harvest to Trader'**
  String get handOverHarvestToTrader;

  /// No description provided for @scanQrCodeOrNfcTag.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code or NFC Tag'**
  String get scanQrCodeOrNfcTag;

  /// No description provided for @startNewHarvest.
  ///
  /// In en, this message translates to:
  /// **'new Harvest'**
  String get startNewHarvest;

  /// No description provided for @scanTraderTag.
  ///
  /// In en, this message translates to:
  /// **'scan trader tag!'**
  String get scanTraderTag;

  /// No description provided for @scanFarmerTag.
  ///
  /// In en, this message translates to:
  /// **'scan farmer tag!'**
  String get scanFarmerTag;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'unit'**
  String get unit;

  /// No description provided for @changeRole.
  ///
  /// In en, this message translates to:
  /// **'change role'**
  String get changeRole;

  /// No description provided for @inTransit.
  ///
  /// In en, this message translates to:
  /// **'in transit'**
  String get inTransit;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'delivered'**
  String get delivered;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get completed;

  /// No description provided for @statusUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'updated successfully'**
  String get statusUpdatedSuccessfully;

  /// No description provided for @noRole.
  ///
  /// In en, this message translates to:
  /// **'No Role'**
  String get noRole;

  /// No description provided for @roleFarmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get roleFarmer;

  /// No description provided for @roleFarmManager.
  ///
  /// In en, this message translates to:
  /// **'Farm Manager'**
  String get roleFarmManager;

  /// No description provided for @roleTrader.
  ///
  /// In en, this message translates to:
  /// **'Trader'**
  String get roleTrader;

  /// No description provided for @roleTransporter.
  ///
  /// In en, this message translates to:
  /// **'Transporter'**
  String get roleTransporter;

  /// No description provided for @roleProcessor.
  ///
  /// In en, this message translates to:
  /// **'Coffee Processor'**
  String get roleProcessor;

  /// No description provided for @roleImporter.
  ///
  /// In en, this message translates to:
  /// **'EU Importer'**
  String get roleImporter;

  /// No description provided for @roleRegistrar.
  ///
  /// In en, this message translates to:
  /// **'Registrar'**
  String get roleRegistrar;

  /// No description provided for @activeImports.
  ///
  /// In en, this message translates to:
  /// **'Current Imports'**
  String get activeImports;

  /// No description provided for @noActiveImports.
  ///
  /// In en, this message translates to:
  /// **'No Current Imports'**
  String get noActiveImports;

  /// No description provided for @noActiveItems.
  ///
  /// In en, this message translates to:
  /// **'No stock found'**
  String get noActiveItems;

  /// No description provided for @noImportHistory.
  ///
  /// In en, this message translates to:
  /// **'No Import History'**
  String get noImportHistory;

  /// No description provided for @importHistory.
  ///
  /// In en, this message translates to:
  /// **'Import History'**
  String get importHistory;

  /// No description provided for @roleSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get roleSeller;

  /// No description provided for @roleBuyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get roleBuyer;

  /// No description provided for @roleSystemAdministrator.
  ///
  /// In en, this message translates to:
  /// **'System Administrator'**
  String get roleSystemAdministrator;

  /// No description provided for @roleDiascaAdmin.
  ///
  /// In en, this message translates to:
  /// **'Diasca Admin'**
  String get roleDiascaAdmin;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In en, this message translates to:
  /// **'Super Administrator'**
  String get roleSuperAdmin;

  /// No description provided for @roleTfcAdmin.
  ///
  /// In en, this message translates to:
  /// **'TFC Administrator'**
  String get roleTfcAdmin;

  /// No description provided for @roleRegistrarCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Registrar Coordinator'**
  String get roleRegistrarCoordinator;

  /// No description provided for @roleVerificationAuthority.
  ///
  /// In en, this message translates to:
  /// **'Verification Authority'**
  String get roleVerificationAuthority;

  /// No description provided for @roleAssignedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Role assigned successfully'**
  String get roleAssignedSuccessfully;

  /// No description provided for @errorAssigningRole.
  ///
  /// In en, this message translates to:
  /// **'Error assigning role'**
  String get errorAssigningRole;

  /// No description provided for @userManagement.
  ///
  /// In en, this message translates to:
  /// **'User Management'**
  String get userManagement;

  /// No description provided for @userManagementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage and assign user roles'**
  String get userManagementSubtitle;

  /// No description provided for @noPermissionForUserManagement.
  ///
  /// In en, this message translates to:
  /// **'No permission for user management'**
  String get noPermissionForUserManagement;

  /// No description provided for @qcReview.
  ///
  /// In en, this message translates to:
  /// **'QC Review'**
  String get qcReview;

  /// No description provided for @qcReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review and approve pending registrations'**
  String get qcReviewSubtitle;

  /// No description provided for @userManagementOnlineOnly.
  ///
  /// In en, this message translates to:
  /// **'User management is only available online'**
  String get userManagementOnlineOnly;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// No description provided for @assignRole.
  ///
  /// In en, this message translates to:
  /// **'Assign Role'**
  String get assignRole;

  /// No description provided for @currentRole.
  ///
  /// In en, this message translates to:
  /// **'Current Role'**
  String get currentRole;

  /// No description provided for @newRole.
  ///
  /// In en, this message translates to:
  /// **'New Role'**
  String get newRole;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @enterReasonForRoleChange.
  ///
  /// In en, this message translates to:
  /// **'Enter reason for role change'**
  String get enterReasonForRoleChange;

  /// No description provided for @enterReason.
  ///
  /// In en, this message translates to:
  /// **'Enter reason for role change'**
  String get enterReason;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// No description provided for @assign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get assign;

  /// No description provided for @userDetails.
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userDetails;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @userID.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userID;

  /// No description provided for @manageable.
  ///
  /// In en, this message translates to:
  /// **'Manageable'**
  String get manageable;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @roleManagementDebugInfo.
  ///
  /// In en, this message translates to:
  /// **'Role Management Debug Info'**
  String get roleManagementDebugInfo;

  /// No description provided for @firestoreError.
  ///
  /// In en, this message translates to:
  /// **'Firestore Error'**
  String get firestoreError;

  /// No description provided for @appUserDocRepairedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'appUserDoc successfully repaired'**
  String get appUserDocRepairedSuccessfully;

  /// No description provided for @repairFailed.
  ///
  /// In en, this message translates to:
  /// **'Repair failed'**
  String get repairFailed;

  /// No description provided for @repairAppUserDoc.
  ///
  /// In en, this message translates to:
  /// **'Repair appUserDoc'**
  String get repairAppUserDoc;

  /// No description provided for @notManageable.
  ///
  /// In en, this message translates to:
  /// **'Not manageable'**
  String get notManageable;

  /// No description provided for @possibleReasons.
  ///
  /// In en, this message translates to:
  /// **'Possible reasons:\n• No manageable users found\n• Filter too restrictive\n• Missing permissions'**
  String get possibleReasons;

  /// No description provided for @noAvailableRolesForPermission.
  ///
  /// In en, this message translates to:
  /// **'No available roles for your permission'**
  String get noAvailableRolesForPermission;

  /// No description provided for @usersCount.
  ///
  /// In en, this message translates to:
  /// **'{filtered} of {total} users'**
  String usersCount(int filtered, int total);

  /// No description provided for @showUserDetails.
  ///
  /// In en, this message translates to:
  /// **'Show user details'**
  String get showUserDetails;

  /// No description provided for @editRole.
  ///
  /// In en, this message translates to:
  /// **'Edit role'**
  String get editRole;

  /// No description provided for @superadminSecurityError.
  ///
  /// In en, this message translates to:
  /// **'SECURITY ERROR: SUPERADMIN roles cannot be changed'**
  String get superadminSecurityError;

  /// No description provided for @superadminSecurityInfo.
  ///
  /// In en, this message translates to:
  /// **'SUPERADMIN users are protected by security policies'**
  String get superadminSecurityInfo;

  /// No description provided for @superadminCannotBeAssigned.
  ///
  /// In en, this message translates to:
  /// **'SUPERADMIN role cannot be assigned'**
  String get superadminCannotBeAssigned;

  /// No description provided for @superadminCannotBeChanged.
  ///
  /// In en, this message translates to:
  /// **'SUPERADMIN role cannot be changed'**
  String get superadminCannotBeChanged;

  /// No description provided for @searchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search Users'**
  String get searchUsers;

  /// No description provided for @filterByRole.
  ///
  /// In en, this message translates to:
  /// **'Filter by Role'**
  String get filterByRole;

  /// No description provided for @allRoles.
  ///
  /// In en, this message translates to:
  /// **'All Roles'**
  String get allRoles;

  /// No description provided for @roleSuccessfullyAssigned.
  ///
  /// In en, this message translates to:
  /// **'Role successfully assigned'**
  String get roleSuccessfullyAssigned;

  /// No description provided for @errorWhileAssigningRole.
  ///
  /// In en, this message translates to:
  /// **'Error while assigning role'**
  String get errorWhileAssigningRole;

  /// No description provided for @reasonForRoleChange.
  ///
  /// In en, this message translates to:
  /// **'Reason for role change'**
  String get reasonForRoleChange;

  /// No description provided for @enterNewFarmerID.
  ///
  /// In en, this message translates to:
  /// **'Enter new Farmer ID'**
  String get enterNewFarmerID;

  /// No description provided for @enterNewFarmID.
  ///
  /// In en, this message translates to:
  /// **'Enter new Farm ID'**
  String get enterNewFarmID;

  /// Displays the scanned QR code or NFC tag
  ///
  /// In en, this message translates to:
  /// **'Scanned Code: {code}'**
  String scannedCode(String code);

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @errorIncorrectData.
  ///
  /// In en, this message translates to:
  /// **'ERROR: The received data are not valid!'**
  String get errorIncorrectData;

  /// No description provided for @provideValidSellerTag.
  ///
  /// In en, this message translates to:
  /// **'Please provide a valid seller tag.'**
  String get provideValidSellerTag;

  /// No description provided for @confirmTransfer.
  ///
  /// In en, this message translates to:
  /// **'Did the buyer receive the information correctly?'**
  String get confirmTransfer;

  /// No description provided for @peerTransfer.
  ///
  /// In en, this message translates to:
  /// **'Peer Transfer'**
  String get peerTransfer;

  /// No description provided for @generateTransferData.
  ///
  /// In en, this message translates to:
  /// **'Generate Transfer Data'**
  String get generateTransferData;

  /// No description provided for @startScanning.
  ///
  /// In en, this message translates to:
  /// **'Start Scanning'**
  String get startScanning;

  /// No description provided for @stopScanning.
  ///
  /// In en, this message translates to:
  /// **'Stop Scanning'**
  String get stopScanning;

  /// No description provided for @startPresenting.
  ///
  /// In en, this message translates to:
  /// **'Start Presenting'**
  String get startPresenting;

  /// No description provided for @stopPresenting.
  ///
  /// In en, this message translates to:
  /// **'Stop Presenting'**
  String get stopPresenting;

  /// No description provided for @transferDataGenerated.
  ///
  /// In en, this message translates to:
  /// **'Transfer Data Generated'**
  String get transferDataGenerated;

  /// No description provided for @dataReceived.
  ///
  /// In en, this message translates to:
  /// **'Data Received'**
  String get dataReceived;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @feedbackEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Feedback for TraceFoodchain App'**
  String get feedbackEmailSubject;

  /// No description provided for @feedbackEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Please enter your feedback here:'**
  String get feedbackEmailBody;

  /// No description provided for @unableToLaunchEmail.
  ///
  /// In en, this message translates to:
  /// **'Unable to launch email client'**
  String get unableToLaunchEmail;

  /// No description provided for @activeItems.
  ///
  /// In en, this message translates to:
  /// **'Active Items'**
  String get activeItems;

  /// No description provided for @pastItems.
  ///
  /// In en, this message translates to:
  /// **'Past Items'**
  String get pastItems;

  /// No description provided for @changeFarmerId.
  ///
  /// In en, this message translates to:
  /// **'Change Farmer ID'**
  String get changeFarmerId;

  /// No description provided for @changeFarm.
  ///
  /// In en, this message translates to:
  /// **'Change Farm'**
  String get changeFarm;

  /// No description provided for @associateWithDifferentFarm.
  ///
  /// In en, this message translates to:
  /// **'Associate with a Different Farm'**
  String get associateWithDifferentFarm;

  /// No description provided for @manageFarmEmployees.
  ///
  /// In en, this message translates to:
  /// **'Manage Farm Employees'**
  String get manageFarmEmployees;

  /// No description provided for @manageHarvests.
  ///
  /// In en, this message translates to:
  /// **'Manage Harvests'**
  String get manageHarvests;

  /// No description provided for @manageContainers.
  ///
  /// In en, this message translates to:
  /// **'Manage Containers'**
  String get manageContainers;

  /// No description provided for @buyHarvest.
  ///
  /// In en, this message translates to:
  /// **'Buy Harvest'**
  String get buyHarvest;

  /// No description provided for @sellHarvest.
  ///
  /// In en, this message translates to:
  /// **'Sell Harvest'**
  String get sellHarvest;

  /// No description provided for @manageInventory.
  ///
  /// In en, this message translates to:
  /// **'Manage Inventory'**
  String get manageInventory;

  /// No description provided for @addEmployee.
  ///
  /// In en, this message translates to:
  /// **'Add Employee'**
  String get addEmployee;

  /// No description provided for @editEmployee.
  ///
  /// In en, this message translates to:
  /// **'Edit Employee'**
  String get editEmployee;

  /// No description provided for @addHarvest.
  ///
  /// In en, this message translates to:
  /// **'Add Harvest'**
  String get addHarvest;

  /// No description provided for @harvestDetails.
  ///
  /// In en, this message translates to:
  /// **'Harvest Details'**
  String get harvestDetails;

  /// No description provided for @addContainer.
  ///
  /// In en, this message translates to:
  /// **'Add Container'**
  String get addContainer;

  /// No description provided for @containerQRCode.
  ///
  /// In en, this message translates to:
  /// **'Container QR Code'**
  String get containerQRCode;

  /// No description provided for @notImplementedYet.
  ///
  /// In en, this message translates to:
  /// **'This functionality is not implemented yet'**
  String get notImplementedYet;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @sell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get sell;

  /// No description provided for @invalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid input. Please enter valid numbers.'**
  String get invalidInput;

  /// No description provided for @editInventoryItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Inventory Item'**
  String get editInventoryItem;

  /// No description provided for @filterByCropType.
  ///
  /// In en, this message translates to:
  /// **'Filter by crop type'**
  String get filterByCropType;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @cropType.
  ///
  /// In en, this message translates to:
  /// **'Crop Type'**
  String get cropType;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @transactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistory;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @activeDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Active Deliveries'**
  String get activeDeliveries;

  /// No description provided for @deliveryHistory.
  ///
  /// In en, this message translates to:
  /// **'Delivery History'**
  String get deliveryHistory;

  /// No description provided for @updateStatus.
  ///
  /// In en, this message translates to:
  /// **'Update Status'**
  String get updateStatus;

  /// No description provided for @updateDeliveryStatus.
  ///
  /// In en, this message translates to:
  /// **'Update Delivery Status'**
  String get updateDeliveryStatus;

  /// No description provided for @noDeliveryHistory.
  ///
  /// In en, this message translates to:
  /// **'No delivery history'**
  String get noDeliveryHistory;

  /// No description provided for @noActiveDeliveries.
  ///
  /// In en, this message translates to:
  /// **'No active deliveries'**
  String get noActiveDeliveries;

  /// No description provided for @listProducts.
  ///
  /// In en, this message translates to:
  /// **'List Products'**
  String get listProducts;

  /// No description provided for @manageOrders.
  ///
  /// In en, this message translates to:
  /// **'Manage Orders'**
  String get manageOrders;

  /// No description provided for @salesHistory.
  ///
  /// In en, this message translates to:
  /// **'Sales History'**
  String get salesHistory;

  /// No description provided for @goToActions.
  ///
  /// In en, this message translates to:
  /// **'Go to Actions'**
  String get goToActions;

  /// No description provided for @setPrice.
  ///
  /// In en, this message translates to:
  /// **'Set Price'**
  String get setPrice;

  /// No description provided for @browseProducts.
  ///
  /// In en, this message translates to:
  /// **'Browse Products'**
  String get browseProducts;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get orderHistory;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @syncData.
  ///
  /// In en, this message translates to:
  /// **'Sync Data'**
  String get syncData;

  /// No description provided for @startSync.
  ///
  /// In en, this message translates to:
  /// **'Start Sync'**
  String get startSync;

  /// No description provided for @syncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data synchronized successfully'**
  String get syncSuccess;

  /// No description provided for @syncError.
  ///
  /// In en, this message translates to:
  /// **'Error synchronizing data'**
  String get syncError;

  /// No description provided for @nfcNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'NFC not available'**
  String get nfcNotAvailable;

  /// No description provided for @scanningForNfcTags.
  ///
  /// In en, this message translates to:
  /// **'Scanning for NFC tags'**
  String get scanningForNfcTags;

  /// No description provided for @nfcScanStopped.
  ///
  /// In en, this message translates to:
  /// **'NFC scan stopped'**
  String get nfcScanStopped;

  /// No description provided for @qrCode.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get qrCode;

  /// No description provided for @nfcTag.
  ///
  /// In en, this message translates to:
  /// **'NFC tag'**
  String get nfcTag;

  /// No description provided for @nfcScanError.
  ///
  /// In en, this message translates to:
  /// **'Error during NFC scan'**
  String get nfcScanError;

  /// No description provided for @multiTagFoundIOS.
  ///
  /// In en, this message translates to:
  /// **'Multiple tags found!'**
  String get multiTagFoundIOS;

  /// No description provided for @scanInfoMessageIOS.
  ///
  /// In en, this message translates to:
  /// **'Scan your tag'**
  String get scanInfoMessageIOS;

  /// No description provided for @addEmptyItem.
  ///
  /// In en, this message translates to:
  /// **'Add Empty Item'**
  String get addEmptyItem;

  /// No description provided for @maxCapacity.
  ///
  /// In en, this message translates to:
  /// **'Maximum Capacity'**
  String get maxCapacity;

  /// No description provided for @uid.
  ///
  /// In en, this message translates to:
  /// **'UID'**
  String get uid;

  /// No description provided for @bag.
  ///
  /// In en, this message translates to:
  /// **'Bag'**
  String get bag;

  /// No description provided for @container.
  ///
  /// In en, this message translates to:
  /// **'Container'**
  String get container;

  /// No description provided for @building.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get building;

  /// No description provided for @transportVehicle.
  ///
  /// In en, this message translates to:
  /// **'Transport Vehicle'**
  String get transportVehicle;

  /// No description provided for @pleaseCompleteAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all fields'**
  String get pleaseCompleteAllFields;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get invalidNumber;

  /// No description provided for @geolocation.
  ///
  /// In en, this message translates to:
  /// **'Geolocation'**
  String get geolocation;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @useCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use Current Location'**
  String get useCurrentLocation;

  /// No description provided for @locationError.
  ///
  /// In en, this message translates to:
  /// **'Error getting location'**
  String get locationError;

  /// No description provided for @invalidLatitude.
  ///
  /// In en, this message translates to:
  /// **'Invalid latitude'**
  String get invalidLatitude;

  /// No description provided for @invalidLongitude.
  ///
  /// In en, this message translates to:
  /// **'Invalid longitude'**
  String get invalidLongitude;

  /// No description provided for @sellOnline.
  ///
  /// In en, this message translates to:
  /// **'Sell Online'**
  String get sellOnline;

  /// No description provided for @recipientEmail.
  ///
  /// In en, this message translates to:
  /// **'Email of recipient'**
  String get recipientEmail;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalidEmail;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound;

  /// No description provided for @saleCompleted.
  ///
  /// In en, this message translates to:
  /// **'Sale completed successfully'**
  String get saleCompleted;

  /// No description provided for @saleError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during the sale'**
  String get saleError;

  /// No description provided for @newTransferNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'New Transfer'**
  String get newTransferNotificationTitle;

  /// No description provided for @newTransferNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'You have received a new item transfer'**
  String get newTransferNotificationBody;

  /// No description provided for @coffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get coffee;

  /// No description provided for @amount2.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount2;

  /// No description provided for @speciesLabel.
  ///
  /// In en, this message translates to:
  /// **'Species: {species}'**
  String speciesLabel(String species);

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'{value} {unit}'**
  String amount(String value, String unit);

  /// No description provided for @processingStep.
  ///
  /// In en, this message translates to:
  /// **'{step}'**
  String processingStep(String step);

  /// No description provided for @boughtOn.
  ///
  /// In en, this message translates to:
  /// **'Bought on: {date}'**
  String boughtOn(String date);

  /// No description provided for @fromPlot.
  ///
  /// In en, this message translates to:
  /// **'From plot: {plotId}'**
  String fromPlot(String plotId);

  /// No description provided for @noPlotFound.
  ///
  /// In en, this message translates to:
  /// **'No plot found'**
  String get noPlotFound;

  /// No description provided for @errorWithParam.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithParam(String error);

  /// No description provided for @loadingData.
  ///
  /// In en, this message translates to:
  /// **'Loading data...'**
  String get loadingData;

  /// No description provided for @pdfGenerationError.
  ///
  /// In en, this message translates to:
  /// **'Error generating PDF'**
  String get pdfGenerationError;

  /// No description provided for @containerIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'{containerType} {id} is empty'**
  String containerIsEmpty(String containerType, String id);

  /// No description provided for @idWithBrackets.
  ///
  /// In en, this message translates to:
  /// **'(ID: {id})'**
  String idWithBrackets(String id);

  /// No description provided for @buyCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy coffee'**
  String get buyCoffee;

  /// No description provided for @sellOffline.
  ///
  /// In en, this message translates to:
  /// **'Sell offline'**
  String get sellOffline;

  /// No description provided for @changeProcessingState.
  ///
  /// In en, this message translates to:
  /// **'Change processing/quality state'**
  String get changeProcessingState;

  /// No description provided for @changeLocation.
  ///
  /// In en, this message translates to:
  /// **'Change location'**
  String get changeLocation;

  /// No description provided for @selectQualityCriteria.
  ///
  /// In en, this message translates to:
  /// **'Select quality criteria'**
  String get selectQualityCriteria;

  /// No description provided for @selectProcessingState.
  ///
  /// In en, this message translates to:
  /// **'Select processing state'**
  String get selectProcessingState;

  /// No description provided for @pdfError.
  ///
  /// In en, this message translates to:
  /// **'PDF error: {error}'**
  String pdfError(String error);

  /// No description provided for @errorSendingEmailWithError.
  ///
  /// In en, this message translates to:
  /// **'Error sending email'**
  String get errorSendingEmailWithError;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @resendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend email!'**
  String get resendEmail;

  /// No description provided for @waitingForEmailVerification.
  ///
  /// In en, this message translates to:
  /// **'Waiting for email verification. Please check your inbox and confirm your email.'**
  String get waitingForEmailVerification;

  /// No description provided for @emailVerification.
  ///
  /// In en, this message translates to:
  /// **'Email verification'**
  String get emailVerification;

  /// No description provided for @securityError.
  ///
  /// In en, this message translates to:
  /// **'Security error'**
  String get securityError;

  /// No description provided for @securityErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'We could not generate the setup for digital signage. Please try again later making sure you have internet connection.'**
  String get securityErrorMessage;

  /// No description provided for @closeApp.
  ///
  /// In en, this message translates to:
  /// **'Close App'**
  String get closeApp;

  /// No description provided for @activateAppFirstTime.
  ///
  /// In en, this message translates to:
  /// **'To activate the app the first time, please connect to the internet for authentication!'**
  String get activateAppFirstTime;

  /// No description provided for @localizationConfigError.
  ///
  /// In en, this message translates to:
  /// **'Localization Configuration Error'**
  String get localizationConfigError;

  /// No description provided for @localizationErrorCannotSend.
  ///
  /// In en, this message translates to:
  /// **'Localization error - cannot send verification email'**
  String get localizationErrorCannotSend;

  /// No description provided for @localizationErrorAppLocalizationsDelegateIsMissing.
  ///
  /// In en, this message translates to:
  /// **'AppLocalizations.delegate is missing in main.dart\nlocalizationsDelegates configuration'**
  String get localizationErrorAppLocalizationsDelegateIsMissing;

  /// No description provided for @poweredByOpenRAL.
  ///
  /// In en, this message translates to:
  /// **'powered by openRAL by permarobotics'**
  String get poweredByOpenRAL;

  /// No description provided for @debugUploadingUserProfile.
  ///
  /// In en, this message translates to:
  /// **'DEBUG: Uploading user profile to the cloud...'**
  String get debugUploadingUserProfile;

  /// No description provided for @uidAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This ID already exists, please chose another one'**
  String get uidAlreadyExists;

  /// No description provided for @selectItemToSell.
  ///
  /// In en, this message translates to:
  /// **'Please select an item to sell'**
  String get selectItemToSell;

  /// No description provided for @debugDeleteContainer.
  ///
  /// In en, this message translates to:
  /// **'Delete container (Debug)'**
  String get debugDeleteContainer;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageGerman.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get languageGerman;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageSpanish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFrench;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @generateDDS.
  ///
  /// In en, this message translates to:
  /// **'Generate DDS'**
  String get generateDDS;

  /// No description provided for @ddsGenerationDemo.
  ///
  /// In en, this message translates to:
  /// **'DDS generation is only available in demo mode'**
  String get ddsGenerationDemo;

  /// No description provided for @sampleOperator.
  ///
  /// In en, this message translates to:
  /// **'Sample Operator'**
  String get sampleOperator;

  /// No description provided for @sampleAddress.
  ///
  /// In en, this message translates to:
  /// **'Sample Address'**
  String get sampleAddress;

  /// No description provided for @sampleEori.
  ///
  /// In en, this message translates to:
  /// **'Sample EORI'**
  String get sampleEori;

  /// No description provided for @sampleHsCode.
  ///
  /// In en, this message translates to:
  /// **'Sample HS Code'**
  String get sampleHsCode;

  /// No description provided for @sampleDescription.
  ///
  /// In en, this message translates to:
  /// **'Sample Description'**
  String get sampleDescription;

  /// No description provided for @sampleTradeName.
  ///
  /// In en, this message translates to:
  /// **'Sample Trade Name'**
  String get sampleTradeName;

  /// No description provided for @sampleScientificName.
  ///
  /// In en, this message translates to:
  /// **'Sample Scientific Name'**
  String get sampleScientificName;

  /// No description provided for @sampleQuantity.
  ///
  /// In en, this message translates to:
  /// **'Sample Quantity'**
  String get sampleQuantity;

  /// No description provided for @sampleCountry.
  ///
  /// In en, this message translates to:
  /// **'Sample Country'**
  String get sampleCountry;

  /// No description provided for @sampleName.
  ///
  /// In en, this message translates to:
  /// **'Sample Name'**
  String get sampleName;

  /// No description provided for @sampleFunction.
  ///
  /// In en, this message translates to:
  /// **'Sample Function'**
  String get sampleFunction;

  /// No description provided for @scanQRCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQRCode;

  /// No description provided for @errorLabel.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorLabel;

  /// No description provided for @welcomeToApp.
  ///
  /// In en, this message translates to:
  /// **'Welcome to TraceFoodChain'**
  String get welcomeToApp;

  /// No description provided for @signInMessage.
  ///
  /// In en, this message translates to:
  /// **'Please sign in or sign up to ensure the security and integrity of our food chain tracking system.'**
  String get signInMessage;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @pleaseEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterEmail;

  /// No description provided for @pleaseEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterPassword;

  /// No description provided for @signInSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign In / Sign Up'**
  String get signInSignUp;

  /// No description provided for @helpButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Help'**
  String get helpButtonTooltip;

  /// No description provided for @errorOpeningUrl.
  ///
  /// In en, this message translates to:
  /// **'Could not open help page'**
  String get errorOpeningUrl;

  /// No description provided for @weakPasswordError.
  ///
  /// In en, this message translates to:
  /// **'The password provided is too weak.'**
  String get weakPasswordError;

  /// No description provided for @emailAlreadyInUseError.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for that email.'**
  String get emailAlreadyInUseError;

  /// No description provided for @invalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'The email address is not valid.'**
  String get invalidEmailError;

  /// No description provided for @userDisabledError.
  ///
  /// In en, this message translates to:
  /// **'This user has been disabled.'**
  String get userDisabledError;

  /// No description provided for @wrongPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Wrong password provided for that user.'**
  String get wrongPasswordError;

  /// No description provided for @undefinedError.
  ///
  /// In en, this message translates to:
  /// **'An undefined error happened.'**
  String get undefinedError;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @aggregateItems.
  ///
  /// In en, this message translates to:
  /// **'Aggregate items'**
  String get aggregateItems;

  /// No description provided for @addNewEmptyItem.
  ///
  /// In en, this message translates to:
  /// **'Add new empty item'**
  String get addNewEmptyItem;

  /// No description provided for @selectBuyCoffeeOption.
  ///
  /// In en, this message translates to:
  /// **'Select Buy Coffee Option'**
  String get selectBuyCoffeeOption;

  /// No description provided for @selectSellCoffeeOption.
  ///
  /// In en, this message translates to:
  /// **'Select Sell Coffee Option'**
  String get selectSellCoffeeOption;

  /// No description provided for @deviceToCloud.
  ///
  /// In en, this message translates to:
  /// **'Device-to-cloud'**
  String get deviceToCloud;

  /// No description provided for @deviceToDevice.
  ///
  /// In en, this message translates to:
  /// **'Device-to-device'**
  String get deviceToDevice;

  /// No description provided for @ciatFirstSale.
  ///
  /// In en, this message translates to:
  /// **'CIAT first sale'**
  String get ciatFirstSale;

  /// No description provided for @buyCoffeeDeviceToDevice.
  ///
  /// In en, this message translates to:
  /// **'Buy Coffee (device-to-device)'**
  String get buyCoffeeDeviceToDevice;

  /// No description provided for @scanSelectFutureContainer.
  ///
  /// In en, this message translates to:
  /// **'Scan/select target container'**
  String get scanSelectFutureContainer;

  /// No description provided for @scanContainerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Use QR-Code/NFC or select manually to specify where the coffee will be stored.'**
  String get scanContainerInstructions;

  /// No description provided for @presentInfoToSeller.
  ///
  /// In en, this message translates to:
  /// **'Present information to seller'**
  String get presentInfoToSeller;

  /// No description provided for @presentInfoToSellerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Show the QR code or NFC tag to the seller to initiate the transaction.'**
  String get presentInfoToSellerInstructions;

  /// No description provided for @receiveDataFromSeller.
  ///
  /// In en, this message translates to:
  /// **'Receive data from seller'**
  String get receiveDataFromSeller;

  /// No description provided for @receiveDataFromSellerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code or NFC tag from the seller\'s device to complete the transaction.'**
  String get receiveDataFromSellerInstructions;

  /// No description provided for @present.
  ///
  /// In en, this message translates to:
  /// **'PRESENT'**
  String get present;

  /// No description provided for @receive.
  ///
  /// In en, this message translates to:
  /// **'RECEIVE'**
  String get receive;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get next;

  /// No description provided for @buyCoffeeCiatFirstSale.
  ///
  /// In en, this message translates to:
  /// **'Buy Coffee (CIAT First Sale)'**
  String get buyCoffeeCiatFirstSale;

  /// No description provided for @scanSellerTag.
  ///
  /// In en, this message translates to:
  /// **'Scan tag provided by seller'**
  String get scanSellerTag;

  /// No description provided for @scanSellerTagInstructions.
  ///
  /// In en, this message translates to:
  /// **'Use QR-Code or NFC from seller to specify the coffee that you are about to buy.'**
  String get scanSellerTagInstructions;

  /// No description provided for @enterCoffeeInfo.
  ///
  /// In en, this message translates to:
  /// **'Enter coffee information'**
  String get enterCoffeeInfo;

  /// No description provided for @enterCoffeeInfoInstructions.
  ///
  /// In en, this message translates to:
  /// **'Provide details about the coffee being purchased.'**
  String get enterCoffeeInfoInstructions;

  /// No description provided for @scanReceivingContainer.
  ///
  /// In en, this message translates to:
  /// **'Scan tag of the receiving container (sack, storage, building, truck...)'**
  String get scanReceivingContainer;

  /// No description provided for @scanReceivingContainerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Specify where the coffee is transferred to.'**
  String get scanReceivingContainerInstructions;

  /// No description provided for @coffeeInformation.
  ///
  /// In en, this message translates to:
  /// **'Coffee Information'**
  String get coffeeInformation;

  /// No description provided for @countryOfOrigin.
  ///
  /// In en, this message translates to:
  /// **'Country of Origin'**
  String get countryOfOrigin;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get selectCountry;

  /// No description provided for @selectSpecies.
  ///
  /// In en, this message translates to:
  /// **'Select Species'**
  String get selectSpecies;

  /// No description provided for @enterQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter quantity'**
  String get enterQuantity;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'START!'**
  String get start;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'SCAN!'**
  String get scan;

  /// No description provided for @species.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get species;

  /// No description provided for @processingState.
  ///
  /// In en, this message translates to:
  /// **'Processing State'**
  String get processingState;

  /// No description provided for @qualityReductionCriteria.
  ///
  /// In en, this message translates to:
  /// **'Quality Reduction Criteria'**
  String get qualityReductionCriteria;

  /// No description provided for @sellCoffeeDeviceToDevice.
  ///
  /// In en, this message translates to:
  /// **'Sell Coffee (device-to-device)'**
  String get sellCoffeeDeviceToDevice;

  /// No description provided for @scanBuyerInfo.
  ///
  /// In en, this message translates to:
  /// **'Scan information provided by buyer'**
  String get scanBuyerInfo;

  /// No description provided for @scanBuyerInfoInstructions.
  ///
  /// In en, this message translates to:
  /// **'Use your smartphone camera or NFC to read initial information from buyer'**
  String get scanBuyerInfoInstructions;

  /// No description provided for @presentInfoToBuyer.
  ///
  /// In en, this message translates to:
  /// **'Present information to the buyer to finish sale'**
  String get presentInfoToBuyer;

  /// No description provided for @presentInfoToBuyerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Specify where the coffee is transferred to.'**
  String get presentInfoToBuyerInstructions;

  /// No description provided for @selectFromDatabase.
  ///
  /// In en, this message translates to:
  /// **'Select from database'**
  String get selectFromDatabase;

  /// No description provided for @notSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced to cloud'**
  String get notSynced;

  /// No description provided for @synced.
  ///
  /// In en, this message translates to:
  /// **'Synced with cloud'**
  String get synced;

  /// No description provided for @inbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get inbox;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedback;

  /// No description provided for @fillInReminder.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields correctly'**
  String get fillInReminder;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual entry'**
  String get manual;

  /// No description provided for @selectCountryFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select country first!'**
  String get selectCountryFirst;

  /// No description provided for @inputOfAdditionalInformation.
  ///
  /// In en, this message translates to:
  /// **'Input of additional information is mandatory!'**
  String get inputOfAdditionalInformation;

  /// No description provided for @provideValidContainer.
  ///
  /// In en, this message translates to:
  /// **'Please provide a valid receiving container tag.'**
  String get provideValidContainer;

  /// No description provided for @buttonNext.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get buttonNext;

  /// No description provided for @buttonScan.
  ///
  /// In en, this message translates to:
  /// **'SCAN!'**
  String get buttonScan;

  /// No description provided for @buttonStart.
  ///
  /// In en, this message translates to:
  /// **'START!'**
  String get buttonStart;

  /// No description provided for @buttonBack.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get buttonBack;

  /// No description provided for @locationPermissionsDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permissions are denied'**
  String get locationPermissionsDenied;

  /// No description provided for @locationPermissionsPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permissions are permanently denied'**
  String get locationPermissionsPermanentlyDenied;

  /// No description provided for @errorSyncToCloud.
  ///
  /// In en, this message translates to:
  /// **'Error syncing data to cloud'**
  String get errorSyncToCloud;

  /// No description provided for @errorBadRequest.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Bad Request - Invalid data or incorrect digital signature'**
  String get errorBadRequest;

  /// No description provided for @errorMergeConflict.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Merge Conflict - Data exists in different versions'**
  String get errorMergeConflict;

  /// No description provided for @errorServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Service Unavailable'**
  String get errorServiceUnavailable;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Unauthorized'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Forbidden'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Not Found'**
  String get errorNotFound;

  /// No description provided for @errorInternalServerError.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Internal Server Error'**
  String get errorInternalServerError;

  /// No description provided for @errorGatewayTimeout.
  ///
  /// In en, this message translates to:
  /// **'Server Error: Gateway Timeout'**
  String get errorGatewayTimeout;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get errorUnknown;

  /// No description provided for @errorNoCloudConnectionProperties.
  ///
  /// In en, this message translates to:
  /// **'No cloud connection properties found'**
  String get errorNoCloudConnectionProperties;

  /// No description provided for @syncToCloudSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Sync to cloud successful'**
  String get syncToCloudSuccessful;

  /// No description provided for @testModeActive.
  ///
  /// In en, this message translates to:
  /// **'Test mode active'**
  String get testModeActive;

  /// No description provided for @dataMode.
  ///
  /// In en, this message translates to:
  /// **'Data mode'**
  String get dataMode;

  /// No description provided for @testMode.
  ///
  /// In en, this message translates to:
  /// **'Test mode'**
  String get testMode;

  /// No description provided for @realMode.
  ///
  /// In en, this message translates to:
  /// **'Production mode'**
  String get realMode;

  /// No description provided for @nologoutpossible.
  ///
  /// In en, this message translates to:
  /// **'Logout only possible when connected to the internet'**
  String get nologoutpossible;

  /// No description provided for @manuallySyncingWith.
  ///
  /// In en, this message translates to:
  /// **'Manually syncing with'**
  String get manuallySyncingWith;

  /// No description provided for @syncingWith.
  ///
  /// In en, this message translates to:
  /// **'Syncing with'**
  String get syncingWith;

  /// No description provided for @syncCheckingLocalData.
  ///
  /// In en, this message translates to:
  /// **'Checking local data'**
  String get syncCheckingLocalData;

  /// No description provided for @syncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Synchronization in progress...'**
  String get syncInProgress;

  /// No description provided for @newKeypairNeeded.
  ///
  /// In en, this message translates to:
  /// **'No private key found - generating new keypair...'**
  String get newKeypairNeeded;

  /// No description provided for @failedToInitializeKeyManagement.
  ///
  /// In en, this message translates to:
  /// **'WARNING: Failed to initialize key management!'**
  String get failedToInitializeKeyManagement;

  /// No description provided for @newUserProfileNeeded.
  ///
  /// In en, this message translates to:
  /// **'User profile not found in local database - creating new one...'**
  String get newUserProfileNeeded;

  /// No description provided for @coffeeIsBought.
  ///
  /// In en, this message translates to:
  /// **'Coffee is bought'**
  String get coffeeIsBought;

  /// No description provided for @coffeeIsSold.
  ///
  /// In en, this message translates to:
  /// **'Coffee is sold'**
  String get coffeeIsSold;

  /// No description provided for @generatingItem.
  ///
  /// In en, this message translates to:
  /// **'Generating item...'**
  String get generatingItem;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing data...'**
  String get processing;

  /// No description provided for @setItemName.
  ///
  /// In en, this message translates to:
  /// **'Set item name'**
  String get setItemName;

  /// No description provided for @unnamedObject.
  ///
  /// In en, this message translates to:
  /// **'Unnamed object'**
  String get unnamedObject;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// No description provided for @freeCapacity.
  ///
  /// In en, this message translates to:
  /// **'Free capacity'**
  String get freeCapacity;

  /// No description provided for @selectContainerForItems.
  ///
  /// In en, this message translates to:
  /// **'Select container for items'**
  String get selectContainerForItems;

  /// No description provided for @selectContainer.
  ///
  /// In en, this message translates to:
  /// **'Select container'**
  String get selectContainer;

  /// No description provided for @enterUIDhere.
  ///
  /// In en, this message translates to:
  /// **'Enter UID here'**
  String get enterUIDhere;

  /// No description provided for @excelFileDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Excel file downloaded'**
  String get excelFileDownloaded;

  /// No description provided for @excelFileSavedAt.
  ///
  /// In en, this message translates to:
  /// **'Excel file saved at'**
  String get excelFileSavedAt;

  /// No description provided for @failedToGenerateExcelFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate Excel file'**
  String get failedToGenerateExcelFile;

  /// No description provided for @downloadGeoJSON.
  ///
  /// In en, this message translates to:
  /// **'Download GeoJSON'**
  String get downloadGeoJSON;

  /// No description provided for @downloadKML.
  ///
  /// In en, this message translates to:
  /// **'Download KML'**
  String get downloadKML;

  /// No description provided for @copyGeoId.
  ///
  /// In en, this message translates to:
  /// **'Copy Geo ID'**
  String get copyGeoId;

  /// No description provided for @fieldCoordinatesDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Field coordinates downloaded'**
  String get fieldCoordinatesDownloaded;

  /// No description provided for @noCoordinatesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No coordinates available for this field'**
  String get noCoordinatesAvailable;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editEntry;

  /// No description provided for @editFarmerTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Farmer'**
  String get editFarmerTitle;

  /// No description provided for @editFarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Farm'**
  String get editFarmTitle;

  /// No description provided for @changesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved successfully'**
  String get changesSaved;

  /// No description provided for @editWindowExpired.
  ///
  /// In en, this message translates to:
  /// **'Edit window expired (24 h)'**
  String get editWindowExpired;

  /// No description provided for @within24hEdit.
  ///
  /// In en, this message translates to:
  /// **'Editable for {hours} more hours'**
  String within24hEdit(int hours);

  /// No description provided for @exportUsersCsv.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV'**
  String get exportUsersCsv;

  /// No description provided for @noUsersToExport.
  ///
  /// In en, this message translates to:
  /// **'No users to export'**
  String get noUsersToExport;

  /// No description provided for @usersExportedCsv.
  ///
  /// In en, this message translates to:
  /// **'{count} users exported'**
  String usersExportedCsv(int count);

  /// No description provided for @errorExportingUsers.
  ///
  /// In en, this message translates to:
  /// **'Error exporting users'**
  String get errorExportingUsers;

  /// No description provided for @exportToExcel.
  ///
  /// In en, this message translates to:
  /// **'Export to Excel'**
  String get exportToExcel;

  /// No description provided for @resetPasswordEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Reset password email sent'**
  String get resetPasswordEmailSent;

  /// No description provided for @forgotPasswordQuestion.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotPasswordQuestion;

  /// No description provided for @weightEquivalentGreenBeanKg.
  ///
  /// In en, this message translates to:
  /// **'weight equivalent in kg green beans'**
  String get weightEquivalentGreenBeanKg;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @pleaseEnterEmailAndPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter email and password'**
  String get pleaseEnterEmailAndPassword;

  /// No description provided for @loggingIn.
  ///
  /// In en, this message translates to:
  /// **'Logging in...'**
  String get loggingIn;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @gettingAuthorityToken.
  ///
  /// In en, this message translates to:
  /// **'Getting authority token...'**
  String get gettingAuthorityToken;

  /// No description provided for @fieldRegistry.
  ///
  /// In en, this message translates to:
  /// **'Field Registry'**
  String get fieldRegistry;

  /// No description provided for @fieldRegistryTitle.
  ///
  /// In en, this message translates to:
  /// **'Registered Fields'**
  String get fieldRegistryTitle;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Field Name'**
  String get fieldName;

  /// No description provided for @geoId.
  ///
  /// In en, this message translates to:
  /// **'Geo ID'**
  String get geoId;

  /// No description provided for @area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get area;

  /// No description provided for @registerNewFields.
  ///
  /// In en, this message translates to:
  /// **'Register New Fields'**
  String get registerNewFields;

  /// No description provided for @uploadCsv.
  ///
  /// In en, this message translates to:
  /// **'Upload CSV'**
  String get uploadCsv;

  /// No description provided for @fastUpload.
  ///
  /// In en, this message translates to:
  /// **'Fast Upload'**
  String get fastUpload;

  /// No description provided for @fastUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast Upload – Bulk Field Registration'**
  String get fastUploadTitle;

  /// No description provided for @fastUploadCsvSection.
  ///
  /// In en, this message translates to:
  /// **'CSV / Excel File'**
  String get fastUploadCsvSection;

  /// No description provided for @fastUploadPickCsv.
  ///
  /// In en, this message translates to:
  /// **'Select CSV / Excel File'**
  String get fastUploadPickCsv;

  /// No description provided for @fastUploadActionSection.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get fastUploadActionSection;

  /// No description provided for @fastUploadProcess.
  ///
  /// In en, this message translates to:
  /// **'Process & Upload'**
  String get fastUploadProcess;

  /// No description provided for @fastUploadProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get fastUploadProcessing;

  /// No description provided for @fastUploadReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get fastUploadReset;

  /// No description provided for @fastUploadFormatHint.
  ///
  /// In en, this message translates to:
  /// **'Supported Formats'**
  String get fastUploadFormatHint;

  /// No description provided for @fastUploadSaveGeoIds.
  ///
  /// In en, this message translates to:
  /// **'Save GeoIDs ({count})'**
  String fastUploadSaveGeoIds(int count);

  /// No description provided for @fastUploadDryRun.
  ///
  /// In en, this message translates to:
  /// **'Dry-Run Preview'**
  String get fastUploadDryRun;

  /// No description provided for @fastUploadPersisting.
  ///
  /// In en, this message translates to:
  /// **'Persisting…'**
  String get fastUploadPersisting;

  /// No description provided for @fastUploadPersistenceComplete.
  ///
  /// In en, this message translates to:
  /// **'Persistence complete'**
  String get fastUploadPersistenceComplete;

  /// No description provided for @fastUploadPersistToDb.
  ///
  /// In en, this message translates to:
  /// **'Persist to DB ({count})'**
  String fastUploadPersistToDb(int count);

  /// No description provided for @fastUploadFormatHintBody.
  ///
  /// In en, this message translates to:
  /// **'CSV columns:\nname, dni, polygon\n\nPolygon format:\n[-88.36,14.79];\n[-88.37,14.79];...\n\nXLSX columns:\nsite, lat, lon, GeoID,\nassignedPersonName,\nMunicipality, Community,\nIntermediary, Buyer,\nproductiveCoffeeArea\nLastHarvestInHectares\n\nXLSX builds a pseudo\npolygon from centroid\n+ area.'**
  String get fastUploadFormatHintBody;

  /// No description provided for @fuLogOpeningFilePicker.
  ///
  /// In en, this message translates to:
  /// **'Opening file picker…'**
  String get fuLogOpeningFilePicker;

  /// No description provided for @fuLogCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled – no file selected.'**
  String get fuLogCancelled;

  /// No description provided for @fuLogFileSelected.
  ///
  /// In en, this message translates to:
  /// **'File: {name}  ({size})'**
  String fuLogFileSelected(String name, String size);

  /// No description provided for @fuLogWebPlatform.
  ///
  /// In en, this message translates to:
  /// **'Web platform detected – reading via stream…'**
  String get fuLogWebPlatform;

  /// No description provided for @fuLogBytesReceived.
  ///
  /// In en, this message translates to:
  /// **'{size} bytes received'**
  String fuLogBytesReceived(String size);

  /// No description provided for @fuLogNativePlatform.
  ///
  /// In en, this message translates to:
  /// **'Native platform detected – reading via file…'**
  String get fuLogNativePlatform;

  /// No description provided for @fuLogBytesRead.
  ///
  /// In en, this message translates to:
  /// **'{size} bytes read'**
  String fuLogBytesRead(String size);

  /// No description provided for @fuLogCsvLoaded.
  ///
  /// In en, this message translates to:
  /// **'CSV loaded successfully'**
  String get fuLogCsvLoaded;

  /// No description provided for @fuLogTotalLines.
  ///
  /// In en, this message translates to:
  /// **'Total lines : {count}'**
  String fuLogTotalLines(int count);

  /// No description provided for @fuLogTotalChars.
  ///
  /// In en, this message translates to:
  /// **'Total chars : {count}'**
  String fuLogTotalChars(int count);

  /// No description provided for @fuLogFirst120.
  ///
  /// In en, this message translates to:
  /// **'First 120 characters:'**
  String get fuLogFirst120;

  /// No description provided for @fuLogCsvReady.
  ///
  /// In en, this message translates to:
  /// **'CSV ready. Click \"Process & Upload\".'**
  String get fuLogCsvReady;

  /// No description provided for @fuLogFileLoadError.
  ///
  /// In en, this message translates to:
  /// **'ERROR loading file: {error}'**
  String fuLogFileLoadError(String error);

  /// No description provided for @fuLogNoCsvLoaded.
  ///
  /// In en, this message translates to:
  /// **'No CSV file loaded – please select a file first.'**
  String get fuLogNoCsvLoaded;

  /// No description provided for @fuLogUploadStarted.
  ///
  /// In en, this message translates to:
  /// **'Fast Upload started'**
  String get fuLogUploadStarted;

  /// No description provided for @fuLogStep1.
  ///
  /// In en, this message translates to:
  /// **'STEP 1: PARSE CSV'**
  String get fuLogStep1;

  /// No description provided for @fuLogNoPolygons.
  ///
  /// In en, this message translates to:
  /// **'No valid polygons found – aborting.'**
  String get fuLogNoPolygons;

  /// No description provided for @fuLogPolygonsExtracted.
  ///
  /// In en, this message translates to:
  /// **'{count} polygon(s) successfully extracted'**
  String fuLogPolygonsExtracted(int count);

  /// No description provided for @fuLogFieldNamesCached.
  ///
  /// In en, this message translates to:
  /// **'Field names cached (for result correlation): {count}'**
  String fuLogFieldNamesCached(int count);

  /// No description provided for @fuLogStep2.
  ///
  /// In en, this message translates to:
  /// **'STEP 2: CREATE GEOJSON'**
  String get fuLogStep2;

  /// No description provided for @fuLogFeatureCollectionCreated.
  ///
  /// In en, this message translates to:
  /// **'FeatureCollection created'**
  String get fuLogFeatureCollectionCreated;

  /// No description provided for @fuLogFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features : {count}'**
  String fuLogFeatures(int count);

  /// No description provided for @fuLogSize.
  ///
  /// In en, this message translates to:
  /// **'Size    : {size}'**
  String fuLogSize(String size);

  /// No description provided for @fuLogFeature0Points.
  ///
  /// In en, this message translates to:
  /// **'Feature 0: {count} coordinate points'**
  String fuLogFeature0Points(int count);

  /// No description provided for @fuLogStep3.
  ///
  /// In en, this message translates to:
  /// **'STEP 3: AUTHENTICATION'**
  String get fuLogStep3;

  /// No description provided for @fuLogCredentialsMissing.
  ///
  /// In en, this message translates to:
  /// **'API credentials missing in .env file!'**
  String get fuLogCredentialsMissing;

  /// No description provided for @fuLogCredentialsNeeded.
  ///
  /// In en, this message translates to:
  /// **'Required: {key}'**
  String fuLogCredentialsNeeded(String key);

  /// No description provided for @fuLogEmail.
  ///
  /// In en, this message translates to:
  /// **'E-mail: {email}'**
  String fuLogEmail(String email);

  /// No description provided for @fuLogConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to AgStack User Registry…'**
  String get fuLogConnecting;

  /// No description provided for @fuLogServiceInitialized.
  ///
  /// In en, this message translates to:
  /// **'Service initialized'**
  String get fuLogServiceInitialized;

  /// No description provided for @fuLogLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed – check credentials.'**
  String get fuLogLoginFailed;

  /// No description provided for @fuLogLoginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login successful'**
  String get fuLogLoginSuccess;

  /// No description provided for @fuLogTokenPreview.
  ///
  /// In en, this message translates to:
  /// **'Bearer token (first 20 chars): {preview}…'**
  String fuLogTokenPreview(String preview);

  /// No description provided for @fuLogStep4.
  ///
  /// In en, this message translates to:
  /// **'STEP 4: UPLOAD (MULTIPART)'**
  String get fuLogStep4;

  /// No description provided for @fuLogSendingMultipart.
  ///
  /// In en, this message translates to:
  /// **'Sending multipart/form-data…'**
  String get fuLogSendingMultipart;

  /// No description provided for @fuLogPolygonCount.
  ///
  /// In en, this message translates to:
  /// **'Polygons : {count}'**
  String fuLogPolygonCount(int count);

  /// No description provided for @fuLogTimeout.
  ///
  /// In en, this message translates to:
  /// **'Timeout  : {label}  ({seconds}s = {count} × 2s + 60s buffer)'**
  String fuLogTimeout(String label, int seconds, int count);

  /// No description provided for @fuLogWaitingForServer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for server response…'**
  String get fuLogWaitingForServer;

  /// No description provided for @fuLogStep5.
  ///
  /// In en, this message translates to:
  /// **'STEP 5: SERVER RESPONSE'**
  String get fuLogStep5;

  /// No description provided for @fuLogHttpStatus.
  ///
  /// In en, this message translates to:
  /// **'HTTP Status   : {code} {text}'**
  String fuLogHttpStatus(int code, String text);

  /// No description provided for @fuLogContentType.
  ///
  /// In en, this message translates to:
  /// **'Content-Type : {type}'**
  String fuLogContentType(String type);

  /// No description provided for @fuLogResponseSize.
  ///
  /// In en, this message translates to:
  /// **'Response size: {size}'**
  String fuLogResponseSize(String size);

  /// No description provided for @fuLogUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Upload successful (HTTP {code})'**
  String fuLogUploadSuccess(int code);

  /// No description provided for @fuLogServerError.
  ///
  /// In en, this message translates to:
  /// **'Server error (HTTP {code})'**
  String fuLogServerError(int code);

  /// No description provided for @fuLogLoggedOut.
  ///
  /// In en, this message translates to:
  /// **'Logged out from User Registry'**
  String get fuLogLoggedOut;

  /// No description provided for @fuLogLogoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Logout failed (ignored)'**
  String get fuLogLogoutFailed;

  /// No description provided for @fuLogException.
  ///
  /// In en, this message translates to:
  /// **'EXCEPTION: {error}'**
  String fuLogException(String error);

  /// No description provided for @fuLogProcessDone.
  ///
  /// In en, this message translates to:
  /// **'Process complete'**
  String get fuLogProcessDone;

  /// No description provided for @fuLogSavingGeoIds.
  ///
  /// In en, this message translates to:
  /// **'Saving {count} GeoIDs as \"{filename}\"…'**
  String fuLogSavingGeoIds(int count, String filename);

  /// No description provided for @fuLogGeoIdsSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved/downloaded: {filename}'**
  String fuLogGeoIdsSaved(String filename);

  /// No description provided for @fuLogSaveError.
  ///
  /// In en, this message translates to:
  /// **'Error saving: {error}'**
  String fuLogSaveError(String error);

  /// No description provided for @fuLogRawPreview.
  ///
  /// In en, this message translates to:
  /// **'JSON RESPONSE (RAW PREVIEW)'**
  String get fuLogRawPreview;

  /// No description provided for @fuLogDetailedAnalysis.
  ///
  /// In en, this message translates to:
  /// **'DETAILED RESULT ANALYSIS'**
  String get fuLogDetailedAnalysis;

  /// No description provided for @fuLogNotJsonObject.
  ///
  /// In en, this message translates to:
  /// **'Response is not a JSON object – raw display:'**
  String get fuLogNotJsonObject;

  /// No description provided for @fuLogServerMessage.
  ///
  /// In en, this message translates to:
  /// **'Server message: {msg}'**
  String fuLogServerMessage(String msg);

  /// No description provided for @fuLogNoResultsArray.
  ///
  /// In en, this message translates to:
  /// **'No \"results\" array in response.'**
  String get fuLogNoResultsArray;

  /// No description provided for @fuLogFullResponse.
  ///
  /// In en, this message translates to:
  /// **'Full response (formatted):'**
  String get fuLogFullResponse;

  /// No description provided for @fuLogTotalResults.
  ///
  /// In en, this message translates to:
  /// **'Total results: {count}'**
  String fuLogTotalResults(int count);

  /// No description provided for @fuLogEntryNotObject.
  ///
  /// In en, this message translates to:
  /// **'Entry {index} is not an object: {value}'**
  String fuLogEntryNotObject(int index, String value);

  /// No description provided for @fuLogStatusNew.
  ///
  /// In en, this message translates to:
  /// **'✅ NEWLY REGISTERED'**
  String get fuLogStatusNew;

  /// No description provided for @fuLogStatusExisting.
  ///
  /// In en, this message translates to:
  /// **'ℹ️  ALREADY EXISTS'**
  String get fuLogStatusExisting;

  /// No description provided for @fuLogStatusError.
  ///
  /// In en, this message translates to:
  /// **'❌ ERROR ({status})'**
  String fuLogStatusError(String status);

  /// No description provided for @fuLogGeoIdSource.
  ///
  /// In en, this message translates to:
  /// **'Geo-ID  : {id}  (field: {src})'**
  String fuLogGeoIdSource(String id, String src);

  /// No description provided for @fuLogGeoIdMissing.
  ///
  /// In en, this message translates to:
  /// **'Geo-ID  : (not available)'**
  String get fuLogGeoIdMissing;

  /// No description provided for @fuLogApiMessage.
  ///
  /// In en, this message translates to:
  /// **'Message : {msg}'**
  String fuLogApiMessage(String msg);

  /// No description provided for @fuLogCoordPoints.
  ///
  /// In en, this message translates to:
  /// **'Points  : {count} coordinate points in polygon'**
  String fuLogCoordPoints(int count);

  /// No description provided for @fuLogSummary.
  ///
  /// In en, this message translates to:
  /// **'SUMMARY'**
  String get fuLogSummary;

  /// No description provided for @fuLogSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total                   : {count}'**
  String fuLogSummaryTotal(int count);

  /// No description provided for @fuLogSummaryNew.
  ///
  /// In en, this message translates to:
  /// **'✅ Newly registered      : {count}'**
  String fuLogSummaryNew(int count);

  /// No description provided for @fuLogSummaryExisting.
  ///
  /// In en, this message translates to:
  /// **'ℹ️  Already exists        : {count}'**
  String fuLogSummaryExisting(int count);

  /// No description provided for @fuLogSummaryErrors.
  ///
  /// In en, this message translates to:
  /// **'❌ Errors                : {count}'**
  String fuLogSummaryErrors(int count);

  /// No description provided for @fuLogErrorDetails.
  ///
  /// In en, this message translates to:
  /// **'Error details:'**
  String get fuLogErrorDetails;

  /// No description provided for @fuLogGeoIdsReadyForExport.
  ///
  /// In en, this message translates to:
  /// **'{count} GeoIDs ready for export'**
  String fuLogGeoIdsReadyForExport(int count);

  /// No description provided for @fuLogClickSaveButton.
  ///
  /// In en, this message translates to:
  /// **'→ Click \"Save GeoIDs\" button in the left panel'**
  String get fuLogClickSaveButton;

  /// No description provided for @fuLogParseError.
  ///
  /// In en, this message translates to:
  /// **'Error parsing response: {error}'**
  String fuLogParseError(String error);

  /// No description provided for @fuLogRawText.
  ///
  /// In en, this message translates to:
  /// **'Raw response text:'**
  String get fuLogRawText;

  /// No description provided for @fuLogDelimiterDetected.
  ///
  /// In en, this message translates to:
  /// **'Delimiter detected: \"{delimiter}\" ({semicolons} semicolons vs. {commas} commas outside quotes)'**
  String fuLogDelimiterDetected(String delimiter, int semicolons, int commas);

  /// No description provided for @fuLogEolWindows.
  ///
  /// In en, this message translates to:
  /// **'Line ending: Windows (\\r\\n)'**
  String get fuLogEolWindows;

  /// No description provided for @fuLogEolMac.
  ///
  /// In en, this message translates to:
  /// **'Line ending: Mac OS Classic (\\r)'**
  String get fuLogEolMac;

  /// No description provided for @fuLogEolUnix.
  ///
  /// In en, this message translates to:
  /// **'Line ending: Unix/macOS (\\n)'**
  String get fuLogEolUnix;

  /// No description provided for @fuLogParsedRows.
  ///
  /// In en, this message translates to:
  /// **'Parsed rows: {count} (incl. header)'**
  String fuLogParsedRows(int count);

  /// No description provided for @fuLogNoCsvDataRows.
  ///
  /// In en, this message translates to:
  /// **'CSV contains no data rows'**
  String get fuLogNoCsvDataRows;

  /// No description provided for @fuLogHeaderColumns.
  ///
  /// In en, this message translates to:
  /// **'Header columns: {cols}'**
  String fuLogHeaderColumns(String cols);

  /// No description provided for @fuLogNoPolygonColumn.
  ///
  /// In en, this message translates to:
  /// **'No \"polygon\"/\"coordinates\"/\"koordinaten\" column found'**
  String get fuLogNoPolygonColumn;

  /// No description provided for @fuLogAvailableColumns.
  ///
  /// In en, this message translates to:
  /// **'Available columns: {cols}'**
  String fuLogAvailableColumns(String cols);

  /// No description provided for @fuLogPolygonColumn.
  ///
  /// In en, this message translates to:
  /// **'Polygon column  : index {index} (name: \"{name}\")'**
  String fuLogPolygonColumn(int index, String name);

  /// No description provided for @fuLogNameColumn.
  ///
  /// In en, this message translates to:
  /// **'Name column     : index {index} (name: \"{name}\")'**
  String fuLogNameColumn(int index, String name);

  /// No description provided for @fuLogNoNameColumn.
  ///
  /// In en, this message translates to:
  /// **'Name column     : not found – generated name will be used'**
  String get fuLogNoNameColumn;

  /// No description provided for @fuLogRowTooShort.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: only {count} columns present (need > {need}) → skipped'**
  String fuLogRowTooShort(int row, int count, int need);

  /// No description provided for @fuLogEmptyCoords.
  ///
  /// In en, this message translates to:
  /// **'Row {row} \"{name}\": coordinate cell is empty → skipped'**
  String fuLogEmptyCoords(int row, String name);

  /// No description provided for @fuLogTooFewPoints.
  ///
  /// In en, this message translates to:
  /// **'Row {row} \"{name}\": fewer than 4 polygon points → skipped'**
  String fuLogTooFewPoints(int row, String name);

  /// No description provided for @fuLogRowParsed.
  ///
  /// In en, this message translates to:
  /// **'✔ Row {row}  \"{name}\"  →  {count} points'**
  String fuLogRowParsed(int row, String name, int count);

  /// No description provided for @fuLogSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count} row(s) skipped'**
  String fuLogSkipped(int count);

  /// No description provided for @fuLogParseSummary.
  ///
  /// In en, this message translates to:
  /// **'Successfully parsed: {features} features, skipped: {skipped}'**
  String fuLogParseSummary(int features, int skipped);

  /// No description provided for @fuLogEncodingUtf8.
  ///
  /// In en, this message translates to:
  /// **'Encoding: UTF-8'**
  String get fuLogEncodingUtf8;

  /// No description provided for @fuLogEncodingLatin1.
  ///
  /// In en, this message translates to:
  /// **'Encoding: Latin-1 (ISO-8859-1)'**
  String get fuLogEncodingLatin1;

  /// No description provided for @fuLogEncodingFallback.
  ///
  /// In en, this message translates to:
  /// **'Encoding: UTF-8 (allow malformed – fallback)'**
  String get fuLogEncodingFallback;

  /// No description provided for @fuLogPersistHeader.
  ///
  /// In en, this message translates to:
  /// **'DATABASE PERSISTENCE ({count} fields)'**
  String fuLogPersistHeader(int count);

  /// No description provided for @fuLogPersistSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Running in background – upload results are being saved to DB'**
  String get fuLogPersistSubtitle;

  /// No description provided for @fuLogDryRunHeader.
  ///
  /// In en, this message translates to:
  /// **'🔍 DRY-RUN PREVIEW ({count} fields) – NO DB CHANGES'**
  String fuLogDryRunHeader(int count);

  /// No description provided for @fuLogDryRunSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows what would be persisted. No database interaction.'**
  String get fuLogDryRunSubtitle;

  /// No description provided for @fuLogDryRunWouldCreate.
  ///
  /// In en, this message translates to:
  /// **'   🔍 [DRY-RUN] Would create via generateDigitalSibling'**
  String get fuLogDryRunWouldCreate;

  /// No description provided for @fuLogDryRunName.
  ///
  /// In en, this message translates to:
  /// **'      Name        : {name}'**
  String fuLogDryRunName(String name);

  /// No description provided for @fuLogDryRunGeoId.
  ///
  /// In en, this message translates to:
  /// **'      GeoID       : {geoId}'**
  String fuLogDryRunGeoId(String geoId);

  /// No description provided for @fuLogDryRunOwner.
  ///
  /// In en, this message translates to:
  /// **'      Owner UID   : {uid}'**
  String fuLogDryRunOwner(String uid);

  /// No description provided for @fuLogDryRunCoords.
  ///
  /// In en, this message translates to:
  /// **'      Coordinates : {count} points (first: {first})'**
  String fuLogDryRunCoords(int count, String first);

  /// No description provided for @fuLogDryRunQuerying.
  ///
  /// In en, this message translates to:
  /// **'   🔍 [DRY-RUN] Querying Firebase for GeoID: {geoId}'**
  String fuLogDryRunQuerying(String geoId);

  /// No description provided for @fuLogDryRunNotFound.
  ///
  /// In en, this message translates to:
  /// **'      DB result   : ⚠️  No entry found'**
  String get fuLogDryRunNotFound;

  /// No description provided for @fuLogDryRunWouldCreateNew.
  ///
  /// In en, this message translates to:
  /// **'      Action      : → would create via generateDigitalSibling'**
  String get fuLogDryRunWouldCreateNew;

  /// No description provided for @fuLogDryRunFound.
  ///
  /// In en, this message translates to:
  /// **'      DB result   : ✅ Entry found'**
  String get fuLogDryRunFound;

  /// No description provided for @fuLogDryRunDbName.
  ///
  /// In en, this message translates to:
  /// **'      DB name     : {name}'**
  String fuLogDryRunDbName(String name);

  /// No description provided for @fuLogDryRunFlags.
  ///
  /// In en, this message translates to:
  /// **'      hasBoundaries: {b}  |  hasStartDate: {d}  |  hasOwner: {o}'**
  String fuLogDryRunFlags(String b, String d, String o);

  /// No description provided for @fuLogDryRunNoChange.
  ///
  /// In en, this message translates to:
  /// **'      Action      : ℹ️  No changes needed'**
  String get fuLogDryRunNoChange;

  /// No description provided for @fuLogDryRunActions.
  ///
  /// In en, this message translates to:
  /// **'      Action      : → {actions}'**
  String fuLogDryRunActions(String actions);

  /// No description provided for @fuLogDryRunAddOwner.
  ///
  /// In en, this message translates to:
  /// **'Add owner ({uid})'**
  String fuLogDryRunAddOwner(String uid);

  /// No description provided for @fuLogDryRunSetBoundaries.
  ///
  /// In en, this message translates to:
  /// **'Set boundaries'**
  String get fuLogDryRunSetBoundaries;

  /// No description provided for @fuLogDryRunSetStartDate.
  ///
  /// In en, this message translates to:
  /// **'Set existenceStarts'**
  String get fuLogDryRunSetStartDate;

  /// No description provided for @fuLogDryRunSetName.
  ///
  /// In en, this message translates to:
  /// **'Set name → {name}'**
  String fuLogDryRunSetName(String name);

  /// No description provided for @fuLogPersistedNew.
  ///
  /// In en, this message translates to:
  /// **'   ✅ Created  →  GeoID: {geoId}'**
  String fuLogPersistedNew(String geoId);

  /// No description provided for @fuLogPersistedUpdated.
  ///
  /// In en, this message translates to:
  /// **'   ✅ Updated  →  GeoID: {geoId}'**
  String fuLogPersistedUpdated(String geoId);

  /// No description provided for @fuLogPersistedAlreadyFull.
  ///
  /// In en, this message translates to:
  /// **'   ℹ️  Already complete  →  GeoID: {geoId}'**
  String fuLogPersistedAlreadyFull(String geoId);

  /// No description provided for @fuLogPersistedNewFromExisting.
  ///
  /// In en, this message translates to:
  /// **'   ✅ Created (was already registered at API)  →  GeoID: {geoId}'**
  String fuLogPersistedNewFromExisting(String geoId);

  /// No description provided for @fuLogPersistError.
  ///
  /// In en, this message translates to:
  /// **'   ❌ Error: {error}'**
  String fuLogPersistError(String error);

  /// No description provided for @fuLogPersistDone.
  ///
  /// In en, this message translates to:
  /// **'PERSISTENCE COMPLETE'**
  String get fuLogPersistDone;

  /// No description provided for @fuLogPersistSummaryNew.
  ///
  /// In en, this message translates to:
  /// **'   ✅ Created     : {count}'**
  String fuLogPersistSummaryNew(int count);

  /// No description provided for @fuLogPersistSummaryUpdated.
  ///
  /// In en, this message translates to:
  /// **'   ✅ Updated     : {count}'**
  String fuLogPersistSummaryUpdated(int count);

  /// No description provided for @fuLogDryRunDone.
  ///
  /// In en, this message translates to:
  /// **'DRY-RUN COMPLETE – nothing was written'**
  String get fuLogDryRunDone;

  /// No description provided for @fuLogDryRunSummaryNew.
  ///
  /// In en, this message translates to:
  /// **'   🔍 Would create  : {count}'**
  String fuLogDryRunSummaryNew(int count);

  /// No description provided for @fuLogDryRunSummaryUpdated.
  ///
  /// In en, this message translates to:
  /// **'   🔍 Would update  : {count}'**
  String fuLogDryRunSummaryUpdated(int count);

  /// No description provided for @fuLogPersistSummaryErrors.
  ///
  /// In en, this message translates to:
  /// **'   ❌ Errors        : {count}'**
  String fuLogPersistSummaryErrors(int count);

  /// No description provided for @selectCsvFile.
  ///
  /// In en, this message translates to:
  /// **'Select CSV File'**
  String get selectCsvFile;

  /// No description provided for @csvUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'CSV uploaded successfully'**
  String get csvUploadSuccess;

  /// No description provided for @csvUploadError.
  ///
  /// In en, this message translates to:
  /// **'Error uploading CSV'**
  String get csvUploadError;

  /// No description provided for @registering.
  ///
  /// In en, this message translates to:
  /// **'Registering...'**
  String get registering;

  /// No description provided for @registrationComplete.
  ///
  /// In en, this message translates to:
  /// **'Registration complete'**
  String get registrationComplete;

  /// No description provided for @registrationError.
  ///
  /// In en, this message translates to:
  /// **'Registration error'**
  String get registrationError;

  /// No description provided for @fieldAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Field already exists'**
  String get fieldAlreadyExists;

  /// No description provided for @noFieldsRegistered.
  ///
  /// In en, this message translates to:
  /// **'No fields registered'**
  String get noFieldsRegistered;

  /// No description provided for @csvFormatInfo.
  ///
  /// In en, this message translates to:
  /// **'CSV Format: Name, Description, Coordinates'**
  String get csvFormatInfo;

  /// No description provided for @invalidCsvFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid CSV format'**
  String get invalidCsvFormat;

  /// No description provided for @fieldRegisteredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Field registered successfully'**
  String get fieldRegisteredSuccessfully;

  /// No description provided for @progressStep1InitializingServices.
  ///
  /// In en, this message translates to:
  /// **'Step 1: Initializing services...'**
  String get progressStep1InitializingServices;

  /// No description provided for @progressStep1UserRegistryLogin.
  ///
  /// In en, this message translates to:
  /// **'Step 1: User Registry login...'**
  String get progressStep1UserRegistryLogin;

  /// No description provided for @progressStep2RegisteringField.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Registering field with Asset Registry...'**
  String get progressStep2RegisteringField;

  /// No description provided for @progressStep2FieldRegisteredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Field successfully registered, extracting GeoID...'**
  String get progressStep2FieldRegisteredSuccessfully;

  /// No description provided for @progressStep2FieldAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Field already exists, extracting GeoID...'**
  String get progressStep2FieldAlreadyExists;

  /// No description provided for @progressStep3CheckingCentralDatabase.
  ///
  /// In en, this message translates to:
  /// **'Step 3: Checking central database (GeoID: {geoId})...'**
  String progressStep3CheckingCentralDatabase(String geoId);

  /// No description provided for @progressStep3FieldNotFoundInCentralDb.
  ///
  /// In en, this message translates to:
  /// **'Step 3: Field not found in central database - proceeding with local registration...'**
  String get progressStep3FieldNotFoundInCentralDb;

  /// No description provided for @processingCsvFile.
  ///
  /// In en, this message translates to:
  /// **'Processing CSV file...'**
  String get processingCsvFile;

  /// No description provided for @fieldRegistrationInProgress.
  ///
  /// In en, this message translates to:
  /// **'Field registration in progress...'**
  String get fieldRegistrationInProgress;

  /// No description provided for @fieldXOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Field {current} of {total}'**
  String fieldXOfTotal(String current, String total);

  /// No description provided for @loadingConnectingCloud.
  ///
  /// In en, this message translates to:
  /// **'Connecting to cloud database...'**
  String get loadingConnectingCloud;

  /// No description provided for @loadingProcessingFields.
  ///
  /// In en, this message translates to:
  /// **'{count} fields received, processing data...'**
  String loadingProcessingFields(String count);

  /// No description provided for @loadingFieldDetailsProgress.
  ///
  /// In en, this message translates to:
  /// **'Loading details: {current} / {total} – {name}'**
  String loadingFieldDetailsProgress(String current, String total, String name);

  /// No description provided for @loadingSortingFields.
  ///
  /// In en, this message translates to:
  /// **'Sorting fields by date...'**
  String get loadingSortingFields;

  /// No description provided for @currentField.
  ///
  /// In en, this message translates to:
  /// **'Current field: {fieldName}'**
  String currentField(String fieldName);

  /// No description provided for @fieldRegistrationSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'✅ Field \"{fieldName}\" successfully registered!'**
  String fieldRegistrationSuccessMessage(String fieldName);

  /// No description provided for @fieldRegistrationErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'❌ Error with \"{fieldName}\": {error}'**
  String fieldRegistrationErrorMessage(String fieldName, String error);

  /// Message when field already exists and GeoID was successfully extracted
  ///
  /// In en, this message translates to:
  /// **'✅ Field already exists - GeoID successfully extracted: {geoId}'**
  String fieldAlreadyExistsGeoIdExtracted(String geoId);

  /// Message when field already exists but GeoID extraction failed
  ///
  /// In en, this message translates to:
  /// **'⚠️ Field already exists - Failed to extract GeoID: {error}'**
  String fieldAlreadyExistsGeoIdFailed(String error);

  /// No description provided for @fieldNameDiscrepancyTitle.
  ///
  /// In en, this message translates to:
  /// **'Field Name Discrepancy'**
  String get fieldNameDiscrepancyTitle;

  /// Message shown when uploaded field name differs from existing name in database
  ///
  /// In en, this message translates to:
  /// **'The GeoID already exists in the database with the name \"{existingName}\", but is being uploaded as \"{newName}\". Which name should be used?'**
  String fieldNameDiscrepancyMessage(String existingName, String newName);

  /// Button label to keep the existing field name
  ///
  /// In en, this message translates to:
  /// **'Keep existing ({existingName})'**
  String fieldNameDiscrepancyKeepExisting(String existingName);

  /// Button label to use the new field name
  ///
  /// In en, this message translates to:
  /// **'Use new ({newName})'**
  String fieldNameDiscrepancyUseNew(String newName);

  /// No description provided for @fieldNameDiscrepancyCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel import'**
  String get fieldNameDiscrepancyCancel;

  /// Message when new field is registered and GeoID was successfully extracted
  ///
  /// In en, this message translates to:
  /// **'✅ New field registered - GeoID successfully extracted: {geoId}'**
  String fieldRegistrationNewGeoIdExtracted(String geoId);

  /// Message when new field is registered but GeoID extraction failed
  ///
  /// In en, this message translates to:
  /// **'⚠️ New field registered - Failed to extract GeoID: {error}'**
  String fieldRegistrationNewGeoIdFailed(String error);

  /// No description provided for @csvProcessingComplete.
  ///
  /// In en, this message translates to:
  /// **'CSV Processing Complete'**
  String get csvProcessingComplete;

  /// No description provided for @fieldsSuccessfullyRegistered.
  ///
  /// In en, this message translates to:
  /// **'fields successfully registered'**
  String get fieldsSuccessfullyRegistered;

  /// No description provided for @fieldsAlreadyExisted.
  ///
  /// In en, this message translates to:
  /// **'fields already existed'**
  String get fieldsAlreadyExisted;

  /// No description provided for @fieldsWithErrors.
  ///
  /// In en, this message translates to:
  /// **'fields had errors'**
  String get fieldsWithErrors;

  /// No description provided for @unnamedField.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Field'**
  String get unnamedField;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days} days ago'**
  String daysAgo(String days);

  /// No description provided for @weeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{weeks} week{plural} ago'**
  String weeksAgo(String weeks, String plural);

  /// No description provided for @monthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{months} month{plural} ago'**
  String monthsAgo(String months, String plural);

  /// No description provided for @yearsAgo.
  ///
  /// In en, this message translates to:
  /// **'{years} year{plural} ago'**
  String yearsAgo(String years, String plural);

  /// No description provided for @allFields.
  ///
  /// In en, this message translates to:
  /// **'All Fields'**
  String get allFields;

  /// No description provided for @registeredToday.
  ///
  /// In en, this message translates to:
  /// **'Registered Today'**
  String get registeredToday;

  /// No description provided for @lastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last Week'**
  String get lastWeek;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get lastMonth;

  /// No description provided for @lastYear.
  ///
  /// In en, this message translates to:
  /// **'Last Year'**
  String get lastYear;

  /// No description provided for @filterByRegistrationDate.
  ///
  /// In en, this message translates to:
  /// **'Filter by registration date'**
  String get filterByRegistrationDate;

  /// No description provided for @registrationErrors.
  ///
  /// In en, this message translates to:
  /// **'Registration Errors'**
  String get registrationErrors;

  /// No description provided for @noFieldsForSelectedTimeframe.
  ///
  /// In en, this message translates to:
  /// **'No fields for the selected timeframe'**
  String get noFieldsForSelectedTimeframe;

  /// No description provided for @searchFields.
  ///
  /// In en, this message translates to:
  /// **'Search fields...'**
  String get searchFields;

  /// No description provided for @noFieldsForSearch.
  ///
  /// In en, this message translates to:
  /// **'No fields found for \"{query}\"'**
  String noFieldsForSearch(String query);

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get loadMore;

  /// No description provided for @loadAll.
  ///
  /// In en, this message translates to:
  /// **'Load All'**
  String get loadAll;

  /// No description provided for @loadAllFieldsTitle.
  ///
  /// In en, this message translates to:
  /// **'Load All Fields'**
  String get loadAllFieldsTitle;

  /// No description provided for @loadAllFieldsWarning.
  ///
  /// In en, this message translates to:
  /// **'Loading all fields in the selected timeframe may take a very long time (several minutes). Do you want to continue?'**
  String get loadAllFieldsWarning;

  /// No description provided for @registeredOn.
  ///
  /// In en, this message translates to:
  /// **'Registered on'**
  String registeredOn(String date);

  /// No description provided for @fieldsCountSorted.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} {totalSingular, select, 1{field} other{fields}} (sorted by date)'**
  String fieldsCountSorted(String count, String total, String totalSingular);

  /// No description provided for @csvLineError.
  ///
  /// In en, this message translates to:
  /// **'Line {line}: {error}'**
  String csvLineError(String line, String error);

  /// No description provided for @csvLineNameCoordinatesRequired.
  ///
  /// In en, this message translates to:
  /// **'Line {line}: Name and coordinates are required'**
  String csvLineNameCoordinatesRequired(String line);

  /// No description provided for @csvLineRegistrationError.
  ///
  /// In en, this message translates to:
  /// **'Line {line}: Registration error - {error}'**
  String csvLineRegistrationError(String line, String error);

  /// No description provided for @registeredOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Registered on'**
  String get registeredOnLabel;

  /// No description provided for @specificDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Specific Date'**
  String get specificDateLabel;

  /// No description provided for @archiveContainer.
  ///
  /// In en, this message translates to:
  /// **'Archive Container'**
  String get archiveContainer;

  /// No description provided for @containerSuccessfullyArchived.
  ///
  /// In en, this message translates to:
  /// **'Container was successfully archived.'**
  String get containerSuccessfullyArchived;

  /// No description provided for @showArchivedContainers.
  ///
  /// In en, this message translates to:
  /// **'Show also archived containers'**
  String get showArchivedContainers;

  /// No description provided for @archivedContainersVisible.
  ///
  /// In en, this message translates to:
  /// **'Archived containers are shown'**
  String get archivedContainersVisible;

  /// No description provided for @archivedContainersHidden.
  ///
  /// In en, this message translates to:
  /// **'Archived containers are hidden'**
  String get archivedContainersHidden;

  /// No description provided for @searchContainers.
  ///
  /// In en, this message translates to:
  /// **'Search containers...'**
  String get searchContainers;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @sortByNameAsc.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get sortByNameAsc;

  /// No description provided for @sortByNameDesc.
  ///
  /// In en, this message translates to:
  /// **'Name (Z-A)'**
  String get sortByNameDesc;

  /// No description provided for @sortByIdAsc.
  ///
  /// In en, this message translates to:
  /// **'ID (ascending)'**
  String get sortByIdAsc;

  /// No description provided for @sortByIdDesc.
  ///
  /// In en, this message translates to:
  /// **'ID (descending)'**
  String get sortByIdDesc;

  /// No description provided for @sortByDateAsc.
  ///
  /// In en, this message translates to:
  /// **'Date (oldest first)'**
  String get sortByDateAsc;

  /// No description provided for @sortByDateDesc.
  ///
  /// In en, this message translates to:
  /// **'Date (newest first)'**
  String get sortByDateDesc;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No containers found matching \"{searchTerm}\"'**
  String noSearchResults(Object searchTerm);

  /// No description provided for @profileSetup.
  ///
  /// In en, this message translates to:
  /// **'Complete Profile'**
  String get profileSetup;

  /// No description provided for @welcomeCompleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Welcome! Complete your profile'**
  String get welcomeCompleteProfile;

  /// No description provided for @profileSetupDescription.
  ///
  /// In en, this message translates to:
  /// **'Please provide some additional information to complete your profile.'**
  String get profileSetupDescription;

  /// No description provided for @profilePicture.
  ///
  /// In en, this message translates to:
  /// **'Profile Picture'**
  String get profilePicture;

  /// No description provided for @tapToAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap here to add a photo'**
  String get tapToAddPhoto;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @pleaseEnterFirstName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name'**
  String get pleaseEnterFirstName;

  /// No description provided for @pleaseEnterLastName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get pleaseEnterLastName;

  /// No description provided for @pleaseSelectRole.
  ///
  /// In en, this message translates to:
  /// **'Please select a role'**
  String get pleaseSelectRole;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @completeProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete Profile'**
  String get completeProfile;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @userProfile.
  ///
  /// In en, this message translates to:
  /// **'User Profile'**
  String get userProfile;

  /// No description provided for @viewAndEditProfile.
  ///
  /// In en, this message translates to:
  /// **'View and edit profile'**
  String get viewAndEditProfile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @roleAndLocation.
  ///
  /// In en, this message translates to:
  /// **'Role & Location'**
  String get roleAndLocation;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get notSpecified;

  /// No description provided for @yourAssignedRole.
  ///
  /// In en, this message translates to:
  /// **'Your assigned role'**
  String get yourAssignedRole;

  /// No description provided for @roleRequestedWaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Role requested - waiting for admin approval'**
  String get roleRequestedWaitingApproval;

  /// No description provided for @rolesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading roles...'**
  String get rolesLoading;

  /// No description provided for @requestDesiredRole.
  ///
  /// In en, this message translates to:
  /// **'Request desired role'**
  String get requestDesiredRole;

  /// No description provided for @roleRequestMustBeApproved.
  ///
  /// In en, this message translates to:
  /// **'Your role request must be approved by an admin'**
  String get roleRequestMustBeApproved;

  /// No description provided for @cropImage.
  ///
  /// In en, this message translates to:
  /// **'Crop Image'**
  String get cropImage;

  /// No description provided for @selectImageSource.
  ///
  /// In en, this message translates to:
  /// **'Select Image Source'**
  String get selectImageSource;

  /// No description provided for @fromCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get fromCamera;

  /// No description provided for @fromGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get fromGallery;

  /// No description provided for @imageUploadError.
  ///
  /// In en, this message translates to:
  /// **'Error uploading image. Please try again.'**
  String get imageUploadError;

  /// No description provided for @uploadingFile.
  ///
  /// In en, this message translates to:
  /// **'Uploading your file...'**
  String get uploadingFile;

  /// Shows upload progress percentage
  ///
  /// In en, this message translates to:
  /// **'{progress}% uploaded'**
  String uploadProgress(String progress);

  /// No description provided for @uploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Upload successful'**
  String get uploadSuccess;

  /// No description provided for @uploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Please try again.'**
  String get uploadFailed;

  /// No description provided for @uploadCanceled.
  ///
  /// In en, this message translates to:
  /// **'Upload canceled'**
  String get uploadCanceled;

  /// No description provided for @imageProcessingError.
  ///
  /// In en, this message translates to:
  /// **'Error processing image: {error}'**
  String imageProcessingError(String error);

  /// No description provided for @pleaseSelectCountry.
  ///
  /// In en, this message translates to:
  /// **'Please select your country.'**
  String get pleaseSelectCountry;

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'Error saving profile: {error}'**
  String profileSaveError(String error);

  /// No description provided for @plotRegistrationNotPossible.
  ///
  /// In en, this message translates to:
  /// **'Plot registration is not possible'**
  String get plotRegistrationNotPossible;

  /// No description provided for @deviceHasNoGps.
  ///
  /// In en, this message translates to:
  /// **'This device has no GPS, please use another device'**
  String get deviceHasNoGps;

  /// No description provided for @gpsDisabledMessage.
  ///
  /// In en, this message translates to:
  /// **'Please switch on GPS and allow this device to access GPS data'**
  String get gpsDisabledMessage;

  /// No description provided for @enableGpsButton.
  ///
  /// In en, this message translates to:
  /// **'Enable GPS & Permissions'**
  String get enableGpsButton;

  /// No description provided for @openSettingsButton.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettingsButton;

  /// No description provided for @registerFarmFarmer.
  ///
  /// In en, this message translates to:
  /// **'Register Farm/Farmer'**
  String get registerFarmFarmer;

  /// No description provided for @registerFarm.
  ///
  /// In en, this message translates to:
  /// **'Register Farm'**
  String get registerFarm;

  /// No description provided for @registerAdditionalFarm.
  ///
  /// In en, this message translates to:
  /// **'Register Additional Farm'**
  String get registerAdditionalFarm;

  /// No description provided for @registerFarmer.
  ///
  /// In en, this message translates to:
  /// **'Register Farmer'**
  String get registerFarmer;

  /// No description provided for @registerField.
  ///
  /// In en, this message translates to:
  /// **'Register Field'**
  String get registerField;

  /// No description provided for @addFarmToFarmer.
  ///
  /// In en, this message translates to:
  /// **'Add Farm'**
  String get addFarmToFarmer;

  /// No description provided for @addFieldToFarm.
  ///
  /// In en, this message translates to:
  /// **'Add Field'**
  String get addFieldToFarm;

  /// No description provided for @recordFieldBoundary.
  ///
  /// In en, this message translates to:
  /// **'Record Field Boundary'**
  String get recordFieldBoundary;

  /// No description provided for @fieldMustBeLinkedToFarm.
  ///
  /// In en, this message translates to:
  /// **'Field must be linked to a farm'**
  String get fieldMustBeLinkedToFarm;

  /// No description provided for @noFarmsRegisteredYet.
  ///
  /// In en, this message translates to:
  /// **'No farms registered yet'**
  String get noFarmsRegisteredYet;

  /// No description provided for @startRecording.
  ///
  /// In en, this message translates to:
  /// **'Start Recording'**
  String get startRecording;

  /// No description provided for @stopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop Recording'**
  String get stopRecording;

  /// No description provided for @addPoint.
  ///
  /// In en, this message translates to:
  /// **'Add Point'**
  String get addPoint;

  /// Number of GPS points recorded for polygon
  ///
  /// In en, this message translates to:
  /// **'{count} points recorded'**
  String pointsRecorded(int count);

  /// Calculated field area in hectares
  ///
  /// In en, this message translates to:
  /// **'Estimated area: {area} ha'**
  String estimatedArea(String area);

  /// No description provided for @qcPending.
  ///
  /// In en, this message translates to:
  /// **'Pending Approval'**
  String get qcPending;

  /// No description provided for @qcApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get qcApproved;

  /// No description provided for @qcRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get qcRejected;

  /// No description provided for @approveRegistration.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approveRegistration;

  /// No description provided for @rejectRegistration.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectRegistration;

  /// No description provided for @reviewRegistration.
  ///
  /// In en, this message translates to:
  /// **'Review Registration'**
  String get reviewRegistration;

  /// No description provided for @reviewPendingRegistrations.
  ///
  /// In en, this message translates to:
  /// **'Review Pending Registrations'**
  String get reviewPendingRegistrations;

  /// No description provided for @farmerDetails.
  ///
  /// In en, this message translates to:
  /// **'Farmer Details'**
  String get farmerDetails;

  /// No description provided for @farmDetails.
  ///
  /// In en, this message translates to:
  /// **'Farm Details'**
  String get farmDetails;

  /// No description provided for @fieldDetails.
  ///
  /// In en, this message translates to:
  /// **'Field Details'**
  String get fieldDetails;

  /// No description provided for @nationalID.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get nationalID;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @fieldArea.
  ///
  /// In en, this message translates to:
  /// **'Field Area (ha)'**
  String get fieldArea;

  /// No description provided for @polygonNotClosed.
  ///
  /// In en, this message translates to:
  /// **'Polygon is not closed'**
  String get polygonNotClosed;

  /// No description provided for @minimumPointsRequired.
  ///
  /// In en, this message translates to:
  /// **'At least 3 points required'**
  String get minimumPointsRequired;

  /// No description provided for @farmerInformation.
  ///
  /// In en, this message translates to:
  /// **'Farmer Information'**
  String get farmerInformation;

  /// No description provided for @farmInformation.
  ///
  /// In en, this message translates to:
  /// **'Farm Information'**
  String get farmInformation;

  /// No description provided for @fieldInformation.
  ///
  /// In en, this message translates to:
  /// **'Field Information'**
  String get fieldInformation;

  /// No description provided for @reviewAllData.
  ///
  /// In en, this message translates to:
  /// **'Review All Data'**
  String get reviewAllData;

  /// No description provided for @farmName.
  ///
  /// In en, this message translates to:
  /// **'Farm Name'**
  String get farmName;

  /// No description provided for @farmNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Farm name is required'**
  String get farmNameRequired;

  /// No description provided for @farmAddress.
  ///
  /// In en, this message translates to:
  /// **'Farm Address'**
  String get farmAddress;

  /// No description provided for @addAnotherField.
  ///
  /// In en, this message translates to:
  /// **'Add Another Field'**
  String get addAnotherField;

  /// No description provided for @completeRegistration.
  ///
  /// In en, this message translates to:
  /// **'Complete Registration'**
  String get completeRegistration;

  /// No description provided for @registrationSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Registration successful'**
  String get registrationSuccessful;

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed'**
  String get registrationFailed;

  /// No description provided for @gpsRequired.
  ///
  /// In en, this message translates to:
  /// **'GPS must be enabled for registration'**
  String get gpsRequired;

  /// No description provided for @pleaseEnableGps.
  ///
  /// In en, this message translates to:
  /// **'Please enable GPS to continue'**
  String get pleaseEnableGps;

  /// No description provided for @waitingForGps.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS signal...'**
  String get waitingForGps;

  /// No description provided for @recordingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Recording in progress...'**
  String get recordingInProgress;

  /// No description provided for @statusSavingFarmer.
  ///
  /// In en, this message translates to:
  /// **'Saving farmer data locally...'**
  String get statusSavingFarmer;

  /// No description provided for @statusSavingFarm.
  ///
  /// In en, this message translates to:
  /// **'Saving farm data locally...'**
  String get statusSavingFarm;

  /// No description provided for @statusSigningFarmer.
  ///
  /// In en, this message translates to:
  /// **'Signing & syncing farmer record...'**
  String get statusSigningFarmer;

  /// No description provided for @statusSigningFarm.
  ///
  /// In en, this message translates to:
  /// **'Signing & syncing farm record...'**
  String get statusSigningFarm;

  /// No description provided for @statusSigningImage.
  ///
  /// In en, this message translates to:
  /// **'Signing & syncing image record...'**
  String get statusSigningImage;

  /// No description provided for @statusUploadingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo: {photoName}'**
  String statusUploadingPhoto(String photoName);

  /// No description provided for @statusSyncingCloud.
  ///
  /// In en, this message translates to:
  /// **'Syncing with cloud...'**
  String get statusSyncingCloud;

  /// No description provided for @statusSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved locally.'**
  String get statusSaved;

  /// No description provided for @cancelRegistration.
  ///
  /// In en, this message translates to:
  /// **'Leave Registration?'**
  String get cancelRegistration;

  /// No description provided for @cancelRegistrationMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to leave the field registration?'**
  String get cancelRegistrationMessage;

  /// No description provided for @continueRegistration.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueRegistration;

  /// No description provided for @saveAndExit.
  ///
  /// In en, this message translates to:
  /// **'Save and Exit'**
  String get saveAndExit;

  /// No description provided for @discardData.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardData;

  /// No description provided for @tapToAddPoint.
  ///
  /// In en, this message translates to:
  /// **'Tap button or walk to add points'**
  String get tapToAddPoint;

  /// Warning when GPS point is too close
  ///
  /// In en, this message translates to:
  /// **'Point too close to previous point (min {meters}m)'**
  String minimumDistanceWarning(int meters);

  /// No description provided for @clearPolygon.
  ///
  /// In en, this message translates to:
  /// **'Clear Polygon'**
  String get clearPolygon;

  /// No description provided for @undoLastPoint.
  ///
  /// In en, this message translates to:
  /// **'Undo Last Point'**
  String get undoLastPoint;

  /// No description provided for @deletePoint.
  ///
  /// In en, this message translates to:
  /// **'Delete Point?'**
  String get deletePoint;

  /// Confirmation message for deleting a point
  ///
  /// In en, this message translates to:
  /// **'Remove point {index} from polygon?'**
  String deletePointConfirmation(int index);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @recordedPoints.
  ///
  /// In en, this message translates to:
  /// **'Recorded Points:'**
  String get recordedPoints;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @accuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get accuracy;

  /// No description provided for @closeAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Close automatically?'**
  String get closeAutomatically;

  /// No description provided for @cityName.
  ///
  /// In en, this message translates to:
  /// **'Village/Community'**
  String get cityName;

  /// No description provided for @municipalityName.
  ///
  /// In en, this message translates to:
  /// **'Municipality'**
  String get municipalityName;

  /// No description provided for @stateName.
  ///
  /// In en, this message translates to:
  /// **'State/Department'**
  String get stateName;

  /// No description provided for @noPendingRegistrations.
  ///
  /// In en, this message translates to:
  /// **'No pending registrations'**
  String get noPendingRegistrations;

  /// No description provided for @registrationApproved.
  ///
  /// In en, this message translates to:
  /// **'Registration approved'**
  String get registrationApproved;

  /// No description provided for @registrationRejected.
  ///
  /// In en, this message translates to:
  /// **'Registration rejected'**
  String get registrationRejected;

  /// No description provided for @rejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Rejection Reason'**
  String get rejectionReason;

  /// No description provided for @approvalNotes.
  ///
  /// In en, this message translates to:
  /// **'Approval Notes'**
  String get approvalNotes;

  /// Error message when Asset Registry API fails during field registration
  ///
  /// In en, this message translates to:
  /// **'Initial Asset Registry registration failed calling API: {error}'**
  String assetRegistryRegistrationFailed(String error);

  /// No description provided for @assetRegistryWillBeAttempted.
  ///
  /// In en, this message translates to:
  /// **'Note: This field will be registered with the Asset Registry to obtain a GeoID.'**
  String get assetRegistryWillBeAttempted;

  /// Number of fields
  ///
  /// In en, this message translates to:
  /// **'{count} field(s)'**
  String fieldsCount(int count);

  /// No description provided for @registeredBy.
  ///
  /// In en, this message translates to:
  /// **'Registered by'**
  String get registeredBy;

  /// No description provided for @registrationDate.
  ///
  /// In en, this message translates to:
  /// **'Registration Date'**
  String get registrationDate;

  /// Count of pending items
  ///
  /// In en, this message translates to:
  /// **'{count} pending'**
  String pendingCount(int count);

  /// No description provided for @todaysRegistrations.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Registrations'**
  String get todaysRegistrations;

  /// No description provided for @registrarDashboard.
  ///
  /// In en, this message translates to:
  /// **'Registrar Dashboard'**
  String get registrarDashboard;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @todaysStatistics.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Statistics'**
  String get todaysStatistics;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get registered;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @continueOrStartNew.
  ///
  /// In en, this message translates to:
  /// **'Continue or start new?'**
  String get continueOrStartNew;

  /// No description provided for @unfinishedFieldRecordings.
  ///
  /// In en, this message translates to:
  /// **'There are unfinished field recordings:'**
  String get unfinishedFieldRecordings;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get points;

  /// No description provided for @startNewField.
  ///
  /// In en, this message translates to:
  /// **'Start new field'**
  String get startNewField;

  /// No description provided for @pinchToZoom.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom, long press to edit'**
  String get pinchToZoom;

  /// No description provided for @point.
  ///
  /// In en, this message translates to:
  /// **'Point'**
  String get point;

  /// No description provided for @optionalNotes.
  ///
  /// In en, this message translates to:
  /// **'Optional notes (e.g., checked documents, quality assessment)'**
  String get optionalNotes;

  /// No description provided for @pleaseProvideReason.
  ///
  /// In en, this message translates to:
  /// **'Please provide a reason for rejection'**
  String get pleaseProvideReason;

  /// No description provided for @objectNotFound.
  ///
  /// In en, this message translates to:
  /// **'Object not found'**
  String get objectNotFound;

  /// No description provided for @invalidObjectData.
  ///
  /// In en, this message translates to:
  /// **'Invalid object data'**
  String get invalidObjectData;

  /// No description provided for @errorLoadingDetails.
  ///
  /// In en, this message translates to:
  /// **'Error loading details'**
  String get errorLoadingDetails;

  /// No description provided for @tapToEnlarge.
  ///
  /// In en, this message translates to:
  /// **'Tap to enlarge'**
  String get tapToEnlarge;

  /// No description provided for @tapToEnlargeMap.
  ///
  /// In en, this message translates to:
  /// **'Tap to enlarge map'**
  String get tapToEnlargeMap;

  /// No description provided for @nationalIDPhoto.
  ///
  /// In en, this message translates to:
  /// **'National ID Photo'**
  String get nationalIDPhoto;

  /// No description provided for @errorLoadingImage.
  ///
  /// In en, this message translates to:
  /// **'Error loading image'**
  String get errorLoadingImage;

  /// No description provided for @unnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get unnamed;

  /// No description provided for @mapView.
  ///
  /// In en, this message translates to:
  /// **'Map View'**
  String get mapView;

  /// No description provided for @mapTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Map Type'**
  String get mapTypeLabel;

  /// No description provided for @mapTypeNormal.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get mapTypeNormal;

  /// No description provided for @mapTypeSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get mapTypeSatellite;

  /// No description provided for @mapTypeHybrid.
  ///
  /// In en, this message translates to:
  /// **'Hybrid'**
  String get mapTypeHybrid;

  /// No description provided for @mapTypeTerrain.
  ///
  /// In en, this message translates to:
  /// **'Terrain'**
  String get mapTypeTerrain;

  /// No description provided for @debugDeleteAllObjects.
  ///
  /// In en, this message translates to:
  /// **'DEBUG: Delete All Displayed Objects'**
  String get debugDeleteAllObjects;

  /// No description provided for @confirmDeleteAllObjects.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all {count} displayed objects? This action cannot be undone!'**
  String confirmDeleteAllObjects(int count);

  /// No description provided for @objectsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count} object(s) deleted'**
  String objectsDeleted(int count);

  /// No description provided for @errorDeleting.
  ///
  /// In en, this message translates to:
  /// **'Error deleting'**
  String get errorDeleting;

  /// No description provided for @uidCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'UID copied to clipboard'**
  String get uidCopiedToClipboard;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @farms.
  ///
  /// In en, this message translates to:
  /// **'Farms'**
  String get farms;

  /// No description provided for @farmers.
  ///
  /// In en, this message translates to:
  /// **'Farmers'**
  String get farmers;

  /// No description provided for @fields.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get fields;

  /// No description provided for @totalArea.
  ///
  /// In en, this message translates to:
  /// **'Total Area'**
  String get totalArea;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @polygonPoints.
  ///
  /// In en, this message translates to:
  /// **'Polygon Points'**
  String get polygonPoints;

  /// No description provided for @gpsQualityAverage.
  ///
  /// In en, this message translates to:
  /// **'GPS Quality (Avg)'**
  String get gpsQualityAverage;

  /// No description provided for @gpsQualityRange.
  ///
  /// In en, this message translates to:
  /// **'GPS Quality (Range)'**
  String get gpsQualityRange;

  /// No description provided for @gpsQualityWarning.
  ///
  /// In en, this message translates to:
  /// **'Poor GPS quality detected (>10m accuracy)'**
  String get gpsQualityWarning;

  /// No description provided for @qcShowMapView.
  ///
  /// In en, this message translates to:
  /// **'Show all polygons on one map'**
  String get qcShowMapView;

  /// No description provided for @qcShowListView.
  ///
  /// In en, this message translates to:
  /// **'Show list'**
  String get qcShowListView;

  /// No description provided for @qcMapNoPolygons.
  ///
  /// In en, this message translates to:
  /// **'No field polygons in the current selection'**
  String get qcMapNoPolygons;

  /// No description provided for @qcMapVisibleCount.
  ///
  /// In en, this message translates to:
  /// **'{visible} of {total} polygons in view'**
  String qcMapVisibleCount(int visible, int total);

  /// No description provided for @qcMapCapped.
  ///
  /// In en, this message translates to:
  /// **'Only the {max} least accurate ones are drawn - zoom in for the rest'**
  String qcMapCapped(int max);

  /// No description provided for @qcMapFitAll.
  ///
  /// In en, this message translates to:
  /// **'Fit all polygons'**
  String get qcMapFitAll;

  /// No description provided for @qcMapWorstAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Worst GPS accuracy'**
  String get qcMapWorstAccuracy;

  /// No description provided for @gpsQualityUnknown.
  ///
  /// In en, this message translates to:
  /// **'No accuracy data'**
  String get gpsQualityUnknown;

  /// No description provided for @gpsQualityManual.
  ///
  /// In en, this message translates to:
  /// **'Manually corrected'**
  String get gpsQualityManual;

  /// No description provided for @qcEditPolygon.
  ///
  /// In en, this message translates to:
  /// **'Edit polygon'**
  String get qcEditPolygon;

  /// No description provided for @qcEditPolygonHint.
  ///
  /// In en, this message translates to:
  /// **'Drag a corner to move it, tap a corner to delete it, tap the field area or one of its edges to add a corner there.'**
  String get qcEditPolygonHint;

  /// No description provided for @qcEditPolygonUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get qcEditPolygonUndo;

  /// No description provided for @qcEditPolygonReset.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get qcEditPolygonReset;

  /// No description provided for @qcEditPolygonSummary.
  ///
  /// In en, this message translates to:
  /// **'{moved} moved, {added} added, {deleted} deleted'**
  String qcEditPolygonSummary(int moved, int added, int deleted);

  /// No description provided for @qcEditPolygonNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No changes to save'**
  String get qcEditPolygonNoChanges;

  /// No description provided for @qcEditPolygonTapTooFar.
  ///
  /// In en, this message translates to:
  /// **'Tap closer to the field boundary to add a corner there'**
  String get qcEditPolygonTapTooFar;

  /// No description provided for @qcEditPolygonSelfIntersect.
  ///
  /// In en, this message translates to:
  /// **'The edges cross each other. Check the polygon - a stray corner makes the area smaller, not larger.'**
  String get qcEditPolygonSelfIntersect;

  /// No description provided for @qcEditPolygonAreaBefore.
  ///
  /// In en, this message translates to:
  /// **'Before the correction: {area} ha'**
  String qcEditPolygonAreaBefore(String area);

  /// No description provided for @qcEditPolygonSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save polygon change?'**
  String get qcEditPolygonSaveTitle;

  /// No description provided for @qcEditPolygonSaveMessage.
  ///
  /// In en, this message translates to:
  /// **'The corrected field covers {area} ha. The change is recorded in the object history and digitally signed.'**
  String qcEditPolygonSaveMessage(String area);

  /// No description provided for @qcEditPolygonDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get qcEditPolygonDiscardTitle;

  /// No description provided for @qcEditPolygonDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'The polygon corrections have not been saved and will be lost.'**
  String get qcEditPolygonDiscardMessage;

  /// No description provided for @qcDeleteCornerTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete corner?'**
  String get qcDeleteCornerTitle;

  /// No description provided for @qcDeleteCornerMessage.
  ///
  /// In en, this message translates to:
  /// **'Corner {index} will be removed from the polygon.'**
  String qcDeleteCornerMessage(int index);

  /// No description provided for @qcMinThreeCorners.
  ///
  /// In en, this message translates to:
  /// **'A polygon needs at least three corners'**
  String get qcMinThreeCorners;

  /// No description provided for @qcPolygonSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving polygon change and signing it...'**
  String get qcPolygonSaving;

  /// No description provided for @qcPolygonSaved.
  ///
  /// In en, this message translates to:
  /// **'Polygon change saved'**
  String get qcPolygonSaved;

  /// No description provided for @qcPolygonSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the polygon change'**
  String get qcPolygonSaveFailed;

  /// No description provided for @gpsQualityLegend.
  ///
  /// In en, this message translates to:
  /// **'GPS Quality'**
  String get gpsQualityLegend;

  /// No description provided for @gpsQualityExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get gpsQualityExcellent;

  /// No description provided for @gpsQualityGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get gpsQualityGood;

  /// No description provided for @gpsQualityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get gpsQualityMedium;

  /// No description provided for @gpsQualityPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get gpsQualityPoor;

  /// No description provided for @takeIDPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take ID Photo'**
  String get takeIDPhoto;

  /// No description provided for @retakeIDPhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake ID Photo'**
  String get retakeIDPhoto;

  /// No description provided for @farmID.
  ///
  /// In en, this message translates to:
  /// **'Farm ID'**
  String get farmID;

  /// No description provided for @estimatedCoffeeAreaQuestion.
  ///
  /// In en, this message translates to:
  /// **'Estimated coffee-planted area'**
  String get estimatedCoffeeAreaQuestion;

  /// No description provided for @areaUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get areaUnit;

  /// No description provided for @nationalIDPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'National ID Photo is required'**
  String get nationalIDPhotoRequired;

  /// No description provided for @idPhotoTaken.
  ///
  /// In en, this message translates to:
  /// **'ID Photo taken successfully'**
  String get idPhotoTaken;

  /// No description provided for @placeIDCardInFrame.
  ///
  /// In en, this message translates to:
  /// **'Place ID card within the frame'**
  String get placeIDCardInFrame;

  /// No description provided for @capture.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get capture;

  /// No description provided for @errorLoadingUserData.
  ///
  /// In en, this message translates to:
  /// **'Error loading user data. Please log out and log in again.'**
  String get errorLoadingUserData;

  /// No description provided for @gpsSignalExcellent.
  ///
  /// In en, this message translates to:
  /// **'GPS Signal: Excellent'**
  String get gpsSignalExcellent;

  /// No description provided for @gpsSignalGood.
  ///
  /// In en, this message translates to:
  /// **'GPS Signal: Good'**
  String get gpsSignalGood;

  /// No description provided for @gpsSignalPoor.
  ///
  /// In en, this message translates to:
  /// **'GPS Signal: Poor'**
  String get gpsSignalPoor;

  /// No description provided for @viewHistory.
  ///
  /// In en, this message translates to:
  /// **'View History'**
  String get viewHistory;

  /// No description provided for @registrationHistory.
  ///
  /// In en, this message translates to:
  /// **'Registration History'**
  String get registrationHistory;

  /// No description provided for @noRegistrationsFound.
  ///
  /// In en, this message translates to:
  /// **'No registrations found'**
  String get noRegistrationsFound;

  /// No description provided for @farm.
  ///
  /// In en, this message translates to:
  /// **'Farm'**
  String get farm;

  /// No description provided for @farmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get farmer;

  /// No description provided for @field.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get field;

  /// No description provided for @consentFormPhoto.
  ///
  /// In en, this message translates to:
  /// **'Consent Form Photo'**
  String get consentFormPhoto;

  /// No description provided for @dataUsageConsent.
  ///
  /// In en, this message translates to:
  /// **'Data Usage Consent'**
  String get dataUsageConsent;

  /// No description provided for @dataUsageConsentDetails.
  ///
  /// In en, this message translates to:
  /// **'Please take a photo of the signed data usage consent form'**
  String get dataUsageConsentDetails;

  /// No description provided for @consentFormPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'Consent Form Photo is required'**
  String get consentFormPhotoRequired;

  /// No description provided for @consentPhotoTaken.
  ///
  /// In en, this message translates to:
  /// **'Consent form photo taken successfully'**
  String get consentPhotoTaken;

  /// No description provided for @takeConsentFormPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Consent Form Photo'**
  String get takeConsentFormPhoto;

  /// No description provided for @retakeConsentFormPhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake Consent Form Photo'**
  String get retakeConsentFormPhoto;

  /// No description provided for @consentFormPhoto2.
  ///
  /// In en, this message translates to:
  /// **'Consent Form Photo 2 (back side)'**
  String get consentFormPhoto2;

  /// No description provided for @consentFormPhoto2Optional.
  ///
  /// In en, this message translates to:
  /// **'Optional: Take a second photo (e.g. back of form)'**
  String get consentFormPhoto2Optional;

  /// No description provided for @takeConsentFormPhoto2.
  ///
  /// In en, this message translates to:
  /// **'Take 2nd Consent Photo'**
  String get takeConsentFormPhoto2;

  /// No description provided for @retakeConsentFormPhoto2.
  ///
  /// In en, this message translates to:
  /// **'Retake 2nd Consent Photo'**
  String get retakeConsentFormPhoto2;

  /// No description provided for @consentPhoto2Taken.
  ///
  /// In en, this message translates to:
  /// **'Second consent photo taken successfully'**
  String get consentPhoto2Taken;

  /// No description provided for @placeConsentFormInFrame.
  ///
  /// In en, this message translates to:
  /// **'Place signed consent form within the frame'**
  String get placeConsentFormInFrame;

  /// No description provided for @fieldPhoto.
  ///
  /// In en, this message translates to:
  /// **'Field Photo'**
  String get fieldPhoto;

  /// No description provided for @takeFieldPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Field Photo'**
  String get takeFieldPhoto;

  /// No description provided for @retakeFieldPhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake Field Photo'**
  String get retakeFieldPhoto;

  /// No description provided for @fieldPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'A field photo is required to complete the registration'**
  String get fieldPhotoRequired;

  /// No description provided for @fieldPhotoTaken.
  ///
  /// In en, this message translates to:
  /// **'Field photo taken successfully'**
  String get fieldPhotoTaken;

  /// No description provided for @photoTaken.
  ///
  /// In en, this message translates to:
  /// **'Photo taken successfully'**
  String get photoTaken;

  /// No description provided for @pleasePhotoField.
  ///
  /// In en, this message translates to:
  /// **'Please take a photo of the field before completing the recording'**
  String get pleasePhotoField;

  /// No description provided for @fieldPhotoNotInPolygon.
  ///
  /// In en, this message translates to:
  /// **'Photo was not taken within the field! Please retake the photo inside the field boundaries (tolerance: 50m).'**
  String get fieldPhotoNotInPolygon;

  /// No description provided for @fieldPhotoInvalid.
  ///
  /// In en, this message translates to:
  /// **'Photo location is INVALID!'**
  String get fieldPhotoInvalid;

  /// No description provided for @areaUnitSetting.
  ///
  /// In en, this message translates to:
  /// **'Area Unit'**
  String get areaUnitSetting;

  /// No description provided for @areaUnitSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unit for displaying field size'**
  String get areaUnitSettingSubtitle;

  /// No description provided for @unitHectares.
  ///
  /// In en, this message translates to:
  /// **'Hectares (ha)'**
  String get unitHectares;

  /// No description provided for @unitManzanas.
  ///
  /// In en, this message translates to:
  /// **'Manzanas (mz)'**
  String get unitManzanas;

  /// No description provided for @unitAcres.
  ///
  /// In en, this message translates to:
  /// **'Acres (ac)'**
  String get unitAcres;

  /// No description provided for @areaCompletionOverlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculated Field Area'**
  String get areaCompletionOverlayTitle;

  /// No description provided for @tapToSwitchUnit.
  ///
  /// In en, this message translates to:
  /// **'Tap to switch unit'**
  String get tapToSwitchUnit;

  /// No description provided for @polygonPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Polygon'**
  String get polygonPreviewTitle;

  /// No description provided for @polygonPreviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Does the captured polygon look correct? If not, you can redo the entire capture.'**
  String get polygonPreviewDescription;

  /// No description provided for @polygonPreviewConfirm.
  ///
  /// In en, this message translates to:
  /// **'Looks correct'**
  String get polygonPreviewConfirm;

  /// No description provided for @polygonPreviewRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo capture'**
  String get polygonPreviewRedo;

  /// No description provided for @noEmail.
  ///
  /// In en, this message translates to:
  /// **'No email'**
  String get noEmail;

  /// No description provided for @noValidAdminRole.
  ///
  /// In en, this message translates to:
  /// **'No valid administrator role'**
  String get noValidAdminRole;

  /// No description provided for @noPermissionForRole.
  ///
  /// In en, this message translates to:
  /// **'No permission to manage role: {role}'**
  String noPermissionForRole(String role);

  /// No description provided for @noValidUserRoleFound.
  ///
  /// In en, this message translates to:
  /// **'No valid user role found'**
  String get noValidUserRoleFound;

  /// No description provided for @noPermissionForCurrentRole.
  ///
  /// In en, this message translates to:
  /// **'No permission to manage current role: {role}'**
  String noPermissionForCurrentRole(String role);

  /// No description provided for @onlySuperadminCanUpdateEmail.
  ///
  /// In en, this message translates to:
  /// **'Only SUPERADMIN can add email addresses'**
  String get onlySuperadminCanUpdateEmail;

  /// No description provided for @emailUpdateOnlineOnly.
  ///
  /// In en, this message translates to:
  /// **'Email update is only available online'**
  String get emailUpdateOnlineOnly;

  /// No description provided for @addEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Add email'**
  String get addEmailTitle;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email address is required'**
  String get emailRequired;

  /// No description provided for @emailSaved.
  ///
  /// In en, this message translates to:
  /// **'Email saved: {email}'**
  String emailSaved(String email);

  /// No description provided for @uidCopied.
  ///
  /// In en, this message translates to:
  /// **'UID copied: {uid}'**
  String uidCopied(String uid);

  /// No description provided for @errorChangingRole.
  ///
  /// In en, this message translates to:
  /// **'Error changing role: {error}'**
  String errorChangingRole(String error);

  /// No description provided for @errorLoadingUser.
  ///
  /// In en, this message translates to:
  /// **'Error loading user: {error}'**
  String errorLoadingUser(String error);

  /// No description provided for @errorUpdatingEmail.
  ///
  /// In en, this message translates to:
  /// **'Error updating email: {error}'**
  String errorUpdatingEmail(String error);

  /// No description provided for @noPermissionForUserManagementWithRole.
  ///
  /// In en, this message translates to:
  /// **'No permission for user management. Your role: {role}'**
  String noPermissionForUserManagementWithRole(String role);

  /// No description provided for @whispMissingGeoJsonWarning.
  ///
  /// In en, this message translates to:
  /// **'The following fields have no valid GeoJSON boundary and will be skipped in the deforestation analysis. They will be marked accordingly in the PDF: {fields}'**
  String whispMissingGeoJsonWarning(String fields);

  /// No description provided for @whispNoGeoJsonLabel.
  ///
  /// In en, this message translates to:
  /// **'No boundary data available'**
  String get whispNoGeoJsonLabel;

  /// No description provided for @whispAnalysisInProgress.
  ///
  /// In en, this message translates to:
  /// **'Analyzing deforestation risk…'**
  String get whispAnalysisInProgress;

  /// No description provided for @ddsGeneratingPdf.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF…'**
  String get ddsGeneratingPdf;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @whispAnalysisError.
  ///
  /// In en, this message translates to:
  /// **'Deforestation analysis failed: {error}'**
  String whispAnalysisError(String error);

  /// No description provided for @ihcafeDirectoryTitle.
  ///
  /// In en, this message translates to:
  /// **'IHCafé producer directory'**
  String get ihcafeDirectoryTitle;

  /// No description provided for @ihcafeNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device yet. Get the IHCafé export file while you are online (about 33 MB) and import it here. Afterwards you can search and select producers completely offline.'**
  String get ihcafeNotAvailable;

  /// No description provided for @ihcafeProducersLabel.
  ///
  /// In en, this message translates to:
  /// **'Producers'**
  String get ihcafeProducersLabel;

  /// No description provided for @ihcafeDepartamentoLabel.
  ///
  /// In en, this message translates to:
  /// **'Departamento'**
  String get ihcafeDepartamentoLabel;

  /// No description provided for @ihcafeProjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get ihcafeProjectLabel;

  /// No description provided for @ihcafeExportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Exported'**
  String get ihcafeExportedLabel;

  /// No description provided for @ihcafeImportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get ihcafeImportedLabel;

  /// No description provided for @ihcafeStoredSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Stored size'**
  String get ihcafeStoredSizeLabel;

  /// No description provided for @ihcafeImportFile.
  ///
  /// In en, this message translates to:
  /// **'Import file'**
  String get ihcafeImportFile;

  /// No description provided for @ihcafeReplaceFile.
  ///
  /// In en, this message translates to:
  /// **'Replace file'**
  String get ihcafeReplaceFile;

  /// No description provided for @ihcafeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete IHCafé directory?'**
  String get ihcafeDeleteTitle;

  /// No description provided for @ihcafeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The producer list will be removed from this device. You need to import it again to select producers offline.'**
  String get ihcafeDeleteBody;

  /// No description provided for @ihcafeMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'IHCafé directory missing'**
  String get ihcafeMissingTitle;

  /// No description provided for @ihcafeMissingBody.
  ///
  /// In en, this message translates to:
  /// **'The producer list has not been imported on this device yet. Import it once while you are online, then it works offline.'**
  String get ihcafeMissingBody;

  /// No description provided for @ihcafeSelectProducerTitle.
  ///
  /// In en, this message translates to:
  /// **'Select producer from IHCafé'**
  String get ihcafeSelectProducerTitle;

  /// No description provided for @ihcafeSelectProducerButton.
  ///
  /// In en, this message translates to:
  /// **'Select producer from IHCafé list'**
  String get ihcafeSelectProducerButton;

  /// No description provided for @ihcafeSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Name, identidad or clave'**
  String get ihcafeSearchLabel;

  /// No description provided for @ihcafeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. JUAN PEREZ or 0719-1993'**
  String get ihcafeSearchHint;

  /// No description provided for @ihcafeOnlyVigente.
  ///
  /// In en, this message translates to:
  /// **'Only vigente'**
  String get ihcafeOnlyVigente;

  /// No description provided for @ihcafeTypeToSearch.
  ///
  /// In en, this message translates to:
  /// **'Type at least two characters to search.'**
  String get ihcafeTypeToSearch;

  /// No description provided for @ihcafeNoProducerFound.
  ///
  /// In en, this message translates to:
  /// **'No producer found.'**
  String get ihcafeNoProducerFound;

  /// No description provided for @ihcafeProducerCount.
  ///
  /// In en, this message translates to:
  /// **'{count} producers'**
  String ihcafeProducerCount(int count);

  /// No description provided for @ihcafeWhichFincaTitle.
  ///
  /// In en, this message translates to:
  /// **'Which finca?'**
  String get ihcafeWhichFincaTitle;

  /// No description provided for @ihcafeWhichFincaBody.
  ///
  /// In en, this message translates to:
  /// **'{name} has {count} fincas at IHCafé. Pick the one this farm corresponds to - its finca_id is stored on the farm.'**
  String ihcafeWhichFincaBody(String name, int count);

  /// No description provided for @ihcafeSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get ihcafeSkip;

  /// No description provided for @ihcafeFincaLabel.
  ///
  /// In en, this message translates to:
  /// **'finca {id}'**
  String ihcafeFincaLabel(String id);

  /// No description provided for @ihcafeClaveLabel.
  ///
  /// In en, this message translates to:
  /// **'clave {clave}'**
  String ihcafeClaveLabel(String clave);

  /// No description provided for @ihcafeNotVigente.
  ///
  /// In en, this message translates to:
  /// **'no vigente'**
  String get ihcafeNotVigente;

  /// No description provided for @ihcafeRemoveLink.
  ///
  /// In en, this message translates to:
  /// **'Remove link to IHCafé record'**
  String get ihcafeRemoveLink;

  /// No description provided for @syncSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronization'**
  String get syncSectionTitle;

  /// No description provided for @pauseUploads.
  ///
  /// In en, this message translates to:
  /// **'Pause uploads'**
  String get pauseUploads;

  /// No description provided for @uploadsPausedHint.
  ///
  /// In en, this message translates to:
  /// **'Uploads paused - data is captured locally only'**
  String get uploadsPausedHint;

  /// No description provided for @uploadsActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Uploads active'**
  String get uploadsActiveHint;

  /// No description provided for @syncNowButton.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNowButton;

  /// No description provided for @itemsWaitingForUpload.
  ///
  /// In en, this message translates to:
  /// **'{count} item(s) waiting for upload'**
  String itemsWaitingForUpload(int count);

  /// No description provided for @allItemsSynced.
  ///
  /// In en, this message translates to:
  /// **'Everything synchronized'**
  String get allItemsSynced;

  /// No description provided for @lastSuccessfulSyncLabel.
  ///
  /// In en, this message translates to:
  /// **'Last successful sync: {time}'**
  String lastSuccessfulSyncLabel(String time);

  /// No description provided for @lastSyncNever.
  ///
  /// In en, this message translates to:
  /// **'never'**
  String get lastSyncNever;

  /// No description provided for @toolsAndSettings.
  ///
  /// In en, this message translates to:
  /// **'Tools & settings'**
  String get toolsAndSettings;

  /// No description provided for @statusOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get statusOnline;

  /// No description provided for @statusOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get statusOffline;

  /// No description provided for @gpsNoFix.
  ///
  /// In en, this message translates to:
  /// **'No GPS'**
  String get gpsNoFix;

  /// No description provided for @gpsSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get gpsSearching;

  /// No description provided for @pendingUploadsShort.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String pendingUploadsShort(int count);

  /// No description provided for @syncedShort.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncedShort;

  /// No description provided for @uploadPausedShort.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get uploadPausedShort;

  /// No description provided for @syncResultPushed.
  ///
  /// In en, this message translates to:
  /// **'{count} uploaded'**
  String syncResultPushed(int count);

  /// No description provided for @syncResultNothingToDo.
  ///
  /// In en, this message translates to:
  /// **'Nothing to upload'**
  String get syncResultNothingToDo;

  /// No description provided for @syncResultFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} failed - will be retried'**
  String syncResultFailed(int count);

  /// No description provided for @syncResultConflicts.
  ///
  /// In en, this message translates to:
  /// **'{count} with merge conflict'**
  String syncResultConflicts(int count);

  /// No description provided for @syncAlreadyRunning.
  ///
  /// In en, this message translates to:
  /// **'A synchronization is already running'**
  String get syncAlreadyRunning;

  /// No description provided for @syncNextRetry.
  ///
  /// In en, this message translates to:
  /// **'Next attempt: {time}'**
  String syncNextRetry(String time);

  /// No description provided for @syncLastError.
  ///
  /// In en, this message translates to:
  /// **'Last error: {error}'**
  String syncLastError(String error);

  /// No description provided for @pendingItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting items'**
  String get pendingItemsTitle;

  /// No description provided for @pendingItemConflict.
  ///
  /// In en, this message translates to:
  /// **'Merge conflict'**
  String get pendingItemConflict;

  /// No description provided for @syncPhaseMedia.
  ///
  /// In en, this message translates to:
  /// **'Uploading photos'**
  String get syncPhaseMedia;

  /// No description provided for @syncPhasePush.
  ///
  /// In en, this message translates to:
  /// **'Uploading data'**
  String get syncPhasePush;

  /// No description provided for @syncPhasePull.
  ///
  /// In en, this message translates to:
  /// **'Downloading data'**
  String get syncPhasePull;

  /// No description provided for @photoNotUploadedYet.
  ///
  /// In en, this message translates to:
  /// **'Photo not uploaded yet\n(still on the registrar\'s device)'**
  String get photoNotUploadedYet;

  /// No description provided for @qcSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search name, DNI/ID, place or registrar...'**
  String get qcSearchHint;

  /// No description provided for @qcAllRegistrars.
  ///
  /// In en, this message translates to:
  /// **'All registrars'**
  String get qcAllRegistrars;

  /// No description provided for @qcNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No registrations match the filter'**
  String get qcNoMatches;

  /// No description provided for @sortByRegistrar.
  ///
  /// In en, this message translates to:
  /// **'Registrar (A-Z)'**
  String get sortByRegistrar;

  /// No description provided for @sortByType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get sortByType;

  /// No description provided for @qcResultCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} shown'**
  String qcResultCount(int count, int total);

  /// No description provided for @qcDateOrderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sorted by load order: the server cannot order the queue by date right now, so the newest entries may not be at the top.'**
  String get qcDateOrderUnavailable;

  /// No description provided for @qcLoadedOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{loaded} of {total} loaded'**
  String qcLoadedOfTotal(int loaded, int total);

  /// No description provided for @qcLoadMoreAll.
  ///
  /// In en, this message translates to:
  /// **'Load all remaining'**
  String get qcLoadMoreAll;

  /// No description provided for @qcLoadingRegistrations.
  ///
  /// In en, this message translates to:
  /// **'Loading pending registrations...'**
  String get qcLoadingRegistrations;

  /// No description provided for @qcLoadingDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading date and registrar... {done}/{total}'**
  String qcLoadingDetails(int done, int total);

  /// No description provided for @qcRegisteringInAssetRegistry.
  ///
  /// In en, this message translates to:
  /// **'Registering field in the Asset Registry...'**
  String get qcRegisteringInAssetRegistry;

  /// No description provided for @qcSavingDecision.
  ///
  /// In en, this message translates to:
  /// **'Saving decision and syncing with the cloud...'**
  String get qcSavingDecision;

  /// No description provided for @qcUpdatingPhotos.
  ///
  /// In en, this message translates to:
  /// **'Updating linked photos...'**
  String get qcUpdatingPhotos;

  /// No description provided for @itemsLostForUpload.
  ///
  /// In en, this message translates to:
  /// **'{count} item(s) cannot be uploaded'**
  String itemsLostForUpload(int count);

  /// No description provided for @pendingItemLost.
  ///
  /// In en, this message translates to:
  /// **'Local copy lost'**
  String get pendingItemLost;

  /// No description provided for @checkCloudButton.
  ///
  /// In en, this message translates to:
  /// **'Check cloud'**
  String get checkCloudButton;

  /// No description provided for @checkingCloud.
  ///
  /// In en, this message translates to:
  /// **'Checking cloud... {done}/{total}'**
  String checkingCloud(int done, int total);

  /// No description provided for @cloudCheckResult.
  ///
  /// In en, this message translates to:
  /// **'{ok} in cloud, {missing} missing'**
  String cloudCheckResult(int ok, int missing);

  /// No description provided for @cloudCheckAllOk.
  ///
  /// In en, this message translates to:
  /// **'All {count} entries are in the cloud'**
  String cloudCheckAllOk(int count);

  /// No description provided for @resyncMissing.
  ///
  /// In en, this message translates to:
  /// **'Re-sync {count} missing'**
  String resyncMissing(int count);

  /// No description provided for @inCloud.
  ///
  /// In en, this message translates to:
  /// **'In cloud'**
  String get inCloud;

  /// No description provided for @notInCloud.
  ///
  /// In en, this message translates to:
  /// **'Not in cloud'**
  String get notInCloud;

  /// No description provided for @resyncQueued.
  ///
  /// In en, this message translates to:
  /// **'{count} method(s) queued for upload'**
  String resyncQueued(int count);

  /// No description provided for @qcOpenReview.
  ///
  /// In en, this message translates to:
  /// **'Open review'**
  String get qcOpenReview;

  /// No description provided for @qcFieldCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no fields to review} =1{1 field to review} other{{count} fields to review}}'**
  String qcFieldCount(int count);

  /// No description provided for @qcChecklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} checks'**
  String qcChecklistProgress(int done, int total);

  /// No description provided for @qcChecklistIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Tick all checks to approve the farm.'**
  String get qcChecklistIncomplete;

  /// No description provided for @qcNoLinkedFarm.
  ///
  /// In en, this message translates to:
  /// **'No linked farm found for this registration.'**
  String get qcNoLinkedFarm;

  /// No description provided for @qcNotPartOfReview.
  ///
  /// In en, this message translates to:
  /// **'Already decided - shown for context only, not part of this review.'**
  String get qcNotPartOfReview;

  /// No description provided for @qcNoPhotoDocumentation.
  ///
  /// In en, this message translates to:
  /// **'No photo documentation on record (e.g. imported data).'**
  String get qcNoPhotoDocumentation;

  /// No description provided for @qcCheckNationalId.
  ///
  /// In en, this message translates to:
  /// **'ID document checked: photo present, legible and matching the farmer\'s data'**
  String get qcCheckNationalId;

  /// No description provided for @qcCheckConsentForm.
  ///
  /// In en, this message translates to:
  /// **'Consent form checked: photo present and document correct'**
  String get qcCheckConsentForm;

  /// No description provided for @qcCheckConsentForm2.
  ///
  /// In en, this message translates to:
  /// **'Consent form, second photo checked'**
  String get qcCheckConsentForm2;

  /// No description provided for @qcCheckFieldPhoto.
  ///
  /// In en, this message translates to:
  /// **'Field photo checked: present and matching the field'**
  String get qcCheckFieldPhoto;

  /// No description provided for @qcCheckPolygon.
  ///
  /// In en, this message translates to:
  /// **'Polygon geometry checked and approved'**
  String get qcCheckPolygon;

  /// No description provided for @qcCheckPhotoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Photo not available - cannot be confirmed'**
  String get qcCheckPhotoUnavailable;

  /// No description provided for @fieldRegistryMyFields.
  ///
  /// In en, this message translates to:
  /// **'My fields'**
  String get fieldRegistryMyFields;

  /// No description provided for @fieldRegistryQcApproved.
  ///
  /// In en, this message translates to:
  /// **'QC approved'**
  String get fieldRegistryQcApproved;

  /// No description provided for @qcApprovedFieldsTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} QC-approved fields in total'**
  String qcApprovedFieldsTotal(String count);

  /// No description provided for @qcApprovedByYouHint.
  ///
  /// In en, this message translates to:
  /// **'Fields you approved in QC'**
  String get qcApprovedByYouHint;

  /// No description provided for @qcApprovedInAreaTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} QC-approved fields in your area ({area})'**
  String qcApprovedInAreaTotal(String count, String area);

  /// No description provided for @qcApprovedInAreaHint.
  ///
  /// In en, this message translates to:
  /// **'QC-approved fields in your area ({area})'**
  String qcApprovedInAreaHint(String area);

  /// No description provided for @qcApprovedPerReviewer.
  ///
  /// In en, this message translates to:
  /// **'Approved per reviewer in the selected period - tap to filter'**
  String get qcApprovedPerReviewer;

  /// No description provided for @qcApprovedBy.
  ///
  /// In en, this message translates to:
  /// **'QC approved by {name}'**
  String qcApprovedBy(String name);

  /// No description provided for @noFarmAssigned.
  ///
  /// In en, this message translates to:
  /// **'No farm assigned'**
  String get noFarmAssigned;

  /// No description provided for @noFarmerAssigned.
  ///
  /// In en, this message translates to:
  /// **'No farmer assigned'**
  String get noFarmerAssigned;

  /// No description provided for @loadingFarmAssignments.
  ///
  /// In en, this message translates to:
  /// **'Loading farm and farmer assignments...'**
  String get loadingFarmAssignments;

  /// No description provided for @trustLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Trust & quality'**
  String get trustLabelTitle;

  /// No description provided for @trustLevelHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get trustLevelHigh;

  /// No description provided for @trustLevelMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get trustLevelMedium;

  /// No description provided for @trustLevelLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get trustLevelLow;

  /// No description provided for @trustLevelExplanation.
  ///
  /// In en, this message translates to:
  /// **'High: approved in QC, surveyed boundary, GeoID, farm and farmer. Medium: approved in QC with a boundary, but something is missing. Low: not approved in QC or no boundary.'**
  String get trustLevelExplanation;

  /// No description provided for @trustCriterionQcApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved in QC'**
  String get trustCriterionQcApproved;

  /// No description provided for @trustCriterionQcSigned.
  ///
  /// In en, this message translates to:
  /// **'Approval documented as a signed QC record'**
  String get trustCriterionQcSigned;

  /// No description provided for @trustCriterionGeoId.
  ///
  /// In en, this message translates to:
  /// **'GeoID from the Asset Registry'**
  String get trustCriterionGeoId;

  /// No description provided for @trustCriterionPolygon.
  ///
  /// In en, this message translates to:
  /// **'Field boundary (polygon) available'**
  String get trustCriterionPolygon;

  /// No description provided for @trustCriterionSurveyedPolygon.
  ///
  /// In en, this message translates to:
  /// **'Boundary surveyed, not constructed from a centre point'**
  String get trustCriterionSurveyedPolygon;

  /// No description provided for @trustCriterionArea.
  ///
  /// In en, this message translates to:
  /// **'Area specified'**
  String get trustCriterionArea;

  /// No description provided for @trustCriterionFarm.
  ///
  /// In en, this message translates to:
  /// **'Assigned to a farm'**
  String get trustCriterionFarm;

  /// No description provided for @trustCriterionFarmer.
  ///
  /// In en, this message translates to:
  /// **'Farm has a farmer'**
  String get trustCriterionFarmer;

  /// No description provided for @trustCriterionPhoto.
  ///
  /// In en, this message translates to:
  /// **'Registration photo linked'**
  String get trustCriterionPhoto;

  /// No description provided for @sortByRegistrationDateDesc.
  ///
  /// In en, this message translates to:
  /// **'Registration date (newest first)'**
  String get sortByRegistrationDateDesc;

  /// No description provided for @sortByRegistrationDateAsc.
  ///
  /// In en, this message translates to:
  /// **'Registration date (oldest first)'**
  String get sortByRegistrationDateAsc;

  /// No description provided for @sortByFarm.
  ///
  /// In en, this message translates to:
  /// **'Farm (A-Z)'**
  String get sortByFarm;

  /// No description provided for @sortByFarmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer (A-Z)'**
  String get sortByFarmer;

  /// No description provided for @sortByTrustLowFirst.
  ///
  /// In en, this message translates to:
  /// **'Trust & quality (lowest first)'**
  String get sortByTrustLowFirst;

  /// No description provided for @sortByTrustHighFirst.
  ///
  /// In en, this message translates to:
  /// **'Trust & quality (highest first)'**
  String get sortByTrustHighFirst;

  /// No description provided for @sortAppliesToLoadedFields.
  ///
  /// In en, this message translates to:
  /// **'Only the {count} loaded fields are sorted - use \"Load all\" to sort every field.'**
  String sortAppliesToLoadedFields(String count);

  /// No description provided for @countryManagement.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get countryManagement;

  /// No description provided for @countryManagementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure countries for farm registration'**
  String get countryManagementSubtitle;

  /// No description provided for @addCountry.
  ///
  /// In en, this message translates to:
  /// **'Add country'**
  String get addCountry;

  /// No description provided for @editCountry.
  ///
  /// In en, this message translates to:
  /// **'Edit country'**
  String get editCountry;

  /// No description provided for @countryReload.
  ///
  /// In en, this message translates to:
  /// **'Reload from cloud'**
  String get countryReload;

  /// No description provided for @countryCode.
  ///
  /// In en, this message translates to:
  /// **'ISO code'**
  String get countryCode;

  /// No description provided for @countryName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get countryName;

  /// No description provided for @countryActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get countryActive;

  /// No description provided for @countryInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get countryInactive;

  /// No description provided for @countryActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Only active countries can be assigned to users.'**
  String get countryActiveHint;

  /// No description provided for @countryBuiltInNotSaved.
  ///
  /// In en, this message translates to:
  /// **'App default, not saved to the cloud yet'**
  String get countryBuiltInNotSaved;

  /// No description provided for @countryLegacyNames.
  ///
  /// In en, this message translates to:
  /// **'Earlier spellings'**
  String get countryLegacyNames;

  /// No description provided for @countryLegacyNamesHelp.
  ///
  /// In en, this message translates to:
  /// **'Comma-separated. Registrations that store the country under one of these names still count as this country.'**
  String get countryLegacyNamesHelp;

  /// No description provided for @countryAreaUnits.
  ///
  /// In en, this message translates to:
  /// **'Area units'**
  String get countryAreaUnits;

  /// No description provided for @countryAreaUnitName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get countryAreaUnitName;

  /// No description provided for @countryAreaUnitSymbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get countryAreaUnitSymbol;

  /// No description provided for @countryAreaUnitFactor.
  ///
  /// In en, this message translates to:
  /// **'Hectares per unit'**
  String get countryAreaUnitFactor;

  /// No description provided for @countryAddAreaUnit.
  ///
  /// In en, this message translates to:
  /// **'Add unit'**
  String get countryAddAreaUnit;

  /// No description provided for @countryDefaultAreaUnit.
  ///
  /// In en, this message translates to:
  /// **'Default unit'**
  String get countryDefaultAreaUnit;

  /// No description provided for @countryRegionsSection.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get countryRegionsSection;

  /// No description provided for @countryRegionLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Name of level {level}'**
  String countryRegionLevelLabel(int level);

  /// No description provided for @countryRegionLevelHelp.
  ///
  /// In en, this message translates to:
  /// **'In the local language, e.g. Departamento, Municipio, Aldea'**
  String get countryRegionLevelHelp;

  /// No description provided for @countryRegionList.
  ///
  /// In en, this message translates to:
  /// **'Regions (one per line)'**
  String get countryRegionList;

  /// No description provided for @countryRegionListHelp.
  ///
  /// In en, this message translates to:
  /// **'Top administrative level, e.g. the departments or counties.'**
  String get countryRegionListHelp;

  /// No description provided for @countryRegionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no regions} =1{1 region} other{{count} regions}}'**
  String countryRegionCount(int count);

  /// No description provided for @countryIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Checks and registers'**
  String get countryIntegrations;

  /// No description provided for @countryWhispCode.
  ///
  /// In en, this message translates to:
  /// **'WHISP national code'**
  String get countryWhispCode;

  /// No description provided for @countryWhispCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Two lowercase letters, e.g. hn. Leave empty if WHISP has no national data for this country.'**
  String get countryWhispCodeHelp;

  /// No description provided for @countryProducerRegistry.
  ///
  /// In en, this message translates to:
  /// **'Producer register matching'**
  String get countryProducerRegistry;

  /// No description provided for @countryProducerRegistryNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get countryProducerRegistryNone;

  /// No description provided for @countryProducerRegistryIhcafe.
  ///
  /// In en, this message translates to:
  /// **'IHCafé (Honduras)'**
  String get countryProducerRegistryIhcafe;

  /// No description provided for @countrySaved.
  ///
  /// In en, this message translates to:
  /// **'Country saved'**
  String get countrySaved;

  /// No description provided for @countrySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the country: {error}'**
  String countrySaveFailed(String error);

  /// No description provided for @countryOnlineOnly.
  ///
  /// In en, this message translates to:
  /// **'Countries can only be changed while online.'**
  String get countryOnlineOnly;

  /// No description provided for @countryNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Only a super admin can manage countries.'**
  String get countryNoPermission;

  /// No description provided for @countryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the cloud. Showing the countries stored on this device.'**
  String get countryLoadFailed;

  /// No description provided for @countryFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get countryFieldRequired;

  /// No description provided for @countryInvalidFactor.
  ///
  /// In en, this message translates to:
  /// **'Enter a number greater than 0'**
  String get countryInvalidFactor;

  /// No description provided for @countryDuplicateSymbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol used twice'**
  String get countryDuplicateSymbol;

  /// No description provided for @countryAtLeastOneUnit.
  ///
  /// In en, this message translates to:
  /// **'Add at least one area unit.'**
  String get countryAtLeastOneUnit;

  /// No description provided for @countryInvalidWhispCode.
  ///
  /// In en, this message translates to:
  /// **'Use two lowercase letters'**
  String get countryInvalidWhispCode;

  /// No description provided for @roleCountryCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Country Coordinator'**
  String get roleCountryCoordinator;

  /// No description provided for @scopeTitle.
  ///
  /// In en, this message translates to:
  /// **'Territory'**
  String get scopeTitle;

  /// No description provided for @scopeWholeCountry.
  ///
  /// In en, this message translates to:
  /// **'Whole country'**
  String get scopeWholeCountry;

  /// No description provided for @scopeWholeCountryHint.
  ///
  /// In en, this message translates to:
  /// **'No region selected means the whole country.'**
  String get scopeWholeCountryHint;

  /// No description provided for @scopeSelectRegion.
  ///
  /// In en, this message translates to:
  /// **'Select at least one region'**
  String get scopeSelectRegion;

  /// No description provided for @scopeNoCountries.
  ///
  /// In en, this message translates to:
  /// **'No countries available. A super admin must first activate countries.'**
  String get scopeNoCountries;

  /// No description provided for @scopeTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get scopeTeam;

  /// No description provided for @scopeNoTeam.
  ///
  /// In en, this message translates to:
  /// **'No team'**
  String get scopeNoTeam;

  /// No description provided for @scopeOwnTeam.
  ///
  /// In en, this message translates to:
  /// **'Own team'**
  String get scopeOwnTeam;

  /// No description provided for @scopeInMyTeam.
  ///
  /// In en, this message translates to:
  /// **'In my team'**
  String get scopeInMyTeam;

  /// No description provided for @scopeAddToMyTeam.
  ///
  /// In en, this message translates to:
  /// **'Add to my team'**
  String get scopeAddToMyTeam;

  /// No description provided for @scopeAddedToTeam.
  ///
  /// In en, this message translates to:
  /// **'Added to your team'**
  String get scopeAddedToTeam;

  /// No description provided for @scopeRequired.
  ///
  /// In en, this message translates to:
  /// **'Assign at least one country.'**
  String get scopeRequired;

  /// No description provided for @scopeCountryInactive.
  ///
  /// In en, this message translates to:
  /// **'Country {country} is not active.'**
  String scopeCountryInactive(String country);

  /// No description provided for @scopeOutsideOwn.
  ///
  /// In en, this message translates to:
  /// **'Territory can only be assigned within your own territory.'**
  String get scopeOutsideOwn;

  /// No description provided for @scopeOnlyOwnTeam.
  ///
  /// In en, this message translates to:
  /// **'Registrars can only be added to your own team.'**
  String get scopeOnlyOwnTeam;

  /// No description provided for @scopeCoordinatorMismatch.
  ///
  /// In en, this message translates to:
  /// **'The coordinator\'s territory must include this territory.'**
  String get scopeCoordinatorMismatch;

  /// No description provided for @manageUserNotAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Your role does not allow managing users.'**
  String get manageUserNotAuthorized;

  /// No description provided for @manageUserCannotManageSelf.
  ///
  /// In en, this message translates to:
  /// **'Your own role cannot be changed here.'**
  String get manageUserCannotManageSelf;

  /// No description provided for @manageUserOutsideTerritory.
  ///
  /// In en, this message translates to:
  /// **'This user is outside your territory.'**
  String get manageUserOutsideTerritory;

  /// No description provided for @manageUserOtherTeam.
  ///
  /// In en, this message translates to:
  /// **'This registrar belongs to another coordinator\'s team.'**
  String get manageUserOtherTeam;

  /// No description provided for @qcMyTeamOnly.
  ///
  /// In en, this message translates to:
  /// **'Only my team'**
  String get qcMyTeamOnly;

  /// No description provided for @qcTerritoryInfo.
  ///
  /// In en, this message translates to:
  /// **'Registrations from your territory: {territory}'**
  String qcTerritoryInfo(String territory);

  /// No description provided for @qcNoTerritory.
  ///
  /// In en, this message translates to:
  /// **'No territory has been assigned to you yet. Please ask your coordinator.'**
  String get qcNoTerritory;

  /// No description provided for @gpsFixTitle.
  ///
  /// In en, this message translates to:
  /// **'Determining GPS position'**
  String get gpsFixTitle;

  /// No description provided for @gpsFixHint.
  ///
  /// In en, this message translates to:
  /// **'Please wait outdoors with a clear view of the sky. Required accuracy: {meters} m or better.'**
  String gpsFixHint(int meters);

  /// No description provided for @gpsFixFailed.
  ///
  /// In en, this message translates to:
  /// **'No sufficiently accurate GPS position (±{meters} m) could be determined. Move outdoors, away from buildings and dense trees, and try again.'**
  String gpsFixFailed(int meters);

  /// No description provided for @gpsSaveBlocked.
  ///
  /// In en, this message translates to:
  /// **'Not saved: a valid GPS position is required.'**
  String get gpsSaveBlocked;

  /// No description provided for @gpsPhotoDiscarded.
  ///
  /// In en, this message translates to:
  /// **'Photo discarded: a valid GPS position is required. Please take the photo again.'**
  String get gpsPhotoDiscarded;

  /// No description provided for @qcCorrectData.
  ///
  /// In en, this message translates to:
  /// **'Correct data'**
  String get qcCorrectData;

  /// No description provided for @qcCorrectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Correct: {name}'**
  String qcCorrectionTitle(String name);

  /// No description provided for @qcCorrectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Every change is saved as a digitally signed record with your name, the time, the reason and the old and new values.'**
  String get qcCorrectionInfo;

  /// No description provided for @qcCorrectionPreviousValue.
  ///
  /// In en, this message translates to:
  /// **'Previously: {value}'**
  String qcCorrectionPreviousValue(String value);

  /// No description provided for @qcCorrectionReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for the change (required)'**
  String get qcCorrectionReason;

  /// No description provided for @qcCorrectionReasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. spelling as on the national ID card'**
  String get qcCorrectionReasonHint;

  /// No description provided for @qcPhotoSelected.
  ///
  /// In en, this message translates to:
  /// **'New photo selected'**
  String get qcPhotoSelected;

  /// No description provided for @qcPhotoOnRecord.
  ///
  /// In en, this message translates to:
  /// **'On record'**
  String get qcPhotoOnRecord;

  /// No description provided for @qcPhotoNotOnRecord.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get qcPhotoNotOnRecord;

  /// No description provided for @qcPhotoReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get qcPhotoReplace;

  /// No description provided for @qcPhotoUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get qcPhotoUpload;

  /// No description provided for @qcPhotoMissing.
  ///
  /// In en, this message translates to:
  /// **'Photo missing - upload it before approving'**
  String get qcPhotoMissing;

  /// No description provided for @qcCorrectionSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving correction...'**
  String get qcCorrectionSaving;

  /// No description provided for @qcCorrectionUploadingPhotos.
  ///
  /// In en, this message translates to:
  /// **'Uploading photos...'**
  String get qcCorrectionUploadingPhotos;

  /// No description provided for @qcCorrectionSaved.
  ///
  /// In en, this message translates to:
  /// **'Correction saved'**
  String get qcCorrectionSaved;

  /// No description provided for @qcCorrectionSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the correction'**
  String get qcCorrectionSaveFailed;

  /// No description provided for @qcReplacePolygonButton.
  ///
  /// In en, this message translates to:
  /// **'Replace with QGIS polygon'**
  String get qcReplacePolygonButton;

  /// No description provided for @qcReplacePolygonTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace boundary: {name}'**
  String qcReplacePolygonTitle(String name);

  /// No description provided for @qcReplacePolygonApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get qcReplacePolygonApply;

  /// No description provided for @qcReplacePolygonInfo.
  ///
  /// In en, this message translates to:
  /// **'Choose a GeoJSON file with the corrected boundary (exported from QGIS in EPSG:4326). The current boundary stays on record in the signed change.'**
  String get qcReplacePolygonInfo;

  /// No description provided for @qcReplacePolygonChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose GeoJSON file'**
  String get qcReplacePolygonChooseFile;

  /// No description provided for @qcReplacePolygonInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'The file is not valid GeoJSON.'**
  String get qcReplacePolygonInvalidFile;

  /// No description provided for @qcReplacePolygonNoUsable.
  ///
  /// In en, this message translates to:
  /// **'The file contains no usable polygon.'**
  String get qcReplacePolygonNoUsable;

  /// No description provided for @qcReplacePolygonFeature.
  ///
  /// In en, this message translates to:
  /// **'Polygon from the file'**
  String get qcReplacePolygonFeature;

  /// No description provided for @qcReplacePolygonCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get qcReplacePolygonCurrent;

  /// No description provided for @qcReplacePolygonNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get qcReplacePolygonNew;

  /// No description provided for @qcReplacePolygonDeviation.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get qcReplacePolygonDeviation;

  /// No description provided for @qcReplacePolygonCorners.
  ///
  /// In en, this message translates to:
  /// **'{count} corners'**
  String qcReplacePolygonCorners(int count);

  /// No description provided for @qcReplacePolygonLargeAreaChange.
  ///
  /// In en, this message translates to:
  /// **'The area changes by more than 50 %. Check that this is the right polygon.'**
  String get qcReplacePolygonLargeAreaChange;

  /// No description provided for @qcReplacePolygonFarAway.
  ///
  /// In en, this message translates to:
  /// **'The new polygon is more than 200 m away from the current one. Check that this is the right polygon.'**
  String get qcReplacePolygonFarAway;

  /// No description provided for @qcReplacePolygonReasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. boundary corrected on orthophoto'**
  String get qcReplacePolygonReasonHint;

  /// No description provided for @qcReplacePolygonCorrectedBy.
  ///
  /// In en, this message translates to:
  /// **'Corrected by (required)'**
  String get qcReplacePolygonCorrectedBy;

  /// No description provided for @qcReplacePolygonTool.
  ///
  /// In en, this message translates to:
  /// **'Tool'**
  String get qcReplacePolygonTool;

  /// No description provided for @qcReplacePolygonMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get qcReplacePolygonMethod;

  /// No description provided for @qcReplacePolygonMethodHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. manual digitizing on Sentinel-2 imagery'**
  String get qcReplacePolygonMethodHint;

  /// No description provided for @qcReplacePolygonCorrectedAt.
  ///
  /// In en, this message translates to:
  /// **'Date of correction'**
  String get qcReplacePolygonCorrectedAt;

  /// No description provided for @qcReplacePolygonSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count} features in the file skipped'**
  String qcReplacePolygonSkipped(int count);

  /// No description provided for @qcReplacePolygonRejectNotPolygon.
  ///
  /// In en, this message translates to:
  /// **'Not a polygon'**
  String get qcReplacePolygonRejectNotPolygon;

  /// No description provided for @qcReplacePolygonRejectMultiPart.
  ///
  /// In en, this message translates to:
  /// **'Consists of several separate areas'**
  String get qcReplacePolygonRejectMultiPart;

  /// No description provided for @qcReplacePolygonRejectHoles.
  ///
  /// In en, this message translates to:
  /// **'Contains holes'**
  String get qcReplacePolygonRejectHoles;

  /// No description provided for @qcReplacePolygonRejectNotWgs84.
  ///
  /// In en, this message translates to:
  /// **'Not in WGS84 - export from QGIS as EPSG:4326'**
  String get qcReplacePolygonRejectNotWgs84;

  /// No description provided for @qcReplacePolygonRejectTooFewCorners.
  ///
  /// In en, this message translates to:
  /// **'Fewer than 3 corners'**
  String get qcReplacePolygonRejectTooFewCorners;

  /// No description provided for @qcFilterCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get qcFilterCountry;

  /// No description provided for @qcFilterAllCountries.
  ///
  /// In en, this message translates to:
  /// **'All countries'**
  String get qcFilterAllCountries;

  /// No description provided for @qcFilterRegion.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get qcFilterRegion;

  /// No description provided for @qcFilterAllRegions.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get qcFilterAllRegions;

  /// No description provided for @qcIndexUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The search index is not available - search and filters only cover registrations already loaded.'**
  String get qcIndexUnavailable;

  /// No description provided for @qcAreaStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Plots in {area}'**
  String qcAreaStatsTitle(String area);

  /// No description provided for @qcAreaStatsAllAreas.
  ///
  /// In en, this message translates to:
  /// **'all areas'**
  String get qcAreaStatsAllAreas;

  /// No description provided for @qcAreaStatsRegistered.
  ///
  /// In en, this message translates to:
  /// **'{count} registered'**
  String qcAreaStatsRegistered(int count);

  /// No description provided for @qcAreaStatsApproved.
  ///
  /// In en, this message translates to:
  /// **'{count} QC-approved'**
  String qcAreaStatsApproved(int count);

  /// No description provided for @qcAreaStatsPending.
  ///
  /// In en, this message translates to:
  /// **'{count} pending QC'**
  String qcAreaStatsPending(int count);

  /// No description provided for @qcAreaStatsHint.
  ///
  /// In en, this message translates to:
  /// **'Registered = QC-approved + pending QC, independent of search and registrar filter. Rejected plots and plots not yet synced from the devices are not included.'**
  String get qcAreaStatsHint;

  /// No description provided for @qcAreaStatsHintPendingOnly.
  ///
  /// In en, this message translates to:
  /// **'Plots pending QC, independent of search and registrar filter. QC-approved plots are only counted for countries linked to a producer registry (IHCafé).'**
  String get qcAreaStatsHintPendingOnly;

  /// No description provided for @qcRebuildIndex.
  ///
  /// In en, this message translates to:
  /// **'Build search index'**
  String get qcRebuildIndex;

  /// No description provided for @qcRebuildIndexInfo.
  ///
  /// In en, this message translates to:
  /// **'Indexes all pending registrations so that search and filters also find registrations that are not loaded yet. Needed once after the update; afterwards the cloud keeps the index up to date. This can take a few minutes.'**
  String get qcRebuildIndexInfo;

  /// No description provided for @qcRebuildIndexStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get qcRebuildIndexStart;

  /// No description provided for @qcRebuildIndexProgress.
  ///
  /// In en, this message translates to:
  /// **'Building search index... {count} registrations'**
  String qcRebuildIndexProgress(int count);

  /// No description provided for @qcRebuildIndexDone.
  ///
  /// In en, this message translates to:
  /// **'Search index built ({count} registrations)'**
  String qcRebuildIndexDone(int count);

  /// No description provided for @qcRebuildIndexFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not build the search index'**
  String get qcRebuildIndexFailed;

  /// No description provided for @ihmTitle.
  ///
  /// In en, this message translates to:
  /// **'IHCafé matching (experimental)'**
  String get ihmTitle;

  /// No description provided for @ihmIntro.
  ///
  /// In en, this message translates to:
  /// **'Matches QC-approved farms against the IHCafé export and sets the IHCafé IDs as alternateIDs (farmer: clave + productor_id, farm: finca_id). The dry run writes nothing and logs every decision.'**
  String get ihmIntro;

  /// No description provided for @ihmStepSource.
  ///
  /// In en, this message translates to:
  /// **'1 · IHCafé export'**
  String get ihmStepSource;

  /// No description provided for @ihmLoadFile.
  ///
  /// In en, this message translates to:
  /// **'Load file (.zip/.json)'**
  String get ihmLoadFile;

  /// No description provided for @ihmUseStored.
  ///
  /// In en, this message translates to:
  /// **'Use stored directory'**
  String get ihmUseStored;

  /// No description provided for @ihmSourceNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing loaded yet'**
  String get ihmSourceNone;

  /// No description provided for @ihmSourceLoaded.
  ///
  /// In en, this message translates to:
  /// **'{count} producers · {source}'**
  String ihmSourceLoaded(int count, String source);

  /// No description provided for @ihmInMemoryOnly.
  ///
  /// In en, this message translates to:
  /// **'in memory only, not stored'**
  String get ihmInMemoryOnly;

  /// No description provided for @ihmStepFarms.
  ///
  /// In en, this message translates to:
  /// **'2 · QC-approved farms'**
  String get ihmStepFarms;

  /// No description provided for @ihmLoadFarms.
  ///
  /// In en, this message translates to:
  /// **'Load farms'**
  String get ihmLoadFarms;

  /// No description provided for @ihmFarmsLoaded.
  ///
  /// In en, this message translates to:
  /// **'{count} farms loaded'**
  String ihmFarmsLoaded(int count);

  /// No description provided for @ihmStepRun.
  ///
  /// In en, this message translates to:
  /// **'3 · Matching'**
  String get ihmStepRun;

  /// No description provided for @ihmRunMatching.
  ///
  /// In en, this message translates to:
  /// **'Run matching'**
  String get ihmRunMatching;

  /// No description provided for @ihmDryRun.
  ///
  /// In en, this message translates to:
  /// **'Dry run (write nothing)'**
  String get ihmDryRun;

  /// No description provided for @ihmApplyLevels.
  ///
  /// In en, this message translates to:
  /// **'Write for:'**
  String get ihmApplyLevels;

  /// No description provided for @ihmApply.
  ///
  /// In en, this message translates to:
  /// **'Write {count} matches'**
  String ihmApply(int count);

  /// No description provided for @ihmRecordResults.
  ///
  /// In en, this message translates to:
  /// **'Report {count} results'**
  String ihmRecordResults(int count);

  /// No description provided for @ihmRecordResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Reports every result of this run to the IHCafé sync (also \"no match\" and unresolved cases), without writing any IDs. Writing matches reports them automatically.'**
  String get ihmRecordResultsHint;

  /// No description provided for @ihmRebuildSync.
  ///
  /// In en, this message translates to:
  /// **'Rebuild IHCafé sync index'**
  String get ihmRebuildSync;

  /// No description provided for @ihmApplyConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Write IHCafé IDs?'**
  String get ihmApplyConfirmTitle;

  /// No description provided for @ihmApplyConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{matches} matches are written as signed changeObjectData jobs ({objects} objects). This cannot be undone automatically.'**
  String ihmApplyConfirmBody(int matches, int objects);

  /// No description provided for @ihmTabLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get ihmTabLog;

  /// No description provided for @ihmTabResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get ihmTabResults;

  /// No description provided for @ihmExportLog.
  ///
  /// In en, this message translates to:
  /// **'Export log'**
  String get ihmExportLog;

  /// No description provided for @ihmExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export results as CSV'**
  String get ihmExportCsv;

  /// No description provided for @ihmStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get ihmStop;

  /// No description provided for @ihmAllLevels.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ihmAllLevels;

  /// No description provided for @ihmNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get ihmNoResults;

  /// No description provided for @ihmWillWrite.
  ///
  /// In en, this message translates to:
  /// **'writes'**
  String get ihmWillWrite;

  /// No description provided for @ihmNothingToWrite.
  ///
  /// In en, this message translates to:
  /// **'nothing to write'**
  String get ihmNothingToWrite;

  /// No description provided for @ihmLevelAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'Already linked'**
  String get ihmLevelAlreadyLinked;

  /// No description provided for @ihmLevelDni.
  ///
  /// In en, this message translates to:
  /// **'DNI'**
  String get ihmLevelDni;

  /// No description provided for @ihmLevelDniNameMismatch.
  ///
  /// In en, this message translates to:
  /// **'DNI, name differs'**
  String get ihmLevelDniNameMismatch;

  /// No description provided for @ihmLevelNameMunicipio.
  ///
  /// In en, this message translates to:
  /// **'Name + municipio'**
  String get ihmLevelNameMunicipio;

  /// No description provided for @ihmLevelNameFuzzy.
  ///
  /// In en, this message translates to:
  /// **'Similar name'**
  String get ihmLevelNameFuzzy;

  /// No description provided for @ihmLevelNameFinca.
  ///
  /// In en, this message translates to:
  /// **'Name + finca'**
  String get ihmLevelNameFinca;

  /// No description provided for @ihmLevelNameOnly.
  ///
  /// In en, this message translates to:
  /// **'Name only'**
  String get ihmLevelNameOnly;

  /// No description provided for @ihmLevelConflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get ihmLevelConflict;

  /// No description provided for @ihmLevelAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous'**
  String get ihmLevelAmbiguous;

  /// No description provided for @ihmLevelDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get ihmLevelDuplicate;

  /// No description provided for @ihmLevelOutOfScope.
  ///
  /// In en, this message translates to:
  /// **'Outside export'**
  String get ihmLevelOutOfScope;

  /// No description provided for @ihmLevelNone.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get ihmLevelNone;

  /// No description provided for @qcPreviewTapForMap.
  ///
  /// In en, this message translates to:
  /// **'Preview without map · tap for satellite map'**
  String get qcPreviewTapForMap;

  /// No description provided for @qcFarmOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Farm overview'**
  String get qcFarmOverviewTitle;

  /// No description provided for @qcLoadSatelliteMap.
  ///
  /// In en, this message translates to:
  /// **'Load satellite map'**
  String get qcLoadSatelliteMap;

  /// No description provided for @qcFieldDecisionApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get qcFieldDecisionApprove;

  /// No description provided for @qcFieldDecisionDefer.
  ///
  /// In en, this message translates to:
  /// **'Defer'**
  String get qcFieldDecisionDefer;

  /// No description provided for @qcFieldDecisionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get qcFieldDecisionReject;

  /// No description provided for @qcFieldDeferredHint.
  ///
  /// In en, this message translates to:
  /// **'This plot stays in the queue and can be corrected and approved later. Farmer, farm and the other plots are decided without it.'**
  String get qcFieldDeferredHint;

  /// No description provided for @qcFieldRejectedHint.
  ///
  /// In en, this message translates to:
  /// **'This plot is rejected for good and its area is removed from the farm. Only use this if it cannot be corrected (duplicate, wrong farm, not a coffee plot). For mapping errors, defer it or replace the polygon.'**
  String get qcFieldRejectedHint;

  /// No description provided for @qcDecisionSummary.
  ///
  /// In en, this message translates to:
  /// **'Plots: {approve} approve · {defer} defer · {reject} reject'**
  String qcDecisionSummary(int approve, int defer, int reject);

  /// No description provided for @qcSaveDecision.
  ///
  /// In en, this message translates to:
  /// **'Save decision'**
  String get qcSaveDecision;

  /// No description provided for @qcRejectAll.
  ///
  /// In en, this message translates to:
  /// **'Reject all'**
  String get qcRejectAll;

  /// No description provided for @qcFieldsReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for deferred or rejected plots'**
  String get qcFieldsReason;

  /// No description provided for @qcNothingToDecide.
  ///
  /// In en, this message translates to:
  /// **'Nothing to save - farmer and farm are already approved and all plots are deferred.'**
  String get qcNothingToDecide;

  /// No description provided for @qcPartialDecisionSaved.
  ///
  /// In en, this message translates to:
  /// **'Decision saved. Deferred plots stay in the queue.'**
  String get qcPartialDecisionSaved;

  /// No description provided for @qcPrecheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic precheck'**
  String get qcPrecheckTitle;

  /// No description provided for @qcPrecheckRun.
  ///
  /// In en, this message translates to:
  /// **'Run precheck'**
  String get qcPrecheckRun;

  /// No description provided for @qcPrecheckRerun.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get qcPrecheckRerun;

  /// No description provided for @qcPrecheckRunAll.
  ///
  /// In en, this message translates to:
  /// **'Precheck shown ({count})'**
  String qcPrecheckRunAll(int count);

  /// No description provided for @qcPrecheckRunAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'The photos of {count} registrations will be analysed by AI (Google Gemini Decisions API; processing is not limited to EU servers) - without metadata and without the entered data. ID card photos are not sent to the AI. Results are only hints; you still decide and sign. Continue?'**
  String qcPrecheckRunAllConfirm(int count);

  /// No description provided for @qcPrecheckRunning.
  ///
  /// In en, this message translates to:
  /// **'Precheck running...'**
  String get qcPrecheckRunning;

  /// No description provided for @qcPrecheckProgress.
  ///
  /// In en, this message translates to:
  /// **'Precheck: {done} of {total}'**
  String qcPrecheckProgress(int done, int total);

  /// No description provided for @qcPrecheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Precheck failed'**
  String get qcPrecheckFailed;

  /// No description provided for @qcPrecheckNotRun.
  ///
  /// In en, this message translates to:
  /// **'not run yet'**
  String get qcPrecheckNotRun;

  /// No description provided for @qcPrecheckGreen.
  ///
  /// In en, this message translates to:
  /// **'Precheck green'**
  String get qcPrecheckGreen;

  /// No description provided for @qcPrecheckYellow.
  ///
  /// In en, this message translates to:
  /// **'Precheck: check hints'**
  String get qcPrecheckYellow;

  /// No description provided for @qcPrecheckRed.
  ///
  /// In en, this message translates to:
  /// **'Precheck: problems found'**
  String get qcPrecheckRed;

  /// No description provided for @qcPrecheckCheckOk.
  ///
  /// In en, this message translates to:
  /// **'Precheck: no findings'**
  String get qcPrecheckCheckOk;

  /// No description provided for @qcPrecheckAdoptGreen.
  ///
  /// In en, this message translates to:
  /// **'Tick {count} green checks'**
  String qcPrecheckAdoptGreen(int count);

  /// No description provided for @qcPrecheckOnlyGreen.
  ///
  /// In en, this message translates to:
  /// **'Precheck green only'**
  String get qcPrecheckOnlyGreen;

  /// No description provided for @qcPrecheckRulesOnly.
  ///
  /// In en, this message translates to:
  /// **'Rules only - the AI part is not configured.'**
  String get qcPrecheckRulesOnly;

  /// No description provided for @qcPrecheckDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The precheck only shows where to look closely. You decide and sign.'**
  String get qcPrecheckDisclaimer;

  /// No description provided for @qcPrNameMissing.
  ///
  /// In en, this message translates to:
  /// **'First or last name missing'**
  String get qcPrNameMissing;

  /// No description provided for @qcPrIdMissing.
  ///
  /// In en, this message translates to:
  /// **'ID number missing'**
  String get qcPrIdMissing;

  /// No description provided for @qcPrIdWrongLength.
  ///
  /// In en, this message translates to:
  /// **'ID number does not have 13 digits'**
  String get qcPrIdWrongLength;

  /// No description provided for @qcPrIdImplausible.
  ///
  /// In en, this message translates to:
  /// **'ID number looks unusual (municipality code or year)'**
  String get qcPrIdImplausible;

  /// No description provided for @qcPrPhotoMissing.
  ///
  /// In en, this message translates to:
  /// **'Photo missing'**
  String get qcPrPhotoMissing;

  /// No description provided for @qcPrPhotoNotUploaded.
  ///
  /// In en, this message translates to:
  /// **'Photo not uploaded yet'**
  String get qcPrPhotoNotUploaded;

  /// No description provided for @qcPrAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Photo not checked by AI'**
  String get qcPrAiUnavailable;

  /// No description provided for @qcPrPhotoUnusable.
  ///
  /// In en, this message translates to:
  /// **'Photo could not be loaded'**
  String get qcPrPhotoUnusable;

  /// No description provided for @qcPrNotAnIdCard.
  ///
  /// In en, this message translates to:
  /// **'Photo does not show an ID card'**
  String get qcPrNotAnIdCard;

  /// No description provided for @qcPrIdBackSide.
  ///
  /// In en, this message translates to:
  /// **'Photo shows the back of the ID card, not the front'**
  String get qcPrIdBackSide;

  /// No description provided for @qcPrPhotoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Photo hard to read'**
  String get qcPrPhotoUnreadable;

  /// No description provided for @qcPrIdUnreadable.
  ///
  /// In en, this message translates to:
  /// **'ID number on the photo not legible'**
  String get qcPrIdUnreadable;

  /// No description provided for @qcPrIdTypo.
  ///
  /// In en, this message translates to:
  /// **'ID number differs from the photo in 1-2 digits (typo?)'**
  String get qcPrIdTypo;

  /// No description provided for @qcPrIdMismatch.
  ///
  /// In en, this message translates to:
  /// **'ID number does not match the photo'**
  String get qcPrIdMismatch;

  /// No description provided for @qcPrNamesUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Names on the photo not legible'**
  String get qcPrNamesUnreadable;

  /// No description provided for @qcPrNameMismatch.
  ///
  /// In en, this message translates to:
  /// **'Names do not match the ID card'**
  String get qcPrNameMismatch;

  /// No description provided for @qcPrNamePartialMatch.
  ///
  /// In en, this message translates to:
  /// **'Only some of the names match the ID card'**
  String get qcPrNamePartialMatch;

  /// No description provided for @qcPrConsentBackMissing.
  ///
  /// In en, this message translates to:
  /// **'Back of the consent form missing'**
  String get qcPrConsentBackMissing;

  /// No description provided for @qcPrConsentPagesIdentical.
  ///
  /// In en, this message translates to:
  /// **'Both consent photos show the same page'**
  String get qcPrConsentPagesIdentical;

  /// No description provided for @qcPrNotConsentForm.
  ///
  /// In en, this message translates to:
  /// **'Photo does not show the consent form'**
  String get qcPrNotConsentForm;

  /// No description provided for @qcPrCheckboxesNotFound.
  ///
  /// In en, this message translates to:
  /// **'No acceptance checkboxes found'**
  String get qcPrCheckboxesNotFound;

  /// No description provided for @qcPrCheckboxesNotTicked.
  ///
  /// In en, this message translates to:
  /// **'Not all acceptance checkboxes are ticked'**
  String get qcPrCheckboxesNotTicked;

  /// No description provided for @qcPrSignatureMissing.
  ///
  /// In en, this message translates to:
  /// **'No signature or fingerprint found'**
  String get qcPrSignatureMissing;

  /// No description provided for @qcPrIdCardManualCheck.
  ///
  /// In en, this message translates to:
  /// **'ID card photo is not checked by AI - please check it yourself'**
  String get qcPrIdCardManualCheck;

  /// No description provided for @qcPrConsentNotAllYes.
  ///
  /// In en, this message translates to:
  /// **'Not all required consent questions (1-4b) answered \"Sí\"'**
  String get qcPrConsentNotAllYes;

  /// No description provided for @qcPrConsentDeclined.
  ///
  /// In en, this message translates to:
  /// **'A required consent question is answered \"No\"'**
  String get qcPrConsentDeclined;

  /// No description provided for @qcPrContactDeclined.
  ///
  /// In en, this message translates to:
  /// **'Future contact (question 5) declined'**
  String get qcPrContactDeclined;

  /// No description provided for @qcPrConsentAnswerUnclear.
  ///
  /// In en, this message translates to:
  /// **'Answer to a consent question unclear or missing'**
  String get qcPrConsentAnswerUnclear;

  /// No description provided for @qcPrProducerNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Farmer\'s name missing on the form'**
  String get qcPrProducerNameMissing;

  /// No description provided for @qcPrConsentDateMissing.
  ///
  /// In en, this message translates to:
  /// **'Date missing in the farmer\'s block'**
  String get qcPrConsentDateMissing;

  /// No description provided for @qcPrEnumeratorSignatureMissing.
  ///
  /// In en, this message translates to:
  /// **'Enumerator\'s signature missing'**
  String get qcPrEnumeratorSignatureMissing;

  /// No description provided for @qcPrPolygonMissing.
  ///
  /// In en, this message translates to:
  /// **'No usable field boundary'**
  String get qcPrPolygonMissing;

  /// No description provided for @qcPrPolygonSelfIntersecting.
  ///
  /// In en, this message translates to:
  /// **'Field boundary intersects itself'**
  String get qcPrPolygonSelfIntersecting;

  /// No description provided for @qcPrPolygonTiny.
  ///
  /// In en, this message translates to:
  /// **'Field is smaller than 0.01 ha'**
  String get qcPrPolygonTiny;

  /// No description provided for @qcPrPhotoWithoutLocation.
  ///
  /// In en, this message translates to:
  /// **'Field photo has no location'**
  String get qcPrPhotoWithoutLocation;

  /// No description provided for @qcPrPhotoFarFromPlot.
  ///
  /// In en, this message translates to:
  /// **'Field photo taken more than 300 m from the plot'**
  String get qcPrPhotoFarFromPlot;

  /// No description provided for @qcPrPhotoNearPlot.
  ///
  /// In en, this message translates to:
  /// **'Field photo taken 50-300 m from the plot'**
  String get qcPrPhotoNearPlot;

  /// No description provided for @qcPrNoCrop.
  ///
  /// In en, this message translates to:
  /// **'Photo does not show a plot with crop'**
  String get qcPrNoCrop;

  /// No description provided for @qcPrCoffeeNotRecognized.
  ///
  /// In en, this message translates to:
  /// **'Coffee plants not recognised'**
  String get qcPrCoffeeNotRecognized;

  /// No description provided for @qcPrPrecheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Precheck failed for this item'**
  String get qcPrPrecheckFailed;

  /// No description provided for @nationalIdRequired.
  ///
  /// In en, this message translates to:
  /// **'National ID number required'**
  String get nationalIdRequired;

  /// No description provided for @nationalIdWrongLength.
  ///
  /// In en, this message translates to:
  /// **'The ID number must have exactly 13 digits (hyphens and spaces are ignored).'**
  String get nationalIdWrongLength;

  /// No description provided for @nationalIdImplausible.
  ///
  /// In en, this message translates to:
  /// **'This ID number looks unusual (municipality code or year). Please compare it with the ID card.'**
  String get nationalIdImplausible;

  /// No description provided for @idCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Please check the ID'**
  String get idCheckTitle;

  /// No description provided for @idOcrNoNumber.
  ///
  /// In en, this message translates to:
  /// **'No ID number could be read from the photo. Is the front of the card sharp and fully visible?'**
  String get idOcrNoNumber;

  /// No description provided for @idOcrMismatch.
  ///
  /// In en, this message translates to:
  /// **'Entered: {typed} - the photo seems to show: {read}.'**
  String idOcrMismatch(String typed, String read);

  /// No description provided for @idOcrNameMismatch.
  ///
  /// In en, this message translates to:
  /// **'The entered first and last name were not found on the ID photo.'**
  String get idOcrNameMismatch;

  /// No description provided for @idOcrUseRead.
  ///
  /// In en, this message translates to:
  /// **'Use number from photo'**
  String get idOcrUseRead;

  /// No description provided for @idOcrKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep entry'**
  String get idOcrKeep;

  /// No description provided for @idOcrRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get idOcrRetake;

  /// No description provided for @consentFormPhoto2Required.
  ///
  /// In en, this message translates to:
  /// **'Please also photograph the back of the consent form.'**
  String get consentFormPhoto2Required;

  /// No description provided for @qcRegisteringFieldsProgress.
  ///
  /// In en, this message translates to:
  /// **'Registering plots in the Asset Registry ({done}/{total})...'**
  String qcRegisteringFieldsProgress(int done, int total);

  /// No description provided for @qcConfirmingInCloud.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the cloud to confirm the decision...'**
  String get qcConfirmingInCloud;

  /// No description provided for @qcNotConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed by the cloud'**
  String get qcNotConfirmedTitle;

  /// No description provided for @qcNotConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'The decision is saved on this device, but the cloud has not yet confirmed it for {count} objects, so the registration stays in the queue. Please do not close the app or reload the page. On the start page, tap the sync indicator and then \"Sync now\". If the registration is still in the queue afterwards, please contact support.'**
  String qcNotConfirmedBody(int count);

  /// No description provided for @logoutPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Not everything has been uploaded yet'**
  String get logoutPendingTitle;

  /// No description provided for @logoutPendingBody.
  ///
  /// In en, this message translates to:
  /// **'{count} items on this device have not reached the cloud yet. Logging out does not delete them, but they stay only in this browser or on this device and are uploaded only when you sign in here again. Please sync first.'**
  String logoutPendingBody(int count);

  /// No description provided for @logoutAnyway.
  ///
  /// In en, this message translates to:
  /// **'Log out anyway'**
  String get logoutAnyway;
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
      <String>['de', 'en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
