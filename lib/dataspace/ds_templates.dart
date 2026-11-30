// openRAL templates of the dataspace layer (docs/DATASPACE_CONTRACT.md §1).
// Definitions are English, like all openRAL texts.

Map<String, dynamic> _objectTemplate(
    String ralType, String definition, List<Map<String, dynamic>> props) {
  return {
    "identity": {
      "UID": "",
      "name": "",
      "siteTag": "",
      "alternateIDs": [],
      "alternateNames": []
    },
    "currentOwners": [],
    "definition": {"definitionText": definition, "definitionURL": ""},
    "objectState": "active",
    "template": {
      "RALType": ralType,
      "version": "1",
      "objectStateTemplates": "generalObjectState"
    },
    "specificProperties": props,
    "currentGeolocation": {
      "container": {"UID": "unknown"},
      "postalAddress": {
        "country": "",
        "cityName": "",
        "cityNumber": "",
        "streetName": "",
        "streetNumber": ""
      },
      "3WordCode": "unknown",
      "geoCoordinates": {"longitude": 0.0, "latitude": 0.0},
      "plusCode": "unknown"
    },
    "locationHistoryRef": [],
    "ownerHistoryRef": [],
    "methodHistoryRef": [],
    "linkedObjectRef": []
  };
}

Map<String, dynamic> _methodTemplate(
    String ralType, String definition, List<Map<String, dynamic>> props) {
  return {
    "definition": {"definitionText": definition, "definitionURL": ""},
    "existenceStarts": null,
    "executor": {},
    "duration": null,
    "identity": {
      "UID": "",
      "name": "",
      "siteTag": "",
      "alternateIDs": [],
      "alternateNames": []
    },
    "methodState": "undefined",
    "template": {
      "RALType": ralType,
      "version": "1",
      "methodStateTemplates": "generalMethodState"
    },
    "specificProperties": props,
    "inputObjects": [],
    "inputObjectsRef": [],
    "outputObjects": [],
    "outputObjectsRef": [],
    "nestedMethods": []
  };
}

Map<String, dynamic> _p(String key, [String unit = "String"]) => {
      "key": key,
      "value": unit == "json" ? [] : (unit == "int" ? 0 : ""),
      "unit": unit
    };

final Map<String, dynamic> initialObjectTemplateUsageGrant = _objectTemplate(
    "usageGrant",
    "A data usage grant: the recorded, purpose-bound consent of a data subject (usually a farmer) that named dataspace participants may use named categories of the subject's data for one purpose, either for a single case or standing until withdrawn. It records who acted for the subject, how the subject was identified and a hash of the evidence. A withdrawal sets withdrawnAt; the grant is never deleted.",
    [
      _p("grantId"),
      _p("subjectUID"),
      _p("actingPartyUID"),
      _p("purpose"),
      _p("granteeParticipants", "json"),
      _p("dataCategories", "json"),
      _p("scope"),
      _p("requestId"),
      _p("useCaseId"),
      _p("instrumentVersion"),
      _p("grantedAt"),
      _p("identificationMethod"),
      _p("evidenceRef"),
      _p("evidenceHash"),
      _p("representationChannel"),
      _p("withdrawnAt"),
      _p("withdrawalChannel"),
    ]);

final Map<String, dynamic> initialObjectTemplateDataspaceCase = _objectTemplate(
    "dataspaceCase",
    "A dataspace case: one concrete use of a dataspace offering for a data subject, e.g. a credit application. The requestId equals the UID and is created on the capturing device. The case names the subject, the acting party who submitted it and in which role, how the subject was identified, the grants it relies on and the payload objects. Its technical state is kept by the dataspace gateway outside the object; answers arrive as dataspaceResponse objects.",
    [
      _p("requestId"),
      _p("useCaseId"),
      _p("useCaseVersion"),
      _p("offeringId"),
      _p("subjectUID"),
      _p("submittedByUID"),
      _p("submittedByRole"),
      _p("identificationMethod"),
      _p("identityNumberSource"),
      _p("nationalId"),
      _p("grantUIDs", "json"),
      _p("plotUIDs", "json"),
      _p("payloadUIDs", "json"),
      _p("capturedOnDeviceId"),
      _p("capturedAt"),
      _p("capturedGeolocation", "json"),
      _p("representationChannel"),
    ]);

