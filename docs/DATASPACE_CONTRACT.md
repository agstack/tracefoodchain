# Dataspace-Vertrag: App ↔ TFC Cloud (Gateway) ↔ TFC Dataspace Connector

Verbindliche Feldnamen und Abläufe zur Umsetzung von [DATASPACE_FIRST_MILE_DESIGN.md](DATASPACE_FIRST_MILE_DESIGN.md).
App (`lib/dataspace/`, `lib/use_cases/`) und Gateway (`tracefoodchain-cloud/functions/src/dataspace/`)
halten sich beide an dieses Dokument. Die Schnittstelle Gateway ↔ Connector ist zusätzlich als
OpenAPI beschrieben: `tracefoodchain-cloud/openapi.dataspace-gateway.yaml`.

Version des Vertrags: `fmds-tfc/1.0`

---

## 1. openRAL-Typen

Alle Templates stehen in `lib/repositories/initial_data.dart`, `definition` englisch.
Specific Properties als Liste `{key, value, unit}`; Units `String`, `json`, `double`, `int`, `boolean`.
Zeitstempel: UTC-ISO-Text (`utcNowIso()`, z. B. `2026-11-30T10:15:00Z`).
Geldbeträge: `{"value": "40000.00", "currency": "HNL"}` mit Dezimalstring.

### 1.1 Objekte

`currentOwners` aller Fall-Objekte: `[{"UID": <Bauer>}, {"UID": <handelnde Partei>}]` (bei Selbstbedienung nur einer).
Damit synchronisieren sie auf beide Geräte (Hash-Tabellen der Eigentümer).

| RALType | Specific Properties |
|---|---|
| `usageGrant` | `grantId` (= UID), `subjectUID`, `actingPartyUID`, `purpose`, `granteeParticipants` (json, Liste), `dataCategories` (json), `scope` (`CASE`/`STANDING`), `requestId` (bei `CASE`), `useCaseId`, `instrumentVersion`, `grantedAt`, `identificationMethod`, `evidenceRef`, `evidenceHash`, `representationChannel` |
| `dataspaceCase` | `requestId` (= UID), `useCaseId`, `useCaseVersion`, `offeringId`, `subjectUID`, `submittedByUID`, `submittedByRole` (`INTERMEDIARY`/`SELF`), `identificationMethod`, `identityNumberSource`, `nationalId`, `grantUIDs` (json), `plotUIDs` (json), `payloadUIDs` (json), `capturedOnDeviceId`, `capturedAt`, `capturedGeolocation` (json `{latitude, longitude, accuracyM}`), `representationChannel` |
| `creditApplication` | `requestId`, `requestedAmount` (json Geld), `loanPurpose`, `requestedTermMonths` (int), `repaymentPreference` (`MONTHLY`/`AT_HARVEST`/`QUARTERLY`) |
| `riskAssessment` | `requestId`, `provider` (`WHISP`), `analysedGeometryHash`, `geometryType` (`Point`/`Polygon`), `riskPCrop`, `riskACrop`, `riskTimber`, `eudrRiskLevel`, `fullResultRef` (Storage-Pfad), `fullResultHash`, `analysedAt`, `whispApiVersion` |
| `dataspaceResponse` | `requestId`, `eventId`, `eventType`, `occurredAt`, `receivedAt`, `caseState`, `providerParticipantId`, `normalized` (json), `rawPayloadHash` |
| `creditOffer` | `requestId`, `offerId`, `institutionId`, `institutionName`, `amount` (json Geld), `nominalAnnualRate`, `effectiveAnnualRate`, `effectiveAnnualRateSource`, `totalCostOfCredit` (json Geld), `totalCostOfCreditSource`, `termMonths`, `gracePeriodMonths`, `fees` (json Geld), `repaymentSchedule`, `validUntil`, `conditionsText`, `derivationVersion`, `displayOrder` |
| `dataspaceOffering` | nur Firestore `TFC_ds_offerings`, kein openRAL-Objekt in Release 1 (Template existiert für spätere Katalog-Übernahme) |

