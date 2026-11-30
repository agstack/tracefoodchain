import 'package:flutter/widgets.dart';

import '../ds_constants.dart';
import '../ds_text.dart';

/// Plain-language consent statement per purpose (design §6.5 step 3, TFC-F-10).
///
/// The version goes into the signed grant method together with a hash of the
/// exact text shown, so it can be proven what the farmer agreed to. Change
/// the version whenever a text changes. To be reviewed with Confianza and a
/// farmers' representative (O-1).
class ConsentStatement {
  const ConsentStatement(this.version, this.title, this.text, this.recipients);
  final String version;
  final String title;
  final String text;
  final String recipients;
}

ConsentStatement consentStatementFor(
    BuildContext context, String purpose, String providerName) {
  switch (purpose) {
    case DsPurpose.creditApplication:
      return ConsentStatement(
        'consent.credit.v1',
        dsT(context, 'Enviar la solicitud de crédito',
            'Send the credit application'),
        dsT(
            context,
            'Autorizo que se envíen mi nombre, mi número de identidad, los datos de mi parcela y los de esta solicitud a $providerName y a los bancos y cooperativas de su red. Solo se usan para revisar esta solicitud y hacerme ofertas de crédito.\n\nPuedo retirar esta autorización en cualquier momento. Lo que ya se envió, $providerName lo guarda 5 años, como exige la ley.',
            'I agree that my name, my ID number, the data of my plot and of this application are sent to $providerName and to the banks and cooperatives of its network. They are only used to review this application and to make me credit offers.\n\nI can withdraw this permission at any time. What was already sent, $providerName keeps for 5 years, as the law requires.'),
        dsT(context, '$providerName y su red de bancos y cooperativas',
            '$providerName and its network of banks and cooperatives'),
      );
    case DsPurpose.deforestationRiskAnalysis:
      return ConsentStatement(
        'consent.deforestation.v1',
        dsT(context, 'Revisar la parcela por deforestación',
            'Check the plot for deforestation'),
        dsT(
            context,
            'Autorizo que la ubicación y el contorno de mi parcela se envíen al servicio Whisp, que revisa con imágenes de satélite si hubo deforestación. Whisp no recibe mi nombre ni mi número de identidad.\n\nSin esta revisión no se puede pedir el crédito.',
            'I agree that the location and boundary of my plot are sent to the Whisp service, which uses satellite images to check for deforestation. Whisp does not receive my name or my ID number.\n\nWithout this check the credit cannot be requested.'),
        'Whisp (FAO / Open Foris)',
      );
    case DsPurpose.plotRegistrySharing:
      return ConsentStatement(
        'consent.plotRegistry.v1',
        dsT(context, 'Compartir la parcela con el registro',
            'Share the plot with the registry'),
        dsT(
            context,
            'Autorizo que los datos de mi finca y mis parcelas se compartan con el registro de productores.',
            'I agree that the data of my farm and plots are shared with the producer registry.'),
        dsT(context, 'Registro de productores', 'Producer registry'),
      );
    default:
      return ConsentStatement(
          'consent.generic.v1', purpose, purpose, providerName);
  }
}

/// What the farmer sees after a withdrawal (design §7.3) - honest about what
/// stays with the recipients.
String withdrawalNotice(BuildContext context, String recipients) => dsT(
    context,
    'Desde hoy no se comparten más datos con esta autorización. $recipients conserva lo que ya recibió por 5 años, como exige la ley.',
    'From today on no more data is shared under this permission. $recipients keeps what it already received for 5 years, as the law requires.');