final Map<String, dynamic> initialObjectTemplateCreditApplication =
    _objectTemplate(
        "creditApplication",
        "A credit application: the amount, purpose, term and repayment preference a farmer requests within a dataspace case. Monetary amounts are decimal strings with an ISO 4217 currency.",
        [
      _p("requestId"),
      _p("requestedAmount", "json"),
      _p("loanPurpose"),
      _p("requestedTermMonths", "int"),
      _p("repaymentPreference"),
    ]);

final Map<String, dynamic> initialObjectTemplateRiskAssessment = _objectTemplate(
    "riskAssessment",
    "A deforestation risk assessment of the plot geometry of one dataspace case, produced by an external analysis service (e.g. Whisp). It keeps the hash of the geometry actually analysed, the key risk indicators and a reference and hash of the full result, which is retained separately.",
    [
      _p("requestId"),
      _p("provider"),
      _p("analysedGeometryHash"),
      _p("geometryType"),
      _p("riskPCrop"),
      _p("riskACrop"),
      _p("riskTimber"),
      _p("eudrRiskLevel"),
      _p("fullResultRef"),
      _p("fullResultHash"),
      _p("analysedAt"),
      _p("whispApiVersion"),
    ]);

final Map<String, dynamic> initialObjectTemplateDataspaceResponse =
    _objectTemplate(
        "dataspaceResponse",
        "A response to a dataspace case: an event received from the dataspace (a decision, a list of offers, a status) or a state change of the case recorded by the dataspace gateway. It carries the event id for idempotency, the normalized content and a hash of the raw payload.",
        [
      _p("requestId"),
      _p("eventId"),
      _p("eventType"),
      _p("occurredAt"),
      _p("receivedAt"),
      _p("caseState"),
      _p("providerParticipantId"),
      _p("normalized", "json"),
      _p("rawPayloadHash"),
    ]);

final Map<String, dynamic> initialObjectTemplateCreditOffer = _objectTemplate(
    "creditOffer",
    "A single credit offer made by a financial institution within a dataspace case. Figures the institution did not quote (effective annual rate, total cost of credit) may be derived by the system; the source of each figure is recorded as QUOTED, DERIVED or UNAVAILABLE together with the derivation version.",
    [
      _p("requestId"),
      _p("offerId"),
      _p("institutionId"),
      _p("institutionName"),
      _p("amount", "json"),
      _p("nominalAnnualRate"),
      _p("effectiveAnnualRate"),
      _p("effectiveAnnualRateSource"),
      _p("totalCostOfCredit", "json"),
      _p("totalCostOfCreditSource"),
      _p("termMonths", "int"),
      _p("gracePeriodMonths", "int"),
      _p("fees", "json"),
      _p("repaymentSchedule"),
      _p("validUntil"),
      _p("conditionsText"),
      _p("derivationVersion"),
      _p("displayOrder", "int"),
    ]);

final Map<String, dynamic> initialObjectTemplateDataspaceOffering =
    _objectTemplate(
        "dataspaceOffering",
        "An offering published in a dataspace, e.g. a credit product of a financial participant, as shown in a marketplace: provider, use case, countries, eligible roles and the purposes a subject has to grant to use it.",
        [
      _p("offeringId"),
      _p("useCaseId"),
      _p("providerParticipantId"),
      _p("title", "json"),
      _p("summary", "json"),
      _p("countries", "json"),
      _p("eligibleRoles", "json"),
      _p("requiredPurposes", "json"),
      _p("validFrom"),
      _p("validUntil"),
      _p("catalogSource"),
    ]);