Zinssätze sind Dezimalstrings in Prozent p. a. (`"18.50"`). `*Source` ∈ `QUOTED`, `DERIVED`, `UNAVAILABLE`.

### 1.2 Methoden

`executor` = Nutzerobjekt der handelnden Partei; bei `recordDataspaceEvent` das Systemobjekt
`{"identity": {"UID": "tfc-dataspace-gateway", "name": "TFC Dataspace Gateway"}, "template": {"RALType": "human"}}`.

| RALType | inputObjects (role) | outputObjects (role) | Specific Properties |
|---|---|---|---|
| `grantDataUsage` | Bauer (`subject`) | `usageGrant` (`grant`) | `purpose`, `requestId`, `consentStatementVersion`, `consentStatementHash` |
| `revokeDataUsage` | `usageGrant` alt (`grant`) | `usageGrant` neu, `withdrawnAt` gesetzt (`grant`) | `grantId`, `withdrawnAt`, `withdrawalChannel`, `reason` |
| `submitDataspaceCase` | Bauer (`subject`), Felder (`plot`), Grants (`grant`) | `dataspaceCase` (`case`), `creditApplication` (`payload`) | `requestId`, `useCaseId`, `offeringId` |
| `attachCaseEvidence` | `dataspaceCase` (`case`) | Bildobjekte (`evidence`) | `requestId`, `evidenceType`, `evidenceHash`, `note` |
| `acceptDataspaceOffer` | `dataspaceCase` (`case`), `creditOffer` (`offer`), Bauer (`subject`) | – | `requestId`, `offerId`, `acceptedAt`, `identificationMethod`, `evidenceRef`, `evidenceHash`, `acceptanceGeolocation` (json), `confirmationTextVersion` |
| `withdrawDataspaceCase` | `dataspaceCase` (`case`) | – | `requestId`, `reason`, `withdrawnAt` |
| `recordDataspaceEvent` | `dataspaceCase` (`case`) | `dataspaceResponse` (`response`), `creditOffer`… (`offer`), `riskAssessment` (`riskAssessment`) | `requestId`, `eventId`, `eventType`, `actingPartyUID`, `subjectUID` |

Alle Client-Methoden: `methodState = finished`, signiert (`setObjectMethod(…, true, true)`).
Der Gateway schreibt nie in Client-Objekte; Zustand lebt in `TFC_ds_*` und in neuen
`dataspaceResponse`-Objekten.

`identificationMethod` ∈ `QR_CARNET`, `DOCUMENT_SIGHTED`, `GEOREF_PHOTO`, `SELF_ACCOUNT`.
`identityNumberSource` ∈ `QR`, `OCR_CONFIRMED`, `OCR_CORRECTED`, `TYPED`, `REGISTRY`.
`representationChannel` ∈ `FIELD_APP_ASSISTED` (DCL 1/2 vor Ort), `FIELD_APP_SELF`, `PORTAL`, `API`.

---

## 2. Fallzustände (Gateway, `TFC_ds_cases/{requestId}.caseState`)

```
SUBMITTED ─► WAITING_FOR_GRANTS ─► RISK_ANALYSIS_PENDING ─► READY_TO_PUBLISH ─► PUBLISHED ─► TRANSFERRED
                       │                    │  ▲
                       │                    ▼  │ (Retry mit Backoff)
                       │           RISK_ANALYSIS_FAILED
TRANSFERRED ─► UNDER_ANALYSIS ─► PRE_APPROVED ─► MARKETPLACE_OPEN ─► OFFERS_AVAILABLE ─► ACCEPTANCE_SENT ─► ACCEPTED
                              └► REJECTED_EUDR                   └► NO_OFFERS
ACCEPTED ─► DISBURSEMENT_PENDING ─► GUARANTEE_ISSUED ─► GUARANTEE_EXPIRED | GUARANTEE_CANCELLED | GUARANTEE_REVOKED
jederzeit vor Entscheidung: WITHDRAWN;   Grant widerrufen: GRANT_WITHDRAWN;   ACCEPTANCE_SENT ─► OFFERS_AVAILABLE (ACCEPTANCE_REJECTED)
Ungültig/abgelehnt im Gateway: INVALID (z. B. Duplikat-DNI-Konflikt, fehlende Geometrie)
```

