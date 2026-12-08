// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Rastrea Cadenas Alimentarias';

  @override
  String get traceTheFoodchain => 'Rastrea la Cadena Alimentaria';

  @override
  String get selectRole => 'Seleccionar rol';

  @override
  String welcomeMessage(String role) {
    return '¡Bienvenido, $role!';
  }

  @override
  String get actions => 'Acciones';

  @override
  String get storage => 'Almacenamiento';

  @override
  String get settings => 'Configuración';

  @override
  String get farmerActions => 'Acciones del Agricultor';

  @override
  String get farmManagerActions => 'Acciones del Gerente de Granja';

  @override
  String get traderActions => 'Acciones del Comerciante';

  @override
  String get transporterActions => 'Acciones del Transportista';

  @override
  String get sellerActions => 'Acciones del Vendedor';

  @override
  String get buyerActions => 'Acciones del Comprador';

  @override
  String get identifyYourselfOnline => 'Identifícate';

  @override
  String get startHarvestOffline => 'Iniciar Cosecha';

  @override
  String get waitingForData => 'Esperando Datos...';

  @override
  String get handOverHarvestToTrader => 'Entregar Cosecha al Comerciante';

  @override
  String get scanQrCodeOrNfcTag => 'Escanea el Código QR o Etiqueta NFC';

  @override
  String get startNewHarvest => 'Nueva Cosecha';

  @override
  String get scanTraderTag => '¡Escanea la etiqueta del comerciante!';

  @override
  String get scanFarmerTag => '¡Escanea la etiqueta del agricultor!';

  @override
  String get unit => 'unidad';

  @override
  String get changeRole => 'cambiar rol';

  @override
  String get inTransit => 'en tránsito';

  @override
  String get delivered => 'entregado';

  @override
  String get completed => 'completado';

  @override
  String get statusUpdatedSuccessfully => 'actualizado con éxito';

  @override
  String get noRole => '-sin rol-';

  @override
  String get roleFarmer => 'Agricultor';

  @override
  String get roleFarmManager => 'Administrador de finca';

  @override
  String get roleTrader => 'Comerciante';

  @override
  String get roleTransporter => 'Transportista';

  @override
  String get roleProcessor => 'Procesador de café';

  @override
  String get roleImporter => 'Importador de la UE';

  @override
  String get roleRegistrar => 'Registrador';

  @override
  String get activeImports => 'Importaciones actuales';

  @override
  String get noActiveImports => 'No hay importaciones actuales';

  @override
  String get noActiveItems => ' No se encontró stock';

  @override
  String get noImportHistory => 'Sin historial de importación';

  @override
  String get importHistory => 'Historial de importaciones';

  @override
  String get roleSeller => 'Vendedor';

  @override
  String get roleBuyer => 'Comprador';

  @override
  String get roleSystemAdministrator => 'Administrador del sistema';

  @override
  String get roleDiascaAdmin => 'Administrador Diasca';

  @override
  String get roleSuperAdmin => 'Superadministrador';

  @override
  String get roleTfcAdmin => 'Administrador TFC';

  @override
  String get roleRegistrarCoordinator => 'Coordinador de registradores';

  @override
  String get roleVerificationAuthority => 'Autoridad de verificación';

  @override
  String get roleAssignedSuccessfully => 'Rol asignado correctamente';

  @override
  String get errorAssigningRole => 'Error al asignar el rol';

  @override
  String get userManagement => 'Gestión de Usuarios';

  @override
  String get userManagementSubtitle => 'Gestionar y asignar roles de usuario';

  @override
  String get noPermissionForUserManagement =>
      'Sin permiso para la gestión de usuarios';

  @override
  String get qcReview => 'Revisión de QC';

  @override
  String get qcReviewSubtitle => 'Revisar y aprobar registros pendientes';

  @override
  String get userManagementOnlineOnly =>
      'La gestión de usuarios solo está disponible con conexión';

  @override
  String get noUsersFound => 'No se encontraron usuarios';

  @override
  String get assignRole => 'Asignar Rol';

  @override
  String get currentRole => 'Rol Actual';

  @override
  String get newRole => 'Nuevo Rol';

  @override
  String get reason => 'Razón';

  @override
  String get enterReasonForRoleChange => 'Ingrese la razón del cambio de rol';

  @override
  String get enterReason => 'Ingrese el motivo del cambio de rol';

  @override
  String get cancel => 'Cancelar';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get logoutConfirmation =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get assign => 'Asignar';

  @override
  String get userDetails => 'Detalles del Usuario';

  @override
  String get name => 'Nombre';

  @override
  String get email => 'Correo electrónico';

  @override
  String get userID => 'ID de usuario';

  @override
  String get manageable => 'Administrable';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get roleManagementDebugInfo =>
      'Info de Depuración de Gestión de Roles';

  @override
  String get firestoreError => 'Error de Firestore';

  @override
  String get appUserDocRepairedSuccessfully =>
      'appUserDoc reparado exitosamente';

  @override
  String get repairFailed => 'Reparación fallida';

  @override
  String get repairAppUserDoc => 'Reparar appUserDoc';

  @override
  String get notManageable => 'No administrable';

  @override
  String get possibleReasons =>
      'Posibles razones:\n• No se encontraron usuarios administrables\n• Filtro muy restrictivo\n• Permisos faltantes';

  @override
  String get noAvailableRolesForPermission =>
      'No hay roles disponibles para su permiso';

  @override
  String usersCount(int filtered, int total) {
    return 'usuarios';
  }

  @override
  String get showUserDetails => 'Mostrar detalles del usuario';

  @override
  String get editRole => 'Editar rol';

  @override
  String get superadminSecurityError =>
      'ERROR DE SEGURIDAD: Los roles de SUPERADMIN no se pueden cambiar';

  @override
  String get superadminSecurityInfo =>
      'Los usuarios SUPERADMIN están protegidos por políticas de seguridad';

  @override
  String get superadminCannotBeAssigned =>
      'El rol de SUPERADMIN no se puede asignar';

  @override
  String get superadminCannotBeChanged =>
      'El rol de SUPERADMIN no se puede cambiar';

  @override
  String get searchUsers => 'Buscar usuarios...';

  @override
  String get filterByRole => 'Filtrar por Rol';

  @override
  String get allRoles => 'Todos los Roles';

  @override
  String get roleSuccessfullyAssigned => 'Rol asignado correctamente';

  @override
  String get errorWhileAssigningRole => 'Error durante la asignación del rol';

  @override
  String get reasonForRoleChange => 'Motivo del cambio de rol';

  @override
  String get enterNewFarmerID => 'Ingrese un nuevo ID de agricultor';

  @override
  String get enterNewFarmID => 'Ingrese un nuevo ID de granja';

  @override
  String scannedCode(String code) {
    return 'Código Escaneado: $code';
  }

  @override
  String get confirm => 'Confirmar';

  @override
  String get errorIncorrectData =>
      'ERROR: ¡Los datos recibidos no son válidos!';

  @override
  String get provideValidSellerTag =>
      'Por favor, proporciona una etiqueta de vendedor válida.';

  @override
  String get confirmTransfer =>
      '¿El comprador recibió la información correctamente?';

  @override
  String get peerTransfer => 'Transferencia entre Pares';

  @override
  String get generateTransferData => 'Generar Datos de Transferencia';

  @override
  String get startScanning => 'Iniciar Escaneo';

  @override
  String get stopScanning => 'Detener Escaneo';

  @override
  String get startPresenting => 'Comenzar Presentación';

  @override
  String get stopPresenting => 'Detener Presentación';

  @override
  String get transferDataGenerated => 'Datos de Transferencia Generados';

  @override
  String get dataReceived => 'Datos Recibidos';

  @override
  String get ok => 'OK';

  @override
  String get feedbackEmailSubject => 'Comentarios para la App TraceFoodchain';

  @override
  String get feedbackEmailBody => 'Por favor, ingresa tus comentarios aquí:';

  @override
  String get unableToLaunchEmail => 'No se pudo abrir el cliente de correo';

  @override
  String get activeItems => 'Artículos Activos';

  @override
  String get pastItems => 'Artículos Pasados';

  @override
  String get changeFarmerId => 'Cambiar ID del Agricultor';

  @override
  String get changeFarm => 'Cambiar Finca';

  @override
  String get associateWithDifferentFarm => 'Asociar con Otra Granja';

  @override
  String get manageFarmEmployees => 'Gestionar Empleados de la Granja';

  @override
  String get manageHarvests => 'Gestionar Cosechas';

  @override
  String get manageContainers => 'Gestionar Contenedores';

  @override
  String get buyHarvest => 'Comprar Cosecha';

  @override
  String get sellHarvest => 'Vender Cosecha';

  @override
  String get manageInventory => 'Gestionar Inventario';

  @override
  String get addEmployee => 'Añadir Empleado';

  @override
  String get editEmployee => 'Editar Empleado';

  @override
  String get addHarvest => 'Añadir Cosecha';

  @override
  String get harvestDetails => 'Detalles de la Cosecha';

  @override
  String get addContainer => 'Añadir Contenedor';

  @override
  String get containerQRCode => 'Código QR del Contenedor';

  @override
  String get notImplementedYet => 'Esta funcionalidad aún no está implementada';

  @override
  String get add => 'Añadir';

  @override
  String get save => 'Guardar';

  @override
  String get buy => 'Comprar';

  @override
  String get sell => 'Vender';

  @override
  String get invalidInput =>
      'Entrada inválida. Por favor, ingresa números válidos.';

  @override
  String get editInventoryItem => 'Editar Artículo del Inventario';

  @override
  String get filterByCropType => 'Filtrar por tipo de cultivo';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get cropType => 'Tipo de Cultivo';

  @override
  String get quantity => 'Cantidad';

  @override
  String get transactionHistory => 'Historial de Transacciones';

  @override
  String get price => 'Precio';

  @override
  String get activeDeliveries => 'Entregas Activas';

  @override
  String get deliveryHistory => 'Historial de Entregas';

  @override
  String get updateStatus => 'Actualizar Estado';

  @override
  String get updateDeliveryStatus => 'Actualizar Estado de Entrega';

  @override
  String get noDeliveryHistory => 'No hay historial de entregas';

  @override
  String get noActiveDeliveries => 'No hay entregas activas';

  @override
  String get listProducts => 'Listar Productos';

  @override
  String get manageOrders => 'Gestionar Pedidos';

  @override
  String get salesHistory => 'Historial de Ventas';

  @override
  String get goToActions => 'Ir a Acciones';

  @override
  String get setPrice => 'Establecer Precio';

  @override
  String get browseProducts => 'Explorar Productos';

  @override
  String get orderHistory => 'Historial de Pedidos';

  @override
  String get addToCart => 'Añadir al Carrito';

  @override
  String get noDataAvailable => 'No hay datos disponibles';

  @override
  String get total => 'Total';

  @override
  String get syncData => 'Sincronizar Datos';

  @override
  String get startSync => 'Iniciar Sincronización';

  @override
  String get syncSuccess => 'Datos sincronizados con éxito';

  @override
  String get syncError => 'Error al sincronizar datos';

  @override
  String get nfcNotAvailable => 'NFC no disponible';

  @override
  String get scanningForNfcTags => 'Buscando etiquetas NFC';

  @override
  String get nfcScanStopped => 'Escaneo NFC detenido';

  @override
  String get qrCode => 'Código QR';

  @override
  String get nfcTag => 'Etiqueta NFC';

  @override
  String get nfcScanError => 'Error durante el escaneo NFC';

  @override
  String get multiTagFoundIOS => '¡Se encontraron múltiples etiquetas!';

  @override
  String get scanInfoMessageIOS => 'Escanea tu etiqueta';

  @override
  String get addEmptyItem => 'Agregar artículo vacío';

  @override
  String get maxCapacity => 'Capacidad máxima';

  @override
  String get uid => 'UID';

  @override
  String get bag => 'Bolsa';

  @override
  String get container => 'Contenedor';

  @override
  String get building => 'Edificio';

  @override
  String get transportVehicle => 'Vehículo de transporte';

  @override
  String get pleaseCompleteAllFields => 'Por favor complete todos los campos';

  @override
  String get fieldRequired => 'Este campo es obligatorio';

  @override
  String get invalidNumber => 'Por favor, introduce un número válido';

  @override
  String get geolocation => 'Geolocalización';

  @override
  String get latitude => 'Latitud';

  @override
  String get longitude => 'Longitud';

  @override
  String get useCurrentLocation => 'Usar ubicación actual';

  @override
  String get locationError => 'Error al obtener la ubicación';

  @override
  String get invalidLatitude => 'Latitud no válida';

  @override
  String get invalidLongitude => 'Longitud no válida';

  @override
  String get sellOnline => 'Vender en línea';

  @override
  String get recipientEmail => 'Correo electrónico del destinatario';

  @override
  String get invalidEmail => 'Dirección de correo electrónico no válida';

  @override
  String get userNotFound => 'Usuario no encontrado';

  @override
  String get saleCompleted => 'Venta completada con éxito';

  @override
  String get saleError => 'Se produjo un error durante la venta';

  @override
  String get newTransferNotificationTitle => 'Nueva transferencia';

  @override
  String get newTransferNotificationBody =>
      'Ha recibido una nueva transferencia de artículo';

  @override
  String get coffee => 'Café';

  @override
  String get amount2 => 'Cantidad';

  @override
  String speciesLabel(String species) {
    return 'Especie: $species';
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
    return 'Comprado el: $date';
  }

  @override
  String fromPlot(String plotId) {
    return 'De la parcela: $plotId';
  }

  @override
  String get noPlotFound => 'No se encontró parcela';

  @override
  String errorWithParam(String error) {
    return 'Error: $error';
  }

  @override
  String get loadingData => 'Cargando datos...';

  @override
  String get pdfGenerationError => 'Error al generar PDF';

  @override
  String containerIsEmpty(String containerType, String id) {
    return '$containerType $id está vacío';
  }

  @override
  String idWithBrackets(String id) {
    return '(ID: $id)';
  }

  @override
  String get buyCoffee => 'Comprar café';

  @override
  String get sellOffline => 'Vender sin conexión';

  @override
  String get changeProcessingState => 'Cambiar estado de procesamiento/calidad';

  @override
  String get changeLocation => 'Cambiar ubicación';

  @override
  String get selectQualityCriteria => 'Seleccionar criterios de calidad';

  @override
  String get selectProcessingState => 'Seleccionar estado de procesamiento';

  @override
  String pdfError(String error) {
    return 'Error PDF: $error';
  }

  @override
  String get errorSendingEmailWithError =>
      'Error al enviar el correo electrónico';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get resendEmail => '¡Reenviar correo electrónico!';

  @override
  String get waitingForEmailVerification =>
      'Esperando verificación de correo electrónico. Por favor, revise su bandeja de entrada y confirme su correo.';

  @override
  String get emailVerification => 'Verificación de correo electrónico';

  @override
  String get securityError => 'Error de seguridad';

  @override
  String get securityErrorMessage =>
      'No se pudieron generar los ajustes de seguridad para firmas digitales. Por favor, inténtelo más tarde y asegúrese de tener una conexión a Internet.';

  @override
  String get closeApp => 'Cerrar aplicación';

  @override
  String get activateAppFirstTime =>
      'Para activar la aplicación por primera vez, conéctese a Internet para la autenticación!';

  @override
  String get localizationConfigError =>
      'Error de configuración de localización';

  @override
  String get localizationErrorCannotSend =>
      'Error de localización - no se puede enviar el correo de verificación';

  @override
  String get localizationErrorAppLocalizationsDelegateIsMissing =>
      'AppLocalizations.delegate falta en main.dart\nconfiguración de localizationsDelegates';

  @override
  String get poweredByOpenRAL => 'impulsado por openRAL de permarobotics';

  @override
  String get debugUploadingUserProfile =>
      'DEBUG: Subiendo perfil de usuario a la nube...';

  @override
  String get uidAlreadyExists => 'Este ID ya existe, por favor elija otro';

  @override
  String get selectItemToSell => 'Por favor seleccione un artículo para vender';

  @override
  String get debugDeleteContainer => 'Eliminar contenedor (Debug)';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageGerman => 'Alemán';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageFrench => 'Francés';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get generateDDS => 'Generar DDS';

  @override
  String get ddsGenerationDemo =>
      'La generación de DDS solo está disponible en modo demo';

  @override
  String get sampleOperator => 'Operador de muestra';

  @override
  String get sampleAddress => 'Dirección de muestra';

  @override
  String get sampleEori => 'EORI de muestra';

  @override
  String get sampleHsCode => 'Código HS de muestra';

  @override
  String get sampleDescription => 'Descripción de muestra';

  @override
  String get sampleTradeName => 'Nombre comercial de muestra';

  @override
  String get sampleScientificName => 'Nombre científico de muestra';

  @override
  String get sampleQuantity => 'Cantidad de muestra';

  @override
  String get sampleCountry => 'País de muestra';

  @override
  String get sampleName => 'Nombre de muestra';

  @override
  String get sampleFunction => 'Función de muestra';

  @override
  String get scanQRCode => 'Escanear código QR';

  @override
  String get errorLabel => 'Error';

  @override
  String get welcomeToApp => 'Bienvenido a TraceFoodChain';

  @override
  String get signInMessage =>
      'Por favor, inicie sesión o regístrese para garantizar la seguridad e integridad de nuestro sistema de seguimiento de la cadena alimentaria.';

  @override
  String get password => 'Contraseña';

  @override
  String get pleaseEnterEmail => 'Por favor, introduzca su correo electrónico';

  @override
  String get pleaseEnterPassword => 'Por favor, introduzca su contraseña';

  @override
  String get signInSignUp => 'Iniciar sesión / Registrarse';

  @override
  String get helpButtonTooltip => 'Abrir ayuda';

  @override
  String get errorOpeningUrl => 'No se pudo abrir la página de ayuda';

  @override
  String get weakPasswordError =>
      'La contraseña proporcionada es demasiado débil.';

  @override
  String get emailAlreadyInUseError =>
      'Ya existe una cuenta con este correo electrónico.';

  @override
  String get invalidEmailError =>
      'La dirección de correo electrónico no es válida.';

  @override
  String get userDisabledError => 'Este usuario ha sido deshabilitado.';

  @override
  String get wrongPasswordError => 'Contraseña incorrecta para este usuario.';

  @override
  String get undefinedError => 'Ha ocurrido un error indefinido.';

  @override
  String get error => 'Error';

  @override
  String get aggregateItems => 'Agregar artículos';

  @override
  String get addNewEmptyItem => 'Agregar nuevo artículo vacío';

  @override
  String get selectBuyCoffeeOption => 'Seleccionar opción de compra de café';

  @override
  String get selectSellCoffeeOption => 'Seleccionar opción de venta de café';

  @override
  String get deviceToCloud => 'Dispositivo a la nube';

  @override
  String get deviceToDevice => 'Dispositivo a dispositivo';

  @override
  String get ciatFirstSale => 'Primera venta CIAT';

  @override
  String get buyCoffeeDeviceToDevice =>
      'Comprar café (dispositivo a dispositivo)';

  @override
  String get scanSelectFutureContainer =>
      'Escanear/Seleccionar contenedor futuro';

  @override
  String get scanContainerInstructions =>
      'Use código QR/NFC o seleccione manualmente para especificar dónde se almacenará el café.';

  @override
  String get presentInfoToSeller => 'Presentar información al vendedor';

  @override
  String get presentInfoToSellerInstructions =>
      'Muestre el código QR o etiqueta NFC al vendedor para iniciar la transacción.';

  @override
  String get receiveDataFromSeller => 'Recibir datos del vendedor';

  @override
  String get receiveDataFromSellerInstructions =>
      'Escanee el código QR o etiqueta NFC del dispositivo del vendedor para completar la transacción.';

  @override
  String get present => 'PRESENTAR';

  @override
  String get receive => 'RECIBIR';

  @override
  String get back => 'ATRÁS';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get buyCoffeeCiatFirstSale => 'Comprar café (Primera venta CIAT)';

  @override
  String get scanSellerTag => 'Escanear etiqueta proporcionada por el vendedor';

  @override
  String get scanSellerTagInstructions =>
      'Use el código QR o NFC del vendedor para especificar el café que va a comprar.';

  @override
  String get enterCoffeeInfo => 'Ingresar información del café';

  @override
  String get enterCoffeeInfoInstructions =>
      'Proporcione detalles sobre el café que se está comprando.';

  @override
  String get scanReceivingContainer =>
      'Escanear etiqueta del contenedor receptor (saco, almacén, edificio, camión...)';

  @override
  String get scanReceivingContainerInstructions =>
      'Especifique dónde se transferirá el café.';

  @override
  String get coffeeInformation => 'Información del Café';

  @override
  String get countryOfOrigin => 'País de origen';

  @override
  String get selectCountry => 'Seleccionar país';

  @override
  String get selectSpecies => 'Seleccionar especie';

  @override
  String get enterQuantity => 'Ingresar cantidad';

  @override
  String get start => '¡INICIAR!';

  @override
  String get scan => '¡ESCANEAR!';

  @override
  String get species => 'Especie';

  @override
  String get processingState => 'Estado de procesamiento';

  @override
  String get qualityReductionCriteria => 'Criterios de reducción de calidad';

  @override
  String get sellCoffeeDeviceToDevice =>
      'Vender café (dispositivo a dispositivo)';

  @override
  String get scanBuyerInfo =>
      'Escanear información proporcionada por el comprador';

  @override
  String get scanBuyerInfoInstructions =>
      'Use la cámara del smartphone o NFC para leer la información inicial del comprador';

  @override
  String get presentInfoToBuyer =>
      'Presentar información al comprador para finalizar la venta';

  @override
  String get presentInfoToBuyerInstructions =>
      'Especifique dónde se transfiere el café.';

  @override
  String get selectFromDatabase => 'Seleccionar de la base de datos';

  @override
  String get notSynced => 'No sincronizado con la nube';

  @override
  String get synced => 'Sincronizado con la nube';

  @override
  String get inbox => 'Bandeja de entrada';

  @override
  String get sendFeedback => 'Enviar comentarios';

  @override
  String get fillInReminder =>
      'Por favor complete todos los campos correctamente';

  @override
  String get manual => 'Entrada manual';

  @override
  String get selectCountryFirst => '¡Por favor, seleccione primero un país!';

  @override
  String get inputOfAdditionalInformation =>
      '¡Es obligatorio ingresar información adicional!';

  @override
  String get provideValidContainer =>
      'Por favor proporcione una etiqueta válida del contenedor receptor.';

  @override
  String get buttonNext => 'SIGUIENTE';

  @override
  String get buttonScan => '¡ESCANEAR!';

  @override
  String get buttonStart => '¡INICIAR!';

  @override
  String get buttonBack => 'ATRÁS';

  @override
  String get locationPermissionsDenied =>
      'Los permisos de ubicación están denegados';

  @override
  String get locationPermissionsPermanentlyDenied =>
      'Los permisos de ubicación están denegados permanentemente';

  @override
  String get errorSyncToCloud => 'Error al sincronizar datos con la nube';

  @override
  String get errorBadRequest => 'Error del servidor: Solicitud incorrecta';

  @override
  String get errorMergeConflict =>
      'Error del servidor: Conflicto de fusión - Los datos existen en diferentes versiones';

  @override
  String get errorServiceUnavailable =>
      'Error del servidor: Servicio no disponible';

  @override
  String get errorUnauthorized => 'Error del servidor: No autorizado';

  @override
  String get errorForbidden => 'Error del servidor: Prohibido';

  @override
  String get errorNotFound => 'Error del servidor: No encontrado';

  @override
  String get errorInternalServerError =>
      'Error del servidor: Error interno del servidor';

  @override
  String get errorGatewayTimeout =>
      'Error del servidor: Tiempo de espera en la puerta de enlace';

  @override
  String get errorUnknown => 'Error desconocido';

  @override
  String get errorNoCloudConnectionProperties =>
      'No se encontraron propiedades de conexión a la nube';

  @override
  String get syncToCloudSuccessful => 'Sincronización con la nube exitosa';

  @override
  String get testModeActive => 'Modo de prueba activo';

  @override
  String get dataMode => 'Modo de datos';

  @override
  String get testMode => 'Modo de prueba';

  @override
  String get realMode => 'Modo de producción';

  @override
  String get nologoutpossible =>
      'Cerrar sesión solo es posible cuando está conectado a internet';

  @override
  String get manuallySyncingWith => 'Sincronizando manualmente con';

  @override
  String get syncingWith => 'Sincronizando con';

  @override
  String get syncCheckingLocalData => 'Comprobando datos locales';

  @override
  String get syncInProgress => 'Sincronización en curso...';

  @override
  String get newKeypairNeeded =>
      'No se encontró clave privada - generando nuevo par de claves...';

  @override
  String get failedToInitializeKeyManagement =>
      'ADVERTENCIA: ¡Error al inicializar la gestión de claves!';

  @override
  String get newUserProfileNeeded =>
      'Perfil de usuario no encontrado en la base de datos local - creando uno nuevo...';

  @override
  String get coffeeIsBought => 'El café se compra';

  @override
  String get coffeeIsSold => 'El café se vende';

  @override
  String get generatingItem => 'Generando artículo...';

  @override
  String get processing => 'Procesando datos...';

  @override
  String get setItemName => 'Establecer nombre';

  @override
  String get unnamedObject => 'Objeto sin nombre';

  @override
  String get capacity => 'Capacidad';

  @override
  String get freeCapacity => 'Capacidad libre';

  @override
  String get selectContainerForItems =>
      'Seleccionar contenedor\npara los artículos';

  @override
  String get selectContainer => 'Seleccionar contenedor';

  @override
  String get enterUIDhere => 'Ingrese el UID aquí';

  @override
  String get excelFileDownloaded => 'Archivo Excel descargado';

  @override
  String get excelFileSavedAt => 'Archivo Excel guardado en';

  @override
  String get failedToGenerateExcelFile => 'Error al generar el archivo Excel';

  @override
  String get downloadGeoJSON => 'Descargar GeoJSON';

  @override
  String get downloadKML => 'Descargar KML';

  @override
  String get copyGeoId => 'Copiar Geo ID';

  @override
  String get fieldCoordinatesDownloaded => 'Coordenadas del campo descargadas';

  @override
  String get noCoordinatesAvailable =>
      'No hay coordenadas disponibles para este campo';

  @override
  String get editEntry => 'Editar';

  @override
  String get editFarmerTitle => 'Editar agricultor';

  @override
  String get editFarmTitle => 'Editar finca';

  @override
  String get changesSaved => 'Cambios guardados exitosamente';

  @override
  String get editWindowExpired => 'Ventana de edición expirada (24 h)';

  @override
  String within24hEdit(int hours) {
    return 'Editable por $hours horas más';
  }

  @override
  String get exportUsersCsv => 'Exportar como CSV';

  @override
  String get noUsersToExport => 'No hay usuarios para exportar';

  @override
  String usersExportedCsv(int count) {
    return '$count usuarios exportados';
  }

  @override
  String get errorExportingUsers => 'Error al exportar usuarios';

  @override
  String get exportToExcel => 'Exportar a Excel';

  @override
  String get resetPasswordEmailSent =>
      'Se ha enviado un correo electrónico para restablecer la contraseña';

  @override
  String get forgotPasswordQuestion => '¿Olvidaste tu contraseña?';

  @override
  String get weightEquivalentGreenBeanKg => 'Peso equivalente de oro (kg)';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get pleaseEnterEmailAndPassword =>
      'Por favor, introduce el correo electrónico y la contraseña';

  @override
  String get loggingIn => 'Iniciando sesión...';

  @override
  String get loginFailed => 'Error al iniciar sesión';

  @override
  String get gettingAuthorityToken => 'Obteniendo token de autoridad...';

  @override
  String get fieldRegistry => 'Registro de Campos';

  @override
  String get fieldRegistryTitle => 'Campos Registrados';

  @override
  String get fieldName => 'Nombre de la Parcela';

  @override
  String get geoId => 'ID Geográfico';

  @override
  String get area => 'Área';

  @override
  String get registerNewFields => 'Registrar Nuevos Campos';

  @override
  String get uploadCsv => 'Subir CSV';

  @override
  String get fastUpload => 'Carga Rápida';

  @override
  String get fastUploadTitle => 'Carga Rápida – Registro Masivo de Campos';

  @override
  String get fastUploadCsvSection => 'Archivo CSV / Excel';

  @override
  String get fastUploadPickCsv => 'Seleccionar archivo CSV / Excel';

  @override
  String get fastUploadActionSection => 'Acción';

  @override
  String get fastUploadProcess => 'Procesar y Subir';

  @override
  String get fastUploadProcessing => 'Procesando…';

  @override
  String get fastUploadReset => 'Restablecer';

  @override
  String get fastUploadFormatHint => 'Formatos admitidos';

  @override
  String fastUploadSaveGeoIds(int count) {
    return 'Guardar GeoIDs ($count)';
  }

  @override
  String get fastUploadDryRun => 'Vista previa Dry-Run';

  @override
  String get fastUploadPersisting => 'Persistiendo…';

  @override
  String get fastUploadPersistenceComplete => 'Persistencia completada';

  @override
  String fastUploadPersistToDb(int count) {
    return 'Persistir en BD ($count)';
  }

  @override
  String get fastUploadFormatHintBody =>
      'Columnas CSV:\nname, dni, polygon\n\nFormato polígono:\n[-88.36,14.79];\n[-88.37,14.79];...\n\nColumnas XLSX:\nsite, lat, lon, GeoID,\nassignedPersonName,\nMunicipality, Community,\nIntermediary, Buyer,\nproductiveCoffeeArea\nLastHarvestInHectares\n\nXLSX genera un pseudo-\npolígono desde centroide\n+ área.';

  @override
  String get fuLogOpeningFilePicker => 'Abriendo selector de archivos…';

  @override
  String get fuLogCancelled => 'Cancelado – ningún archivo seleccionado.';

  @override
  String fuLogFileSelected(String name, String size) {
    return 'Archivo: $name  ($size)';
  }

  @override
  String get fuLogWebPlatform =>
      'Plataforma web detectada – leyendo via stream…';

  @override
  String fuLogBytesReceived(String size) {
    return '$size bytes recibidos';
  }

  @override
  String get fuLogNativePlatform =>
      'Plataforma nativa detectada – leyendo via archivo…';

  @override
  String fuLogBytesRead(String size) {
    return '$size bytes leídos';
  }

  @override
  String get fuLogCsvLoaded => 'CSV cargado exitosamente';

  @override
  String fuLogTotalLines(int count) {
    return 'Total líneas : $count';
  }

  @override
  String fuLogTotalChars(int count) {
    return 'Total caracteres: $count';
  }

  @override
  String get fuLogFirst120 => 'Primeros 120 caracteres:';

  @override
  String get fuLogCsvReady =>
      'CSV listo. Haga clic en \\\"Procesar y Subir\\\".';

  @override
  String fuLogFileLoadError(String error) {
    return 'ERROR al cargar archivo: $error';
  }

  @override
  String get fuLogNoCsvLoaded =>
      'No hay CSV cargado – seleccione un archivo primero.';

  @override
  String get fuLogUploadStarted => 'Carga rápida iniciada';

  @override
  String get fuLogStep1 => 'PASO 1: PARSEAR CSV';

  @override
  String get fuLogNoPolygons =>
      'No se encontraron polígonos válidos – abortando.';

  @override
  String fuLogPolygonsExtracted(int count) {
    return '$count polígono(s) extraídos exitosamente';
  }

  @override
  String fuLogFieldNamesCached(int count) {
    return 'Nombres de campos guardados (para correlación): $count';
  }

  @override
  String get fuLogStep2 => 'PASO 2: CREAR GEOJSON';

  @override
  String get fuLogFeatureCollectionCreated => 'FeatureCollection creada';

  @override
  String fuLogFeatures(int count) {
    return 'Features : $count';
  }

  @override
  String fuLogSize(String size) {
    return 'Tamaño   : $size';
  }

  @override
  String fuLogFeature0Points(int count) {
    return 'Feature 0: $count puntos de coordenadas';
  }

  @override
  String get fuLogStep3 => 'PASO 3: AUTENTICACIÓN';

  @override
  String get fuLogCredentialsMissing =>
      '¡Faltan credenciales de API en el archivo .env!';

  @override
  String fuLogCredentialsNeeded(String key) {
    return 'Requerido: $key';
  }

  @override
  String fuLogEmail(String email) {
    return 'E-mail: $email';
  }

  @override
  String get fuLogConnecting => 'Conectando con AgStack User Registry…';

  @override
  String get fuLogServiceInitialized => 'Servicio inicializado';

  @override
  String get fuLogLoginFailed => 'Login fallido – verifique las credenciales.';

  @override
  String get fuLogLoginSuccess => 'Login exitoso';

  @override
  String fuLogTokenPreview(String preview) {
    return 'Token Bearer (primeros 20 chars): $preview…';
  }

  @override
  String get fuLogStep4 => 'PASO 4: SUBIDA (MULTIPART)';

  @override
  String get fuLogSendingMultipart => 'Enviando multipart/form-data…';

  @override
  String fuLogPolygonCount(int count) {
    return 'Polígonos : $count';
  }

  @override
  String fuLogTimeout(String label, int seconds, int count) {
    return 'Timeout  : $label  (${seconds}s = $count × 2s + 60s buffer)';
  }

  @override
  String get fuLogWaitingForServer => 'Esperando respuesta del servidor…';

  @override
  String get fuLogStep5 => 'PASO 5: RESPUESTA DEL SERVIDOR';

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
    return 'Tamaño respuesta: $size';
  }

  @override
  String fuLogUploadSuccess(int code) {
    return 'Subida exitosa (HTTP $code)';
  }

  @override
  String fuLogServerError(int code) {
    return 'Error de servidor (HTTP $code)';
  }

  @override
  String get fuLogLoggedOut => 'Sesión cerrada del User Registry';

  @override
  String get fuLogLogoutFailed => 'Logout fallido (ignorado)';

  @override
  String fuLogException(String error) {
    return 'EXCEPCIÓN: $error';
  }

  @override
  String get fuLogProcessDone => 'Proceso completado';

  @override
  String fuLogSavingGeoIds(int count, String filename) {
    return 'Guardando $count GeoIDs como \\\"$filename\\\"…';
  }

  @override
  String fuLogGeoIdsSaved(String filename) {
    return 'Archivo guardado/descargado: $filename';
  }

  @override
  String fuLogSaveError(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get fuLogRawPreview => 'RESPUESTA JSON (VISTA PREVIA RAW)';

  @override
  String get fuLogDetailedAnalysis => 'ANÁLISIS DETALLADO DE RESULTADOS';

  @override
  String get fuLogNotJsonObject =>
      'La respuesta no es un objeto JSON – vista raw:';

  @override
  String fuLogServerMessage(String msg) {
    return 'Mensaje del servidor: $msg';
  }

  @override
  String get fuLogNoResultsArray =>
      'No hay array \\\"results\\\" en la respuesta.';

  @override
  String get fuLogFullResponse => 'Respuesta completa (formateada):';

  @override
  String fuLogTotalResults(int count) {
    return 'Resultados totales: $count';
  }

  @override
  String fuLogEntryNotObject(int index, String value) {
    return 'Entrada $index no es un objeto: $value';
  }

  @override
  String get fuLogStatusNew => '✅ REGISTRADO NUEVO';

  @override
  String get fuLogStatusExisting => 'ℹ️  YA EXISTE';

  @override
  String fuLogStatusError(String status) {
    return '❌ ERROR ($status)';
  }

  @override
  String fuLogGeoIdSource(String id, String src) {
    return 'Geo-ID  : $id  (campo: $src)';
  }

  @override
  String get fuLogGeoIdMissing => 'Geo-ID  : (no disponible)';

  @override
  String fuLogApiMessage(String msg) {
    return 'Mensaje : $msg';
  }

  @override
  String fuLogCoordPoints(int count) {
    return 'Puntos  : $count puntos de coordenadas en polígono';
  }

  @override
  String get fuLogSummary => 'RESUMEN';

  @override
  String fuLogSummaryTotal(int count) {
    return 'Total                   : $count';
  }

  @override
  String fuLogSummaryNew(int count) {
    return '✅ Registrados nuevos    : $count';
  }

  @override
  String fuLogSummaryExisting(int count) {
    return 'ℹ️  Ya existentes         : $count';
  }

  @override
  String fuLogSummaryErrors(int count) {
    return '❌ Errores               : $count';
  }

  @override
  String get fuLogErrorDetails => 'Detalles de errores:';

  @override
  String fuLogGeoIdsReadyForExport(int count) {
    return '$count GeoIDs listos para exportar';
  }

  @override
  String get fuLogClickSaveButton =>
      '→ Clic en botón \\\"Guardar GeoIDs\\\" en el panel izquierdo';

  @override
  String fuLogParseError(String error) {
    return 'Error analizando respuesta: $error';
  }

  @override
  String get fuLogRawText => 'Texto crudo de la respuesta:';

  @override
  String fuLogDelimiterDetected(String delimiter, int semicolons, int commas) {
    return 'Delimitador detectado: \\\"$delimiter\\\" ($semicolons punto y coma vs. $commas comas fuera de comillas)';
  }

  @override
  String get fuLogEolWindows => 'Fin de línea: Windows (\\r\\n)';

  @override
  String get fuLogEolMac => 'Fin de línea: Mac OS Classic (\\r)';

  @override
  String get fuLogEolUnix => 'Fin de línea: Unix/macOS (\\n)';

  @override
  String fuLogParsedRows(int count) {
    return 'Filas parseadas: $count (incl. encabezado)';
  }

  @override
  String get fuLogNoCsvDataRows => 'El CSV no contiene filas de datos';

  @override
  String fuLogHeaderColumns(String cols) {
    return 'Columnas de encabezado: $cols';
  }

  @override
  String get fuLogNoPolygonColumn =>
      'No se encontró columna \\\"polygon\\\"/\\\"coordinates\\\"/\\\"koordinaten\\\"';

  @override
  String fuLogAvailableColumns(String cols) {
    return 'Columnas disponibles: $cols';
  }

  @override
  String fuLogPolygonColumn(int index, String name) {
    return 'Columna polígono  : índice $index (nombre: \\\"$name\\\")';
  }

  @override
  String fuLogNameColumn(int index, String name) {
    return 'Columna nombre    : índice $index (nombre: \\\"$name\\\")';
  }

  @override
  String get fuLogNoNameColumn =>
      'Columna nombre    : no encontrada – se usará nombre generado';

  @override
  String fuLogRowTooShort(int row, int count, int need) {
    return 'Fila $row: solo $count columnas (necesita > $need) → omitida';
  }

  @override
  String fuLogEmptyCoords(int row, String name) {
    return 'Fila $row \\\"$name\\\": celda de coordenadas vacía → omitida';
  }

  @override
  String fuLogTooFewPoints(int row, String name) {
    return 'Fila $row \\\"$name\\\": menos de 4 puntos de polígono → omitida';
  }

  @override
  String fuLogRowParsed(int row, String name, int count) {
    return '✔ Fila $row  \\\"$name\\\"  →  $count puntos';
  }

  @override
  String fuLogSkipped(int count) {
    return '$count fila(s) omitidas';
  }

  @override
  String fuLogParseSummary(int features, int skipped) {
    return 'Parseados exitosamente: $features features, omitidos: $skipped';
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
    return 'PERSISTENCIA EN BASE DE DATOS ($count campos)';
  }

  @override
  String get fuLogPersistSubtitle =>
      'Ejecutándose en segundo plano – resultados siendo guardados en BD';

  @override
  String fuLogDryRunHeader(int count) {
    return '🔍 VISTA PREVIA DRY-RUN ($count campos) – SIN CAMBIOS EN BD';
  }

  @override
  String get fuLogDryRunSubtitle =>
      'Muestra qué se persistiría. Sin interacción con la base de datos.';

  @override
  String get fuLogDryRunWouldCreate =>
      '   🔍 [DRY-RUN] Crearía via generateDigitalSibling';

  @override
  String fuLogDryRunName(String name) {
    return '      Nombre      : $name';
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
    return '      Coordenadas : $count puntos (primero: $first)';
  }

  @override
  String fuLogDryRunQuerying(String geoId) {
    return '   🔍 [DRY-RUN] Consultando Firebase para GeoID: $geoId';
  }

  @override
  String get fuLogDryRunNotFound =>
      '      Resultado BD: ⚠️  No se encontró entrada';

  @override
  String get fuLogDryRunWouldCreateNew =>
      '      Acción      : → crearía via generateDigitalSibling';

  @override
  String get fuLogDryRunFound => '      Resultado BD: ✅ Entrada encontrada';

  @override
  String fuLogDryRunDbName(String name) {
    return '      Nombre BD   : $name';
  }

  @override
  String fuLogDryRunFlags(String b, String d, String o) {
    return '      hasBoundaries: $b  |  hasStartDate: $d  |  hasOwner: $o';
  }

  @override
  String get fuLogDryRunNoChange =>
      '      Acción      : ℹ️  No se necesitan cambios';

  @override
  String fuLogDryRunActions(String actions) {
    return '      Acción      : → $actions';
  }

  @override
  String fuLogDryRunAddOwner(String uid) {
    return 'Agregar owner ($uid)';
  }

  @override
  String get fuLogDryRunSetBoundaries => 'Establecer boundaries';

  @override
  String get fuLogDryRunSetStartDate => 'Establecer existenceStarts';

  @override
  String fuLogDryRunSetName(String name) {
    return 'Nombre → $name';
  }

  @override
  String fuLogPersistedNew(String geoId) {
    return '   ✅ Creado  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedUpdated(String geoId) {
    return '   ✅ Actualizado  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedAlreadyFull(String geoId) {
    return '   ℹ️  Ya completo  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistedNewFromExisting(String geoId) {
    return '   ✅ Creado (ya registrado en API)  →  GeoID: $geoId';
  }

  @override
  String fuLogPersistError(String error) {
    return '   ❌ Error: $error';
  }

  @override
  String get fuLogPersistDone => 'PERSISTENCIA COMPLETADA';

  @override
  String fuLogPersistSummaryNew(int count) {
    return '   ✅ Creados      : $count';
  }

  @override
  String fuLogPersistSummaryUpdated(int count) {
    return '   ✅ Actualizados : $count';
  }

  @override
  String get fuLogDryRunDone => 'DRY-RUN COMPLETADO – nada fue escrito';

  @override
  String fuLogDryRunSummaryNew(int count) {
    return '   🔍 Crearía   : $count';
  }

  @override
  String fuLogDryRunSummaryUpdated(int count) {
    return '   🔍 Actualizaría: $count';
  }

  @override
  String fuLogPersistSummaryErrors(int count) {
    return '   ❌ Errores      : $count';
  }

  @override
  String get selectCsvFile => 'Seleccionar Archivo CSV';

  @override
  String get csvUploadSuccess => 'CSV subido exitosamente';

  @override
  String get csvUploadError => 'Error al subir CSV';

  @override
  String get registering => 'Registrando...';

  @override
  String get registrationComplete => 'Registro completo';

  @override
  String get registrationError => 'Error de registro';

  @override
  String get fieldAlreadyExists => 'El campo ya existe';

  @override
  String get noFieldsRegistered => 'No hay campos registrados';

  @override
  String get csvFormatInfo => 'Formato CSV: Nombre, Descripción, Coordenadas';

  @override
  String get invalidCsvFormat => 'Formato CSV inválido';

  @override
  String get fieldRegisteredSuccessfully => 'Campo registrado exitosamente';

  @override
  String get progressStep1InitializingServices =>
      'Paso 1: Inicializando servicios...';

  @override
  String get progressStep1UserRegistryLogin =>
      'Paso 1: Inicio de sesión en User Registry...';

  @override
  String get progressStep2RegisteringField =>
      'Paso 2: Registrando campo con Asset Registry...';

  @override
  String get progressStep2FieldRegisteredSuccessfully =>
      'Paso 2: Campo registrado exitosamente, extrayendo GeoID...';

  @override
  String get progressStep2FieldAlreadyExists =>
      'Paso 2: El campo ya existe, extrayendo GeoID...';

  @override
  String progressStep3CheckingCentralDatabase(String geoId) {
    return 'Paso 3: Verificando base de datos central (GeoID: $geoId)...';
  }

  @override
  String get progressStep3FieldNotFoundInCentralDb =>
      'Paso 3: Campo no encontrado en base de datos central - procediendo con registro local...';

  @override
  String get processingCsvFile => 'Procesando archivo CSV...';

  @override
  String get fieldRegistrationInProgress => 'Registro de campo en progreso...';

  @override
  String fieldXOfTotal(String current, String total) {
    return 'Campo $current de $total';
  }

  @override
  String get loadingConnectingCloud =>
      'Conectando a la base de datos en la nube...';

  @override
  String loadingProcessingFields(String count) {
    return '$count campos recibidos, procesando datos...';
  }

  @override
  String loadingFieldDetailsProgress(
      String current, String total, String name) {
    return 'Cargando detalles: $current / $total – $name';
  }

  @override
  String get loadingSortingFields => 'Ordenando campos por fecha...';

  @override
  String currentField(String fieldName) {
    return 'Campo actual: $fieldName';
  }

  @override
  String fieldRegistrationSuccessMessage(String fieldName) {
    return '✅ Campo \"$fieldName\" registrado exitosamente!';
  }

  @override
  String fieldRegistrationErrorMessage(String fieldName, String error) {
    return '❌ Error con \"$fieldName\": $error';
  }

  @override
  String fieldAlreadyExistsGeoIdExtracted(String geoId) {
    return '✅ El campo ya existe - GeoID extraído exitosamente: $geoId';
  }

  @override
  String fieldAlreadyExistsGeoIdFailed(String error) {
    return '⚠️ El campo ya existe - Error al extraer GeoID: $error';
  }

  @override
  String get fieldNameDiscrepancyTitle => 'Discrepancia en el nombre del campo';

  @override
  String fieldNameDiscrepancyMessage(String existingName, String newName) {
    return 'La GeoID ya existe en la base de datos con el nombre \"$existingName\", pero se está subiendo como \"$newName\". ¿Qué nombre se debe usar?';
  }

  @override
  String fieldNameDiscrepancyKeepExisting(String existingName) {
    return 'Mantener existente ($existingName)';
  }

  @override
  String fieldNameDiscrepancyUseNew(String newName) {
    return 'Usar nuevo ($newName)';
  }

  @override
  String get fieldNameDiscrepancyCancel => 'Cancelar importación';

  @override
  String fieldRegistrationNewGeoIdExtracted(String geoId) {
    return '✅ Nuevo campo registrado - GeoID extraído exitosamente: $geoId';
  }

  @override
  String fieldRegistrationNewGeoIdFailed(String error) {
    return '⚠️ Nuevo campo registrado - Error al extraer GeoID: $error';
  }

  @override
  String get csvProcessingComplete => 'Procesamiento de CSV Completado';

  @override
  String get fieldsSuccessfullyRegistered => 'campos registrados exitosamente';

  @override
  String get fieldsAlreadyExisted => 'campos ya existían';

  @override
  String get fieldsWithErrors => 'campos con errores';

  @override
  String get unnamedField => 'Campo Sin Nombre';

  @override
  String get unknown => 'Desconocido';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String daysAgo(String days) {
    return 'hace $days días';
  }

  @override
  String weeksAgo(String weeks, String plural) {
    return 'hace $weeks semana$plural';
  }

  @override
  String monthsAgo(String months, String plural) {
    return 'hace $months mes$plural';
  }

  @override
  String yearsAgo(String years, String plural) {
    return 'hace $years año$plural';
  }

  @override
  String get allFields => 'Todos los Campos';

  @override
  String get registeredToday => 'Registrados Hoy';

  @override
  String get lastWeek => 'Última Semana';

  @override
  String get lastMonth => 'Último Mes';

  @override
  String get lastYear => 'Último Año';

  @override
  String get filterByRegistrationDate => 'Filtrar por fecha de registro';

  @override
  String get registrationErrors => 'Errores de Registro';

  @override
  String get noFieldsForSelectedTimeframe =>
      'No hay campos para el período seleccionado';

  @override
  String get searchFields => 'Buscar campos...';

  @override
  String noFieldsForSearch(String query) {
    return 'No se encontraron campos para \"$query\"';
  }

  @override
  String get loadMore => 'Cargar más';

  @override
  String get loadAll => 'Cargar todo';

  @override
  String get loadAllFieldsTitle => 'Cargar todos los campos';

  @override
  String get loadAllFieldsWarning =>
      'Cargar todos los campos del período seleccionado puede tardar mucho tiempo (varios minutos). ¿Desea continuar?';

  @override
  String registeredOn(String date) {
    return 'Registrado el';
  }

  @override
  String fieldsCountSorted(String count, String total, String totalSingular) {
    String _temp0 = intl.Intl.selectLogic(
      totalSingular,
      {
        '1': 'campo',
        'other': 'campos',
      },
    );
    return '$count de $total $_temp0 (ordenados por fecha)';
  }

  @override
  String csvLineError(String line, String error) {
    return 'Línea $line: $error';
  }

  @override
  String csvLineNameCoordinatesRequired(String line) {
    return 'Línea $line: Nombre y coordenadas son requeridos';
  }

  @override
  String csvLineRegistrationError(String line, String error) {
    return 'Línea $line: Error de registro - $error';
  }

  @override
  String get registeredOnLabel => 'Registrado el';

  @override
  String get specificDateLabel => 'Fecha específica';

  @override
  String get archiveContainer => 'Archivar Contenedor';

  @override
  String get containerSuccessfullyArchived =>
      'El contenedor fue archivado exitosamente.';

  @override
  String get showArchivedContainers =>
      'Mostrar también contenedores archivados';

  @override
  String get archivedContainersVisible =>
      'Los contenedores archivados se muestran';

  @override
  String get archivedContainersHidden =>
      'Los contenedores archivados están ocultos';

  @override
  String get searchContainers => 'Buscar contenedores...';

  @override
  String get sort => 'Ordenar';

  @override
  String get sortByNameAsc => 'Nombre (A-Z)';

  @override
  String get sortByNameDesc => 'Nombre (Z-A)';

  @override
  String get sortByIdAsc => 'ID (ascendente)';

  @override
  String get sortByIdDesc => 'ID (descendente)';

  @override
  String get sortByDateAsc => 'Fecha (más antiguos primero)';

  @override
  String get sortByDateDesc => 'Fecha (más recientes primero)';

  @override
  String noSearchResults(Object searchTerm) {
    return 'No se encontraron contenedores que coincidan con \"$searchTerm\"';
  }

  @override
  String get profileSetup => 'Completar perfil';

  @override
  String get welcomeCompleteProfile => '¡Bienvenido! Completa tu perfil';

  @override
  String get profileSetupDescription =>
      'Por favor proporciona información adicional para completar tu perfil.';

  @override
  String get profilePicture => 'Foto de perfil';

  @override
  String get tapToAddPhoto => 'Toca aquí para agregar una foto';

  @override
  String get personalInformation => 'Información personal';

  @override
  String get firstName => 'Nombre';

  @override
  String get lastName => 'Apellido';

  @override
  String get nationality => 'Nacionalidad';

  @override
  String get role => 'Rol';

  @override
  String get pleaseEnterFirstName => 'Por favor ingresa tu nombre';

  @override
  String get pleaseEnterLastName => 'Por favor ingresa tu apellido';

  @override
  String get pleaseSelectRole => 'Por favor selecciona un rol';

  @override
  String get saving => 'Guardando...';

  @override
  String get completeProfile => 'Completar perfil';

  @override
  String get skipForNow => 'Omitir por ahora';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get userProfile => 'Perfil de usuario';

  @override
  String get viewAndEditProfile => 'Ver y editar perfil';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get roleAndLocation => 'Rol y ubicación';

  @override
  String get notSpecified => 'No especificado';

  @override
  String get yourAssignedRole => 'Tu rol asignado';

  @override
  String get roleRequestedWaitingApproval =>
      'Rol solicitado - esperando aprobación del administrador';

  @override
  String get rolesLoading => 'Cargando roles...';

  @override
  String get requestDesiredRole => 'Solicitar rol deseado';

  @override
  String get roleRequestMustBeApproved =>
      'Su solicitud de rol debe ser aprobada por un administrador';

  @override
  String get cropImage => 'Recortar imagen';

  @override
  String get selectImageSource => 'Seleccionar fuente de imagen';

  @override
  String get fromCamera => 'Cámara';

  @override
  String get fromGallery => 'Galería';

  @override
  String get imageUploadError =>
      'Error al subir la imagen. Por favor, inténtalo de nuevo.';

  @override
  String get uploadingFile => 'Subiendo archivo...';

  @override
  String uploadProgress(String progress) {
    return '$progress% subido';
  }

  @override
  String get uploadSuccess => 'Subida exitosa';

  @override
  String get uploadFailed => 'Subida fallida. Por favor, inténtalo de nuevo.';

  @override
  String get uploadCanceled => 'Subida cancelada';

  @override
  String imageProcessingError(String error) {
    return 'Error al procesar la imagen: $error';
  }

  @override
  String get pleaseSelectCountry => 'Por favor, selecciona tu país.';

  @override
  String profileSaveError(String error) {
    return 'Error al guardar el perfil: $error';
  }

  @override
  String get plotRegistrationNotPossible =>
      'El registro de la parcela no es posible';

  @override
  String get deviceHasNoGps =>
      'Este dispositivo no tiene GPS, utiliza otro dispositivo';

  @override
  String get gpsDisabledMessage =>
      'Por favor, activa el GPS y permite que este dispositivo acceda a los datos de GPS';

  @override
  String get enableGpsButton => 'Activar GPS y permisos';

  @override
  String get openSettingsButton => 'Abrir configuración';

  @override
  String get registerFarmFarmer => 'Registrar Finca/Agricultor';

  @override
  String get registerFarm => 'Registrar Finca';

  @override
  String get registerAdditionalFarm => 'Registrar finca adicional';

  @override
  String get registerFarmer => 'Registrar Agricultor';

  @override
  String get registerField => 'Registrar Parcela';

  @override
  String get addFarmToFarmer => 'Agregar finca';

  @override
  String get addFieldToFarm => 'Agregar parcela';

  @override
  String get recordFieldBoundary => 'Grabar Límites de Parcela';

  @override
  String get fieldMustBeLinkedToFarm =>
      'El campo debe estar vinculado a una finca';

  @override
  String get noFarmsRegisteredYet => 'Aún no hay fincas registradas';

  @override
  String get startRecording => 'Iniciar Grabación';

  @override
  String get stopRecording => 'Detener Grabación';

  @override
  String get addPoint => 'Agregar Punto';

  @override
  String pointsRecorded(int count) {
    return '$count puntos grabados';
  }

  @override
  String estimatedArea(String area) {
    return 'Área estimada: $area ha';
  }

  @override
  String get qcPending => 'Pendiente de Aprobación';

  @override
  String get qcApproved => 'Aprobado';

  @override
  String get qcRejected => 'Rechazado';

  @override
  String get approveRegistration => 'Aprobar';

  @override
  String get rejectRegistration => 'Rechazar';

  @override
  String get reviewRegistration => 'Revisar Registro';

  @override
  String get reviewPendingRegistrations => 'Revisar Registros Pendientes';

  @override
  String get farmerDetails => 'Detalles del Agricultor';

  @override
  String get farmDetails => 'Detalles de la Finca';

  @override
  String get fieldDetails => 'Detalles de la Parcela';

  @override
  String get nationalID => 'Cédula de Identidad';

  @override
  String get phoneNumber => 'Número de Teléfono';

  @override
  String get fieldArea => 'Área de Parcela (ha)';

  @override
  String get polygonNotClosed => 'El polígono no está cerrado';

  @override
  String get minimumPointsRequired => 'Se requieren al menos 3 puntos';

  @override
  String get farmerInformation => 'Información del Agricultor';

  @override
  String get farmInformation => 'Información de la Finca';

  @override
  String get fieldInformation => 'Información de la Parcela';

  @override
  String get reviewAllData => 'Revisar Todos los Datos';

  @override
  String get farmName => 'Nombre de la Finca';

  @override
  String get farmNameRequired => 'El nombre de la finca es obligatorio';

  @override
  String get farmAddress => 'Dirección de la Finca';

  @override
  String get addAnotherField => 'Agregar Otra Parcela';

  @override
  String get completeRegistration => 'Completar Registro';

  @override
  String get registrationSuccessful => 'Registro exitoso';

  @override
  String get registrationFailed => 'Registro fallido';

  @override
  String get gpsRequired => 'El GPS debe estar activado para el registro';

  @override
  String get pleaseEnableGps => 'Por favor activa el GPS para continuar';

  @override
  String get waitingForGps => 'Esperando señal GPS...';

  @override
  String get recordingInProgress => 'Grabación en progreso...';

  @override
  String get statusSavingFarmer =>
      'Guardando datos del agricultor localmente...';

  @override
  String get statusSavingFarm => 'Guardando datos de la finca localmente...';

  @override
  String get statusSigningFarmer =>
      'Firmando y sincronizando registro del agricultor...';

  @override
  String get statusSigningFarm =>
      'Firmando y sincronizando registro de la finca...';

  @override
  String get statusSigningImage =>
      'Firmando y sincronizando registro de imagen...';

  @override
  String statusUploadingPhoto(String photoName) {
    return 'Subiendo foto: $photoName';
  }

  @override
  String get statusSyncingCloud => 'Sincronizando con la nube...';

  @override
  String get statusSaved => 'Guardado localmente.';

  @override
  String get cancelRegistration => '¿Salir del Registro?';

  @override
  String get cancelRegistrationMessage => '¿Desea salir del registro de campo?';

  @override
  String get continueRegistration => 'Continuar';

  @override
  String get saveAndExit => 'Guardar y Salir';

  @override
  String get discardData => 'Descartar';

  @override
  String get tapToAddPoint => 'Presiona el botón o camina para agregar puntos';

  @override
  String minimumDistanceWarning(int meters) {
    return 'Punto demasiado cerca del punto anterior (mín ${meters}m)';
  }

  @override
  String get clearPolygon => 'Borrar Polígono';

  @override
  String get undoLastPoint => 'Deshacer Último Punto';

  @override
  String get deletePoint => '¿Eliminar Punto?';

  @override
  String deletePointConfirmation(int index) {
    return '¿Eliminar punto $index del polígono?';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String get recordedPoints => 'Puntos Registrados:';

  @override
  String get current => 'Actual';

  @override
  String get accuracy => 'Precisión';

  @override
  String get closeAutomatically => '¿Cerrar automáticamente?';

  @override
  String get cityName => 'Aldea/Comunidad';

  @override
  String get municipalityName => 'Municipio';

  @override
  String get stateName => 'Estado/Departamento';

  @override
  String get noPendingRegistrations => 'No hay registros pendientes';

  @override
  String get registrationApproved => 'Registro aprobado';

  @override
  String get registrationRejected => 'Registro rechazado';

  @override
  String get rejectionReason => 'Motivo del Rechazo';

  @override
  String get approvalNotes => 'Notas de Aprobación';

  @override
  String assetRegistryRegistrationFailed(String error) {
    return 'El registro inicial en Asset Registry falló al llamar a la API: $error';
  }

  @override
  String get assetRegistryWillBeAttempted =>
      'Nota: Esta parcela será registrada en el Asset Registry para obtener un GeoID.';

  @override
  String fieldsCount(int count) {
    return '$count parcela(s)';
  }

  @override
  String get registeredBy => 'Registrado por';

  @override
  String get registrationDate => 'Fecha de Registro';

  @override
  String pendingCount(int count) {
    return '$count pendiente(s)';
  }

  @override
  String get todaysRegistrations => 'Registros de Hoy';

  @override
  String get registrarDashboard => 'Panel de Registro';

  @override
  String get welcome => 'Bienvenido';

  @override
  String get quickActions => 'Acciones Rápidas';

  @override
  String get todaysStatistics => 'Estadísticas de Hoy';

  @override
  String get registered => 'Registrado';

  @override
  String get verified => 'Verificado';

  @override
  String get pending => 'Pendiente';

  @override
  String get continueOrStartNew => '¿Continuar o empezar nuevo?';

  @override
  String get unfinishedFieldRecordings =>
      'Hay grabaciones de campo sin terminar:';

  @override
  String get points => 'puntos';

  @override
  String get startNewField => 'Comenzar nuevo campo';

  @override
  String get pinchToZoom => 'Pellizca para zoom, mantén presionado para editar';

  @override
  String get point => 'Punto';

  @override
  String get optionalNotes =>
      'Notas opcionales (p. ej., documentos verificados, evaluación de calidad)';

  @override
  String get pleaseProvideReason =>
      'Por favor proporcione una razón para el rechazo';

  @override
  String get objectNotFound => 'Objeto no encontrado';

  @override
  String get invalidObjectData => 'Datos de objeto inválidos';

  @override
  String get errorLoadingDetails => 'Error al cargar detalles';

  @override
  String get tapToEnlarge => 'Toque para ampliar';

  @override
  String get tapToEnlargeMap => 'Toque para ampliar el mapa';

  @override
  String get nationalIDPhoto => 'Foto de Identificación Nacional';

  @override
  String get errorLoadingImage => 'Error al cargar la imagen';

  @override
  String get unnamed => 'Sin nombre';

  @override
  String get mapView => 'Vista de Mapa';

  @override
  String get mapTypeLabel => 'Tipo de Mapa';

  @override
  String get mapTypeNormal => 'Estándar';

  @override
  String get mapTypeSatellite => 'Satélite';

  @override
  String get mapTypeHybrid => 'Híbrido';

  @override
  String get mapTypeTerrain => 'Relieve';

  @override
  String get debugDeleteAllObjects =>
      'DEBUG: Eliminar Todos los Objetos Mostrados';

  @override
  String confirmDeleteAllObjects(int count) {
    return '¿Está seguro de que desea eliminar todos los $count objetos mostrados? ¡Esta acción no se puede deshacer!';
  }

  @override
  String objectsDeleted(int count) {
    return '$count objeto(s) eliminado(s)';
  }

  @override
  String get errorDeleting => 'Error al eliminar';

  @override
  String get uidCopiedToClipboard => 'UID copiado al portapapeles';

  @override
  String get status => 'Estado';

  @override
  String get type => 'Tipo';

  @override
  String get created => 'Creado';

  @override
  String get all => 'Todos';

  @override
  String get farms => 'Fincas';

  @override
  String get farmers => 'Agricultores';

  @override
  String get fields => 'Campos';

  @override
  String get totalArea => 'Área Total';

  @override
  String get owner => 'Propietario';

  @override
  String get country => 'País';

  @override
  String get polygonPoints => 'Puntos del Polígono';

  @override
  String get gpsQualityAverage => 'Calidad GPS (Prom.)';

  @override
  String get gpsQualityRange => 'Calidad GPS (Rango)';

  @override
  String get gpsQualityWarning =>
      'Calidad GPS pobre detectada (precisión >10m)';

  @override
  String get qcShowMapView => 'Mostrar todos los polígonos en un mapa';

  @override
  String get qcShowListView => 'Mostrar lista';

  @override
  String get qcMapNoPolygons =>
      'No hay polígonos de parcelas en la selección actual';

  @override
  String qcMapVisibleCount(int visible, int total) {
    return '$visible de $total polígonos en la vista';
  }

  @override
  String qcMapCapped(int max) {
    return 'Solo se dibujan los $max menos precisos - acerque para ver el resto';
  }

  @override
  String get qcMapFitAll => 'Ajustar todos los polígonos';

  @override
  String get qcMapWorstAccuracy => 'Peor precisión GPS';

  @override
  String get gpsQualityUnknown => 'Sin datos de precisión';

  @override
  String get gpsQualityManual => 'Corregido manualmente';

  @override
  String get qcEditPolygon => 'Editar polígono';

  @override
  String get qcEditPolygonHint =>
      'Arrastre un vértice para moverlo, tóquelo para eliminarlo; toque la superficie o un borde para añadir un vértice ahí.';

  @override
  String get qcEditPolygonUndo => 'Deshacer';

  @override
  String get qcEditPolygonReset => 'Descartar cambios';

  @override
  String qcEditPolygonSummary(int moved, int added, int deleted) {
    return '$moved movidos, $added añadidos, $deleted eliminados';
  }

  @override
  String get qcEditPolygonNoChanges => 'No hay cambios que guardar';

  @override
  String get qcEditPolygonTapTooFar =>
      'Toque más cerca del lindero para añadir un vértice';

  @override
  String get qcEditPolygonSelfIntersect =>
      'Los bordes se cruzan. Revise el polígono: un vértice accidental reduce la superficie en lugar de aumentarla.';

  @override
  String qcEditPolygonAreaBefore(String area) {
    return 'Antes de la corrección: $area ha';
  }

  @override
  String get qcEditPolygonSaveTitle => '¿Guardar el cambio del polígono?';

  @override
  String qcEditPolygonSaveMessage(String area) {
    return 'La parcela corregida abarca $area ha. El cambio queda registrado en el historial del objeto y firmado digitalmente.';
  }

  @override
  String get qcEditPolygonDiscardTitle => '¿Descartar los cambios?';

  @override
  String get qcEditPolygonDiscardMessage =>
      'Las correcciones del polígono no se han guardado y se perderán.';

  @override
  String get qcDeleteCornerTitle => '¿Eliminar el vértice?';

  @override
  String qcDeleteCornerMessage(int index) {
    return 'El vértice $index se eliminará del polígono.';
  }

  @override
  String get qcMinThreeCorners => 'Un polígono necesita al menos tres vértices';

  @override
  String get qcPolygonSaving =>
      'Guardando y firmando el cambio del polígono...';

  @override
  String get qcPolygonSaved => 'Cambio del polígono guardado';

  @override
  String get qcPolygonSaveFailed => 'No se pudo guardar el cambio del polígono';

  @override
  String get gpsQualityLegend => 'Calidad GPS';

  @override
  String get gpsQualityExcellent => 'Excelente';

  @override
  String get gpsQualityGood => 'Buena';

  @override
  String get gpsQualityMedium => 'Media';

  @override
  String get gpsQualityPoor => 'Pobre';

  @override
  String get takeIDPhoto => 'Tomar Foto de Identificación';

  @override
  String get retakeIDPhoto => 'Volver a Tomar Foto de Identificación';

  @override
  String get farmID => 'ID de Finca';

  @override
  String get estimatedCoffeeAreaQuestion => 'Área estimada cultivada con café';

  @override
  String get areaUnit => 'Unidad';

  @override
  String get nationalIDPhotoRequired =>
      'Se requiere foto de identificación nacional';

  @override
  String get idPhotoTaken => 'Foto de identificación tomada exitosamente';

  @override
  String get placeIDCardInFrame =>
      'Coloque la tarjeta de identificación dentro del marco';

  @override
  String get capture => 'Capturar';

  @override
  String get errorLoadingUserData =>
      'Error al cargar datos de usuario. Por favor, cierre sesión y vuelva a iniciar sesión.';

  @override
  String get gpsSignalExcellent => 'Señal GPS: Excelente';

  @override
  String get gpsSignalGood => 'Señal GPS: Buena';

  @override
  String get gpsSignalPoor => 'Señal GPS: Débil';

  @override
  String get viewHistory => 'Ver Historial';

  @override
  String get registrationHistory => 'Historial de Registros';

  @override
  String get noRegistrationsFound => 'No se encontraron registros';

  @override
  String get farm => 'Finca';

  @override
  String get farmer => 'Agricultor';

  @override
  String get field => 'Campo';

  @override
  String get consentFormPhoto => 'Foto del Formulario de Consentimiento';

  @override
  String get dataUsageConsent => 'Consentimiento de Uso de Datos';

  @override
  String get dataUsageConsentDetails =>
      'Por favor, tome una foto del formulario de consentimiento de uso de datos firmado';

  @override
  String get consentFormPhotoRequired =>
      'Se requiere foto del formulario de consentimiento';

  @override
  String get consentPhotoTaken =>
      'Foto del formulario de consentimiento tomada exitosamente';

  @override
  String get takeConsentFormPhoto =>
      'Tomar Foto del Formulario de Consentimiento';

  @override
  String get retakeConsentFormPhoto =>
      'Volver a Tomar Foto del Formulario de Consentimiento';

  @override
  String get consentFormPhoto2 =>
      'Foto del Formulario de Consentimiento 2 (reverso)';

  @override
  String get consentFormPhoto2Optional =>
      'Opcional: Tome una segunda foto (p. ej., reverso del formulario)';

  @override
  String get takeConsentFormPhoto2 => 'Tomar 2da Foto de Consentimiento';

  @override
  String get retakeConsentFormPhoto2 =>
      'Volver a Tomar 2da Foto de Consentimiento';

  @override
  String get consentPhoto2Taken =>
      'Segunda foto de consentimiento tomada exitosamente';

  @override
  String get placeConsentFormInFrame =>
      'Coloque el formulario de consentimiento firmado dentro del marco';

  @override
  String get fieldPhoto => 'Foto del Campo';

  @override
  String get takeFieldPhoto => 'Tomar Foto del Campo';

  @override
  String get retakeFieldPhoto => 'Volver a Tomar Foto del Campo';

  @override
  String get fieldPhotoRequired =>
      'Se requiere una foto del campo para completar el registro';

  @override
  String get fieldPhotoTaken => 'Foto del campo tomada exitosamente';

  @override
  String get photoTaken => 'Foto tomada exitosamente';

  @override
  String get pleasePhotoField =>
      'Por favor, tome una foto del campo antes de completar el registro';

  @override
  String get fieldPhotoNotInPolygon =>
      '¡La foto no fue tomada dentro del campo! Por favor, vuelva a tomar la foto dentro de los límites del campo (tolerancia: 50m).';

  @override
  String get fieldPhotoInvalid => '¡La ubicación de la foto es INVÁLIDA!';

  @override
  String get areaUnitSetting => 'Unidad de área';

  @override
  String get areaUnitSettingSubtitle =>
      'Unidad para mostrar el tamaño del campo';

  @override
  String get unitHectares => 'Hectáreas (ha)';

  @override
  String get unitManzanas => 'Manzanas (mz)';

  @override
  String get unitAcres => 'Acres (ac)';

  @override
  String get areaCompletionOverlayTitle => 'Área calculada del campo';

  @override
  String get tapToSwitchUnit => 'Toque para cambiar unidad';

  @override
  String get polygonPreviewTitle => 'Verificar polígono';

  @override
  String get polygonPreviewDescription =>
      '¿El polígono capturado se ve correcto? Si no, puede rehacer la captura completa.';

  @override
  String get polygonPreviewConfirm => 'Se ve correcto';

  @override
  String get polygonPreviewRedo => 'Volver a capturar';

  @override
  String get noEmail => 'Sin correo electrónico';

  @override
  String get noValidAdminRole => 'No hay un rol de administrador válido';

  @override
  String noPermissionForRole(String role) {
    return 'Sin permiso para gestionar el rol: $role';
  }

  @override
  String get noValidUserRoleFound => 'No se encontró un rol de usuario válido';

  @override
  String noPermissionForCurrentRole(String role) {
    return 'Sin permiso para gestionar el rol actual: $role';
  }

  @override
  String get onlySuperadminCanUpdateEmail =>
      'Solo SUPERADMIN puede agregar direcciones de correo electrónico';

  @override
  String get emailUpdateOnlineOnly =>
      'La actualización de correo solo está disponible en línea';

  @override
  String get addEmailTitle => 'Agregar correo electrónico';

  @override
  String get emailRequired =>
      'La dirección de correo electrónico es obligatoria';

  @override
  String emailSaved(String email) {
    return 'Correo guardado: $email';
  }

  @override
  String uidCopied(String uid) {
    return 'UID copiado: $uid';
  }

  @override
  String errorChangingRole(String error) {
    return 'Error al cambiar el rol: $error';
  }

  @override
  String errorLoadingUser(String error) {
    return 'Error al cargar el usuario: $error';
  }

  @override
  String errorUpdatingEmail(String error) {
    return 'Error al actualizar el correo electrónico: $error';
  }

  @override
  String noPermissionForUserManagementWithRole(String role) {
    return 'Sin permiso para la gestión de usuarios. Su rol: $role';
  }

  @override
  String whispMissingGeoJsonWarning(String fields) {
    return 'Los siguientes campos no tienen un límite GeoJSON válido y se omitirán en el análisis de deforestación. Se marcarán en el PDF: $fields';
  }

  @override
  String get whispNoGeoJsonLabel => 'Sin datos de límites disponibles';

  @override
  String get whispAnalysisInProgress => 'Analizando riesgo de deforestación…';

  @override
  String get ddsGeneratingPdf => 'Generando PDF…';

  @override
  String get copy => 'Copiar';

  @override
  String whispAnalysisError(String error) {
    return 'Error en el análisis de deforestación: $error';
  }

  @override
  String get ihcafeDirectoryTitle => 'Directorio de productores IHCafé';

  @override
  String get ihcafeNotAvailable =>
      'Aún no disponible en este dispositivo. Descarga el archivo de exportación de IHCafé estando en línea (unos 33 MB) e impórtalo aquí. Después podrás buscar y seleccionar productores completamente sin conexión.';

  @override
  String get ihcafeProducersLabel => 'Productores';

  @override
  String get ihcafeDepartamentoLabel => 'Departamento';

  @override
  String get ihcafeProjectLabel => 'Proyecto';

  @override
  String get ihcafeExportedLabel => 'Exportado';

  @override
  String get ihcafeImportedLabel => 'Importado';

  @override
  String get ihcafeStoredSizeLabel => 'Tamaño almacenado';

  @override
  String get ihcafeImportFile => 'Importar archivo';

  @override
  String get ihcafeReplaceFile => 'Reemplazar archivo';

  @override
  String get ihcafeDeleteTitle => '¿Eliminar el directorio IHCafé?';

  @override
  String get ihcafeDeleteBody =>
      'La lista de productores se eliminará de este dispositivo. Deberás importarla de nuevo para seleccionar productores sin conexión.';

  @override
  String get ihcafeMissingTitle => 'Falta el directorio IHCafé';

  @override
  String get ihcafeMissingBody =>
      'La lista de productores aún no se ha importado en este dispositivo. Impórtala una vez estando en línea; después funcionará sin conexión.';

  @override
  String get ihcafeSelectProducerTitle => 'Seleccionar productor de IHCafé';

  @override
  String get ihcafeSelectProducerButton =>
      'Seleccionar productor de la lista IHCafé';

  @override
  String get ihcafeSearchLabel => 'Nombre, identidad o clave';

  @override
  String get ihcafeSearchHint => 'p. ej. JUAN PEREZ o 0719-1993';

  @override
  String get ihcafeOnlyVigente => 'Solo vigente';

  @override
  String get ihcafeTypeToSearch =>
      'Escribe al menos dos caracteres para buscar.';

  @override
  String get ihcafeNoProducerFound => 'No se encontró ningún productor.';

  @override
  String ihcafeProducerCount(int count) {
    return '$count productores';
  }

  @override
  String get ihcafeWhichFincaTitle => '¿Cuál finca?';

  @override
  String ihcafeWhichFincaBody(String name, int count) {
    return '$name tiene $count fincas en IHCafé. Elige la que corresponde a esta farm: su finca_id se guarda en la farm.';
  }

  @override
  String get ihcafeSkip => 'Omitir';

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
  String get ihcafeRemoveLink => 'Quitar el vínculo con el registro de IHCafé';

  @override
  String get syncSectionTitle => 'Sincronización';

  @override
  String get pauseUploads => 'Pausar la subida';

  @override
  String get uploadsPausedHint =>
      'Subida en pausa: los datos se guardan solo localmente';

  @override
  String get uploadsActiveHint => 'Subida activa';

  @override
  String get syncNowButton => 'Sincronizar ahora';

  @override
  String itemsWaitingForUpload(int count) {
    return '$count elemento(s) esperando la subida';
  }

  @override
  String get allItemsSynced => 'Todo sincronizado';

  @override
  String lastSuccessfulSyncLabel(String time) {
    return 'Última sincronización correcta: $time';
  }

  @override
  String get lastSyncNever => 'nunca';

  @override
  String get toolsAndSettings => 'Herramientas y ajustes';

  @override
  String get statusOnline => 'En línea';

  @override
  String get statusOffline => 'Sin conexión';

  @override
  String get gpsNoFix => 'Sin GPS';

  @override
  String get gpsSearching => 'Buscando';

  @override
  String pendingUploadsShort(int count) {
    return '$count pend.';
  }

  @override
  String get syncedShort => 'Al día';

  @override
  String get uploadPausedShort => 'En pausa';

  @override
  String syncResultPushed(int count) {
    return '$count subidos';
  }

  @override
  String get syncResultNothingToDo => 'Nada que subir';

  @override
  String syncResultFailed(int count) {
    return '$count fallidos: se reintentará';
  }

  @override
  String syncResultConflicts(int count) {
    return '$count con conflicto de fusión';
  }

  @override
  String get syncAlreadyRunning => 'Ya hay una sincronización en curso';

  @override
  String syncNextRetry(String time) {
    return 'Próximo intento: $time';
  }

  @override
  String syncLastError(String error) {
    return 'Último error: $error';
  }

  @override
  String get pendingItemsTitle => 'Elementos en espera';

  @override
  String get pendingItemConflict => 'Conflicto de fusión';

  @override
  String get syncPhaseMedia => 'Subiendo fotos';

  @override
  String get syncPhasePush => 'Subiendo datos';

  @override
  String get syncPhasePull => 'Descargando datos';

  @override
  String get photoNotUploadedYet =>
      'Foto aún no subida\n(sigue en el dispositivo del registrador)';

  @override
  String get qcSearchHint => 'Buscar nombre, DNI/ID, lugar o registrador...';

  @override
  String get qcAllRegistrars => 'Todos los registradores';

  @override
  String get qcNoMatches => 'Ninguna solicitud coincide con el filtro';

  @override
  String get sortByRegistrar => 'Registrador (A-Z)';

  @override
  String get sortByType => 'Tipo';

  @override
  String qcResultCount(int count, int total) {
    return '$count de $total mostrados';
  }

  @override
  String get qcDateOrderUnavailable =>
      'Orden de carga: por ahora el servidor no puede ordenar la cola por fecha, así que puede que los registros más recientes no estén arriba.';

  @override
  String qcLoadedOfTotal(int loaded, int total) {
    return '$loaded de $total cargados';
  }

  @override
  String get qcLoadMoreAll => 'Cargar todo lo restante';

  @override
  String get qcLoadingRegistrations => 'Cargando solicitudes pendientes...';

  @override
  String qcLoadingDetails(int done, int total) {
    return 'Cargando fecha y registrador... $done/$total';
  }

  @override
  String get qcRegisteringInAssetRegistry =>
      'Registrando la parcela en el Asset Registry...';

  @override
  String get qcSavingDecision => 'Guardando la decisión y sincronizando...';

  @override
  String get qcUpdatingPhotos => 'Actualizando fotos vinculadas...';

  @override
  String itemsLostForUpload(int count) {
    return '$count elemento(s) no se pueden subir';
  }

  @override
  String get pendingItemLost => 'Copia local perdida';

  @override
  String get checkCloudButton => 'Verificar nube';

  @override
  String checkingCloud(int done, int total) {
    return 'Verificando la nube... $done/$total';
  }

  @override
  String cloudCheckResult(int ok, int missing) {
    return '$ok en la nube, $missing faltan';
  }

  @override
  String cloudCheckAllOk(int count) {
    return 'Las $count entradas están en la nube';
  }

  @override
  String resyncMissing(int count) {
    return 'Reenviar $count faltantes';
  }

  @override
  String get inCloud => 'En la nube';

  @override
  String get notInCloud => 'No está en la nube';

  @override
  String resyncQueued(int count) {
    return '$count método(s) en cola para subir';
  }

  @override
  String get qcOpenReview => 'Abrir revisión';

  @override
  String qcFieldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parcelas por revisar',
      one: '1 parcela por revisar',
      zero: 'ninguna parcela por revisar',
    );
    return '$_temp0';
  }

  @override
  String qcChecklistProgress(int done, int total) {
    return '$done de $total verificaciones';
  }

  @override
  String get qcChecklistIncomplete =>
      'Marque todas las verificaciones para aprobar la finca.';

  @override
  String get qcNoLinkedFarm =>
      'No se encontró una finca vinculada a este registro.';

  @override
  String get qcNotPartOfReview =>
      'Ya decidido - solo como contexto, no forma parte de esta revisión.';

  @override
  String get qcNoPhotoDocumentation =>
      'No hay documentación fotográfica (p. ej. datos importados).';

  @override
  String get qcCheckNationalId =>
      'Documento de identidad verificado: foto presente, legible y coincide con los datos del productor';

  @override
  String get qcCheckConsentForm =>
      'Formulario de consentimiento verificado: foto presente y documento correcto';

  @override
  String get qcCheckConsentForm2 =>
      'Formulario de consentimiento, segunda foto verificada';

  @override
  String get qcCheckFieldPhoto =>
      'Foto de la parcela verificada: presente y corresponde a la parcela';

  @override
  String get qcCheckPolygon => 'Geometría del polígono verificada y aprobada';

  @override
  String get qcCheckPhotoUnavailable =>
      'Foto no disponible - no se puede confirmar';

  @override
  String get fieldRegistryMyFields => 'Mis campos';

  @override
  String get fieldRegistryQcApproved => 'Aprobados en QC';

  @override
  String qcApprovedFieldsTotal(String count) {
    return '$count campos aprobados en QC en total';
  }

  @override
  String get qcApprovedByYouHint => 'Campos que aprobaste en QC';

  @override
  String qcApprovedInAreaTotal(String count, String area) {
    return '$count campos aprobados en QC en tu zona ($area)';
  }

  @override
  String qcApprovedInAreaHint(String area) {
    return 'Campos aprobados en QC en tu zona ($area)';
  }

  @override
  String get qcApprovedPerReviewer =>
      'Aprobados por revisor en el período seleccionado - toca para filtrar';

  @override
  String qcApprovedBy(String name) {
    return 'Aprobado en QC por $name';
  }

  @override
  String get noFarmAssigned => 'Sin finca asignada';

  @override
  String get noFarmerAssigned => 'Sin agricultor asignado';

  @override
  String get loadingFarmAssignments =>
      'Cargando asignaciones de finca y agricultor...';

  @override
  String get trustLabelTitle => 'Confianza y calidad';

  @override
  String get trustLevelHigh => 'Alta';

  @override
  String get trustLevelMedium => 'Media';

  @override
  String get trustLevelLow => 'Baja';

  @override
  String get trustLevelExplanation =>
      'Alta: aprobado en QC, límite medido, GeoID, finca y agricultor. Media: aprobado en QC y con límite, pero falta algo. Baja: no aprobado en QC o sin límite.';

  @override
  String get trustCriterionQcApproved => 'Aprobado en QC';

  @override
  String get trustCriterionQcSigned =>
      'Aprobación documentada como registro QC firmado';

  @override
  String get trustCriterionGeoId => 'GeoID del Asset Registry';

  @override
  String get trustCriterionPolygon => 'Límite del campo (polígono) disponible';

  @override
  String get trustCriterionSurveyedPolygon =>
      'Límite medido, no construido a partir de un punto central';

  @override
  String get trustCriterionArea => 'Área indicada';

  @override
  String get trustCriterionFarm => 'Asignado a una finca';

  @override
  String get trustCriterionFarmer => 'La finca tiene un agricultor';

  @override
  String get trustCriterionPhoto => 'Foto de registro vinculada';

  @override
  String get sortByRegistrationDateDesc =>
      'Fecha de registro (más reciente primero)';

  @override
  String get sortByRegistrationDateAsc =>
      'Fecha de registro (más antigua primero)';

  @override
  String get sortByFarm => 'Finca (A-Z)';

  @override
  String get sortByFarmer => 'Agricultor (A-Z)';

  @override
  String get sortByTrustLowFirst => 'Confianza y calidad (más baja primero)';

  @override
  String get sortByTrustHighFirst => 'Confianza y calidad (más alta primero)';

  @override
  String sortAppliesToLoadedFields(String count) {
    return 'Solo se ordenan los $count campos cargados; use \"Cargar todo\" para ordenar todos.';
  }

  @override
  String get countryManagement => 'Países';

  @override
  String get countryManagementSubtitle =>
      'Configurar países para el registro de fincas';

  @override
  String get addCountry => 'Agregar país';

  @override
  String get editCountry => 'Editar país';

  @override
  String get countryReload => 'Recargar desde la nube';

  @override
  String get countryCode => 'Código ISO';

  @override
  String get countryName => 'Nombre';

  @override
  String get countryActive => 'Activo';

  @override
  String get countryInactive => 'Inactivo';

  @override
  String get countryActiveHint =>
      'Solo los países activos pueden asignarse a usuarios.';

  @override
  String get countryBuiltInNotSaved =>
      'Valor predeterminado de la app, aún no guardado en la nube';

  @override
  String get countryLegacyNames => 'Escrituras anteriores';

  @override
  String get countryLegacyNamesHelp =>
      'Separadas por comas. Los registros que guardan el país con uno de estos nombres siguen contando para este país.';

  @override
  String get countryAreaUnits => 'Unidades de área';

  @override
  String get countryAreaUnitName => 'Nombre';

  @override
  String get countryAreaUnitSymbol => 'Símbolo';

  @override
  String get countryAreaUnitFactor => 'Hectáreas por unidad';

  @override
  String get countryAddAreaUnit => 'Agregar unidad';

  @override
  String get countryDefaultAreaUnit => 'Unidad predeterminada';

  @override
  String get countryRegionsSection => 'Regiones';

  @override
  String countryRegionLevelLabel(int level) {
    return 'Nombre del nivel $level';
  }

  @override
  String get countryRegionLevelHelp =>
      'En el idioma local, p. ej. Departamento, Municipio, Aldea';

  @override
  String get countryRegionList => 'Regiones (una por línea)';

  @override
  String get countryRegionListHelp =>
      'Nivel administrativo superior, p. ej. los departamentos o condados.';

  @override
  String countryRegionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regiones',
      one: '1 región',
      zero: 'sin regiones',
    );
    return '$_temp0';
  }

  @override
  String get countryIntegrations => 'Verificaciones y registros';

  @override
  String get countryWhispCode => 'Código nacional WHISP';

  @override
  String get countryWhispCodeHelp =>
      'Dos letras minúsculas, p. ej. hn. Déjelo vacío si WHISP no tiene datos nacionales para este país.';

  @override
  String get countryProducerRegistry => 'Cotejo con registro de productores';

  @override
  String get countryProducerRegistryNone => 'Ninguno';

  @override
  String get countryProducerRegistryIhcafe => 'IHCafé (Honduras)';

  @override
  String get countrySaved => 'País guardado';

  @override
  String countrySaveFailed(String error) {
    return 'No se pudo guardar el país: $error';
  }

  @override
  String get countryOnlineOnly =>
      'Los países solo se pueden modificar con conexión.';

  @override
  String get countryNoPermission =>
      'Solo un superadministrador puede gestionar países.';

  @override
  String get countryLoadFailed =>
      'No se pudo conectar con la nube. Se muestran los países guardados en este dispositivo.';

  @override
  String get countryFieldRequired => 'Obligatorio';

  @override
  String get countryInvalidFactor => 'Introduzca un número mayor que 0';

  @override
  String get countryDuplicateSymbol => 'Símbolo repetido';

  @override
  String get countryAtLeastOneUnit => 'Agregue al menos una unidad de área.';

  @override
  String get countryInvalidWhispCode => 'Use dos letras minúsculas';

  @override
  String get roleCountryCoordinator => 'Coordinador de país';

  @override
  String get scopeTitle => 'Territorio';

  @override
  String get scopeWholeCountry => 'Todo el país';

  @override
  String get scopeWholeCountryHint =>
      'Sin región seleccionada significa todo el país.';

  @override
  String get scopeSelectRegion => 'Seleccione al menos una región';

  @override
  String get scopeNoCountries =>
      'No hay países disponibles. Un superadministrador debe activar primero los países.';

  @override
  String get scopeTeam => 'Equipo';

  @override
  String get scopeNoTeam => 'Sin equipo';

  @override
  String get scopeOwnTeam => 'Equipo propio';

  @override
  String get scopeInMyTeam => 'En mi equipo';

  @override
  String get scopeAddToMyTeam => 'Agregar a mi equipo';

  @override
  String get scopeAddedToTeam => 'Agregado a su equipo';

  @override
  String get scopeRequired => 'Asigne al menos un país.';

  @override
  String scopeCountryInactive(String country) {
    return 'El país $country no está activo.';
  }

  @override
  String get scopeOutsideOwn =>
      'Solo se puede asignar territorio dentro del propio territorio.';

  @override
  String get scopeOnlyOwnTeam =>
      'Los registradores solo se pueden agregar al propio equipo.';

  @override
  String get scopeCoordinatorMismatch =>
      'El territorio del coordinador debe incluir este territorio.';

  @override
  String get manageUserNotAuthorized => 'Su rol no permite gestionar usuarios.';

  @override
  String get manageUserCannotManageSelf =>
      'Su propio rol no se puede cambiar aquí.';

  @override
  String get manageUserOutsideTerritory =>
      'Este usuario está fuera de su territorio.';

  @override
  String get manageUserOtherTeam =>
      'Este registrador pertenece al equipo de otro coordinador.';

  @override
  String get qcMyTeamOnly => 'Solo mi equipo';

  @override
  String qcTerritoryInfo(String territory) {
    return 'Registros de su territorio: $territory';
  }

  @override
  String get qcNoTerritory =>
      'Aún no se le ha asignado un territorio. Consulte a su coordinador.';

  @override
  String get gpsFixTitle => 'Obteniendo posición GPS';

  @override
  String gpsFixHint(int meters) {
    return 'Por favor espere al aire libre con vista despejada del cielo. Precisión requerida: $meters m o mejor.';
  }

  @override
  String gpsFixFailed(int meters) {
    return 'No se pudo obtener una posición GPS suficientemente precisa (±$meters m). Salga al aire libre, lejos de edificios y árboles densos, e intente de nuevo.';
  }

  @override
  String get gpsSaveBlocked =>
      'No guardado: se requiere una posición GPS válida.';

  @override
  String get gpsPhotoDiscarded =>
      'Foto descartada: se requiere una posición GPS válida. Por favor tome la foto de nuevo.';

  @override
  String get qcCorrectData => 'Corregir datos';

  @override
  String qcCorrectionTitle(String name) {
    return 'Corregir: $name';
  }

  @override
  String get qcCorrectionInfo =>
      'Cada cambio se guarda como un registro firmado digitalmente con su nombre, la hora, el motivo y los valores anteriores y nuevos.';

  @override
  String qcCorrectionPreviousValue(String value) {
    return 'Antes: $value';
  }

  @override
  String get qcCorrectionReason => 'Motivo del cambio (obligatorio)';

  @override
  String get qcCorrectionReasonHint => 'p. ej. ortografía según el DNI';

  @override
  String get qcPhotoSelected => 'Nueva foto seleccionada';

  @override
  String get qcPhotoOnRecord => 'Registrada';

  @override
  String get qcPhotoNotOnRecord => 'Falta';

  @override
  String get qcPhotoReplace => 'Reemplazar';

  @override
  String get qcPhotoUpload => 'Subir';

  @override
  String get qcPhotoMissing => 'Falta la foto - súbala antes de aprobar';

  @override
  String get qcCorrectionSaving => 'Guardando corrección...';

  @override
  String get qcCorrectionUploadingPhotos => 'Subiendo fotos...';

  @override
  String get qcCorrectionSaved => 'Corrección guardada';

  @override
  String get qcCorrectionSaveFailed => 'No se pudo guardar la corrección';

  @override
  String get qcReplacePolygonButton => 'Reemplazar con polígono de QGIS';

  @override
  String qcReplacePolygonTitle(String name) {
    return 'Reemplazar límite: $name';
  }

  @override
  String get qcReplacePolygonApply => 'Aplicar';

  @override
  String get qcReplacePolygonInfo =>
      'Elija un archivo GeoJSON con el límite corregido (exportado desde QGIS en EPSG:4326). El límite actual queda registrado en el cambio firmado.';

  @override
  String get qcReplacePolygonChooseFile => 'Elegir archivo GeoJSON';

  @override
  String get qcReplacePolygonInvalidFile =>
      'El archivo no es un GeoJSON válido.';

  @override
  String get qcReplacePolygonNoUsable =>
      'El archivo no contiene ningún polígono utilizable.';

  @override
  String get qcReplacePolygonFeature => 'Polígono del archivo';

  @override
  String get qcReplacePolygonCurrent => 'Actual';

  @override
  String get qcReplacePolygonNew => 'Nuevo';

  @override
  String get qcReplacePolygonDeviation => 'Diferencia';

  @override
  String qcReplacePolygonCorners(int count) {
    return '$count vértices';
  }

  @override
  String get qcReplacePolygonLargeAreaChange =>
      'El área cambia más de un 50 %. Compruebe que sea el polígono correcto.';

  @override
  String get qcReplacePolygonFarAway =>
      'El nuevo polígono está a más de 200 m del actual. Compruebe que sea el polígono correcto.';

  @override
  String get qcReplacePolygonReasonHint =>
      'p. ej. límite corregido sobre ortofoto';

  @override
  String get qcReplacePolygonCorrectedBy => 'Corregido por (obligatorio)';

  @override
  String get qcReplacePolygonTool => 'Herramienta';

  @override
  String get qcReplacePolygonMethod => 'Método';

  @override
  String get qcReplacePolygonMethodHint =>
      'p. ej. digitalización manual sobre imágenes Sentinel-2';

  @override
  String get qcReplacePolygonCorrectedAt => 'Fecha de la corrección';

  @override
  String qcReplacePolygonSkipped(int count) {
    return '$count elementos del archivo omitidos';
  }

  @override
  String get qcReplacePolygonRejectNotPolygon => 'No es un polígono';

  @override
  String get qcReplacePolygonRejectMultiPart =>
      'Consta de varias áreas separadas';

  @override
  String get qcReplacePolygonRejectHoles => 'Contiene huecos';

  @override
  String get qcReplacePolygonRejectNotWgs84 =>
      'No está en WGS84 - exportar desde QGIS como EPSG:4326';

  @override
  String get qcReplacePolygonRejectTooFewCorners => 'Menos de 3 vértices';

  @override
  String get qcFilterCountry => 'País';

  @override
  String get qcFilterAllCountries => 'Todos los países';

  @override
  String get qcFilterRegion => 'Región';

  @override
  String get qcFilterAllRegions => 'Todos';

  @override
  String get qcIndexUnavailable =>
      'El índice de búsqueda no está disponible: la búsqueda y los filtros solo abarcan los registros ya cargados.';

  @override
  String qcAreaStatsTitle(String area) {
    return 'Polígonos en $area';
  }

  @override
  String get qcAreaStatsAllAreas => 'todas las áreas';

  @override
  String qcAreaStatsRegistered(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString registrados';
  }

  @override
  String qcAreaStatsApproved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString aprobados en QC';
  }

  @override
  String qcAreaStatsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString pendientes de QC';
  }

  @override
  String get qcAreaStatsHint =>
      'Registrados = aprobados en QC + pendientes de QC, sin importar la búsqueda ni el filtro de registrador. No se cuentan los polígonos rechazados ni los que aún no se han sincronizado desde los dispositivos.';

  @override
  String get qcAreaStatsHintPendingOnly =>
      'Polígonos pendientes de QC, sin importar la búsqueda ni el filtro de registrador. Los polígonos aprobados en QC solo se cuentan en países vinculados a un registro de productores (IHCafé).';

  @override
  String get qcRebuildIndex => 'Crear índice de búsqueda';

  @override
  String get qcRebuildIndexInfo =>
      'Indexa todos los registros pendientes para que la búsqueda y los filtros también encuentren registros aún no cargados. Necesario una vez después de la actualización; luego la nube mantiene el índice actualizado. Puede tardar unos minutos.';

  @override
  String get qcRebuildIndexStart => 'Iniciar';

  @override
  String qcRebuildIndexProgress(int count) {
    return 'Creando índice de búsqueda... $count registros';
  }

  @override
  String qcRebuildIndexDone(int count) {
    return 'Índice de búsqueda creado ($count registros)';
  }

  @override
  String get qcRebuildIndexFailed => 'No se pudo crear el índice de búsqueda';

  @override
  String get ihmTitle => 'Vinculación IHCafé (experimental)';

  @override
  String get ihmIntro =>
      'Compara las fincas aprobadas en el control de calidad con la exportación de IHCafé y asigna los identificadores de IHCafé como alternateIDs (productor: clave + productor_id, finca: finca_id). La simulación no guarda nada y registra cada decisión.';

  @override
  String get ihmStepSource => '1 · Exportación IHCafé';

  @override
  String get ihmLoadFile => 'Cargar archivo (.zip/.json)';

  @override
  String get ihmUseStored => 'Usar directorio guardado';

  @override
  String get ihmSourceNone => 'Nada cargado todavía';

  @override
  String ihmSourceLoaded(int count, String source) {
    return '$count productores · $source';
  }

  @override
  String get ihmInMemoryOnly => 'solo en memoria, no se guarda';

  @override
  String get ihmStepFarms => '2 · Fincas aprobadas (CC)';

  @override
  String get ihmLoadFarms => 'Cargar fincas';

  @override
  String ihmFarmsLoaded(int count) {
    return '$count fincas cargadas';
  }

  @override
  String get ihmStepRun => '3 · Vinculación';

  @override
  String get ihmRunMatching => 'Iniciar vinculación';

  @override
  String get ihmDryRun => 'Simulación (no guardar nada)';

  @override
  String get ihmApplyLevels => 'Guardar para:';

  @override
  String ihmApply(int count) {
    return 'Guardar $count vínculos';
  }

  @override
  String ihmRecordResults(int count) {
    return 'Reportar $count resultados';
  }

  @override
  String get ihmRecordResultsHint =>
      'Reporta todos los resultados de esta ejecución a la sincronización con IHCafé (también \"sin coincidencia\" y casos sin resolver), sin guardar identificadores. Al guardar vínculos se reportan automáticamente.';

  @override
  String get ihmRebuildSync => 'Reconstruir índice de sincronización IHCafé';

  @override
  String get ihmApplyConfirmTitle => '¿Guardar identificadores IHCafé?';

  @override
  String ihmApplyConfirmBody(int matches, int objects) {
    return 'Se guardarán $matches vínculos como trabajos changeObjectData firmados ($objects objetos). No se puede deshacer automáticamente.';
  }

  @override
  String get ihmTabLog => 'Registro';

  @override
  String get ihmTabResults => 'Resultados';

  @override
  String get ihmExportLog => 'Exportar registro';

  @override
  String get ihmExportCsv => 'Exportar resultados como CSV';

  @override
  String get ihmStop => 'Detener';

  @override
  String get ihmAllLevels => 'Todos';

  @override
  String get ihmNoResults => 'Todavía no hay nada.';

  @override
  String get ihmWillWrite => 'guarda';

  @override
  String get ihmNothingToWrite => 'nada que guardar';

  @override
  String get ihmLevelAlreadyLinked => 'Ya vinculado';

  @override
  String get ihmLevelDni => 'DNI';

  @override
  String get ihmLevelDniNameMismatch => 'DNI, nombre distinto';

  @override
  String get ihmLevelNameMunicipio => 'Nombre + municipio';

  @override
  String get ihmLevelNameFuzzy => 'Nombre similar';

  @override
  String get ihmLevelNameFinca => 'Nombre + finca';

  @override
  String get ihmLevelNameOnly => 'Solo nombre';

  @override
  String get ihmLevelConflict => 'Conflicto';

  @override
  String get ihmLevelAmbiguous => 'Ambiguo';

  @override
  String get ihmLevelDuplicate => 'Duplicado';

  @override
  String get ihmLevelOutOfScope => 'Fuera de la exportación';

  @override
  String get ihmLevelNone => 'Sin coincidencia';

  @override
  String get qcPreviewTapForMap =>
      'Vista previa sin mapa · toque para ver el mapa satelital';

  @override
  String get qcFarmOverviewTitle => 'Vista general de la finca';

  @override
  String get qcLoadSatelliteMap => 'Cargar mapa satelital';

  @override
  String get qcFieldDecisionApprove => 'Aprobar';

  @override
  String get qcFieldDecisionDefer => 'Posponer';

  @override
  String get qcFieldDecisionReject => 'Rechazar';

  @override
  String get qcFieldDeferredHint =>
      'Esta parcela permanece en la cola y puede corregirse y aprobarse más tarde. El productor, la finca y las demás parcelas se deciden sin ella.';

  @override
  String get qcFieldRejectedHint =>
      'Esta parcela se rechaza definitivamente y su área se descuenta de la finca. Úselo solo si no se puede corregir (duplicado, finca equivocada, no es café). Para errores de mapeo, posponga la parcela o reemplace el polígono.';

  @override
  String qcDecisionSummary(int approve, int defer, int reject) {
    return 'Parcelas: $approve aprobar · $defer posponer · $reject rechazar';
  }

  @override
  String get qcSaveDecision => 'Guardar decisión';

  @override
  String get qcRejectAll => 'Rechazar todo';

  @override
  String get qcFieldsReason => 'Motivo de las parcelas pospuestas o rechazadas';

  @override
  String get qcNothingToDecide =>
      'Nada que guardar: el productor y la finca ya están aprobados y todas las parcelas están pospuestas.';

  @override
  String get qcPartialDecisionSaved =>
      'Decisión guardada. Las parcelas pospuestas permanecen en la cola.';

  @override
  String get qcPrecheckTitle => 'Verificación previa automática';

  @override
  String get qcPrecheckRun => 'Iniciar verificación';

  @override
  String get qcPrecheckRerun => 'Verificar de nuevo';

  @override
  String qcPrecheckRunAll(int count) {
    return 'Verificar los mostrados ($count)';
  }

  @override
  String qcPrecheckRunAllConfirm(int count) {
    return 'Las fotos de $count registros serán analizadas por IA (Google Gemini Decisions API; el procesamiento no se limita a servidores de la UE), sin metadatos y sin los datos ingresados. Las fotos de documentos de identidad no se envían a la IA. Los resultados son solo indicaciones; usted sigue decidiendo y firmando. ¿Continuar?';
  }

  @override
  String get qcPrecheckRunning => 'Verificación en curso...';

  @override
  String qcPrecheckProgress(int done, int total) {
    return 'Verificación: $done de $total';
  }

  @override
  String get qcPrecheckFailed => 'La verificación falló';

  @override
  String get qcPrecheckNotRun => 'aún no realizada';

  @override
  String get qcPrecheckGreen => 'Verificación en verde';

  @override
  String get qcPrecheckYellow => 'Verificación: revisar avisos';

  @override
  String get qcPrecheckRed => 'Verificación: problemas encontrados';

  @override
  String get qcPrecheckCheckOk => 'Verificación: sin observaciones';

  @override
  String qcPrecheckAdoptGreen(int count) {
    return 'Marcar $count puntos en verde';
  }

  @override
  String get qcPrecheckOnlyGreen => 'Solo verificación en verde';

  @override
  String get qcPrecheckRulesOnly =>
      'Solo reglas: la parte de IA no está configurada.';

  @override
  String get qcPrecheckDisclaimer =>
      'La verificación solo indica dónde mirar con atención. Usted decide y firma.';

  @override
  String get qcPrNameMissing => 'Falta el nombre o el apellido';

  @override
  String get qcPrIdMissing => 'Falta el número de identidad';

  @override
  String get qcPrIdWrongLength => 'El número de identidad no tiene 13 dígitos';

  @override
  String get qcPrIdImplausible =>
      'Número de identidad inusual (código de municipio o año)';

  @override
  String get qcPrPhotoMissing => 'Falta la foto';

  @override
  String get qcPrPhotoNotUploaded => 'Foto aún no subida';

  @override
  String get qcPrAiUnavailable => 'Foto no verificada por IA';

  @override
  String get qcPrPhotoUnusable => 'No se pudo cargar la foto';

  @override
  String get qcPrNotAnIdCard => 'La foto no muestra una tarjeta de identidad';

  @override
  String get qcPrIdBackSide =>
      'La foto muestra el reverso de la identidad, no el frente';

  @override
  String get qcPrPhotoUnreadable => 'Foto difícil de leer';

  @override
  String get qcPrIdUnreadable => 'Número de identidad ilegible en la foto';

  @override
  String get qcPrIdTypo =>
      'El número difiere de la foto en 1-2 dígitos (¿error de tipeo?)';

  @override
  String get qcPrIdMismatch => 'El número de identidad no coincide con la foto';

  @override
  String get qcPrNamesUnreadable => 'Nombres ilegibles en la foto';

  @override
  String get qcPrNameMismatch => 'Los nombres no coinciden con la identidad';

  @override
  String get qcPrNamePartialMatch => 'Solo una parte de los nombres coincide';

  @override
  String get qcPrConsentBackMissing => 'Falta el reverso del consentimiento';

  @override
  String get qcPrConsentPagesIdentical =>
      'Ambas fotos muestran la misma página';

  @override
  String get qcPrNotConsentForm => 'La foto no muestra el consentimiento';

  @override
  String get qcPrCheckboxesNotFound =>
      'No se encontraron casillas de aceptación';

  @override
  String get qcPrCheckboxesNotTicked =>
      'No todas las casillas de aceptación están marcadas';

  @override
  String get qcPrSignatureMissing => 'No se encontró firma ni huella';

  @override
  String get qcPrIdCardManualCheck =>
      'La foto del documento de identidad no se verifica por IA - revísela usted';

  @override
  String get qcPrConsentNotAllYes =>
      'No todas las preguntas obligatorias del consentimiento (1-4b) tienen \"Sí\"';

  @override
  String get qcPrConsentDeclined =>
      'Una pregunta obligatoria del consentimiento tiene \"No\"';

  @override
  String get qcPrContactDeclined =>
      'Contacto futuro (pregunta 5) no autorizado';

  @override
  String get qcPrConsentAnswerUnclear =>
      'Respuesta a una pregunta del consentimiento poco clara o faltante';

  @override
  String get qcPrProducerNameMissing =>
      'Falta el nombre del productor en el formulario';

  @override
  String get qcPrConsentDateMissing =>
      'Falta la fecha en el bloque del productor';

  @override
  String get qcPrEnumeratorSignatureMissing =>
      'Falta la firma del enumerador/a';

  @override
  String get qcPrPolygonMissing => 'Sin límite de parcela utilizable';

  @override
  String get qcPrPolygonSelfIntersecting =>
      'El límite de la parcela se cruza a sí mismo';

  @override
  String get qcPrPolygonTiny => 'La parcela mide menos de 0,01 ha';

  @override
  String get qcPrPhotoWithoutLocation => 'Foto de parcela sin ubicación';

  @override
  String get qcPrPhotoFarFromPlot => 'Foto tomada a más de 300 m de la parcela';

  @override
  String get qcPrPhotoNearPlot => 'Foto tomada a 50-300 m de la parcela';

  @override
  String get qcPrNoCrop => 'La foto no muestra una parcela con cultivo';

  @override
  String get qcPrCoffeeNotRecognized => 'No se reconocen plantas de café';

  @override
  String get qcPrPrecheckFailed => 'La verificación falló para este punto';

  @override
  String get nationalIdRequired => 'Número de identidad obligatorio';

  @override
  String get nationalIdWrongLength =>
      'El número de identidad debe tener exactamente 13 dígitos (sin contar guiones ni espacios).';

  @override
  String get nationalIdImplausible =>
      'Este número de identidad parece inusual (código de municipio o año). Compárelo con la tarjeta.';

  @override
  String get idCheckTitle => 'Revise la identidad';

  @override
  String get idOcrNoNumber =>
      'No se pudo leer ningún número en la foto. ¿Se ve el frente de la tarjeta nítido y completo?';

  @override
  String idOcrMismatch(String typed, String read) {
    return 'Ingresado: $typed - la foto parece mostrar: $read.';
  }

  @override
  String get idOcrNameMismatch =>
      'No se encontraron el nombre y apellido ingresados en la foto de la identidad.';

  @override
  String get idOcrUseRead => 'Usar número de la foto';

  @override
  String get idOcrKeep => 'Mantener lo ingresado';

  @override
  String get idOcrRetake => 'Tomar foto de nuevo';

  @override
  String get consentFormPhoto2Required =>
      'Fotografíe también el reverso del consentimiento.';

  @override
  String qcRegisteringFieldsProgress(int done, int total) {
    return 'Registrando las parcelas en el Asset Registry ($done/$total)...';
  }

  @override
  String get qcConfirmingInCloud =>
      'Esperando que la nube confirme la decisión...';

  @override
  String get qcNotConfirmedTitle => 'No confirmado por la nube';

  @override
  String qcNotConfirmedBody(int count) {
    return 'La decisión está guardada en este equipo, pero la nube todavía no la ha confirmado para $count objetos, por eso el registro sigue en la lista de revisión. Por favor, no cierre la aplicación ni recargue la página. En la pantalla de inicio, toque el indicador de sincronización y luego «Sincronizar ahora». Si después el registro sigue en la lista de revisión, contacte al soporte.';
  }

  @override
  String get logoutPendingTitle => 'Todavía no se ha subido todo';

  @override
  String logoutPendingBody(int count) {
    return '$count elementos de este equipo todavía no están en la nube. Cerrar sesión no los borra, pero quedan solo en este navegador o equipo y se suben únicamente cuando vuelva a iniciar sesión aquí. Por favor, sincronice primero.';
  }

  @override
  String get logoutAnyway => 'Cerrar sesión de todos modos';
}