final Map<String, dynamic> initialMethodTemplateGrantDataUsage = _methodTemplate(
    "grantDataUsage",
    "A data subject grants the use of their data for one purpose to named dataspace participants. The acting party performs it on the subject's behalf after identifying the subject; the method creates a usageGrant and is digitally signed by the acting party.",
    [
      _p("purpose"),
      _p("requestId"),
      _p("consentStatementVersion"),
      _p("consentStatementHash"),
    ]);

final Map<String, dynamic> initialMethodTemplateRevokeDataUsage =
    _methodTemplate(
        "revokeDataUsage",
        "A data subject withdraws a data usage grant. The old version of the grant is the input object, the new version with withdrawnAt set the output object. From then on no further data is shared under the grant; data lawfully transferred before stays with the recipients for the legal retention period.",
        [
      _p("grantId"),
      _p("withdrawnAt"),
      _p("withdrawalChannel"),
      _p("reason"),
    ]);

final Map<String, dynamic> initialMethodTemplateSubmitDataspaceCase =
    _methodTemplate(
        "submitDataspaceCase",
        "The acting party submits a dataspace case on behalf of the data subject. Input objects are the subject, the plots and the grants, output objects the case and its payload. From here on the dataspace gateway processes the case.",
        [
      _p("requestId"),
      _p("useCaseId"),
      _p("offeringId"),
    ]);

final Map<String, dynamic> initialMethodTemplateAttachCaseEvidence =
    _methodTemplate(
        "attachCaseEvidence",
        "Additional evidence (e.g. a photo of a document) is attached to an existing dataspace case.",
        [
      _p("requestId"),
      _p("evidenceType"),
      _p("evidenceHash"),
      _p("note"),
    ]);

final Map<String, dynamic> initialMethodTemplateAcceptDataspaceOffer =
    _methodTemplate(
        "acceptDataspaceOffer",
        "The data subject accepts exactly one offer of a dataspace case. The subject is identified on the device of the acting party (QR code of the ID card or a georeferenced photo); the method records the offer, time, place and a hash of the evidence and is digitally signed, so that the acceptance can be attributed to the subject.",
        [
      _p("requestId"),
      _p("offerId"),
      _p("acceptedAt"),
      _p("identificationMethod"),
      _p("evidenceRef"),
      _p("evidenceHash"),
      _p("acceptanceGeolocation", "json"),
      _p("confirmationTextVersion"),
    ]);

final Map<String, dynamic> initialMethodTemplateWithdrawDataspaceCase =
    _methodTemplate(
        "withdrawDataspaceCase",
        "The acting party or the data subject withdraws a dataspace case before a decision was made.",
        [
      _p("requestId"),
      _p("reason"),
      _p("withdrawnAt"),
    ]);

final Map<String, dynamic> initialMethodTemplateRecordDataspaceEvent =
    _methodTemplate(
        "recordDataspaceEvent",
        "The dataspace gateway records an event of a dataspace case - an answer from the dataspace or a state change - as a dataspaceResponse output object. Executed only by the gateway with the TFC system key.",
        [
      _p("requestId"),
      _p("eventId"),
      _p("eventType"),
      _p("actingPartyUID"),
      _p("subjectUID"),
    ]);

List<Map<String, dynamic>> dataspaceTemplates = [
  initialObjectTemplateUsageGrant,
  initialObjectTemplateDataspaceCase,
  initialObjectTemplateCreditApplication,
  initialObjectTemplateRiskAssessment,
  initialObjectTemplateDataspaceResponse,
  initialObjectTemplateCreditOffer,
  initialObjectTemplateDataspaceOffering,
  initialMethodTemplateGrantDataUsage,
  initialMethodTemplateRevokeDataUsage,
  initialMethodTemplateSubmitDataspaceCase,
  initialMethodTemplateAttachCaseEvidence,
  initialMethodTemplateAcceptDataspaceOffer,
  initialMethodTemplateWithdrawDataspaceCase,
  initialMethodTemplateRecordDataspaceEvent,
];
