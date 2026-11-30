/// Names shared with the TFC Dataspace Gateway (docs/DATASPACE_CONTRACT.md).
library;

const String dsContractVersion = 'fmds-tfc/1.0';

const String dsGatewayBaseUrl =
    'https://europe-west3-tracefoodchain.cloudfunctions.net';

/// System executor of `recordDataspaceEvent`.
const String dsGatewayExecutorUID = 'tfc-dataspace-gateway';

class DsRalType {
  static const usageGrant = 'usageGrant';
  static const dataspaceCase = 'dataspaceCase';
  static const creditApplication = 'creditApplication';
  static const riskAssessment = 'riskAssessment';
  static const dataspaceResponse = 'dataspaceResponse';
  static const creditOffer = 'creditOffer';
  static const dataspaceOffering = 'dataspaceOffering';

  static const grantDataUsage = 'grantDataUsage';
  static const revokeDataUsage = 'revokeDataUsage';
  static const submitDataspaceCase = 'submitDataspaceCase';
  static const attachCaseEvidence = 'attachCaseEvidence';
  static const acceptDataspaceOffer = 'acceptDataspaceOffer';
  static const withdrawDataspaceCase = 'withdrawDataspaceCase';
  static const recordDataspaceEvent = 'recordDataspaceEvent';
}

class DsIdentificationMethod {
  static const qrCarnet = 'QR_CARNET';
  static const documentSighted = 'DOCUMENT_SIGHTED';
  static const georefPhoto = 'GEOREF_PHOTO';
  static const selfAccount = 'SELF_ACCOUNT';
}

class DsIdentityNumberSource {
  static const qr = 'QR';
  static const ocrConfirmed = 'OCR_CONFIRMED';
  static const ocrCorrected = 'OCR_CORRECTED';
  static const typed = 'TYPED';
  static const registry = 'REGISTRY';
}

class DsChannel {
  static const fieldAppAssisted = 'FIELD_APP_ASSISTED';
  static const fieldAppSelf = 'FIELD_APP_SELF';
}

class DsSubmittedByRole {
  static const intermediary = 'INTERMEDIARY';
  static const self = 'SELF';
}

/// Case states of the gateway (contract §2).
class DsCaseState {
  static const draft = 'DRAFT'; // local only
  static const savedNotSent = 'SAVED_NOT_SENT'; // local only
  static const submitted = 'SUBMITTED';
  static const waitingForGrants = 'WAITING_FOR_GRANTS';
  static const riskAnalysisPending = 'RISK_ANALYSIS_PENDING';
  static const riskAnalysisFailed = 'RISK_ANALYSIS_FAILED';
  static const readyToPublish = 'READY_TO_PUBLISH';
  static const published = 'PUBLISHED';
  static const transferred = 'TRANSFERRED';
  static const underAnalysis = 'UNDER_ANALYSIS';
  static const preApproved = 'PRE_APPROVED';
  static const rejectedEudr = 'REJECTED_EUDR';
  static const marketplaceOpen = 'MARKETPLACE_OPEN';
  static const offersAvailable = 'OFFERS_AVAILABLE';
  static const noOffers = 'NO_OFFERS';
  static const acceptanceSent = 'ACCEPTANCE_SENT';
  static const accepted = 'ACCEPTED';
  static const disbursementPending = 'DISBURSEMENT_PENDING';
  static const guaranteeIssued = 'GUARANTEE_ISSUED';
  static const guaranteeExpired = 'GUARANTEE_EXPIRED';
  static const guaranteeCancelled = 'GUARANTEE_CANCELLED';
  static const guaranteeRevoked = 'GUARANTEE_REVOKED';
  static const withdrawn = 'WITHDRAWN';
  static const grantWithdrawn = 'GRANT_WITHDRAWN';
  static const evidenceDefect = 'EVIDENCE_DEFECT';
  static const invalid = 'INVALID';

  static const terminal = {
    rejectedEudr,
    noOffers,
    guaranteeExpired,
    guaranteeCancelled,
    guaranteeRevoked,
    withdrawn,
    grantWithdrawn,
    invalid,
  };

  /// States before a decision of the provider - a case can still be withdrawn.
  static const withdrawable = {
    savedNotSent,
    submitted,
    waitingForGrants,
    riskAnalysisPending,
    riskAnalysisFailed,
    readyToPublish,
    published,
    transferred,
    underAnalysis,
    evidenceDefect,
  };
}

/// Purposes of usage grants.
class DsPurpose {
  static const creditApplication = 'CREDIT_APPLICATION';
  static const deforestationRiskAnalysis = 'DEFORESTATION_RISK_ANALYSIS';
  static const plotRegistrySharing = 'PLOT_REGISTRY_SHARING';
}
