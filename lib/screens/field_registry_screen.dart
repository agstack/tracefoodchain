import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../l10n/app_localizations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'package:excel/excel.dart' as excel;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/models/country_config.dart';
import 'package:trace_foodchain_app/models/user_scope.dart';
import 'package:trace_foodchain_app/services/asset_registry_api_service.dart';
import 'package:trace_foodchain_app/services/country_config_service.dart';
import 'package:trace_foodchain_app/services/role_management_service.dart';
import 'package:trace_foodchain_app/services/user_registry_api_service.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';
import 'package:trace_foodchain_app/services/permission_service.dart';
import 'package:trace_foodchain_app/services/service_functions.dart';
import 'package:trace_foodchain_app/screens/settings_screen.dart';
import 'package:trace_foodchain_app/utils/file_download.dart';
import 'package:trace_foodchain_app/screens/fast_upload_screen.dart';
import 'package:trace_foodchain_app/helpers/field_download_helper.dart';
import 'package:trace_foodchain_app/helpers/field_trust.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';

/// Eine einfache LatLng Klasse für Koordinaten
class LatLng {
  final double latitude;
  final double longitude;

  const LatLng(this.latitude, this.longitude);
  List<double> toJson() => [latitude, longitude];

  @override
  String toString() => 'LatLng($latitude, $longitude)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LatLng &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude;

  @override
  int get hashCode => latitude.hashCode ^ longitude.hashCode;
}

enum _FieldSort {
  dateDesc,
  dateAsc,
  name,
  farm,
  farmer,
  trustLowFirst,
  trustHighFirst,
}

class FieldRegistryScreen extends StatefulWidget {
  const FieldRegistryScreen({super.key});

  @override
  State<FieldRegistryScreen> createState() => _FieldRegistryScreenState();
}

class _FieldRegistryScreenState extends State<FieldRegistryScreen> {
  List<Map<String, dynamic>> registeredFields = [];
  List<Map<String, dynamic>> filteredFields = [];
  bool isLoading = false;
  bool isRegistering = false;
  String selectedDateFilter =
      'week'; // 'all', 'today', 'week', 'month', 'year', 'specific'
  DateTime? selectedSpecificDate;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  _FieldSort _sortMode = _FieldSort.dateDesc;

  // Pagination
  static const int _pageSize = 50;
  bool _hasMoreData = false;
  bool _isLoadingMore = false;
  QueryDocumentSnapshot? _lastDocument;

  // QC-Ansicht: freigegebene Felder statt der eigenen
  bool _qcView = false;
  int? _qcTotal;
  static const int _qcMethodPageSize = 100;
  bool _qcMethodsUnordered = false;
  final Set<String> _qcSeenUids = {};
  final Map<String, Map<String, dynamic>> _objectCache = {};

  /// Gebiet der QC-Ansicht; null heißt: alle Freigaben (view_all_qc_fields)
  /// oder, ohne zugewiesenes Gebiet, nur die eigenen.
  UserScope? _qcScope;

  /// Prüfer, deren Freigaben die QC-Ansicht abfragt; null = alle.
  List<String>? _qcApproverUids;

  /// Wer ein Feld zuletzt in der QC freigegeben hat, je Feld-UID.
  final Map<String, ({String uid, String name})> _qcApprovalOf = {};

  /// Freigaben je Prüfer im gewählten Zeitraum, im Gebiet der Ansicht.
  Map<String, ({String name, int count})>? _qcByApprover;
  String? _qcApproverFilter;
  int _qcStatsGeneration = 0;

  // Progress tracking variables
  bool showProgressOverlay = false;
  String currentProgressStep = '';
  String currentFieldName = '';
  int currentFieldIndex = 0;
  int totalFields = 0;
  List<String> progressSteps = [];

  // Dynamic loading status text
  String _loadingStatusText = '';

  void _setLoadingStatus(String text) {
    if (mounted) {
      setState(() {
        _loadingStatusText = text;
      });
    }
  }

