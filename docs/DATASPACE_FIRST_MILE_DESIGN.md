# TraceFoodChain als Dataspace-Client für die First Mile

## Entwurf: generische Dataspace-Anbindung, Marktplatz und neue Einstiegs-UI für Bauern und Händler

| Feld | Wert |
|---|---|
| Status | Entwurf zur Diskussion, Version 0.1, 29.11.2026 |
| Anlass | Zweiter Business-Workflow im Honduras Coffee Data Space: Garantía Verde (GGMS) von Confianza |
| Bezug | GGMS SRS v2.4/2.5 (D1), TFC Implementation Brief, `if10-openapi.yaml` v1.1.0, IHCAFE_SYNC.md (Cloud-Repo) |
| Geltungsbereich | TFC App, TFC Cloud (Cloud Functions), TFC Data Space Adapter |
| Nicht betroffen | Registrar, Registrar Coordinator, Country Coordinator (RegistrarScreen, QC) |

---

## 0. Kurzfassung

1. **TFC bekommt eine Dataspace-Schicht, die nicht GGMS-spezifisch ist.** Garantía Verde ist der erste *Use Case*, der darauf läuft, nicht die Architektur selbst. Was generisch ist: Identität und Vertretung (wer handelt für wen), Datennutzungsfreigaben (Consent als ODRL-fähiges Objekt), Fälle mit Zustandsmodell und Ereignissen aus dem Dataspace, und ein Marktplatz, der Angebote aus dem Dataspace anzeigt.
2. **Die App spricht nie direkt mit dem Dataspace.** App → TFC Cloud (über den bestehenden openRAL-Sync, offline-fähig) → *TFC Dataspace Gateway* (neue Cloud-Komponente) → *TFC Data Space Adapter* (unser Connector, DSP-Provider- und später auch Consumer-Seite). Das ist durch die Anforderungen ohnehin erzwungen (DC-3 keine Credentials auf dem Gerät, C-3 offline, TFC-F-30 Whisp-Key nur serverseitig) und macht die App gegenüber Connector-Technologie und Protokollversion austauschbar (IF-09).
3. **TFC ist im Dataspace der Participant, Bauer und Händler sind Sub-Participants.** TFC handelt *im Auftrag* des Bauern auf Grundlage einer signierten, zweckgebundenen Freigabe. Das Modell ist so gebaut, dass Bauern später eine eigene Dataspace-Identität (DID/VC) bekommen können, ohne dass sich Payloads oder Fachlogik ändern.
4. **Alles, was rechtlich zählt, ist ein signiertes openRAL-Objekt oder eine signierte openRAL-Methode**: Freigabe, Widerruf, Antrag, Annahme eines Angebots. TFC hat dafür bereits Schlüsselverwaltung und digitale Signaturen. Das deckt die Forderung „Annahme rechtlich dem Bauern zuordenbar“ (TFC-F-22/23) besser ab als ein reines Audit-Log.
5. **Die Einstiegs-UI für Bauer, Händler und Verarbeiter wird neu gebaut**: eine Bottom-Navigation mit *Inicio* (Aufgaben), *Comercio* (Kauf/Verkauf, das heutige ItemsList + SpeedDial), *Mercado* (Marktplatz), *Solicitudes* (Fälle) und *Productores* (Bauern, mit denen ich arbeite, inkl. ihrer Freigaben). Der Registrar-Bereich bleibt, wie er ist.
6. **Der bestehende IHCafé-Workflow wird als „Use Case 1“ in dasselbe Modell eingeordnet**, aber nicht sofort umgebaut. Er liefert das Muster für den Gateway (abgeleitete Collection, die nie von Clients beschrieben wird).

---

## 1. Ausgangslage im Code