Terminal: `REJECTED_EUDR`, `NO_OFFERS`, `GUARANTEE_EXPIRED`, `GUARANTEE_CANCELLED`, `GUARANTEE_REVOKED`, `WITHDRAWN`, `GRANT_WITHDRAWN`, `INVALID`.

Jeder Zustandswechsel, den die App anzeigen soll, erzeugt eine `recordDataspaceEvent`-Methode mit
`eventType = CASE_STATE` (intern) oder dem Typ des eingehenden Ereignisses. Die App leitet die
Anzeige ausschließlich aus den `dataspaceResponse`-Objekten des Falls ab (neueste `occurredAt`
gewinnt, Tabelle §6.4 im Entwurf, Code `lib/use_cases/ggms_credit/ggms_status_map.dart`).

---

## 3. Gateway ↔ Connector (Kurzfassung, Details in der OpenAPI)

Authentifizierung: `Authorization: Bearer <Firebase-ID-Token>` des Connector-Dienstkontos mit
Rolle `SUPERADMIN` oder `tfcAdmin` (wie IHCafé-Connector).

| Endpunkt | Richtung | Zweck |
|---|---|---|
| `POST /dsOutboundFeed` | Connector liest | Ereignisse Gateway → Dataspace, append-only, `seq` aufsteigend |
| `POST /dsOutboundAck` | Connector schreibt | Commit des Cursors + Ergebnis je Ereignis (Dataset-ID, Fehler) |
| `POST /dsInboundEvents` | Connector schreibt | Ereignisse aus dem Dataspace (IF-07), idempotent auf `eventId`, 200 erst nach dauerhafter Speicherung |
| `POST /dsCasePayload` | Connector liest | Payload-Projektion (mit Personendaten) zur Übertragung unter Vertrag; prüft Grant + Empfänger |
| `POST /dsCatalog` | Connector liest | aktuelle Katalog-Projektion aller veröffentlichten Fälle (Resync) |
| `POST /dsOfferingsUpsert` | Connector schreibt | Offerings aus fremden Katalogen (Consumer-Seite) |
| `GET /dsHealth` | Connector liest | Feed-Stände, Rückstau, Version |

Outbound-Ereignistypen: `DATASET_PUBLISH`, `DATASET_WITHDRAW`, `OFFER_ACCEPTANCE`, `CASE_WITHDRAWN`,
`GRANT_WITHDRAWN`, `EVIDENCE_ADDED`.

Inbound-Ereignistypen: `TRANSFER_COMPLETED`, `CASE_RECEIVED`, `EUDR_DECISION`, `OFFER_LIST`,
`ACCEPTANCE_RECEIPT`, `GUARANTEE_STATUS`, `EVIDENCE_DEFECT`, `CASE_CLOSED`, `REPRESENTATION_TRANSFERRED`.

Ereignisumschlag (beide Richtungen):

```json
{ "eventId": "uuid", "eventType": "OFFER_LIST", "occurredAt": "2026-12-01T09:00:00Z",
  "requestId": "uuid", "useCaseId": "ggms.credit", "participantId": "confianza",
  "schemaVersion": "fmds-tfc/1.0", "payload": { } }
```

---

## 4. App ↔ Cloud (Callables, alle `Authorization: Bearer <ID-Token>`)

| Endpunkt | Zweck |
|---|---|
| `POST /dsListOfferings` | `{country, role}` → Offerings für den Marktplatz (lesend, gecacht in Hive) |
| `POST /dsGetUseCase` | `{useCaseId}` → Deskriptor (§5 Entwurf) |
| `POST /dsRegisterDevice` | `{deviceId, fcmToken}` → Benachrichtigungen an das erfassende Gerät |
| `POST /dsCaseStatus` | `{requestIds[]}` → technischer Zustand (nur für eigene Fälle; Diagnose, die Anzeige kommt aus dem Sync) |

`checkWhispGeoJson`/`checkWhispWkt` verlangen ab jetzt ein ID-Token (AP0).