  /// Prüft, ob alle erforderlichen globalen Variablen initialisiert sind
  bool _isAppFullyInitialized() {
    try {
      // Prüfe localStorage
      if (!localStorage!.isOpen) {
        return false;
      }

      // Prüfe ob localStorage tatsächlich funktioniert
      localStorage!.values.length; // Test access

      // Weitere Prüfungen können hier hinzugefügt werden
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    filteredFields = []; // Initialisiere die gefilterte Liste
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
        _applySearchFilter();
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadRegisteredFields();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadRegisteredFields() async {
    if (!mounted) return;
    setState(() {
      isLoading = true;
      _loadingStatusText = '';
      _lastDocument = null;
      _hasMoreData = false;
      registeredFields = [];
      filteredFields = [];
      _qcSeenUids.clear();
      _qcApprovalOf.clear();
      _qcByApprover = null;
      _objectCache.clear();
    });

    final l10n = AppLocalizations.of(context)!;
    _setLoadingStatus(l10n.loadingConnectingCloud);
    unawaited(_loadQcStats());

    try {
      final result = await _fetchFieldsPage(
        _setLoadingStatus,
        l10n,
        limit: _pageSize,
      );
      if (!mounted) return;
      setState(() {
        registeredFields = result.$1;
        _lastDocument = result.$2;
        _hasMoreData = result.$3;
        _applySearchFilter();
      });
    } catch (e) {
      debugPrint('Error loading fields: $e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> _loadMoreFields() async {
    if (_isLoadingMore || !_hasMoreData) return;
    setState(() => _isLoadingMore = true);
    final l10n = AppLocalizations.of(context)!;
    try {
      final result = await _fetchFieldsPage(
        _setLoadingStatus,
        l10n,
        limit: _pageSize,
        startAfterDoc: _lastDocument,
      );
      if (!mounted) return;
      setState(() {
        registeredFields.addAll(result.$1);
        _lastDocument = result.$2;
        _hasMoreData = result.$3;
        _applySearchFilter();
      });
    } catch (e) {
      debugPrint('Error loading more fields: $e');
    } finally {
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  Future<void> _loadAllFields() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.loadAllFieldsTitle,
            style: const TextStyle(color: Colors.black)),
        content: Text(l10n.loadAllFieldsWarning,
            style: const TextStyle(color: Colors.black87)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.loadAll),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      isLoading = true;
      _loadingStatusText = '';
      _lastDocument = null;
      _hasMoreData = false;
      registeredFields = [];
      filteredFields = [];
      _qcSeenUids.clear();
      _qcApprovalOf.clear();
      _objectCache.clear();
    });
    _setLoadingStatus(l10n.loadingConnectingCloud);
    try {
      final result = await _fetchFieldsPage(
        _setLoadingStatus,
        l10n,
        limit: null,
      );
      if (!mounted) return;
      setState(() {
        registeredFields = result.$1;
        _lastDocument = result.$2;
        _hasMoreData = false;
        _applySearchFilter();
      });
    } catch (e) {
      debugPrint('Error loading all fields: $e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  /// Zahlen zur QC-Ansicht: alle freigegebenen Felder (ohne Datumsfilter)
  /// und die Freigaben je Prüfer im gewählten Zeitraum - beides im Gebiet
  /// der Ansicht.
  ///
  /// Gezählt wird wie in der Liste über die freigebenden QC-Jobs -
  /// `objectState == 'active'` allein trifft auch Felder, die nie durch die
  /// QC gegangen sind. Dafür müssen alle QC-Jobs der Prüfer und die
  /// freigegebenen Felder geladen werden; die Felder landen im
  /// Zwischenspeicher und kosten die Liste danach nichts mehr.
  Future<void> _loadQcStats() async {
    if (!_qcView) return;
    final generation = ++_qcStatsGeneration;
    try {
      await _ensureQcApprovers();
      final (fromDate, toDate) = _getDateRangeForFilter();

      // Neueste Freigabe je Feld - die Jobs kommen neueste zuerst.
      final approvals = <String, ({String uid, String name, bool inPeriod})>{};
      QueryDocumentSnapshot? cursor;
      bool exhausted = false;
      while (!exhausted) {
        final snapshot = await _qcMethodsPage(_qcApproverUids, cursor);
        if (generation != _qcStatsGeneration) return;
        if (snapshot.docs.length < _qcMethodPageSize) exhausted = true;
        if (snapshot.docs.isNotEmpty) cursor = snapshot.docs.last;
        for (final doc in snapshot.docs) {
          final method = doc.data() as Map<String, dynamic>;
          final approver = _approverOf(method);
          final inPeriod =
              _isInDateRange(method['existenceStarts'], fromDate, toDate);
          for (final uid in _approvedFieldUids(method)) {
            approvals.putIfAbsent(
                uid,
                () => (
                      uid: approver.uid,
                      name: approver.name,
                      inPeriod: inPeriod
                    ));
          }
        }
      }

      final objects = await _fetchObjectsByUid(approvals.keys);
      final listed = {
        for (final e in objects.entries)
          if (_isListedField(e.value)) e.key: e.value,
      };
      await _prefetchFarmsAndFarmers(listed.values);

      int total = 0;
      final byApprover = <String, ({String name, int count})>{};
      for (final e in listed.entries) {
        if (!_inQcScope(e.value)) continue;
        total++;
        final approval = approvals[e.key];
        if (approval == null || !approval.inPeriod) continue;
        final count = byApprover[approval.uid]?.count ?? 0;
        byApprover[approval.uid] = (name: approval.name, count: count + 1);
      }

      if (!mounted || !_qcView || generation != _qcStatsGeneration) return;
      setState(() {
        _qcTotal = total;
        _qcByApprover = byApprover;
        if (!byApprover.containsKey(_qcApproverFilter)) {
          _qcApproverFilter = null;
          _applySearchFilter();
        }
      });
    } catch (e) {
      debugPrint('QC-Zahlen nicht ladbar: $e');
    }
  }

  Future<void>? _qcApproversLoading;

  Future<void> _ensureQcApprovers() =>
      _qcApproversLoading ??= _loadQcApprovers();

  /// Legt fest, wessen Freigaben die QC-Ansicht zeigt: mit view_all_qc_fields
  /// alle, sonst die aller Prüfer, deren Gebiet sich mit dem eigenen
  /// überschneidet - und davon nur Felder im eigenen Gebiet. So sehen sich
  /// Koordinatoren verschiedener Teams in einem Departamento gegenseitig.
  /// Ohne zugewiesenes Gebiet bleibt es bei den eigenen Freigaben.
  Future<void> _loadQcApprovers() async {
    if (PermissionService().hasPermission('view_all_qc_fields')) return;
    final ownUid = appUserDoc?["identity"]["UID"] as String?;
    if (ownUid == null) throw Exception('User not authenticated');
    _qcApproverUids = [ownUid];

    final scope = RoleManagementService().currentUserScope();
    if (scope == null || scope.isEmpty) return;
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('TFC_user_assignments')
          .where('role',
              whereIn: PermissionService.featurePermissions['qc_review'])
          .get();
      final uids = {ownUid};
      for (final doc in snapshot.docs) {
        final data = doc.data();
        // Globale Rollen tragen kein Gebiet und prüfen überall.
        if (RoleManagementService.globalRoles.contains(data['role']) ||
            UserScope.fromJson(data['scope']).overlaps(scope)) {
          uids.add(doc.id);
        }
      }
      // Mehr als 30 Prüfer passen nicht in ein whereIn - dann alle Freigaben
      // abfragen; das Gebiet filtert ohnehin.
      _qcApproverUids = uids.length <= 30 ? uids.toList() : null;
      _qcScope = scope;
    } catch (e) {
      debugPrint('QC-Prüfer im Gebiet nicht ladbar, nur eigene Freigaben: $e');
    }
  }

  /// Wer einen QC-Job ausgeführt hat - Name, sonst E-Mail, sonst UID.
  ({String uid, String name}) _approverOf(Map<String, dynamic> method) {
    final executor = method['executor'];
    final identity = executor is Map ? executor['identity'] : null;
    final uid = (identity is Map ? identity['UID'] : null)?.toString() ?? '';
    var name =
        (identity is Map ? identity['name'] : null)?.toString().trim() ?? '';
    if (name.isEmpty && executor is Map) {
      final email = executor['email']?.toString().trim() ??
          getSpecificPropertyfromJSON(
                  Map<String, dynamic>.from(executor), 'email')
              ?.toString()
              .trim() ??
          '';
      if (email.isNotEmpty && email != '-no data found-') name = email;
    }
    return (uid: uid, name: name.isNotEmpty ? name : uid);
  }

  /// Lädt Farmen und Farmer der Felder in den Zwischenspeicher - für die
  /// Gebietsprüfung, die ihre Adresse braucht.
  Future<void> _prefetchFarmsAndFarmers(
      Iterable<Map<String, dynamic>> fields) async {
    if (_qcScope == null) return;
    final farms = await _fetchObjectsByUid([
      for (final field in fields)
        if (farmUidOfField(field) case final uid?) uid,
    ]);
    await _fetchObjectsByUid([
      for (final farm in farms.values)
        if (ownerUidOfFarm(farm) case final uid?) uid,
    ]);
  }

  /// Ob ein freigegebenes Feld im Gebiet der QC-Ansicht liegt. Land und
  /// oberste Verwaltungsebene stehen an der Farm, sonst am Farmer; wie im
  /// QC-Screen zählt ein Feld ohne lesbare Region zum Land.
  bool _inQcScope(Map<String, dynamic> field) {
    final scope = _qcScope;
    if (scope == null) return true;
    final farmUid = farmUidOfField(field);
    final farm = farmUid != null ? _objectCache[farmUid] : null;
    final ownerUid = farm != null ? ownerUidOfFarm(farm) : null;
    final farmer = ownerUid != null ? _objectCache[ownerUid] : null;

    String address(String key) {
      for (final obj in [farm, farmer, field]) {
        final v = obj?['currentGeolocation']?['postalAddress']?[key]
                ?.toString()
                .trim() ??
            '';
        if (v.isNotEmpty && v != 'unknown') return v;
      }
      return '';
    }

    final code = countryConfigService.resolve(address('country'))?.code;
    // Ohne Land entscheidet der Prüfer - und der liegt im Gebiet.
    if (code == null) return true;
    final entry = scope.entryFor(code);
    if (entry == null) return false;
    if (entry.wholeCountry) return true;
    final state = address('stateName');
    return state.isEmpty ||
        entry.regions.any((r) => CountryConfig.sameRegion(r, state));
  }

  void _setQcView(bool qcView) {
    if (qcView == _qcView) return;
    setState(() {
      _qcView = qcView;
      _qcTotal = null;
      _qcByApprover = null;
      _qcApproverFilter = null;
    });
    _loadRegisteredFields();
  }

  /// Kopfzeile der QC-Ansicht: Gesamtzahl, im Gebiet oder insgesamt.
  String _qcHeadline(AppLocalizations l10n) {
    final scope = _qcScope;
    final total = _qcTotal;
    if (scope != null) {
      return total != null
          ? l10n.qcApprovedInAreaTotal(total.toString(), scope.label)
          : l10n.qcApprovedInAreaHint(scope.label);
    }
    if (PermissionService().hasPermission('view_all_qc_fields')) {
      return total != null ? l10n.qcApprovedFieldsTotal(total.toString()) : '';
    }
    return l10n.qcApprovedByYouHint;
  }

  /// Freigaben je Prüfer im gewählten Zeitraum; ein Chip filtert die Liste
  /// auf diesen Prüfer.
  Widget _buildApproverChips(AppLocalizations l10n) {
    final entries = _qcByApprover!.entries.toList()
      ..sort((a, b) => b.value.count.compareTo(a.value.count));
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.qcApprovedPerReviewer,
            style: TextStyle(color: Colors.grey[700], fontSize: 12),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final e in entries)
                FilterChip(
                  label: Text('${e.value.name} · ${e.value.count}'),
                  selected: _qcApproverFilter == e.key,
                  onSelected: (selected) => setState(() {
                    _qcApproverFilter = selected ? e.key : null;
                    _applySearchFilter();
                  }),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentLine(IconData icon, String? name, String missingText) {
    final missing = name == null;
    final color = missing ? Colors.orange[800] : Colors.grey[800];
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        children: [
          Icon(missing ? Icons.link_off : icon, size: 14, color: color),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              name ?? missingText,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontStyle: missing ? FontStyle.italic : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  (Color, String) _trustLevelStyle(FieldTrustLevel level, AppLocalizations l10n) {
    switch (level) {
      case FieldTrustLevel.high:
        return (Colors.green[700]!, l10n.trustLevelHigh);
      case FieldTrustLevel.medium:
        return (Colors.amber[800]!, l10n.trustLevelMedium);
      case FieldTrustLevel.low:
        return (Colors.red[700]!, l10n.trustLevelLow);
    }
  }

  String _trustCriterionText(FieldTrustCriterion c, AppLocalizations l10n) {
    switch (c) {
      case FieldTrustCriterion.qcApproved:
        return l10n.trustCriterionQcApproved;
      case FieldTrustCriterion.qcSigned:
        return l10n.trustCriterionQcSigned;
      case FieldTrustCriterion.geoId:
        return l10n.trustCriterionGeoId;
      case FieldTrustCriterion.polygon:
        return l10n.trustCriterionPolygon;
      case FieldTrustCriterion.surveyedPolygon:
        return l10n.trustCriterionSurveyedPolygon;
      case FieldTrustCriterion.area:
        return l10n.trustCriterionArea;
      case FieldTrustCriterion.farm:
        return l10n.trustCriterionFarm;
      case FieldTrustCriterion.farmer:
        return l10n.trustCriterionFarmer;
      case FieldTrustCriterion.photo:
        return l10n.trustCriterionPhoto;
    }
  }

  Widget _buildTrustChip(Map<String, dynamic> field, AppLocalizations l10n) {
    final trust = field["trust"] as FieldTrustAssessment;
    final (color, label) = _trustLevelStyle(trust.level, l10n);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _showTrustDetails(field, l10n),
      child: Container(
        margin: const EdgeInsets.only(top: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.verified_user, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              '${l10n.trustLabelTitle}: $label · ${trust.metCount}/${trust.total}',
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTrustDetails(Map<String, dynamic> field, AppLocalizations l10n) {
    final trust = field["trust"] as FieldTrustAssessment;
    final (color, label) = _trustLevelStyle(trust.level, l10n);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          '${l10n.trustLabelTitle}: $label',
          style: TextStyle(color: color),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                field["name"] as String? ?? l10n.unnamedField,
                style: const TextStyle(
                    color: Colors.black, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              for (final entry in trust.met.entries)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        entry.value ? Icons.check_circle : Icons.cancel,
                        size: 18,
                        color: entry.value ? Colors.green[700] : Colors.red[400],
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _trustCriterionText(entry.key, l10n),
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              Text(
                l10n.trustLevelExplanation,
                style: TextStyle(color: Colors.grey[700], fontSize: 12),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Gibt den Datumsbereich (fromDate, toDate) für den aktuellen Filter zurück.
  (DateTime? fromDate, DateTime? toDate) _getDateRangeForFilter() {
    final now = DateTime.now();
    switch (selectedDateFilter) {
      case 'today':
        final from = DateTime(now.year, now.month, now.day);
        return (from, from.add(const Duration(days: 1)));
      case 'week':
        return (now.subtract(const Duration(days: 7)), null);
      case 'month':
        return (DateTime(now.year, now.month - 1, now.day), null);
      case 'year':
        return (DateTime(now.year - 1, now.month, now.day), null);
      case 'specific':
        if (selectedSpecificDate != null) {
          final from = DateTime(selectedSpecificDate!.year,
              selectedSpecificDate!.month, selectedSpecificDate!.day);
          return (from, from.add(const Duration(days: 1)));
        }
        return (null, null);
      default: // 'all'
        return (null, null);
    }
  }

  /// Filtert [registeredFields] nach dem Suchbegriff, sortiert und setzt
  /// [filteredFields].
  ///
  /// Sortiert wird die ganze geladene Liste, nicht seitenweise - sonst stünde
  /// nach "Mehr laden" ein neueres Feld unter einem älteren der ersten Seite.
  void _applySearchFilter() {
    final approver = _qcView ? _qcApproverFilter : null;
    filteredFields = registeredFields.where((field) {
      if (approver != null &&
          (field["qcApproval"] as ({String uid, String name})?)?.uid !=
              approver) {
        return false;
      }
      if (_searchQuery.isEmpty) return true;
      // Feldnamen sind meist nur Datum und Uhrzeit der Aufnahme - gesucht
      // wird deshalb auch nach Farm und Farmer, die in der Zeile stehen.
      return [field["name"], field["farmName"], field["farmerName"]].any(
          (value) =>
              (value as String? ?? '').toLowerCase().contains(_searchQuery));
    }).toList();
    filteredFields.sort(_compareFields);
  }

  int _compareFields(Map<String, dynamic> a, Map<String, dynamic> b) {
    // Fehlende Werte stehen in jeder Richtung am Ende.
    int nullsLast<T extends Comparable>(T? x, T? y, {bool desc = false}) {
      if (x == null && y == null) return 0;
      if (x == null) return 1;
      if (y == null) return -1;
      return desc ? y.compareTo(x) : x.compareTo(y);
    }

    String? text(Map<String, dynamic> f, String key) {
      final value = (f[key] as String?)?.trim().toLowerCase();
      return value == null || value.isEmpty || value == '-' ? null : value;
    }

    int? trustRank(Map<String, dynamic> f) {
      final trust = f["trust"] as FieldTrustAssessment?;
      if (trust == null) return null;
      // Stufe zuerst, innerhalb der Stufe die Zahl erfüllter Prüfpunkte.
      final level = switch (trust.level) {
        FieldTrustLevel.high => 2,
        FieldTrustLevel.medium => 1,
        FieldTrustLevel.low => 0,
      };
      return level * 100 + trust.metCount;
    }

    final byDateDesc = nullsLast<DateTime>(
        a["registrationDate"], b["registrationDate"],
        desc: true);

    final primary = switch (_sortMode) {
      _FieldSort.dateDesc => byDateDesc,
      _FieldSort.dateAsc => nullsLast<DateTime>(
          a["registrationDate"], b["registrationDate"]),
      _FieldSort.name => nullsLast(text(a, "name"), text(b, "name")),
      _FieldSort.farm => nullsLast(text(a, "farmName"), text(b, "farmName")),
      _FieldSort.farmer =>
        nullsLast(text(a, "farmerName"), text(b, "farmerName")),
      _FieldSort.trustLowFirst => nullsLast(trustRank(a), trustRank(b)),
      _FieldSort.trustHighFirst =>
        nullsLast(trustRank(a), trustRank(b), desc: true),
    };
    // Bei Gleichstand das neueste Feld zuerst.
    return primary != 0 ? primary : byDateDesc;
  }

  /// Liefert die Abfrage selbst schon diese Reihenfolge? Dann ist die
  /// geladene Teilmenge auch global richtig sortiert.
  /// Die QC-Ansicht blättert über die QC-Jobs, nicht über die Felder.
  bool get _sortMatchesServerOrder =>
      _sortMode == _FieldSort.dateDesc && !_qcView;

  /// Lädt eine Seite Felder aus Firestore.
  /// Gibt (felder, letztesDokument, gibtWeitere) zurück.
  Future<(List<Map<String, dynamic>>, QueryDocumentSnapshot?, bool)>
      _fetchFieldsPage(
    void Function(String) onStatus,
    AppLocalizations l10n, {
    int? limit,
    QueryDocumentSnapshot? startAfterDoc,
  }) async {
    final List<Map<String, dynamic>> fields = [];
    QueryDocumentSnapshot? lastDocument;
    bool hasMore = false;

    try {
      final permissionService = PermissionService();
      final isSuperAdmin = permissionService.isSuperAdmin();

      List<Map<String, dynamic>> objects;
      if (_qcView) {
        await _ensureQcApprovers();
        (objects, lastDocument, hasMore) = await _fetchQcApprovedFieldObjects(
            limit: limit, startAfterDoc: startAfterDoc);
      } else {
        (objects, lastDocument, hasMore) = await _fetchFieldObjects(
            isSuperAdmin: isSuperAdmin,
            limit: limit,
            startAfterDoc: startAfterDoc);
      }

      onStatus(l10n.loadingProcessingFields(objects.length.toString()));

      for (final fieldData in objects) {
        try {
          if (!_isListedField(fieldData)) continue;
          final entry = _fieldEntryFrom(fieldData);
          if (_qcView) entry["qcApproval"] = _qcApprovalOf[entry["uid"]];
          fields.add(entry);
        } catch (e) {
          debugPrint("❌ CRITICAL ERROR processing field: $e");
        }
      }

      onStatus(l10n.loadingFarmAssignments);
      await _attachFarmsAndTrust(fields);

      debugPrint('Felder verarbeitet: ${fields.length}');
      // Registrierungsdatum: am Feld, sonst aus seiner generateDigitalSibling-
      // Methode. Die fehlenden werden gesammelt und blockweise parallel
      // geladen - einzeln nacheinander dauerte das bei 300 Feldern Minuten.
      final fieldsBySibling = <String, List<Map<String, dynamic>>>{};
      for (final field in fields) {
        final date = parseStoredTime(field["existenceStarts"]);
        field["registrationDate"] = date;
        if (date != null) continue;
        final methodUid = _siblingMethodUid(field["methodHistoryRef"]);
        if (methodUid != null) {
          (fieldsBySibling[methodUid] ??= []).add(field);
        }
      }
      if (fieldsBySibling.isNotEmpty) {
        final total = fieldsBySibling.length.toString();
        onStatus(l10n.loadingFieldDetailsProgress('0', total, ''));
        final dates = await _fetchMethodDates(
          fieldsBySibling.keys.toList(),
          onProgress: (done) => onStatus(
              l10n.loadingFieldDetailsProgress(done.toString(), total, '')),
        );
        for (final entry in fieldsBySibling.entries) {
          for (final field in entry.value) {
            field["registrationDate"] = dates[entry.key];
          }
        }
      }
      // Sortiert wird über die ganze geladene Liste in _applySearchFilter.
    } catch (e) {
      debugPrint('Fehler in _fetchFieldsPage: $e');
    }

    return (fields, lastDocument, hasMore);
  }

  /// Gehört ein geladenes Objekt in die aktuelle Liste?
  ///
  /// Die QC-Ansicht verlangt zusätzlich zur Freigabe durch einen QC-Job den
  /// Zustand 'active' - das Feld kann danach noch geändert worden sein.
  bool _isListedField(Map<String, dynamic> fieldData) {
    if (fieldData['template']?["RALType"] != "field") return false;

    final objectState = fieldData["objectState"];
    if (_qcView) {
      if (objectState != 'active') return false;
    } else if (objectState == "qcPending" || objectState == "qcRejected") {
      return false;
    }

    if (!PermissionService().isSuperAdmin()) {
      final isFieldTestmode = fieldData.containsKey("isTestmode") &&
          fieldData["isTestmode"] == true;
      if (!isTestmode && isFieldTestmode) return false;
      if (isTestmode && !fieldData.containsKey("isTestmode")) return false;
    }
    return true;
  }

  /// Feldobjekte über TFC_objects: die eigenen, als SUPERADMIN alle.
  Future<(List<Map<String, dynamic>>, QueryDocumentSnapshot?, bool)>
      _fetchFieldObjects({
    required bool isSuperAdmin,
    int? limit,
    QueryDocumentSnapshot? startAfterDoc,
  }) async {
    final (fromDate, toDate) = _getDateRangeForFilter();

    if (isSuperAdmin) {
      debugPrint('SUPERADMIN: Lade Felder (limit=$limit, fromDate=$fromDate)');
    }

    Query baseQuery() {
      Query query = FirebaseFirestore.instance.collection('TFC_objects');
      if (isSuperAdmin) {
        query = query.where('template.RALType', isEqualTo: 'field');
      } else {
        final currentUserUID = appUserDoc?["identity"]["UID"];
        if (currentUserUID == null) throw Exception('User not authenticated');
        query = query
            .where('currentOwners', arrayContains: {'UID': currentUserUID});
      }
      return query;
    }

    Query query = baseQuery();
    if (fromDate != null) {
      query = query.where('existenceStarts',
          isGreaterThanOrEqualTo: toUtcIso(fromDate));
    }
    if (toDate != null) {
      query = query.where('existenceStarts',
          isLessThan: toUtcIso(toDate));
    }
    query = query.orderBy('existenceStarts', descending: true);

    final effectiveLimit = limit != null ? limit + 1 : null;
    if (effectiveLimit != null) {
      query = query.limit(effectiveLimit);
    }
    if (startAfterDoc != null) {
      query = query.startAfterDocument(startAfterDoc);
    }

    QuerySnapshot querySnapshot;
    try {
      querySnapshot = await query.get();
    } catch (e) {
      // Fallback ohne orderBy falls composite index fehlt
      debugPrint('Firestore-Query mit orderBy fehlgeschlagen, Fallback: $e');
      Query fallback = baseQuery();
      if (effectiveLimit != null) fallback = fallback.limit(effectiveLimit);
      querySnapshot = await fallback.get();
    }

    final docs = querySnapshot.docs;
    final hasMore = limit != null && docs.length > limit;
    final docsToProcess = hasMore ? docs.take(limit).toList() : docs;

    return (
      [for (final doc in docsToProcess) doc.data() as Map<String, dynamic>],
      docsToProcess.isNotEmpty ? docsToProcess.last : null,
      hasMore,
    );
  }

  /// QC-Ansicht: die Felder, die die Prüfer aus [_qcApproverUids] (null =
  /// alle) freigegeben haben und die im Gebiet der Ansicht liegen.
  ///
  /// Am Feld steht nicht, ob und von wem es geprüft wurde - das weiß nur der
  /// QC-Job. Geblättert wird deshalb über die QC-Jobs, neueste zuerst; der
  /// Cursor ist das letzte Methodendokument. Weil eine Seite auch
  /// Abgelehntes, Farmen und Farmer enthält, wird wie im QC-Screen
  /// weitergesucht, bis eine Seite Felder zusammenkommt.
  Future<(List<Map<String, dynamic>>, QueryDocumentSnapshot?, bool)>
      _fetchQcApprovedFieldObjects({
    int? limit,
    QueryDocumentSnapshot? startAfterDoc,
  }) async {
    final (fromDate, toDate) = _getDateRangeForFilter();

    final objects = <Map<String, dynamic>>[];
    QueryDocumentSnapshot? cursor = startAfterDoc;
    bool exhausted = false;
    int rounds = 0;

    while (!exhausted &&
        (limit == null || (objects.length < limit && rounds < 5))) {
      rounds++;
      final snapshot = await _qcMethodsPage(_qcApproverUids, cursor);
      if (snapshot.docs.length < _qcMethodPageSize) exhausted = true;
      if (snapshot.docs.isNotEmpty) cursor = snapshot.docs.last;

      final newUids = <String>[];
      for (final doc in snapshot.docs) {
        final method = doc.data() as Map<String, dynamic>;
        if (!_isInDateRange(method['existenceStarts'], fromDate, toDate)) {
          continue;
        }
        final approver = _approverOf(method);
        for (final uid in _approvedFieldUids(method)) {
          if (_qcSeenUids.add(uid)) {
            newUids.add(uid);
            _qcApprovalOf[uid] = approver;
          }
        }
      }

      final fetched = await _fetchObjectsByUid(newUids);
      final listed = fetched.values.where(_isListedField).toList();
      await _prefetchFarmsAndFarmers(listed);
      objects.addAll(listed.where(_inQcScope));
    }

    return (objects, cursor, !exhausted);
  }

  /// Eine Seite QC-Jobs - mit [executorUids] nur die dieser Prüfer
  /// (höchstens 30).
  ///
  /// Die Datumsfilterung passiert im Client: existenceStarts steht an älteren
  /// Methoden als Timestamp, an neueren als String - ein Bereichsfilter in der
  /// Abfrage träfe nur eine der beiden Sorten.
  Future<QuerySnapshot> _qcMethodsPage(
      List<String>? executorUids, QueryDocumentSnapshot? cursor) async {
    Query query = FirebaseFirestore.instance
        .collection('TFC_methods')
        .where('template.RALType', isEqualTo: 'performQualityControl');
    if (executorUids != null) {
      query = executorUids.length == 1
          ? query.where('executor.identity.UID', isEqualTo: executorUids.first)
          : query.where('executor.identity.UID', whereIn: executorUids);
    }

    if (!_qcMethodsUnordered) {
      try {
        Query ordered = query
            .orderBy('existenceStarts', descending: true)
            .limit(_qcMethodPageSize);
        if (cursor != null) ordered = ordered.startAfterDocument(cursor);
        return await ordered.get();
      } catch (e) {
        // Fehlt der zusammengesetzte Index, geht es ohne Datumsreihenfolge
        // weiter. Ein Cursor aus der sortierten Abfrage passt dann nicht mehr.
        debugPrint('QC-Methoden-Query ohne Index, Fallback: $e');
        _qcMethodsUnordered = true;
        if (cursor != null) return _qcMethodsPage(executorUids, null);
      }
    }

    Query unordered =
        query.orderBy(FieldPath.documentId).limit(_qcMethodPageSize);
    if (cursor != null) unordered = unordered.startAfterDocument(cursor);
    return unordered.get();
  }

  bool _isInDateRange(dynamic value, DateTime? fromDate, DateTime? toDate) {
    if (fromDate == null && toDate == null) return true;
    final date = parseStoredTime(value);
    if (date == null) return false;
    if (fromDate != null && date.isBefore(fromDate)) return false;
    if (toDate != null && !date.isBefore(toDate)) return false;
    return true;
  }

  /// UIDs der Felder, die ein QC-Job freigegeben hat.
  ///
  /// Als geprüft gilt nur, was ein performQualityControl-Job mit
  /// qcDecision 'approved' ausgibt. Freigaben aus der Zeit davor liefen als
  /// changeObjectData ohne Entscheidung und Checkliste und zählen nicht.
  List<String> _approvedFieldUids(Map<String, dynamic> method) {
    if (method['template']?['RALType'] != 'performQualityControl') {
      return const [];
    }
    if (getSpecificPropertyfromJSON(method, 'qcDecision') != 'approved') {
      return const [];
    }
    final outputs = [
      ...(method['outputObjects'] as List? ?? const []),
      ...(method['outputObjectsRef'] as List? ?? const []),
    ].whereType<Map>().toList();

    String? uidOf(Map obj) =>
        (obj['identity']?['UID'] ?? obj['UID'])?.toString();

    // Referenzen tragen den Typ nicht immer - aussortiert wird nach dem
    // Laden über das Objekt selbst.
    return [
      for (final out in outputs)
        if ((out['template']?['RALType'] ?? out['RALType'] ?? 'field') ==
            'field')
          if (uidOf(out) case final uid?) uid,
    ];
  }

  /// Objekte zu UIDs, je 30 in einem Abruf; schon Geladenes kommt aus dem
  /// Zwischenspeicher dieser Ansicht.
  Future<Map<String, Map<String, dynamic>>> _fetchObjectsByUid(
      Iterable<String> uids) async {
    final result = <String, Map<String, dynamic>>{};
    final missing = <String>[];
    for (final uid in uids.toSet()) {
      final cached = _objectCache[uid];
      if (cached != null) {
        result[uid] = cached;
      } else {
        missing.add(uid);
      }
    }

    final chunks = <List<String>>[];
    for (int i = 0; i < missing.length; i += 30) {
      chunks.add(missing.sublist(i, math.min(i + 30, missing.length)));
    }
    final snapshots = await Future.wait(chunks.map((chunk) => FirebaseFirestore
        .instance
        .collection('TFC_objects')
        .where(FieldPath.documentId, whereIn: chunk)
        .get()));
    for (final snapshot in snapshots) {
      for (final doc in snapshot.docs) {
        _objectCache[doc.id] = doc.data();
        result[doc.id] = doc.data();
      }
    }
    return result;
  }

  Map<String, dynamic> _fieldEntryFrom(Map<String, dynamic> fieldData) {
    String geoId = "";
    try {
      for (final altId in fieldData["identity"]?["alternateIDs"] ?? []) {
        if (altId["issuedBy"] == "Asset Registry") {
          geoId = altId["UID"];
          break;
        }
      }
    } catch (e) {
      debugPrint("ERROR extracting geoID: $e");
    }

    String area = "";
    try {
      area = getSpecificPropertyfromJSON(fieldData, "area")?.toString() ?? "";
    } catch (e) {
      debugPrint("ERROR extracting area: $e");
    }

    String boundaries = "";
    try {
      boundaries =
          getSpecificPropertyfromJSON(fieldData, "boundaries")?.toString() ??
              "";
    } catch (e) {
      debugPrint("ERROR extracting boundaries: $e");
    }

    return {
      "name": fieldData["identity"]?["name"] ?? "Unnamed Field",
      "uid": fieldData["identity"]?["UID"] ?? "",
      "geoId": geoId,
      "area": area,
      "boundaries": boundaries,
      "methodHistoryRef": fieldData["methodHistoryRef"] ?? [],
      "existenceStarts": fieldData["existenceStarts"],
      "object": fieldData,
    };
  }

  /// Hängt an jedes Feld Farm, Farmer und das Vertrauenslabel - je Seite ein
  /// Sammelabruf für die Farmen und einer für die Farmer.
  Future<void> _attachFarmsAndTrust(List<Map<String, dynamic>> fields) async {
    Map<String, Map<String, dynamic>> farms = {};
    Map<String, Map<String, dynamic>> farmers = {};
    try {
      farms = await _fetchObjectsByUid([
        for (final field in fields)
          if (farmUidOfField(field["object"]) case final uid?) uid,
      ]);
      farmers = await _fetchObjectsByUid([
        for (final farm in farms.values)
          if (ownerUidOfFarm(farm) case final uid?) uid,
      ]);
    } catch (e) {
      debugPrint('Farm-/Farmer-Zuordnung nicht ladbar: $e');
    }

    for (final field in fields) {
      final farmUid = farmUidOfField(field["object"]);
      final farm = farmUid != null ? farms[farmUid] : null;
      final ownerUid = farm != null ? ownerUidOfFarm(farm) : null;
      final farmer = ownerUid != null ? farmers[ownerUid] : null;
      field["farmName"] = _displayName(farm);
      field["farmerName"] = _displayName(farmer);
      field["trust"] =
          assessFieldTrust(field["object"], farm: farm, farmer: farmer);
    }
  }

  /// Name eines Objekts; null, wenn es fehlt. Ein namenloses, aber
  /// vorhandenes Objekt ergibt '-'.
  String? _displayName(Map<String, dynamic>? obj) {
    if (obj == null) return null;
    final name = obj['identity']?['name']?.toString().trim() ?? '';
    return name.isNotEmpty ? name : '-';
  }

  /// UID der generateDigitalSibling-Methode in der Methodenhistorie - ihr
  /// Zeitpunkt ist die Registrierung des Feldes.
  String? _siblingMethodUid(dynamic methodHistoryRef) {
    if (methodHistoryRef is! List) return null;
    for (final ref in methodHistoryRef) {
      if (ref is Map && ref["RALType"] == "generateDigitalSibling") {
        final uid = ref["UID"]?.toString();
        return uid == null || uid.isEmpty ? null : uid;
      }
    }
    return null;
  }

  /// Zeitpunkte (existenceStarts) der Methoden [methodUids] - in Blöcken zu
  /// 30 (Grenze von whereIn), alle Blöcke parallel. [onProgress] erhält die
  /// Zahl der bisher geladenen Methoden. Fehlt eine, fehlt nur ihr Datum.
  Future<Map<String, DateTime?>> _fetchMethodDates(
    List<String> methodUids, {
    void Function(int done)? onProgress,
  }) async {
    final result = <String, DateTime?>{};
    int done = 0;
    final chunks = <List<String>>[];
    for (int i = 0; i < methodUids.length; i += 30) {
      chunks.add(methodUids.sublist(i, math.min(i + 30, methodUids.length)));
    }
    await Future.wait(chunks.map((chunk) async {
      try {
        final snapshot = await FirebaseFirestore.instance
            .collection('TFC_methods')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();
        for (final doc in snapshot.docs) {
          result[doc.id] = parseStoredTime(doc.data()['existenceStarts']);
        }
      } catch (e) {
        debugPrint('Registrierungsdaten nicht ladbar: $e');
      }
      done += chunk.length;
      onProgress?.call(done);
    }));
    return result;
  }

  /// Formatiert ein DateTime als echtes Datum (dd.MM.yyyy)
  String _formatRealDate(DateTime? date) {
    if (date == null) return 'Unbekannt';
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  /// Gibt einen lokalisierten Label für den aktuellen Datumsfilter zurück.
  String _getFilterLabel(AppLocalizations l10n) {
    switch (selectedDateFilter) {
      case 'today':
        return l10n.registeredToday;
      case 'week':
        return l10n.lastWeek;
      case 'month':
        return l10n.lastMonth;
      case 'year':
        return l10n.lastYear;
      case 'specific':
        return selectedSpecificDate != null
            ? _formatRealDate(selectedSpecificDate)
            : l10n.specificDateLabel;
      default:
        return l10n.allFields;
    }
  }

  /// Wendet den ausgewählten Datumsfilter an (delegiert jetzt an _applySearchFilter,
  /// da die Datumsfilterung über Firestore erfolgt).
  void _applyDateFilter() {
    _applySearchFilter();
  }

  /// Öffnet einen Datumspicker zur Auswahl eines spezifischen Datums
  Future<void> _selectSpecificDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedSpecificDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != selectedSpecificDate) {
      setState(() {
        selectedSpecificDate = picked;
        selectedDateFilter = 'specific';
      });
      _loadRegisteredFields();
    }
  }

  Future<void> _uploadCsvFile() async {
    final l10n = AppLocalizations.of(context)!;

    try {
      debugPrint('=== CSV Upload gestartet ===');
      FilePickerResult? result = await FilePicker.platform
          .pickFiles(withReadStream: true, allowMultiple: false);

      if (result != null) {
        debugPrint('Datei ausgewählt: ${result.files.first.name}');
        String csvContent = "";

        if (kIsWeb) {
          debugPrint('Web-Plattform erkannt');
          for (PlatformFile file in result.files) {
            // Sammle die Bytes erst
            List<int> bytes = [];
            await file.readStream?.listen((chunk) {
              bytes.addAll(chunk);
            }, onError: (error) {
              debugPrint('FEHLER beim Lesen des Streams: $error');
              debugPrint('Error type: ${error.runtimeType}');
            }).asFuture();

            debugPrint('Bytes gelesen: ${bytes.length}');

            // Versuche verschiedene Encodings
            try {
              // Erst UTF-8 versuchen
              csvContent = utf8.decode(bytes);
              debugPrint('UTF-8 Dekodierung erfolgreich');
            } catch (e) {
              debugPrint('UTF-8 fehlgeschlagen: $e');
              try {
                // Dann Latin1 (ISO-8859-1) versuchen
                csvContent = latin1.decode(bytes);
                debugPrint('Latin1 Dekodierung erfolgreich');
              } catch (e2) {
                debugPrint('Latin1 fehlgeschlagen: $e2');
                // Fallback: UTF-8 mit allowMalformed
                csvContent = utf8.decode(bytes, allowMalformed: true);
                debugPrint(
                    'UTF-8 (allowMalformed) Dekodierung als Fallback verwendet');
              }
            }

            debugPrint(
                'CSV-Inhalt erfolgreich gelesen (${csvContent.length} Zeichen)');
            debugPrint(
                'Erste 200 Zeichen: ${csvContent.substring(0, csvContent.length > 200 ? 200 : csvContent.length)}');
            await _processCsvData(csvContent);
          }
        } else {
          debugPrint('Mobile Plattform erkannt');
          // Für mobile Plattformen
          File file = File(result.files.single.path!);

          // Lese Bytes und versuche verschiedene Encodings
          List<int> bytes = await file.readAsBytes();
          debugPrint('Bytes gelesen: ${bytes.length}');

          try {
            csvContent = utf8.decode(bytes);
            debugPrint('UTF-8 Dekodierung erfolgreich');
          } catch (e) {
            debugPrint('UTF-8 fehlgeschlagen: $e');
            try {
              csvContent = latin1.decode(bytes);
              debugPrint('Latin1 Dekodierung erfolgreich');
            } catch (e2) {
              debugPrint('Latin1 fehlgeschlagen: $e2');
              csvContent = utf8.decode(bytes, allowMalformed: true);
              debugPrint(
                  'UTF-8 (allowMalformed) Dekodierung als Fallback verwendet');
            }
          }

          debugPrint(
              'CSV-Inhalt erfolgreich gelesen (${csvContent.length} Zeichen)');
        }
      } else {
        debugPrint('Keine Datei ausgewählt');
      }
    } catch (e, stackTrace) {
      debugPrint('=== FEHLER beim CSV-Upload ===');
      debugPrint('Error: $e');
      debugPrint('Error type: ${e.runtimeType}');
      debugPrint('Stack trace: $stackTrace');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.csvUploadError}: $e')),
      );
    }
  }

  /// Konvertiert Koordinaten vom CSV-Format in WKT-Format
  String _convertCoordinatesToWKT(String csvCoordinates) {
    try {
      // Entferne Leerzeichen und teile bei Semikolon
      final coordinatePairs = csvCoordinates.trim().split(';');

      List<String> wktCoordinates = [];

      for (String pair in coordinatePairs) {
        // Entferne eckige Klammern und teile bei Komma
        final cleanPair = pair.replaceAll('[', '').replaceAll(']', '').trim();
        final coords = cleanPair.split(',');

        if (coords.length == 2) {
          final lon = coords[0].trim();
          final lat = coords[1].trim();
          // WKT Format: lon lat (mit Leerzeichen, nicht Komma)
          wktCoordinates.add('$lon $lat');
        }
      }

      if (wktCoordinates.isNotEmpty) {
        // Stelle sicher, dass das Polygon geschlossen ist
        if (wktCoordinates.first != wktCoordinates.last) {
          wktCoordinates.add(wktCoordinates.first);
        }

        return 'POLYGON ((${wktCoordinates.join(', ')}))';
      }
    } catch (e) {}

    // Fallback: Gib die ursprünglichen Koordinaten zurück
    return csvCoordinates;
  }

  /// Konvertiert WKT-Koordinaten zu GeoJSON-Format (LatLng-Liste)
  List<List<double>> _convertWKTToGeoJSON(String wktCoordinates) {
    try {
      // Extrahiere die Koordinaten aus dem WKT-Format
      // Format: POLYGON ((-93.698 41.975, -93.692 41.975, ...))
      if (wktCoordinates.startsWith('POLYGON ')) {
        // Entferne "POLYGON ((" und "))" und teile die Koordinaten
        String coordsOnly =
            wktCoordinates.replaceAll('POLYGON ((', '').replaceAll('))', '');

        final coordinatePairs = coordsOnly.split(', ');
        List<List<double>> switchedPoints = [];

        for (String pair in coordinatePairs) {
          final coords = pair.trim().split(' ');
          if (coords.length == 2) {
            final lon = double.tryParse(coords[0].trim()) ?? 0.0;
            final lat = double.tryParse(coords[1].trim()) ?? 0.0;
            // Erstelle LatLng-Objekte mit vertauschten Koordinaten (lon wird zu lat, lat wird zu lon)
            final latLng = LatLng(lon,
                lat); // longitude wird zu latitude, latitude wird zu longitude
            switchedPoints.add(latLng.toJson());
          }
        }

        return switchedPoints;
      }
    } catch (e) {}

    // Fallback: Leere Koordinaten
    return <List<double>>[];
  }

  Future<void> _processCsvData(String csvContent) async {
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      isRegistering = true;
      showProgressOverlay = true;
    });

    UserRegistryService? userRegistryService;
    AssetRegistryService? assetRegistryService;

    try {
      debugPrint('=== CSV Verarbeitung gestartet ===');
      debugPrint('CSV Content Länge: ${csvContent.length}');

      // Erkenne das Trennzeichen automatisch (Semikolon oder Komma)
      // Zähle nur Zeichen außerhalb von Anführungszeichen
      String fieldDelimiter = ',';
      final firstLine = csvContent.split('\n').first;

      int semicolonCount = 0;
      int commaCount = 0;
      bool insideQuotes = false;

      for (int i = 0; i < firstLine.length; i++) {
        final char = firstLine[i];
        if (char == '"') {
          insideQuotes = !insideQuotes;
        } else if (!insideQuotes) {
          if (char == ';') {
            semicolonCount++;
          } else if (char == ',') {
            commaCount++;
          }
        }
      }

      debugPrint('Semikola außerhalb von Quotes: $semicolonCount');
      debugPrint('Kommas außerhalb von Quotes: $commaCount');

      if (semicolonCount > commaCount) {
        fieldDelimiter = ';';
        debugPrint('Trennzeichen erkannt: Semikolon (;)');
      } else {
        debugPrint('Trennzeichen erkannt: Komma (,)');
      }

      // Erkenne Zeilenendezeichen automatisch (Windows: \r\n, Mac/Unix: \n, alte Mac: \r)
      String detectedEol = '\n';
      if (csvContent.contains('\r\n')) {
        detectedEol = '\r\n';
        debugPrint('Zeilenendezeichen erkannt: \\r\\n (Windows)');
      } else if (csvContent.contains('\r')) {
        detectedEol = '\r';
        debugPrint('Zeilenendezeichen erkannt: \\r (alte Mac)');
      } else {
        debugPrint('Zeilenendezeichen erkannt: \\n (Unix/Mac)');
      }

      List<List<dynamic>> csvData = CsvToListConverter(
        fieldDelimiter: fieldDelimiter,
        eol: detectedEol,
      ).convert(csvContent);

      debugPrint(
          'CSV zu Liste konvertiert: ${csvData.length} Zeilen mit Trennzeichen "$fieldDelimiter"');

      if (csvData.isEmpty) {
        debugPrint('FEHLER: CSV-Daten sind leer');
        throw Exception(l10n.invalidCsvFormat);
      }

      debugPrint('Erste Zeile (Header): ${csvData[0]}');
      debugPrint('Anzahl Spalten: ${csvData[0].length}');

      // Analysiere Header-Zeile und finde Spalten-Indizes
      final headerRow = csvData[0];
      Map<String, int> columnIndices = {};

      for (int i = 0; i < headerRow.length; i++) {
        final columnName = headerRow[i].toString().trim().toLowerCase();
        columnIndices[columnName] = i;
        debugPrint('Spalte $i: "$columnName"');
      }

      // Finde die benötigten Spalten (flexibel)
      int? nameIndex = columnIndices['name'];
      int? dniIndex = columnIndices['dni'] ??
          columnIndices['fieldname'] ??
          columnIndices['feldname'];
      int? polygonIndex = columnIndices['polygon'] ??
          columnIndices['coordinates'] ??
          columnIndices['koordinaten'];

      debugPrint('Spalten-Mapping:');
      debugPrint('  Name-Spalte: $nameIndex');
      debugPrint('  DNI/Feldname-Spalte: $dniIndex');
      debugPrint('  Polygon/Koordinaten-Spalte: $polygonIndex');

      if (nameIndex == null || dniIndex == null || polygonIndex == null) {
        debugPrint('FEHLER: Erforderliche Spalten nicht gefunden');
        debugPrint('Verfügbare Spalten: ${columnIndices.keys.toList()}');
        throw Exception(
            'CSV muss mindestens Spalten für Name, DNI/Feldname und Polygon/Koordinaten enthalten');
      }

      // Sicherheitsprüfungen für globale Variablen
      if (!localStorage!.isOpen) {
        throw Exception("localStorage is not open");
      }

      // Einmalige User Registry Initialisierung und Anmeldung
      setState(() {
        currentProgressStep = l10n.progressStep1InitializingServices;
      });

      userRegistryService = UserRegistryService();
      await userRegistryService.initialize();

      // Anmeldedaten aus der .env-Datei lesen
      final userEmail = dotenv.env['USER_REGISTRY_EMAIL'] ?? '';
      final userPassword = dotenv.env['USER_REGISTRY_PASSWORD'] ?? '';

      if (userEmail.isEmpty || userPassword.isEmpty) {
        throw Exception(
            "User Registry credentials not configured in .env file");
      }

      // Anmelden mit User Registry
      setState(() {
        currentProgressStep = l10n.progressStep1UserRegistryLogin;
      });

      final loginSuccess = await userRegistryService.login(
        email: userEmail,
        password: userPassword,
      );

      if (!loginSuccess) {
        throw Exception('User Registry Login fehlgeschlagen');
      }

      // Asset Registry Service erstellen
      assetRegistryService = await AssetRegistryService.withUserRegistry(
        userRegistryService: userRegistryService,
      );

      int successCount = 0;
      int alreadyExistsCount = 0;
      int errorCount = 0;
      List<String> errors = []; // Set total fields count for progress tracking
      totalFields = csvData.length - 1; // Exclude header row
      setState(() {
        currentProgressStep = l10n.processingCsvFile;
      });

      for (int i = 1; i < csvData.length; i++) {
        //Skip header row
        final row = csvData[i];

        debugPrint('--- Zeile ${i + 1} wird verarbeitet ---');
        debugPrint('Rohdaten: $row');

        // Update progress - set current field index
        setState(() {
          currentFieldIndex = i;
        });

        // Prüfe ob die Zeile genug Spalten hat
        if (row.length <= nameIndex! ||
            row.length <= dniIndex! ||
            row.length <= polygonIndex!) {
          debugPrint(
              'FEHLER: Zeile ${i + 1} hat nur ${row.length} Spalten, aber benötigt mindestens ${[
                    nameIndex,
                    dniIndex,
                    polygonIndex
                  ].reduce((a, b) => a > b ? a : b) + 1}');
          errors.add(
              l10n.csvLineError((i + 1).toString(), l10n.invalidCsvFormat));
          errorCount++;
          continue;
        }

        // Extrahiere Werte basierend auf Header-Mapping
        final String fieldName = row[nameIndex]?.toString().trim() ?? '';
        final String fieldNameDNI = row[dniIndex]?.toString().trim() ?? '';
        final String coordinatesRaw =
            row[polygonIndex]?.toString().trim() ?? '';

        debugPrint('Name: $fieldName');
        debugPrint('DNI: $fieldNameDNI');
        debugPrint('Koordinaten (roh): $coordinatesRaw');

        // Konvertiere Koordinaten vom CSV-Format zu WKT-Format
        final String coordinates = _convertCoordinatesToWKT(coordinatesRaw);
        debugPrint(
            'Koordinaten (WKT): ${coordinates.substring(0, coordinates.length > 100 ? 100 : coordinates.length)}...');

        if (fieldNameDNI.isEmpty || coordinatesRaw.isEmpty) {
          debugPrint('FEHLER: Zeile ${i + 1} - DNI oder Koordinaten fehlen');
          errors.add(l10n.csvLineNameCoordinatesRequired((i + 1).toString()));
          errorCount++;
          continue;
        }

        try {
          setState(() {
            currentFieldName =
                fieldName; // fieldNameDNI;//!!!!! Check and change if needed
          });
          debugPrint('Registriere Feld: $currentFieldName');
          final returnCode = await _registerSingleField(
              currentFieldName, coordinates, assetRegistryService);

          debugPrint('Registrierung returnCode: $returnCode');

          if (returnCode == 'successfullyRegistered') {
            successCount++;
            debugPrint('✅ Feld erfolgreich registriert');
          } else if (returnCode == 'alreadyRegistered') {
            alreadyExistsCount++;
            debugPrint('ℹ️ Feld existiert bereits');
          } else if (returnCode == 'cancelledByUser') {
            debugPrint('⛔ Import vom Benutzer abgebrochen');
            break;
          } else {
            errors.add(l10n.csvLineError((i + 1).toString(), returnCode));
            errorCount++;
            debugPrint('❌ Fehler bei Registrierung: $returnCode');
          }
        } catch (e, stackTrace) {
          debugPrint('❌ EXCEPTION bei Zeile ${i + 1}: $e');
          debugPrint('Stack trace: $stackTrace');
          errors.add(
              l10n.csvLineRegistrationError((i + 1).toString(), e.toString()));
          errorCount++;
        }
      }

      debugPrint('=== CSV Verarbeitung abgeschlossen ===');
      debugPrint('Erfolgreich: $successCount');
      debugPrint('Existieren bereits: $alreadyExistsCount');
      debugPrint('Fehler: $errorCount');

      // Zeige Ergebnisse in einem Dialog
      String title = l10n.csvProcessingComplete;
      String message = '';
      if (successCount > 0) {
        message += '$successCount ${l10n.fieldsSuccessfullyRegistered}\n';
      }
      if (alreadyExistsCount > 0) {
        message += '$alreadyExistsCount ${l10n.fieldsAlreadyExisted}\n';
      }
      if (errorCount > 0) {
        message += '$errorCount ${l10n.fieldsWithErrors}';
      }

      // Zeige Info-Dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(message.trim()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
        ),
      );

      if (errors.isNotEmpty && errors.length <= 5) {
        // Zeige erste paar Fehler
        debugPrint('Zeige Fehler-Dialog mit ${errors.length} Fehlern');
        _showErrorDialog(errors.take(5).join('\n'));
      } // Aktualisiere die Liste
      await _loadRegisteredFields();
    } catch (e, stackTrace) {
      debugPrint('=== SCHWERWIEGENDER FEHLER in _processCsvData ===');
      debugPrint('Error: $e');
      debugPrint('Error type: ${e.runtimeType}');
      debugPrint('Stack trace: $stackTrace');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.csvUploadError}: $e')),
      );
    } finally {
      // Abmelden (falls userRegistryService initialisiert wurde)
      if (userRegistryService != null) {
        try {
          await userRegistryService.logout();
        } catch (e) {}
      }

      setState(() {
        isRegistering = false;
        showProgressOverlay = false;
        currentProgressStep = '';
        currentFieldName = '';
        currentFieldIndex = 0;
        totalFields = 0;
      });
    }
  }

  Future<String> _registerSingleField(String fieldName, String coordinates,
      AssetRegistryService assetRegistryService) async {
    final l10n = AppLocalizations.of(context)!;
    bool alreadyExists = false;

    try {
      // Step 2: Register field with Asset Registry
      setState(() {
        currentProgressStep = l10n.progressStep2RegisteringField;
      });

      final registerResponse = await assetRegistryService.registerFieldBoundary(
        s2Index:
            '8, 13', // Beispiel S2 Index, könnte aus Koordinaten berechnet werden
        wkt:
            coordinates, // Erwartet WKT-Format für Polygon (z.B. POLYGON ((-93.69805256358295 41.9757745318825, -93.69249086165937 41.97576056598778, -93.69245431117128 41.96883250535657, -93.69804142643369 41.97220658289061, -93.69805256358295 41.9757745318825)))
      );

      String? geoId;
      if (registerResponse.statusCode == 200) {
        //
        //!   FIELD WAS REGISTERED SUCCESSFULLY IN ASSET REGISTRY - GENERATE OPENRAL OBJECT OF THE FIELD
        //
        setState(() {
          currentProgressStep = l10n.progressStep2FieldRegisteredSuccessfully;
        });

        try {
          final responseData =
              jsonDecode(registerResponse.body) as Map<String, dynamic>;
          // Die API gibt "Geo Id" (mit Leerzeichen und Großbuchstaben) zurück
          final extractedGeoId = responseData['Geo Id'] as String?;

          if (extractedGeoId != null) {
            geoId = extractedGeoId;
            // Erfolgreiche GeoID-Extraktion für neues Feld anzeigen
            await _showRegistrationResult(
                l10n.fieldRegistrationNewGeoIdExtracted(extractedGeoId), true);
            //Neue GeoID wurde registriert, nun in TFC Persisteren
            Map<String, dynamic> newField = await getOpenRALTemplate("field");
            //Name
            newField["identity"]["name"] = fieldName; //GeoID
            newField["existenceStarts"] = utcNowIso();
            newField["objectState"] = "undefined";
            newField["identity"]["alternateIDs"] = [
              {"UID": geoId, "issuedBy": "Asset Registry"}
            ];
            //Feldgrenzen - konvertiere WKT zu GeoJSON Format
            final coordinates_geojson = json.encode({
              "coordinates": _convertWKTToGeoJSON(coordinates),
            });
            setSpecificPropertyJSON(
                newField, "boundaries", coordinates_geojson, "String");
            //Registrator UID => currentOwners
            newField["currentOwners"] = [
              {
                "UID": appUserDoc!["identity"]["UID"],
              }
            ];
            final newFieldUID = await generateDigitalSibling(newField);
          } else {
            // GeoID-Extraktion fehlgeschlagen
            return ('registrationError: Could not extract geoID from response: No geoID in response. Response body: ${registerResponse.body}');
          }
        } catch (e) {
          await _showRegistrationResult(
              l10n.fieldRegistrationNewGeoIdFailed(e.toString()), false);
          return ('registrationError: Could not extract geoID from response: $e');
        }
      } else if (registerResponse.statusCode == 400) {
        //
        //!   FIELD HAS BEEN ALREADY REGISTERED IN ASSET REGISTRY BEFORE
        //
        setState(() {
          currentProgressStep = l10n.progressStep2FieldAlreadyExists;
        });

        try {
          final responseData =
              jsonDecode(registerResponse.body) as Map<String, dynamic>;
          debugPrint(registerResponse.body);
          //This is important to see return of GeoID registry service
          try {
            final matchedGeoIds =
                responseData['matched geo ids'] as List<dynamic>?;
            if (matchedGeoIds != null && matchedGeoIds.isNotEmpty) {
              alreadyExists = true;
              final extractedGeoId = matchedGeoIds.first as String;
              geoId = extractedGeoId;
              // Show returned existing GeoIDs
              await _showRegistrationResult(
                  l10n.fieldAlreadyExistsGeoIdExtracted(extractedGeoId), true);
            } else {
              return ('registrationError: No matched geo ids found in response');
            }
          } catch (e) {
            return ('registrationError: provider did not return geoIDs: $e');
          }
        } catch (e) {
          await _showRegistrationResult(
              l10n.fieldAlreadyExistsGeoIdFailed(e.toString()), false);
          return ('registrationError: Field already exists, but could not extract geoID: $e');
        }
      } else {
        return ('registrationError: Asset Registry ERROR: ${registerResponse.statusCode} - ${registerResponse.body}');
      }

      //! We got a finalGeoId, can be newly registered or already existing
      final finalGeoId = geoId;

      // Step 3: Check if field with this GeoID already exists in the central Firebase database
      setState(() {
        currentProgressStep =
            l10n.progressStep3CheckingCentralDatabase(finalGeoId);
      });

      final existingFirebaseObjects =
          await getFirebaseObjectsByAlternateUID(finalGeoId);

      if (existingFirebaseObjects.isNotEmpty) {
        //  - adding user as owner');
        //Add the appuser UID as owner to currentOwners list
        Map<String, dynamic> existingField =
            Map<String, dynamic>.from(existingFirebaseObjects.first);
        //Check the currentOwners list and add the appUserDoc UID if not already present
        final currentOwners =
            List<dynamic>.from(existingField["currentOwners"] ?? []);
        final appUserUID = appUserDoc!["identity"]["UID"];
        final hasBoundaries =
            (getSpecificPropertyfromJSON(existingField, "boundaries") ?? "")
                .toString()
                .isNotEmpty;
        final hasStartDate =
            (existingField["existenceStarts"] ?? "").toString().isNotEmpty;

        final coordinatesGeojson = json.encode({
          "coordinates": _convertWKTToGeoJSON(coordinates),
        });

        // Prüfe ob Namens-Diskrepanz vorliegt
        final existingName = existingField["identity"]["name"] as String? ?? "";
        final hasNameDiscrepancy = existingName.isNotEmpty &&
            existingName != "N/A" &&
            existingName.toLowerCase() != fieldName.toLowerCase();

        if (hasNameDiscrepancy) {
          final dialogResult = await showDialog<bool?>(
            context: context,
            barrierDismissible: false,
            builder: (ctx) => AlertDialog(
              title: Text(
                l10n.fieldNameDiscrepancyTitle,
                style: const TextStyle(color: Colors.black),
              ),
              content: Text(
                l10n.fieldNameDiscrepancyMessage(existingName, fieldName),
                style: const TextStyle(color: Colors.black87),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(null),
                  child: Text(
                    l10n.fieldNameDiscrepancyCancel,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(
                    l10n.fieldNameDiscrepancyKeepExisting(existingName),
                    style: const TextStyle(color: Colors.black87),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: Text(l10n.fieldNameDiscrepancyUseNew(fieldName)),
                ),
              ],
            ),
          );
          if (dialogResult == null) {
            return ('cancelledByUser');
          }
          if (dialogResult == true) {
            existingField["identity"]["name"] = fieldName;
          }
        }

        if (!currentOwners.any((owner) => owner["UID"] == appUserUID) ||
            !hasBoundaries ||
            !hasStartDate ||
            existingField["identity"]["name"] == "N/A" ||
            hasNameDiscrepancy) {
          if (existingField["identity"]["name"] == "N/A") {
            existingField["identity"]["name"] = fieldName;
          }

          if (!hasBoundaries) {
            existingField = setSpecificPropertyJSON(
                existingField, "boundaries", coordinatesGeojson, "geojson");
          }

          if (!hasStartDate) {
            existingField["existenceStarts"] = utcNowIso();
          }

          if (!currentOwners.any((owner) => owner["UID"] == appUserUID)) {
            currentOwners.add({"UID": appUserUID});
          }
          existingField["currentOwners"] = currentOwners;
          // Update the field in the database
          await changeObjectData(existingField, syncFromCloud: false);
        }
        return ('alreadyRegistered');
      }

      //There is no openral object in the central database with this geoID, we need to create it now
      setState(() {
        currentProgressStep = l10n.progressStep3FieldNotFoundInCentralDb;
      });

      Map<String, dynamic> newField = await getOpenRALTemplate("field");
      //Name
      newField["identity"]["name"] = fieldName; //GeoID
      newField["existenceStarts"] = utcNowIso();
      newField["objectState"] = "undefined";
      newField["identity"]["alternateIDs"] = [
        {"UID": geoId, "issuedBy": "Asset Registry"}
      ];
      //Feldgrenzen - konvertiere WKT zu GeoJSON Format
      final coordinates_geojson = json.encode({
        "coordinates": _convertWKTToGeoJSON(coordinates),
      });

      newField = setSpecificPropertyJSON(
          newField, "boundaries", coordinates_geojson, "geojson");
      //Registrator UID => currentOwners
      newField["currentOwners"] = [
        {
          "UID": appUserDoc!["identity"]["UID"],
        }
      ];
      final newFieldUID =
          await generateDigitalSibling(newField, syncFromCloud: false);

      if (!alreadyExists)
        await _showRegistrationResult(
            l10n.fieldRegistrationSuccessMessage(fieldName), true);

      if (alreadyExists) return ('alreadyRegistered');
      return 'successfullyRegistered';
    } catch (e) {
      // Fehlerbehandlung

      await _showRegistrationResult(
          l10n.fieldRegistrationErrorMessage(fieldName, e.toString()), false);
      rethrow;
    }
  }

  /// Zeigt das Ergebnis der Registrierung für 2 Sekunden an
  Future<void> _showRegistrationResult(String message, bool isSuccess) async {
    setState(() {
      currentProgressStep = message;
    });

    // Warte 2 Sekunden bevor das Overlay geschlossen wird
    await Future.delayed(const Duration(seconds: 2));
  }

  void _showErrorDialog(String errors) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.registrationErrors),
        content: SingleChildScrollView(
          child: Text(errors),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }

  Future<void> _generateFieldsExcel(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    // Create Excel file
    var excelFile = excel.Excel.createExcel();
    var sheet = excelFile.sheets[excelFile.getDefaultSheet()];

    // Add header row
    final headers = [
      l10n.fieldName,
      l10n.geoId,
      'Registrierungsdatum',
    ];

    // Add headers to first row
    for (var i = 0; i < headers.length; i++) {
      sheet!.cell(excel.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
        ..value = headers[i] as dynamic;
    }

    // Add field data
    for (int i = 0; i < filteredFields.length; i++) {
      final field = filteredFields[i];
      final rowIndex = i + 1; // Start from row 1 (0 is header)

      // Field name
      sheet!.updateCell(
          excel.CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex),
          field["name"] ?? "Unbenanntes Feld");

      // GeoID
      sheet.updateCell(
          excel.CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex),
          field["geoId"] ?? "");

      // Registration Date
      sheet.updateCell(
          excel.CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex),
          field["registrationDate"] != null
              ? field["registrationDate"]
                  .toString()
                  .substring(0, 10) // YYYY-MM-DD format
              : "");
    }

    // Encode the file into bytes
    final List<int>? fileBytes = excelFile.encode();
    if (fileBytes != null) {
      try {
        await downloadFile(fileBytes, 'registered_fields.xlsx');
        if (kIsWeb) {
          await fshowInfoDialog(context, l10n.excelFileDownloaded);
        } else {
          await fshowInfoDialog(context, l10n.excelFileSavedAt);
        }
      } catch (e) {
        await fshowInfoDialog(context, l10n.failedToGenerateExcelFile);
      }
    } else {
      await fshowInfoDialog(context, l10n.failedToGenerateExcelFile);
    }
  }

  void _showFieldActions(Map<String, dynamic> field) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Text(
                    field["name"] as String? ?? l10n.unnamedField,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                if ((field["geoId"] as String?)?.isNotEmpty == true)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                    child: Text(
                      '${l10n.geoId}: ${field["geoId"]}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.copy, color: Colors.blue),
                  title: Text(l10n.copyGeoId,
                      style: const TextStyle(color: Colors.black87)),
                  enabled: (field["geoId"] as String?)?.isNotEmpty == true,
                  onTap: () {
                    Navigator.pop(ctx);
                    final geoId = field["geoId"] as String? ?? '';
                    Clipboard.setData(ClipboardData(text: geoId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('GeoID copied: $geoId')),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.download, color: Colors.green),
                  title: Text(l10n.downloadGeoJSON,
                      style: const TextStyle(color: Colors.black87)),
                  subtitle: Text('*.geojson',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  onTap: () {
                    Navigator.pop(ctx);
                    final l10n = AppLocalizations.of(context)!;
                    FieldDownloadHelper.downloadGeoJSON(
                      context,
                      name: field['name'] as String? ?? 'field',
                      boundariesJson: field['boundaries'] as String?,
                      l10n: l10n,
                      geoId: field['geoId'] as String?,
                      area: field['area'] as String?,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.map_outlined, color: Colors.orange),
                  title: Text(l10n.downloadKML,
                      style: const TextStyle(color: Colors.black87)),
                  subtitle: Text('*.kml  (Google Earth, QGIS, …)',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  onTap: () {
                    Navigator.pop(ctx);
                    final l10n = AppLocalizations.of(context)!;
                    FieldDownloadHelper.downloadKML(
                      context,
                      name: field['name'] as String? ?? 'Field',
                      boundariesJson: field['boundaries'] as String?,
                      l10n: l10n,
                      area: field['area'] as String?,
                      geoId: field['geoId'] as String?,
                    );
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.fieldRegistry),
            Text(
              () {
                final filterLabel = _getFilterLabel(l10n);
                final limitLabel = _hasMoreData
                    ? '${registeredFields.length}+'
                    : registeredFields.length.toString();
                return '$filterLabel · $limitLabel';
              }(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ],
        ),
        actions: [
          // Datum-Filter Dropdown - auch bei leerer Liste, sonst kommt man
          // aus einem Zeitraum ohne Treffer nicht mehr heraus
          if (!isLoading)
            PopupMenuButton<String>(
              initialValue: selectedDateFilter,
              onSelected: (value) async {
                if (value == 'specific') {
                  await _selectSpecificDate();
                } else {
                  setState(() {
                    selectedDateFilter = value;
                    if (value != 'specific') {
                      selectedSpecificDate = null;
                    }
                  });
                  _loadRegisteredFields();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'all', child: Text(l10n.allFields)),
                PopupMenuItem(
                    value: 'today', child: Text(l10n.registeredToday)),
                PopupMenuItem(value: 'week', child: Text(l10n.lastWeek)),
                PopupMenuItem(value: 'month', child: Text(l10n.lastMonth)),
                PopupMenuItem(value: 'year', child: Text(l10n.lastYear)),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'specific',
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 18),
                      const SizedBox(width: 8),
                      Text(selectedSpecificDate != null
                          ? _formatRealDate(selectedSpecificDate)
                          : l10n.specificDateLabel),
                    ],
                  ),
                ),
              ],
              icon: Icon(
                Icons.filter_list,
                color: selectedDateFilter != 'all' ? Colors.blue : null,
              ),
              tooltip: l10n.filterByRegistrationDate,
            ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // if (kIsWeb) // Info über CSV-Format nur im Web anzeigen
              //   Container(
              //     width: double.infinity,
              //     padding: const EdgeInsets.all(16),
              //     margin: const EdgeInsets.all(16),
              //     decoration: BoxDecoration(
              //       color: Colors.blue.shade50,
              //       borderRadius: BorderRadius.circular(8),
              //       border: Border.all(color: Colors.blue.shade200),
              //     ),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text(
              //           l10n.csvFormatInfo,
              //           style: const TextStyle(fontWeight: FontWeight.bold),
              //         ),
              //         const SizedBox(height: 8),
              //         const Text(
              //           'Beispiel:\nRegistrator,Feldname,,,,,\"[-88.364428,14.793867];[-88.364428,14.794047];[-88.364242,14.794047];[-88.364242,14.793867];[-88.364428,14.793867]\"',
              //           style: TextStyle(fontFamily: 'monospace', fontSize: 12),
              //         ),
              //       ],
              //     ),
              //   ),
              if (isRegistering) const LinearProgressIndicator(),
              if (PermissionService().hasPermission('view_qc_fields'))
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<bool>(
                          segments: [
                            ButtonSegment(
                              value: false,
                              icon: const Icon(Icons.person),
                              label: Text(l10n.fieldRegistryMyFields),
                            ),
                            ButtonSegment(
                              value: true,
                              icon: const Icon(Icons.verified),
                              label: Text(l10n.fieldRegistryQcApproved),
                            ),
                          ],
                          selected: {_qcView},
                          onSelectionChanged: isLoading
                              ? null
                              : (selection) => _setQcView(selection.first),
                        ),
                      ),
                      if (_qcView)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            _qcHeadline(l10n),
                            style: TextStyle(
                              color: Colors.grey[800],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      if (_qcView && (_qcByApprover?.isNotEmpty ?? false))
                        _buildApproverChips(l10n),
                    ],
                  ),
                ),
              if (!isLoading && registeredFields.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: l10n.searchFields,
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () => _searchController.clear(),
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
              if (!isLoading && registeredFields.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                  child: DropdownButtonFormField<_FieldSort>(
                    initialValue: _sortMode,
                    isDense: true,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.sortBy,
                      prefixIcon: const Icon(Icons.sort, size: 20),
                      isDense: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: [
                      for (final (mode, label) in [
                        (
                          _FieldSort.dateDesc,
                          l10n.sortByRegistrationDateDesc
                        ),
                        (_FieldSort.dateAsc, l10n.sortByRegistrationDateAsc),
                        (_FieldSort.name, l10n.sortByNameAsc),
                        (_FieldSort.farm, l10n.sortByFarm),
                        (_FieldSort.farmer, l10n.sortByFarmer),
                        (_FieldSort.trustLowFirst, l10n.sortByTrustLowFirst),
                        (_FieldSort.trustHighFirst, l10n.sortByTrustHighFirst),
                      ])
                        DropdownMenuItem(
                          value: mode,
                          child: Text(label, overflow: TextOverflow.ellipsis),
                        ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _sortMode = value;
                        _applySearchFilter();
                      });
                    },
                  ),
                ),
              if (!isLoading && _hasMoreData && !_sortMatchesServerOrder)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                  child: Text(
                    l10n.sortAppliesToLoadedFields(
                        registeredFields.length.toString()),
                    style: TextStyle(color: Colors.orange[800], fontSize: 12),
                  ),
                ),
              Expanded(
                child: isLoading
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(),
                            if (_loadingStatusText.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 32),
                                child: Text(
                                  _loadingStatusText,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      )
                    : filteredFields.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.map,
                                  size: 64,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  registeredFields.isEmpty
                                      ? l10n.noFieldsRegistered
                                      : _searchQuery.isNotEmpty
                                          ? l10n.noFieldsForSearch(_searchQuery)
                                          : l10n.noFieldsForSelectedTimeframe,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: _loadRegisteredFields,
                            child: ListView.builder(
                              itemCount: filteredFields.length,
                              itemBuilder: (context, index) {
                                final field = filteredFields[index];
                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  child: ListTile(
                                    leading: const CircleAvatar(
                                      backgroundColor: Colors.green,
                                      child: Icon(
                                        Icons.map,
                                        color: Colors.white,
                                      ),
                                    ),
                                    title: Text(
                                      field["name"] ?? l10n.unnamedField,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (field["geoId"]?.isNotEmpty == true)
                                          Text(
                                              '${l10n.geoId}: ${field["geoId"]}'),
                                        if (field["area"]?.isNotEmpty == true)
                                          Text(
                                              '${l10n.area}: ${field["area"]} ha'),
                                        _buildAssignmentLine(
                                            Icons.agriculture,
                                            field["farmName"] as String?,
                                            l10n.noFarmAssigned),
                                        _buildAssignmentLine(
                                            Icons.person,
                                            field["farmerName"] as String?,
                                            l10n.noFarmerAssigned),
                                        if (field["qcApproval"]
                                            case ({
                                              String uid,
                                              String name
                                            }) approval)
                                          _buildAssignmentLine(
                                              Icons.verified_user,
                                              l10n.qcApprovedBy(approval.name),
                                              ''),
                                        if (field["registrationDate"] != null)
                                          Container(
                                            margin:
                                                const EdgeInsets.only(top: 4),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.blue[50],
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: Colors.blue[200]!,
                                                width: 1,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.calendar_today,
                                                  size: 14,
                                                  color: Colors.blue[700],
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${l10n.registeredOnLabel} ${_formatRealDate(field["registrationDate"])}',
                                                  style: TextStyle(
                                                    color: Colors.blue[700],
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (field["trust"] != null)
                                          _buildTrustChip(field, l10n),
                                      ],
                                    ),
                                    trailing: const Icon(Icons.more_vert),
                                    onTap: () => _showFieldActions(field),
                                  ),
                                );
                              },
                            ),
                          ),
              ),
              // Load More / Load All Buttons
              if (!isLoading && _hasMoreData && _searchQuery.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isLoadingMore ? null : _loadMoreFields,
                          icon: _isLoadingMore
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.expand_more),
                          label: Text(
                            l10n.loadMore,
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isLoadingMore ? null : _loadAllFields,
                          icon: const Icon(Icons.download),
                          label: Text(
                            l10n.loadAll,
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          // Progress Overlay
          if (showProgressOverlay)
            Container(
              color: Colors.black54,
              child: Center(
                child: Container(
                  margin: const EdgeInsets.all(32),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Show CircularProgressIndicator only if not showing result
                      if (!currentProgressStep.startsWith('✅') &&
                          !currentProgressStep.startsWith('❌'))
                        const CircularProgressIndicator(),
                      // Show success/error icon when showing result
                      if (currentProgressStep.startsWith('✅'))
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            size: 32,
                            color: Colors.green[800],
                          ),
                        ),
                      if (currentProgressStep.startsWith('❌'))
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.red[100],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.error,
                            size: 32,
                            color: Colors.red[800],
                          ),
                        ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.fieldRegistrationInProgress,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      if (totalFields > 0)
                        Column(
                          children: [
                            Text(
                              l10n.fieldXOfTotal(currentFieldIndex.toString(),
                                  totalFields.toString()),
                              style: Theme.of(context).textTheme.bodyLarge,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: currentFieldIndex / totalFields,
                              backgroundColor: Colors.grey[300],
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.green),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      if (currentFieldName.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: Text(
                            l10n.currentField(currentFieldName),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.blue[800],
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: currentProgressStep.startsWith('✅')
                              ? Colors.green[50]
                              : currentProgressStep.startsWith('❌')
                                  ? Colors.red[50]
                                  : Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                          border: currentProgressStep.startsWith('✅')
                              ? Border.all(color: Colors.green[200]!)
                              : currentProgressStep.startsWith('❌')
                                  ? Border.all(color: Colors.red[200]!)
                                  : null,
                        ),
                        child: Text(
                          currentProgressStep,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: currentProgressStep.startsWith('✅')
                                        ? Colors.green[800]
                                        : currentProgressStep.startsWith('❌')
                                            ? Colors.red[800]
                                            : null,
                                  ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: kIsWeb
          ? Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 200,
                  child: FloatingActionButton.extended(
                    heroTag: "exportExcel",
                    onPressed: (isRegistering ||
                            !_isAppFullyInitialized() ||
                            filteredFields.isEmpty)
                        ? null
                        : () => _generateFieldsExcel(context),
                    icon: const Icon(Icons.table_chart),
                    label: Text(l10n.exportToExcel),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 200,
                  child: FloatingActionButton.extended(
                    heroTag: "uploadCsv",
                    onPressed: (isRegistering || !_isAppFullyInitialized())
                        ? null
                        : _uploadCsvFile,
                    icon: const Icon(Icons.upload_file),
                    label: Text(l10n.uploadCsv),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 200,
                  child: FloatingActionButton.extended(
                    heroTag: "fastUpload",
                    onPressed: (isRegistering || !_isAppFullyInitialized())
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const FastUploadScreen(),
                              ),
                            );
                          },
                    icon: const Icon(Icons.bolt),
                    label: Text(l10n.fastUpload),
                    backgroundColor: Colors.green[700],
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            )
          : null,
    );
  }
}