| Bereich | Heute | Bedeutung für den Entwurf |
|---|---|---|
| Einstieg | [splash_screen.dart:762](../lib/screens/splash_screen.dart#L762) routet `registrar` → `/registrar`, alles andere → `HomeScreen` | Weiche bleibt, nur der Nicht-Registrar-Zweig bekommt eine neue Shell |
| Home | [home_screen.dart](../lib/screens/home_screen.dart): AppBar mit Inbox/Sync/Settings, Body ist immer `TraderScreen` (der `switch` hat für alle Rollen denselben Zweig), Aktionen nur über SpeedDial | Die Seite ist faktisch eine Containerliste; es gibt keinen Ort für Aufgaben, Angebote oder Fälle |
| Aktionen | [role_based_speed_dial.dart](../lib/widgets/role_based_speed_dial.dart): Farmer-Einträge sind `TODO`, Trader hat Kaufen/Aggregieren/Leer-Item, Verkauf device-to-cloud „not implemented“ | Aktionen sollten in eine Registry, die die neue Shell und der SpeedDial gemeinsam nutzen |
| Rollen | [roles.dart](../lib/repositories/roles.dart) und `RoleManagementService` (`Farmer`, `Trader`, `Processor`, `Importer`, `registrar`, `registrarCoordinator`, `countryCoordinator`, Admins) | Rolle bestimmt Shell; Marktplatz-Angebote filtern nach Rolle und Land |
| Kauf/Verkauf | `stepper_first_sale.dart`, `stepper_buy_coffee.dart`, `stepper_sell_coffee.dart` über openRAL-Methoden (`changeOwner`, `changeContainer`, `generateDigitalSibling`) | Bleibt fachlich unverändert und zieht in den Tab *Comercio* |
| Sync | openRAL-Objekte/-Methoden, gehasht und signiert; Outbox-Buchführung bewusst in Neben-Boxen ([sync_outbox_service.dart](../lib/services/sync_outbox_service.dart)) | Dataspace-Zustand darf **nicht** in die openRAL-Dokumente geschrieben werden, sonst brechen Hashes. Gateway-Zustand lebt in eigenen Collections |
| Identität | DNI-Regeln und OCR-Kandidaten ([national_id.dart](../lib/helpers/national_id.dart), [id_card_ocr_service.dart](../lib/services/id_card_ocr_service.dart)), QR-Scan, Signaturen ([digital_signature.dart](../lib/helpers/digital_signature.dart)) | TFC-F-02 bis F-05 sind zu großen Teilen da; es fehlt die Erfassung *wie* die Nummer zustande kam (`identityNumberSource`) |
| Consent | Bei der Registrierung wird das R13-Formular **fotografiert** (`_consentFormPhoto` in `stepper_registrar_registration.dart`) | Kein strukturierter, prüfbarer Consent mit getrennten Zwecken – das ist die größte fachliche Lücke für GGMS |
| Whisp | [whisp_api_service.dart](../lib/services/whisp_api_service.dart) ruft Cloud-Proxy `checkWhispGeoJson` synchron aus der App | Für GGMS muss der Aufruf in der Cloud aus dem Fall heraus passieren (Consent-Gate, voller Datensatz, Geometrie-Hash, keine Wiederverwendung) |
| IHCafé | Cloud pflegt `TFC_ihcafe_sync` je QC-freigegebenem Plot; externer Connector liest und meldet Pushes zurück | Bewährtes Muster: abgeleitete Collection + Feed + Rückmeldung. Der Gateway übernimmt es |

**Sicherheitsbefund am Rande (unabhängig von GGMS, aber relevant für TFC-N-05/DC-3):** Der Whisp-API-Key steht im Klartext in `functions/src/check_whisp.ts`, und `checkWhispGeoJson` wird von der App ohne `Authorization`-Header aufgerufen. Damit kann jeder, der die URL kennt, das TFC-Whisp-Kontingent nutzen. Vor GGMS: Key nach Secret Manager (`defineSecret`), Proxy nur mit Firebase-ID-Token, Key rotieren.

---

## 2. Begriffe und Rollen im Dataspace

| Begriff | Bedeutung in diesem Entwurf |
|---|---|
| **Participant** | Organisation mit eigener Dataspace-Identität und eigenem Connector. Hier: TFC (betrieben von Permarobotics), Confianza, IHCafé, später weitere |
| **Sub-Participant** | Person oder Betrieb, der über einen Participant am Dataspace teilnimmt. Hier: Bauer (Productor) und Händler (Intermediario). Hat in TFC ein openRAL-`human`-Objekt, aber (noch) keine eigene Dataspace-Identität |
| **Datensubjekt** | Der Bauer, um dessen Daten (Person, DNI, Parzellen, Kredit) es geht |
| **Handelnde Partei** (`submittedByRef`) | Wer das Gerät bedient und an wen Angebote/Status zurückgehen. Meist Händler, beim Selbstbedienungsfall der Bauer selbst (TFC-F-41) |
| **Use Case** | Ein fachlicher Ablauf über den Dataspace mit eigenem Zustandsmodell, eigenen Zwecken und eigenen Nachrichten. UC-1: Parzellen an IHCafé. UC-2: Garantía Verde |
| **Angebot (Offering)** | Was ein Participant im Dataspace anbietet, z. B. „Microcrédito con Garantía Verde“ von Confianza. Erscheint im Marktplatz |
| **Fall (Case)** | Eine konkrete Inanspruchnahme eines Offerings durch einen Bauern, z. B. ein Kreditantrag. Hat eine ID (`requestId`), ein Zustandsmodell und eine Ereignishistorie |
| **Antwort (Response)** | Was zu einem Fall aus dem Dataspace zurückkommt: Entscheidung, Kreditangebote, Status |
| **Freigabe (UsageGrant)** | Der strukturierte, signierte Consent des Bauern für einen Zweck gegenüber bestimmten Empfängern. Wird zur ODRL-Policy des veröffentlichten Datasets |

### 2.1 Wer ist wer für welche Rolle

| TFC-Rolle | Neue Shell | Marktplatz | Kauf/Verkauf | Fälle | Productores |
|---|---|---|---|---|---|
| `Farmer` | ja | für sich selbst | eigene Ernte übergeben | eigene | – (nur „Mis datos“) |
| `Trader` | ja | für Bauern, mit denen er arbeitet | ja | die er eingereicht hat | ja |
| `Processor` | ja | später (z. B. Abnahmeangebote) | ja | die er eingereicht hat | ja |
| `Importer` | ja, Tabs reduziert | später | ja | – | – |
| `registrar`, `registrarCoordinator`, `countryCoordinator` | **nein**, bleibt RegistrarScreen | – | – | – | – |
| `SUPERADMIN`, `tfcAdmin` | ja + Admin-Einträge | alle | ja | alle (lesend) | alle |

---

## 3. Architektur

### 3.1 Schichten

```
┌──────────────────────────── TFC App (Android / Web) ────────────────────────────┐
│  First-Mile-Shell: Inicio · Comercio · Mercado · Solicitudes · Productores       │
│        │                    │                      │                             │
│  Use-Case-Module       Dataspace-Client-Kern  (generisch)                        │
│  (ggms.credit,         ─ ActingContext (wer handelt für wen)                     │
│   ihcafe.plots, …)     ─ GrantRepository  (Freigaben, Widerruf)                  │
│                        ─ CaseRepository   (Fälle, Ereignisse, Statusanzeige)     │
│                        ─ MarketplaceRepository (Offerings, Antworten)            │
│                        ─ ActionRegistry   (Aktionen je Rolle/Use Case)           │
│        └──────── openRAL-Objekte/-Methoden, signiert, Offline-Outbox ────────────┘
                                   │  IF-01 (bestehender Sync + wenige Callables)
┌──────────────────────────── TFC Cloud (Firebase) ───────────────────────────────┐
│  TFC_objects / TFC_methods   (Wahrheit, signiert, von Clients geschrieben)       │
│        │ onRalMethodChanged                                                      │
│  TFC Dataspace Gateway  (neu, Cloud Functions)                                   │
│   ─ Case Orchestrator   (Zustandsmaschine je Use Case)                           │
│   ─ Grant Registry      (Freigaben → ODRL; Widerruf → Rückzug + Benachrichtigung) │
│   ─ Evidence Service    (Whisp async, Hashes, Aufbewahrung)                      │
│   ─ Projection Service  (Katalog-Projektion ≠ Payload-Projektion)                │
│   ─ Inbound Handler     (Ereignisse aus dem Dataspace → openRAL-Methoden)        │
│   ─ Offer Derivation    (TFC-F-42)                                               │
│   ─ Notification        (FCM an das erfassende Gerät)                            │
│  TFC_ds_cases · TFC_ds_grants · TFC_ds_outbound · TFC_ds_inbound · TFC_ds_offerings│
│   (abgeleitet, nie von Clients beschrieben – Muster TFC_ihcafe_sync)             │
└──────────────────────────────────┬──────────────────────────────────────────────┘
                                   │  Gateway-API (intern, Feed + Cursor)
┌──────────────── TFC Data Space Adapter (unser Connector) ───────────────────────┐
│  Provider: Katalog (DCAT + ODRL), Contract Negotiation, Transfer                 │
│  Consumer (später): Kataloge anderer Participants lesen → Offerings              │
│  IF-09: Participant-Authentifizierung, austauschbar                              │
└──────────────────────────────────┬──────────────────────────────────────────────┘
                     Dataspace Protocol (IF-02, IF-04, IF-07)
                                   │
                  Confianza Connector → IF-10 → Confianza Core
```

### 3.2 Warum der Gateway zwischen Cloud und Connector sitzt

- **Der Connector bleibt fachfrei.** Er kennt Datasets, Policies, Verträge und Transfers, aber keine Kreditanträge. Ein zweiter Use Case braucht dann einen neuen Gateway-Use-Case, keinen neuen Connector.
- **Die Schnittstelle Gateway ↔ Adapter ist dieselbe Art Feed wie IF-10**: append-only, at-least-once, idempotent auf der Event-ID, Commit erst nach dauerhafter Speicherung. Wir bauen das Muster einmal und verwenden es zweimal (und dokumentieren es als Teil des generischen Profils, §10).
- **Datenschutzgrenze an einer Stelle.** Die Projektion „was darf in den Katalog“ (TFC-F-15) und „was geht nur unter Vertrag“ wird im Gateway gebaut, mit einem Test, der fehlschlägt, sobald ein personenbezogenes Feld in die Katalog-Projektion gerät.
- **Datenresidenz (C-9).** Gateway und Adapter laufen in `europe-west3` (Frankfurt) wie die bestehenden Functions. Die Ablage „in Honduras nach Auslieferung“ betrifft die Empfänger; für TFC ist zu klären, ob TFC selbst nach Auslieferung Daten in Honduras halten muss (offener Punkt O-7).

### 3.3 App „und/oder“ Cloud: Empfehlung

Nur die **Cloud** ist an den Dataspace angebunden. Die App ist ein *Client des Dataspace-Kerns in der TFC Cloud*. Gründe: Credentials (DC-3), Offline (C-3), Signaturprüfung und Aufbewahrung zentral (D-1, D-4), und eine Protokoll- oder Identitätsänderung im Dataspace erfordert kein App-Update im Feld. Die App braucht genau zwei Wege zur Cloud: den bestehenden openRAL-Sync für alles, was signiert und offline erfasst wird, und wenige lesende Callables für Dinge, die nur online sinnvoll sind (Marktplatz-Katalog aktualisieren, Ableitung neu rechnen).

---

## 4. Generisches Datenmodell (openRAL)

Alle `definition`-Texte der Templates sind englisch. Namen sind Vorschläge; sie gehören am Ende in die openRAL-Templates (`getOpenRALTemplate`) und werden wie die bestehenden Templates verteilt.

### 4.1 Objekte

| Template | Zweck | Wichtige specificProperties | Eigentümer |
|---|---|---|---|
| `dataspaceOffering` | Ein Angebot im Marktplatz | `offeringId`, `useCase` (z. B. `ggms.credit`), `providerParticipantId`, `title`/`summary` je Sprache, `countries[]`, `eligibleRoles[]`, `requiredPurposes[]`, `validFrom/Until`, `catalogSource` (`STATIC`, `DATASPACE_CATALOG`) | System (Gateway), nur lesend für Clients |
| `usageGrant` | Freigabe eines Zwecks | `grantId`, `subjectRef` (Bauer), `purpose` (`CREDIT_APPLICATION`, `DEFORESTATION_RISK_ANALYSIS`, `PLOT_REGISTRY_SHARING`, …), `granteeParticipants[]`, `dataCategories[]`, `scope` (`CASE` + `caseRef` oder `STANDING`), `instrumentVersion`, `grantedAt`, `identificationMethod`, `evidenceRef` + `evidenceHash`, `withdrawnAt`, `withdrawalChannel` | Bauer (`currentOwners`), Zugriff für handelnde Partei |
| `dataspaceCase` | Ein Fall | `requestId` (= openRAL-UID, clientseitig erzeugt, TFC-F-13), `useCase`, `offeringRef`, `subjectRef`, `submittedByRef`, `submittedByRole` (`INTERMEDIARY`, `SELF`), `identificationMethod`, `grantRefs[]`, `payloadRefs[]` (z. B. `creditApplication`, Plots), `capturedOnDeviceId` | Bauer, Zugriff für handelnde Partei |
| `creditApplication` | Use-Case-spezifische Nutzlast (UC-2) | `requestedAmount {value, currency}` als Dezimalstring, `purpose`, `requestedTermMonths`, `repaymentPreference` | wie Fall |
| `riskAssessment` | Whisp-Ergebnis zum Fall | wie SRS §3.4.2; zusätzlich `fullResultRef` (Storage), `analysedGeometryHash` | System (Gateway), Signatur TFC-Systemschlüssel |
| `dataspaceResponse` | Was aus dem Dataspace zurückkommt | `responseType` (`EUDR_DECISION`, `OFFER_LIST`, `GUARANTEE_STATUS`), `caseRef`, `eventId` (Idempotenz), `receivedAt`, Rohpayload-Ref + Hash, normalisierte Felder | System (Gateway) |
| `creditOffer` | Einzelnes Kreditangebot | Felder SRS §3.4.2 + `effectiveInterestRateSource`, `totalCostOfCreditSource` (`QUOTED`/`DERIVED`/`UNAVAILABLE`), `derivationVersion` | System (Gateway) |

Bestehende Objekte werden referenziert, nicht dupliziert: Farmer (`human`), Farm, Field (Plot mit Geometrie), Bilder (`createImageObject`).

### 4.2 Methoden (signiert, offline erfassbar)

| Methode | Wer | Wirkung |
|---|---|---|
| `grantDataUsage` | handelnde Partei, mit Identitätsnachweis des Bauern | legt `usageGrant` an. Nachweis: Carnet-QR-Scan oder georeferenziertes Foto des Bauern/Formulars |
| `revokeDataUsage` | Bauer oder handelnde Partei, später auch TFC-Support über die im R13-Formular genannten Kanäle (O-4) | setzt `withdrawnAt`; Gateway zieht Katalogeinträge zurück und benachrichtigt Empfänger (D-3) |
| `submitDataspaceCase` | handelnde Partei | Fall verlässt `DRAFT`. Gateway übernimmt ab hier |
| `attachCaseEvidence` | handelnde Partei | Nachreichen von Nachweisen an einen bestehenden Fall (TFC-F-35, *Should*) |
| `acceptDataspaceOffer` | Bauer, nachgewiesen per QR oder Geofoto, ausgeführt auf dem Gerät der handelnden Partei | genau ein Angebot je Fall (TFC-F-22/23). Signiert, mit Angebots-ID, Koordinaten, Zeit, Evidenz-Hash |
| `withdrawDataspaceCase` | handelnde Partei / Bauer | Rücknahme vor Entscheidung (TFC-F-16) |
| `recordDataspaceEvent` | **nur Gateway** (TFC-Systemschlüssel) | hängt eine `dataspaceResponse` an den Fall; dadurch landet sie per Sync auf dem Gerät |

**Warum Ereignisse als Methoden:** Die App muss dafür nichts Neues lernen. Fall, Antworten und Statuswechsel kommen über den Sync, den es schon gibt; die Statusanzeige wird aus der Methodenhistorie des Falls abgeleitet (§6.4). Ein Auditor kann jeden Schritt über `methodHistoryRef` und Signaturen nachvollziehen (O-2).

### 4.3 Gateway-Collections (abgeleitet, nie von Clients beschrieben)

| Collection | Inhalt |
|---|---|
| `TFC_ds_cases/{requestId}` | technischer Zustand des Falls: `caseState` (SRS §3.4.3), `whispJob`, Veröffentlichungsstatus, Vertrags-ID, letzter Cursor, Fehler, `nextRetryAt` |
| `TFC_ds_grants/{grantId}` | aktive Freigaben je Subjekt und Zweck, abgeleitete ODRL-Policy, Liste der Empfänger, die Daten erhalten haben (für Widerruf) |
| `TFC_ds_outbound/{eventId}` | Feed Gateway → Adapter (Veröffentlichen, Zurückziehen, Annahme senden) |
| `TFC_ds_inbound/{eventId}` | Feed Adapter → Gateway (Ereignisse aus IF-07), mit Commit-Stand |
| `TFC_ds_offerings/{offeringId}` | Marktplatz-Katalog, statisch gepflegt oder aus Dataspace-Katalogen gelesen |
| `TFC_ds_usecases/{useCaseId}` | Use-Case-Deskriptoren (§5) – wie `TFC_countries` per Konfiguration statt Code |

---

## 5. Use-Case-Deskriptor: was „generisch“ konkret heißt

Ein Use Case wird nicht komplett aus Konfiguration gerendert – das wird bei Bildschirmen wie dem Angebotsvergleich unehrlich generisch. Stattdessen: **Deskriptor für alles Deklarierbare, Code-Modul für die zwei, drei Screens, die fachlich eigen sind.**

```jsonc
// TFC_ds_usecases/ggms.credit  (Version wird in jedem Fall mitgeführt)
{
  "useCaseId": "ggms.credit",
  "version": "1.0.0",
  "provider": { "participantId": "confianza", "displayName": "Confianza" },
  "countries": ["HN"],
  "eligibleRoles": ["Trader", "Processor", "Farmer"],
  "subject": "farmer",
  "identification": {
    "atSubmission": ["QR_CARNET", "DOCUMENT_SIGHTED"],
    "atAcceptance": ["QR_CARNET", "GEOREF_PHOTO"],
    "gnssAccuracyMaxM": 20
  },
  "purposes": [
    { "purpose": "CREDIT_APPLICATION", "required": true,
      "grantees": ["confianza", "confianza.fi-network"],
      "dataCategories": ["PERSON", "NATIONAL_ID", "PLOT_GEOMETRY", "CREDIT_DATA"],
      "scope": "CASE", "instrument": "R13-2026-08-19" },
    { "purpose": "DEFORESTATION_RISK_ANALYSIS", "required": true,
      "grantees": ["whisp"], "dataCategories": ["PLOT_GEOMETRY"],
      "scope": "CASE", "instrument": "R13-2026-08-19" }
  ],
  "inputs": { "module": "ggms.creditApplication" },      // Code-Modul
  "preSubmitChecks": ["plotGeometryRule.eudr", "completeness"],
  "evidence": [{ "type": "WHISP", "perCase": true, "reuse": false }],
  "catalogProjection": ["datasetType", "region", "commodity", "createdAt", "riskPCrop", "requestId"],
  "inboundEvents": ["EUDR_DECISION", "OFFER_LIST", "GUARANTEE_STATUS"],
  "responseModule": "ggms.offerComparison",                // Code-Modul
  "statusDisplay": "ggms.statusMap.v1",                    // Tabelle §6.4
  "terminalStates": ["REJECTED_EUDR", "NO_OFFERS", "GUARANTEE_EXPIRED",
                     "GUARANTEE_CANCELLED", "GUARANTEE_REVOKED"]
}
```

Generisch, also für jeden Use Case gleich gebaut:

- Vertretung und Identifikation (QR / Dokument / Geofoto) mit Ergebnis `identificationMethod` und `identityNumberSource`
- Freigabe-Dialog aus `purposes[]` (je Zweck ein eigener Schritt, eigene Bestätigung – TFC-F-10)
- Fall anlegen, offline speichern, synchronisieren, Status anzeigen, Ereignisse empfangen, Push-Benachrichtigung
- Katalog-/Payload-Projektion, Veröffentlichen, Zurückziehen
- Widerruf und dessen Weitergabe

Use-Case-spezifisch, als Dart-Modul registriert (`UseCaseModuleRegistry`): Eingabeformular, Vorprüfungen, Antwort-Screen. Für GGMS: `CreditApplicationForm`, `OfferComparisonScreen`, `AcceptOfferFlow`.

---

## 6. Neue Einstiegs-UI für Bauer, Händler, Verarbeiter

### 6.1 Leitlinien

- **Aufgaben vor Daten.** Der erste Bildschirm sagt, was jetzt zu tun ist (Angebot läuft morgen ab, Fall wartet auf Nachweis, 3 Fälle noch nicht hochgeladen), nicht welche Container existieren.
- **Für wen handle ich?** Immer sichtbar, sobald ein Bauer im Spiel ist: ein „Productor activo“-Chip oben. Beim Selbstbedienungsfall steht dort „Yo mismo“. Kein eigener Ablauf für den Bauern selbst (TFC-F-41).
- **Warten sichtbar machen, nicht verstecken.** Fälle zeigen vergangene Zeit, keinen ausgedachten Fortschritt. Kein Text, der eine Antwort am selben Tag suggeriert (P-4).
- **Neutralität im Marktplatz.** Keine Sortierung nach Attraktivität, keine Hervorhebung, keine Vorauswahl (DC-5). Reihenfolge der Angebote innerhalb eines Falls zufällig, aber pro Fall stabil – so bevorzugt auch die Liste niemanden.
- **Offline als Normalfall.** Jeder Tab funktioniert ohne Netz mit lokalem Stand; nur „Mercado → aktualisieren“ braucht Netz und sagt das.
- **Spanisch für Farmer-Texte in einfacher Sprache** (O-1); Texte für Consent und Ablehnungsgründe werden mit Confianza und einem Bauernvertreter geprüft.

### 6.2 Navigation

```
┌──────────────────────────────────────────┐
│ ☰  TraceFoodChain        ⟳  🔔3  👤      │  AppBar: Sync, Inbox/Benachrichtigungen, Profil
│ [Productor activo: María López ▾]        │  nur wenn gesetzt
├──────────────────────────────────────────┤
│                                          │
│              Inhalt des Tabs             │
│                                          │
├──────────────────────────────────────────┤
│ Inicio  Comercio  Mercado  Solicitudes  Productores │
└──────────────────────────────────────────┘
```

Breite Bildschirme (Web, Tablet): `NavigationRail` links statt Bottom-Navigation, gleiche Ziele. Der Tab *Productores* fehlt beim Bauern; dort gibt es stattdessen *Mis datos*.

### 6.3 Tabs im Detail

**Inicio – Aufgaben und Lage**

```
┌──────────────────────────────────────────┐
│ Buenos días, Juan                        │
│                                          │
│ PARA HACER                               │
│ ┌──────────────────────────────────────┐ │
│ │ 💰 2 ofertas de crédito para María L. │ │
│ │    vencen en 3 días      [Ver ofertas]│ │
│ └──────────────────────────────────────┘ │
│ ┌──────────────────────────────────────┐ │
│ │ ⬆ 3 solicitudes sin enviar            │ │
│ │    se envían con conexión  [Detalles] │ │
│ └──────────────────────────────────────┘ │
│                                          │
│ EN ESPERA                                │
│  Pedro R. · Con Confianza · hace 2 días  │
│  Ana M.   · Revisando la parcela · 4 h   │
│                                          │
│ ACCESOS RÁPIDOS                          │
│ [Comprar café] [Nueva solicitud] [Escanear carnet] │
└──────────────────────────────────────────┘
```

Quellen: Fälle mit fälligen Aktionen, Outbox-Stand (`SyncOutboxService`), Inbox (bestehende `inbox`), ablaufende Angebote. Die Schnellzugriffe kommen aus der `ActionRegistry` (Rolle × Land × aktive Use Cases).

**Comercio – Kauf und Verkauf**

Die heutige Containerliste (`ItemsList`) mit Suche/Filter, plus die Aktionen des bisherigen SpeedDials als feste Buttons/FAB: *Comprar café* (`StepperBuyCoffee`/First Sale), *Vender*, *Agregar*, *Recibir (QR)*. Fachlich unverändert; das Ziel ist nur, dass der SpeedDial nicht mehr der einzige Weg zu jeder Aktion ist. Der SpeedDial verliert dabei seine Debug-`print`s und liest aus der `ActionRegistry`.

**Mercado – Marktplatz**

```
┌──────────────────────────────────────────┐
│ Mercado                    Honduras ▾    │
│ [Todos] [Crédito] [Venta] [Servicios]    │
│                                          │
│ ┌──────────────────────────────────────┐ │
│ │ 🌱 Microcrédito con Garantía Verde    │ │
│ │ Confianza · bancos y cooperativas     │ │
│ │ Crédito para productores con parcela  │ │
│ │ registrada. Se revisa la deforestación│ │
│ │ de la parcela.                        │ │
│ │ Requiere: carnet o DNI, parcela,      │ │
│ │ 2 autorizaciones          [Solicitar] │ │
│ └──────────────────────────────────────┘ │
│                                          │
│ Próximamente: ofertas de compra de café, │
│ seguros, insumos …                       │
│ Actualizado hace 6 h · sin conexión      │
└──────────────────────────────────────────┘
```

Karten kommen aus `dataspaceOffering`. „Solicitar“ startet den generischen Antragsablauf (§6.5). Ein Offering, für das der aktive Bauer schon einen offenen Fall hat, zeigt „Solicitud en curso“ statt „Solicitar“.

**Solicitudes – Fälle**

Liste aller Fälle, gruppiert nach *Requiere acción* / *En espera* / *Cerradas*. Detailansicht mit Zeitleiste aus den Ereignissen, den Freigaben des Falls (mit Widerrufsknopf) und, bei GGMS, dem Einstieg in den Angebotsvergleich.

**Productores – Bauern, mit denen ich arbeite**

Suche nach Name/DNI/Carnet (lokaler Index wie im Registrar-Bereich), Scan des Carnets. Profil des Bauern mit Parzellen (Karte, Fläche, Punkt/Polygon-Regel), *Autorizaciones* (alle Freigaben, aktiv/widerrufen, mit Datum und Empfänger) und Fällen. Auswählen setzt den *Productor activo*.

**Mis datos (nur Bauer)**: dieselbe Profilansicht für sich selbst, plus „Mis autorizaciones“ zum Widerrufen.

### 6.4 Statusanzeige (generisch, Tabelle je Use Case)

Die App zeigt nur Stufen, die sie aus empfangenen Ereignissen sicher ableiten kann (Brief §5.1). Für GGMS:

| Anzeige (es) | Abgeleitet aus | Gruppe |
|---|---|---|
| Guardada, falta enviar | Fall lokal, Methode `submitDataspaceCase` in Outbox | Requiere acción (nur Sync) |
| Revisando la parcela | `RISK_ANALYSIS_PENDING` | En espera |
| No se pudo revisar la parcela, se reintenta | `RISK_ANALYSIS_FAILED` | En espera |
| Enviada a Confianza | `PUBLISHED` + Transfer abgeschlossen | En espera |
| Con Confianza | `UNDER_ANALYSIS` ohne weiteres Ereignis (deckt interne Prüfung ab, ohne sie zu nennen) | En espera |
| Con los bancos, hasta {Datum} | `OFFER_LIST` `MARKETPLACE_OPEN` + `submissionDeadline` | En espera |
| Ofertas listas | `OFFER_LIST` `OFFERS_AVAILABLE` | Requiere acción |
| Oferta aceptada, el banco le contactará | `ACCEPTED` / `DISBURSEMENT_PENDING` | En espera |
| Garantía emitida | `GUARANTEE_ISSUED` | Cerrada |
| No aprobada – {reasonText wörtlich} | `EUDR_DECISION` `REJECTED` | Cerrada |
| Sin ofertas | `NO_OFFERS` | Cerrada |
| Venció | `GUARANTEE_EXPIRED` | Cerrada |
| Cancelada (no hubo desembolso) | `GUARANTEE_CANCELLED` | Cerrada |
| Con Confianza (Problema técnico, lo resolvemos) | `EVIDENCE_DEFECT` – nicht als Ablehnung zeigen; Ops-Alarm an Permarobotics | En espera |

Bei geschlossenen Fällen nach Ablehnung: Hinweis „Para intentar de nuevo hace falta una solicitud nueva“, kein Bearbeiten-und-erneut-Einreichen (TFC-F-26).

### 6.5 Antragsablauf (generischer Rahmen, GGMS-Inhalt)

```
1 Productor      Carnet escanear  ──►  Bauer aufgelöst (lokaler Index)
                 oder: DNI fotografieren → OCR-Kandidat → bestätigen/korrigieren
                                         (identityNumberSource) → Duplikatprüfung
2 Parcela        Parzelle wählen (bestehendes Field) oder erfassen;
                 Regel ≤ 4 ha Punkt / > 4 ha Polygon wird hier geprüft
3 Autorizaciones je Zweck eine Seite, einfache Sprache, eigener Bestätigungsschritt,
                 Nachweis (QR-Scan oder Foto). Ohne Zweck (b) kein Weiter.
4 Datos          Use-Case-Modul: Betrag, Zweck, Laufzeit, Rückzahlung
5 Revisar        Vollständigkeitsliste (TFC-F-11), Zusammenfassung
6 Guardar        signierte Methoden in die Outbox → „Guardada“
```

Schritt 1 und 3 sind wiederverwendbar; wenn der Bauer bereits eine *stehende* Freigabe für denselben Zweck und Empfänger hat (spätere Use Cases), wird Schritt 3 zu einer Bestätigung statt einer neuen Freigabe. Für GGMS sind beide Zwecke `scope: CASE`, also je Antrag neu (passt zu „jede Anfrage ihre eigene Analyse“, TFC-F-40).

### 6.6 Angebotsvergleich und Annahme (GGMS-Modul)

```
┌──────────────────────────────────────────┐
│ Ofertas para María López   vencen 12 dic │
│                                          │
│            Banco A      Coop. B          │
│ Monto      L 40.000     L 40.000         │
│ Tasa anual 18,50 %      16,00 %          │
│ Tasa efectiva 21,30 %   19,84 % ⓘ        │
│ Plazo      12 meses     18 meses         │
│ Gracia     0            3 meses          │
│ Comisiones L 800        L 1.200          │
│ Costo total L 45.210    L 47.902 ⓘ       │
│ Pago       mensual      a la cosecha     │
│                                          │
│ ⓘ calculado por el sistema, no cotizado  │
│   por la institución                     │
│                                          │
│ [Elegir Banco A]   [Elegir Coop. B]      │
└──────────────────────────────────────────┘
```

Kein vorausgewähltes, kein empfohlenes Angebot. Auswahl → Identifikation des Bauern (QR oder Geofoto) → Bestätigungsseite in einfacher Sprache → signierte `acceptDataspaceOffer`. Abgelaufene Angebote sind deaktiviert; ist ein Angebot während der Offline-Zeit abgelaufen, lehnt der Gateway die Annahme ab und der Fall meldet das sichtbar (TFC-F-21).

---

## 7. Freigaben und Widerruf (generisch)

### 7.1 Vom Consent-Foto zum prüfbaren Grant

Heute existiert der Consent nur als Foto des R13-Formulars. Für GGMS braucht es je Zweck ein maschinenlesbares, signiertes Objekt. Vorschlag:

- **Neu erfasste Fälle**: `usageGrant` je Zweck, mit Nachweis (QR oder Foto) und `instrumentVersion`. Das unterschriebene R13-Formular kann zusätzlich als Bild verknüpft werden.
- **Bestand aus der Registrierung**: nicht automatisch in Grants umwandeln. Ob das bei der Registrierung fotografierte R13-Formular als Freigabe für GGMS-Zwecke reicht, ist eine rechtliche Frage (offener Punkt O-1). Bis dahin holt der Antragsablauf die Freigaben je Fall ein.
- **Für IHCafé (UC-1)** kann der Registrierungs-Consent später als `usageGrant` mit Zweck `PLOT_REGISTRY_SHARING` nachgebildet werden – dann wird auch der IHCafé-Push an eine widerrufbare Freigabe gebunden.

### 7.2 Abbildung auf ODRL

| Grant-Feld | ODRL |
|---|---|
| `purpose` | `odrl:constraint` mit `odrl:leftOperand odrl:purpose` |
| `granteeParticipants[]` | `odrl:assignee` bzw. Constraint auf Participant-ID (Liste der zugelassenen Empfänger, C-8) |
| `scope: CASE` + `caseRef` | Policy hängt am Dataset des Falls |
| `validUntil` / Aufbewahrung | `odrl:dateTime`-Constraint; Pflicht zur Aufbewahrung 5 Jahre als `odrl:duty` |
| Widerruf | Dataset aus Katalog zurückziehen, laufende Verhandlungen ablehnen, Empfängern ein Widerrufsereignis senden |

Die Policy-Vorlagen gehören in den gemeinsamen JSON-LD-Kontext des Dataspace (SRS §3.4.4), nicht in TFC-Code.

### 7.3 Widerruf in der Praxis

- Bauer oder Händler widerruft in *Autorizaciones* (offline möglich, signiert).
- Gateway: Grant als widerrufen markieren, betroffene Fälle prüfen. Fall noch nicht übertragen → zurückziehen und schließen. Fall übertragen → Widerrufsereignis an Empfänger, Fall bleibt mit Hinweis sichtbar; bereits rechtmäßig übertragene Daten bleiben beim Empfänger für die gesetzliche Frist (D-3).
- Was der Bauer sieht, muss das ehrlich sagen: „Desde hoy no se comparten más datos. Confianza conserva lo que ya recibió por 5 años, como exige la ley.“

---

## 8. GGMS-Ablauf durch die Schichten

| # | Schritt | App | Cloud / Gateway | Adapter / Dataspace | Anforderungen |
|---|---|---|---|---|---|
| 1 | Bauer identifizieren | QR oder DNI-Foto + OCR + Bestätigung, Geodaten am Foto | Duplikatprüfung DNI beim Sync, Konflikt → Fall markiert | – | TFC-F-01…06, F-38, F-39 |
| 2 | Antrag erfassen | Formular, Parzelle, Freigaben, alles offline, UUID clientseitig | – | – | TFC-F-07…13, F-41 |
| 3 | Einreichen | `submitDataspaceCase` in Outbox | `onRalMethodChanged` → `TFC_ds_cases` anlegen, `SUBMITTED` | – | TFC-N-04 |
| 4 | Whisp | – | Grant (b) prüfen, `GET /config`, `POST /submit/geojson` nur Geometrie + nicht identifizierende Fallreferenz, Token speichern, pollen, vollen Datensatz sofort in Storage, `analysedGeometryHash` (SHA-256 über das tatsächlich gesendete kanonische GeoJSON), `riskAssessment` per `recordDataspaceEvent` | – | TFC-F-30…34, F-36, F-40, D-4 |
| 5 | Veröffentlichen | Status „Enviada“ | Katalog-Projektion bauen (ohne Personendaten), Outbound-Event | DCAT-Dataset + ODRL-Offer im Katalog | TFC-F-14, F-15, F-17, F-28 |
| 6 | Abruf durch Confianza | – | – | Contract Negotiation, Authentifizierung, Transfer der Payload-Projektion; Vertrags-ID zurück an Gateway | TFC-F-28, F-29, IF-04, IF-09 |
| 7 | Antworten | Push + Inbox auf dem erfassenden Gerät | Inbound-Feed lesen, idempotent auf `eventId`, `dataspaceResponse`/`creditOffer` anlegen, fehlende Kennzahlen ableiten, Commit erst nach Speicherung | IF-07 Ereignisse | TFC-F-18, F-19, F-42 |
| 8 | Vergleich und Annahme | Vergleich, Identifikation, `acceptDataspaceOffer` | Gültigkeit prüfen, Outbound-Event | Annahme an Confianza, Empfangsbestätigung | TFC-F-20…24 |
| 9 | Abschluss | Status, Benachrichtigungen | Guarantee-Status übernehmen, Katalogeintrag zurückziehen | – | TFC-F-16, F-25…27 |

### 8.1 TFC-F-42 gehört in die Cloud

Die Ableitung von effektivem Zins und Gesamtkosten läuft im Gateway, nicht in der App: eine Methode für alle Angebote einer Liste, versioniert (`derivationVersion`), Dezimalarithmetik (in TypeScript z. B. `decimal.js`), Ergebnis mit Herkunft je Kennzahl. Die App zeigt nur an. Damit kann eine Korrektur der Methode alle offenen Fälle neu rechnen, ohne App-Update. Gnadenfrist-Behandlung und Tilgungsart bleiben Konfiguration, bis Confianza entscheidet.

---

## 9. Identität und Vertretung

### 9.1 Heute (Release 1)

- **Participant-Ebene**: TFC authentifiziert sich als Participant gegenüber Confianza (IF-09, gegenseitig vereinbarte Credentials, austauschbar gebaut).
- **Sub-Participant-Ebene**: Der Bauer wird über TFC vertreten. Belege: `usageGrant` (signiert mit dem Schlüssel der handelnden Partei, Identität des Bauern per QR/DNI-Foto nachgewiesen), Fall mit `submittedByRef`. In der Payload an Confianza steht, *wer* gehandelt hat und *wie* der Bauer identifiziert wurde – nicht als Behauptung, sondern mit Evidenz-Hash.
- **Handelnde Partei**: TFC-Nutzerkonto (Firebase Auth) mit openRAL-Nutzerobjekt und Schlüssel; Geräte-ID wird am Fall gespeichert, damit Benachrichtigungen an das erfassende Gerät gehen (TFC-F-19).

### 9.2 Später (Weg zum Standard)

Ein Bauer kann eine eigene Identität erhalten (z. B. DID mit Verifiable Credential „registrierter Produzent“, ausgestellt vom Registry-Betreiber). Dann:

- Der Grant wird zusätzlich vom Bauern selbst signiert bzw. als VC ausgestellt.
- TFC wird vom *Vertreter* zum *Wallet/Agent* des Bauern; die Payloads bleiben gleich, nur die Authentifizierung und die Herkunft der Signatur ändern sich.
- Voraussetzung, die wir jetzt schon einhalten: Grant-, Fall- und Antwortobjekte trennen sauber zwischen Subjekt, handelnder Partei und Empfänger, und die Participant-Authentifizierung ist hinter einer Schnittstelle (`DataspaceIdentityProvider`) versteckt.

---

## 10. Generisches Profil: „First-Mile Dataspace Client Profile“

Ziel ist, dass jede Feld-App (nicht nur TFC) dieselben Dinge gleich tun kann. Vorschlag für ein Profil, das wir mit CIAT in die Governance des Honduras Coffee Data Space einbringen:

| Baustein | Inhalt | Status |
|---|---|---|
| **P1 Vertretungsmodell** | Participant / Sub-Participant / handelnde Partei / Subjekt; Pflichtfelder `submittedById`, `identificationMethod`, Evidenz-Hash | aus GGMS ableitbar |
| **P2 Freigabe-Vokabular** | Zwecke, Datenkategorien, Scope (`CASE`/`STANDING`), Instrument-Version, Widerrufsereignis; Abbildung auf ODRL-Policy-Vorlagen | neu, Vorschlag |
| **P3 Offering-Profil** | DCAT-Dataset-Typ `Offering` mit Provider, Ländern, Zielrollen, benötigten Zwecken, Use-Case-ID | neu, Vorschlag |
| **P4 Fall- und Ereignismodell** | `requestId`-Korrelation, Ereignisumschlag (`eventId`, `eventType`, `occurredAt`, `caseRef`, `payload`), at-least-once, Idempotenz, Cursor-Commit | aus IF-10 ableitbar |
| **P5 Evidenz** | Referenz + SHA-256, nie Bytes über Grenzen; Geometrie-Hash über kanonisches GeoJSON | aus SRS D-4 |
| **P6 Statusanzeige** | Regel: Feld-Apps zeigen nur abgeleitete Stufen, Ablehnungsgründe wörtlich | aus Brief §5.1 |

TFC ist die Referenzimplementierung. Dafür sollte der Dataspace-Client-Kern in der App als eigenes Dart-Package (`packages/dataspace_client`) entstehen, ohne Abhängigkeit auf TFC-Screens – dann ist er für andere Apps nutzbar.

---

## 11. Einordnung von UC-1 (IHCafé)

| Aspekt | Heute | Im neuen Modell |
|---|---|---|
| Fall | ein Eintrag je QC-freigegebenem Plot in `TFC_ihcafe_sync` | Fall vom Typ `ihcafe.plots` je Plot, automatisch durch QC-Freigabe angelegt |
| Freigabe | R13-Formular als Foto | `usageGrant` `PLOT_REGISTRY_SHARING`, widerrufbar |
| Transport | eigener IHCafé-Connector liest die Collection, meldet Pushes zurück | Gateway-Feed; der Connector bleibt, liest aber den generischen Outbound-Feed |
| Akteur | Registrar / QC | unverändert – UC-1 hat keine Farmer-/Händler-UI, außer der Freigabe-Ansicht im Bauernprofil |

**Empfehlung:** UC-1 erst umstellen, wenn UC-2 produktiv läuft. Bis dahin nur zwei Dinge: das Muster im Gateway wiederverwenden und im Bauernprofil anzeigen, dass die Parzelle an IHCafé übermittelt wurde.

---

## 12. Umsetzungsplan

Zielmarke: erster produktiver GGMS-Fall deutlich vor dem 30.06.2027 (C-2). Reihenfolge folgt der Priorität im Brief (§15), mit der Shell früh, weil sie der Rahmen für alles Weitere ist.

| AP | Inhalt | Anforderungen | Abhängig von |
|---|---|---|---|
| **AP0 Sicherheit** | Whisp-Key in Secret Manager, Proxy nur authentifiziert, Key rotieren | TFC-N-05, DC-3 | – |
| **AP1 Shell** | `FirstMileShell` mit Bottom-Navigation/Rail, `ActionRegistry`, *Comercio* = bisheriger TraderScreen, *Inicio* mit Outbox/Inbox-Karten, Splash-Weiche anpassen | TFC-N-01, N-03 | – |
| **AP2 openRAL-Templates** | `usageGrant`, `dataspaceCase`, `creditApplication`, `riskAssessment`, `dataspaceResponse`, `creditOffer`, `dataspaceOffering` + Methoden (§4.2); englische Definitionen | TFC-F-13, N-04, D-2 | – |
| **AP3 Identifikation** | Carnet-QR-Auflösung offline, DNI-OCR mit Bestätigung/Korrektur und `identityNumberSource`, Duplikatregel serverseitig, Konfliktanzeige | TFC-F-01…06, F-38, F-39 | AP2 |
| **AP4 Antrag + Freigaben** | generischer Antragsrahmen, Freigabe-Schritte je Zweck, GGMS-Formular, Parzellenregel, Vollständigkeit | TFC-F-07…12, F-41, O-1 | AP2, AP3 |
| **AP5 Gateway-Kern** | `TFC_ds_*`-Collections, Orchestrator, Feeds mit Cursor-Commit, Projektionen inkl. Datenschutztest | TFC-F-14…17, F-15 | AP2 |
| **AP6 Whisp asynchron** | Grant-Gate, `/config`, Token, Polling, voller Datensatz, Geometrie-Hash, Warte-/Fehlerzustand, Retry | TFC-F-30…36, F-40, P-6 | AP0, AP5 |
| **AP7 Adapter** | DSP-Provider (Katalog, Negotiation, Transfer), IF-09 austauschbar, Logging; Protokollversion festlegen und im ICD dokumentieren | TFC-F-28, F-29, C-5, DC-1 | AP5 |
| **AP8 Inbound + Ableitung** | IF-07-Ereignisse, `MARKETPLACE_OPEN`, Angebote, TFC-F-42 mit Tests aus Brief §8.5, FCM an erfassendes Gerät | TFC-F-18, F-19, F-42 | AP5, AP7 |
| **AP9 Vergleich + Annahme** | Vergleichsscreen, Ablauf-Sperre, Annahme mit Identifikation, Empfangsbestätigung | TFC-F-20…24, DC-5, P-2 | AP8 |
| **AP10 Status + Abschluss** | Statusanzeige §6.4, Ablehnung/kein Angebot/Storno, Zurückziehen aus Katalog | TFC-F-16, F-25…27, O-3 | AP8 |
| **AP11 Marktplatz** | `dataspaceOffering` statisch gepflegt, *Mercado*-Tab, Filter nach Land/Rolle | – (Erweiterung) | AP1, AP2 |
| **AP12 Widerruf + Aufbewahrung** | Widerruf in App und Cloud, Weitergabe, 5-Jahres-Aufbewahrung, Audit-Rekonstruktion | D-1, D-3, O-2, O-4 | AP5 |
| **AP13 Should** | Nachreichen von Nachweisen, Erklärung des Risikoergebnisses | TFC-F-35, F-37 | AP10 |
| **AP14 Profil** | `packages/dataspace_client` herauslösen, Profil P1–P6 als Dokument für die Governance | – | nach erstem produktiven Fall |

AP1, AP2 und AP0 können sofort parallel starten; nichts davon hängt an offenen Entscheidungen.

### 12.1 Code-Struktur (App)

```
lib/
  dataspace/                      ← später packages/dataspace_client
    acting_context.dart           Productor activo, handelnde Partei, Rolle
    grants/                       GrantRepository, Freigabe-Schritte (Widgets)
    cases/                        CaseRepository, Statusableitung, Zeitleiste
    marketplace/                  MarketplaceRepository, Offering-Karten
    identification/               QR / DNI-OCR / Geofoto als gemeinsamer Ablauf
    use_case_registry.dart        Deskriptor laden, Module registrieren
  use_cases/
    ggms_credit/                  Formular, Angebotsvergleich, Annahme, Statusmap
    ihcafe_plots/                 (später)
  shell/
    first_mile_shell.dart         Navigation
    action_registry.dart          Aktionen je Rolle/Land/Use Case
    tabs/inicio_tab.dart, comercio_tab.dart, mercado_tab.dart,
         solicitudes_tab.dart, productores_tab.dart
```

Cloud (`tracefoodchain-cloud/functions/src/dataspace/`): `gateway/`, `use_cases/ggms_credit/`, `whisp/` (asynchroner Client, ersetzt den synchronen Proxy für Fälle), `derivation/`, `projection/` mit Tests.

---

### 12.2 Umsetzungsstand (30.11.2026)

Verbindliche Feldnamen: [DATASPACE_CONTRACT.md](DATASPACE_CONTRACT.md). Schnittstelle zum Connector: `tracefoodchain-cloud/openapi.dataspace-gateway.yaml`.

| AP | Stand |
|---|---|
| AP0 | Cloud: Key aus Secret `WHISP_API_KEY`, Proxy nur mit ID-Token. App schickt das Token. **Key rotieren** (steht noch in der Git-Historie). |
| AP1 | `lib/shell/` – Shell im HomeScreen für Farmer/Trader/Processor/Importer/Admins, Registrar unverändert. SpeedDial nur im Tab *Comercio*. Debug-`print`s im SpeedDial noch nicht entfernt. |
| AP2 | `lib/dataspace/ds_templates.dart`, in `initialTemplates` registriert. |
| AP3 | `lib/dataspace/identification/` – QR, DNI-Foto mit OCR und `identityNumberSource`, Geofoto mit GNSS-Grenze; Duplikatregel lokal als Hinweis, verbindlich im Gateway (`INVALID`). |
| AP4 | `lib/dataspace/application/` + `lib/use_cases/ggms_credit/` – Antragsablauf, Freigaben je Zweck mit versioniertem Text und Hash, Parzellenregel, Vollständigkeit. |
| AP5, AP6, AP8, AP12 | `tracefoodchain-cloud/functions/src/dataspace/` – Orchestrator, Feeds, Projektionen (mit Datenschutztest), Whisp asynchron, TFC-F-42 (`tfc-f42/1`, decimal.js), Widerruf, 5-Jahres-Aufbewahrung, `dsScheduler`. 44 Unit-Tests. |
| AP7 | Connector – Andreas, gegen die OpenAPI. |
| AP9, AP10, AP11, AP13 | Angebotsvergleich, Annahme, Statusanzeige, *Mercado*, Nachreichen und Risikoerklärung in der App; Prüfungen im Gateway. |
| AP14 | offen (nach erstem produktiven Fall). |

Texte der neuen Screens stehen Spanisch/Englisch in `dsT(...)` statt in den ARB-Dateien, bis die Formulierungen mit Confianza geprüft sind (O-1).

Noch nicht geschehen: Lauf gegen Emulator/Staging mit Connector, Deploy. Reihenfolge beim Deploy: erst die App (Whisp-Token), dann Secrets anlegen, dann Functions und `firestore.rules`.

## 13. Offene Punkte

| # | Frage | Wer entscheidet | Bis dahin |
|---|---|---|---|
| O-1 | Reicht das bei der Registrierung fotografierte R13-Formular als Freigabe für GGMS-Zwecke, oder braucht jeder Antrag eine eigene Freigabe? | CIAT / Confianza, ggf. Recht | Freigabe je Antrag |
| O-2 | Wem „gehört“ der Fall in openRAL (`currentOwners`): dem Bauern-Objekt, der handelnden Partei oder beiden? Hat Auswirkungen auf Firestore-Regeln und Sync | Permarobotics | Bauer als Eigentümer, Zugriff für `submittedByRef` |
| O-3 | Woher kommen Offerings: statisch gepflegt oder aus dem Katalog von Confianza (Confianza als Provider eines `Offering`-Datasets)? | Confianza / Dataspace-Governance | statisch in `TFC_ds_offerings` |
| O-4 | Behandlung der Gnadenfrist und Tilgungsart in TFC-F-42, Toleranz im Kalibrierungstest | Confianza | Konfiguration, provisorische Werte laut Brief |
| O-5 | Was sieht der Händler bei `EVIDENCE_DEFECT`? | Confianza | „Con Confianza“, Ops-Alarm |
| O-6 | Gültigkeitsfristen (TBD-13) – ohne sie kann die App keine Fristen versprechen | Confianza | konfigurierbar |
| O-7 | Datenresidenz für TFC selbst: reicht Verarbeitung in Frankfurt, oder muss TFC nach Auslieferung auch in Honduras halten? | CIAT / Recht | nur Frankfurt |
| O-8 | Bekommen Bauern ohne eigenes Konto Benachrichtigungen (SMS)? Der SRS sieht nur das Gerät der handelnden Partei vor | Confianza | nein, nur handelnde Partei |
| O-9 | Soll das Profil (§10) als Beitrag zur Dataspace-Governance eingebracht werden, und mit wem (CIAT, ggf. weitere Feld-Apps)? | Permarobotics / CIAT | intern entwickeln |
| O-10 | Darf ein Händler Fälle für Bauern einreichen, die er nicht selbst registriert hat? (Berechtigung TFC-F-07 je Antrag) | Confianza / Permarobotics | ja, wenn Bauer per QR/DNI vor Ort identifiziert |

---

## 14. Was ausdrücklich nicht Teil dieses Entwurfs ist

- Änderungen am Registrar-Bereich, an QC oder an der Länderkoordination.
- Fachlogik von Confianza (EUDR-Regeln, interne Prüfung, Marktplatz der Banken) – TFC zeigt nur an und reicht durch (TFC-F-34).
- Geldflüsse, Konten, Bonitätsprüfung.
- Ein eigener Connector für Confianza – den baut Permarobotics getrennt (Confianza Connector, IF-10).
