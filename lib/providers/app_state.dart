import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/app_data.dart';
import '../models/content.dart';
import '../models/enums.dart';
import '../models/equipment.dart';
import '../models/maintenance.dart';
import '../models/maintenance_rule.dart';
import '../services/content_catalog.dart';
import '../services/export_service.dart';
import '../services/inspection_evaluator.dart';
import '../services/maintenance_workflow.dart';
import '../services/schedule_service.dart';
import '../services/seasonal_recommendation_service.dart';
import '../services/storage/local_storage.dart';
import '../services/storage/storage_interface.dart';

/// 앱 전역 상태 (장비·정비·점검·대시보드).
class AppState extends ChangeNotifier {
  AppState({
    AppStorage? storage,
    ContentCatalog? catalog,
    ScheduleService? scheduleService,
    ExportService? exportService,
    InspectionEvaluator? evaluator,
    MaintenanceWorkflow? workflow,
    SeasonalRecommendationService? seasonal,
    Uuid? uuid,
  }) : _storage = storage ?? LocalStorage(),
       contentCatalog = catalog ?? ContentCatalog.instance,
       _exportService = exportService ?? const ExportService(),
       _evaluator = evaluator ?? const InspectionEvaluator(),
       _seasonal = seasonal ?? const SeasonalRecommendationService(),
       _uuid = uuid ?? const Uuid() {
    _scheduleService =
        scheduleService ?? ScheduleService(catalog: contentCatalog);
    _workflow =
        workflow ?? MaintenanceWorkflow(evaluator: _evaluator, uuid: _uuid);
  }

  final AppStorage _storage;
  final ContentCatalog contentCatalog;
  final ExportService _exportService;
  final InspectionEvaluator _evaluator;
  final SeasonalRecommendationService _seasonal;
  final Uuid _uuid;
  late final ScheduleService _scheduleService;
  late final MaintenanceWorkflow _workflow;

  UserAppData _data = UserAppData.empty;
  bool _loading = true;
  String? _error;

  UserAppData get data => _data;
  bool get loading => _loading;
  String? get error => _error;
  ScheduleService get scheduleService => _scheduleService;
  InspectionEvaluator get evaluator => _evaluator;
  ExportService get exportService => _exportService;

  List<Vehicle> get vehicles => _data.vehicles;
  List<FarmMachine> get farmMachines => _data.farmMachines;
  List<Equipment> get allEquipment => _data.allEquipment;
  List<MaintenanceRecord> get maintenanceRecords => _data.maintenanceRecords;
  List<InspectionRecord> get inspectionRecords => _data.inspectionRecords;
  List<MaintenanceScheduleItem> get schedules => _data.schedules;
  List<MaintenanceRule> get maintenanceRules => _data.maintenanceRules;
  List<MeterChangeRecord> get meterChanges => _data.meterChanges;
  UserSettings get settings => _data.settings;
  List<ExpenseRecord> get expenseRecords => _data.expenseRecords;
  String? get selectedEquipmentId => _data.selectedEquipmentId;
  Equipment? get selectedEquipment => _data.selectedEquipment;

  List<MaintenanceScheduleItem> get overdueItems =>
      _scheduleService.overdue(data: _data);

  List<MaintenanceScheduleItem> get dueWithin7Days =>
      _scheduleService.dueWithin7Days(_data);

  List<MaintenanceScheduleItem> get dueWithin30Days =>
      _scheduleService.dueWithin30Days(_data);

  MaintenanceScheduleItem? get nextMaintenance =>
      _scheduleService.nextMaintenance(_data);

  MaintenanceScheduleItem? get nextConsumable =>
      _scheduleService.nextConsumable(_data);

  List<MaintenanceScheduleItem> get equipmentDateAlerts =>
      _scheduleService.equipmentDateAlerts(_data);

  List<MaintenanceScheduleItem> get todayItems {
    final seen = <String>{};
    final items = <MaintenanceScheduleItem>[
      ...overdueItems,
      ...dueWithin7Days,
      ...equipmentDateAlerts.where((a) {
        final due = a.dueAt;
        if (due == null) return false;
        final now = DateTime.now();
        final diff = due.difference(now).inDays;
        return diff <= 7;
      }),
    ];
    return items.where((i) => seen.add(i.id)).toList();
  }

  List<MaintenanceScheduleItem> get soonByMeter {
    final settings = _data.settings;
    return activeSchedulesWithCondition
        .where((e) => e.$2 == InspectionCondition.soon)
        .map((e) => e.$1)
        .where((s) {
          final eq = _findEquipment(s.equipmentId);
          if (eq is Vehicle && s.dueMileage != null) {
            return s.dueMileage! - eq.currentMileage <= settings.remindKmSoon;
          }
          if (eq is FarmMachine && s.dueHours != null) {
            return s.dueHours! - eq.currentHours <= settings.remindHoursSoon;
          }
          return true;
        })
        .toList();
  }

  List<(MaintenanceScheduleItem, InspectionCondition)>
  get activeSchedulesWithCondition {
    final list = <(MaintenanceScheduleItem, InspectionCondition)>[];
    for (final s in _data.schedules) {
      if (s.status == ScheduleStatus.completed) continue;
      final c = _evaluator.evaluateSchedule(item: s, data: _data);
      list.add((s, c));
    }
    return list;
  }

  List<SeasonRecommendation> get seasonRecommendations =>
      _seasonal.recommend(data: _data);

  double get monthExpense {
    final now = DateTime.now();
    return expenseRecords
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .fold<double>(0, (s, e) => s + e.amount);
  }

  double get yearExpense {
    final now = DateTime.now();
    return expenseRecords
        .where((e) => e.date.year == now.year)
        .fold<double>(0, (s, e) => s + e.amount);
  }

  Future<void> init() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _data = await _storage.load();
      _loading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _persist() async {
    await _storage.save(_data);
  }

  String newId() => _uuid.v4();

  Equipment? _findEquipment(String id) {
    for (final e in allEquipment) {
      if (e.id == id) return e;
    }
    return null;
  }

  void _cascadeDelete(String id) {
    _data = _data.copyWith(
      maintenanceRecords: _data.maintenanceRecords
          .where((r) => r.equipmentId != id)
          .toList(),
      inspectionRecords: _data.inspectionRecords
          .where((r) => r.equipmentId != id)
          .toList(),
      schedules: _data.schedules.where((s) => s.equipmentId != id).toList(),
      maintenanceRules: _data.maintenanceRules
          .where((r) => r.equipmentId != id)
          .toList(),
      meterChanges: _data.meterChanges
          .where((m) => m.equipmentId != id)
          .toList(),
    );
  }

  Future<void> addVehicle(Vehicle vehicle) async {
    _data = _data.copyWith(
      vehicles: [..._data.vehicles, vehicle],
      selectedEquipmentId: _data.selectedEquipmentId ?? vehicle.id,
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateVehicle(Vehicle vehicle) async {
    _data = _data.copyWith(
      vehicles: _data.vehicles
          .map((v) => v.id == vehicle.id ? vehicle : v)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteVehicle(String id) async {
    final list = _data.vehicles.where((v) => v.id != id).toList();
    String? nextSelected = _data.selectedEquipmentId;
    if (nextSelected == id) {
      nextSelected = list.isNotEmpty
          ? list.first.id
          : (_data.farmMachines.isNotEmpty
                ? _data.farmMachines.first.id
                : null);
    }
    _data = _data.copyWith(
      vehicles: list,
      clearSelectedEquipmentId: nextSelected == null,
      selectedEquipmentId: nextSelected,
    );
    _cascadeDelete(id);
    await _persist();
    notifyListeners();
  }

  Future<void> addFarmMachine(FarmMachine machine) async {
    _data = _data.copyWith(
      farmMachines: [..._data.farmMachines, machine],
      selectedEquipmentId: _data.selectedEquipmentId ?? machine.id,
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateFarmMachine(FarmMachine machine) async {
    _data = _data.copyWith(
      farmMachines: _data.farmMachines
          .map((m) => m.id == machine.id ? machine : m)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteFarmMachine(String id) async {
    final list = _data.farmMachines.where((m) => m.id != id).toList();
    var nextSelected = _data.selectedEquipmentId;
    if (nextSelected == id) {
      nextSelected = _data.vehicles.isNotEmpty
          ? _data.vehicles.first.id
          : (list.isNotEmpty ? list.first.id : null);
    }
    _data = _data.copyWith(
      farmMachines: list,
      clearSelectedEquipmentId: nextSelected == null,
      selectedEquipmentId: nextSelected,
    );
    _cascadeDelete(id);
    await _persist();
    notifyListeners();
  }

  Future<void> selectEquipment(String? id) async {
    _data = _data.copyWith(
      selectedEquipmentId: id,
      clearSelectedEquipmentId: id == null,
    );
    await _persist();
    notifyListeners();
  }

  /// 주행거리 갱신. 감소 시 exceptionReason 필수.
  Future<void> updateMileage(
    String vehicleId,
    int mileage, {
    String? exceptionReason,
    String? memo,
  }) async {
    final vehicle = _data.vehicles.firstWhere((v) => v.id == vehicleId);
    if (mileage < vehicle.currentMileage &&
        (exceptionReason == null || exceptionReason.trim().isEmpty)) {
      throw ArgumentError('주행거리가 감소했습니다. 예외 사유를 입력하세요.');
    }
    final change = MeterChangeRecord(
      id: newId(),
      equipmentId: vehicleId,
      kind: MeterKind.mileage,
      previousValue: vehicle.currentMileage.toDouble(),
      newValue: mileage.toDouble(),
      recordedAt: DateTime.now(),
      reason: exceptionReason,
      exceptionAllowed: mileage < vehicle.currentMileage,
      memo: memo,
    );
    _data = _data.copyWith(
      vehicles: _data.vehicles
          .map(
            (v) => v.id == vehicleId ? v.copyWith(currentMileage: mileage) : v,
          )
          .toList(),
      meterChanges: [..._data.meterChanges, change],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateHours(
    String farmMachineId,
    double hours, {
    String? exceptionReason,
    String? memo,
  }) async {
    final machine = _data.farmMachines.firstWhere((m) => m.id == farmMachineId);
    if (hours < machine.currentHours &&
        (exceptionReason == null || exceptionReason.trim().isEmpty)) {
      throw ArgumentError('사용시간이 감소했습니다. 예외 사유를 입력하세요.');
    }
    final change = MeterChangeRecord(
      id: newId(),
      equipmentId: farmMachineId,
      kind: MeterKind.hours,
      previousValue: machine.currentHours,
      newValue: hours,
      recordedAt: DateTime.now(),
      reason: exceptionReason,
      exceptionAllowed: hours < machine.currentHours,
      memo: memo,
    );
    _data = _data.copyWith(
      farmMachines: _data.farmMachines
          .map(
            (m) => m.id == farmMachineId ? m.copyWith(currentHours: hours) : m,
          )
          .toList(),
      meterChanges: [..._data.meterChanges, change],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> addMaintenance(MaintenanceRecord record) async {
    _data = _data.copyWith(
      maintenanceRecords: [..._data.maintenanceRecords, record],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateMaintenance(MaintenanceRecord record) async {
    _data = _data.copyWith(
      maintenanceRecords: _data.maintenanceRecords
          .map((r) => r.id == record.id ? record : r)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteMaintenance(String id) async {
    _data = _data.copyWith(
      maintenanceRecords: _data.maintenanceRecords
          .where((r) => r.id != id)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  /// 정비 완료 + 다음 일정 자동 생성.
  Future<MaintenanceRecord> completeMaintenance({
    required String equipmentId,
    required String title,
    required DateTime performedAt,
    int? mileageAtService,
    double? hoursAtService,
    double cost = 0,
    List<String> parts = const [],
    String? shop,
    String? memo,
    String? category,
    String? consumableId,
    String? ruleId,
    String? scheduleId,
    bool createNext = true,
    int? overrideIntervalDays,
    int? overrideIntervalKm,
    double? overrideIntervalHours,
  }) async {
    final result = _workflow.complete(
      data: _data,
      equipmentId: equipmentId,
      title: title,
      performedAt: performedAt,
      mileageAtService: mileageAtService,
      hoursAtService: hoursAtService,
      cost: cost,
      parts: parts,
      shop: shop,
      memo: memo,
      category: category,
      consumableId: consumableId,
      ruleId: ruleId,
      scheduleId: scheduleId,
      createNext: createNext,
      overrideIntervalDays: overrideIntervalDays,
      overrideIntervalKm: overrideIntervalKm,
      overrideIntervalHours: overrideIntervalHours,
    );
    _data = result.data;
    await _persist();
    notifyListeners();
    return result.record;
  }

  Future<void> addInspectionRecord(InspectionRecord record) async {
    _data = _data.copyWith(
      inspectionRecords: [..._data.inspectionRecords, record],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateInspectionRecord(InspectionRecord record) async {
    _data = _data.copyWith(
      inspectionRecords: _data.inspectionRecords
          .map((r) => r.id == record.id ? record : r)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteInspectionRecord(String id) async {
    _data = _data.copyWith(
      inspectionRecords: _data.inspectionRecords
          .where((r) => r.id != id)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> addSchedule(MaintenanceScheduleItem item) async {
    final dup = _data.schedules.any(
      (s) =>
          s.id == item.id ||
          (s.status != ScheduleStatus.completed &&
              s.equipmentId == item.equipmentId &&
              s.title == item.title &&
              s.dueAt == item.dueAt &&
              s.dueMileage == item.dueMileage &&
              s.dueHours == item.dueHours),
    );
    if (dup) return;
    _data = _data.copyWith(schedules: [..._data.schedules, item]);
    await _persist();
    notifyListeners();
  }

  Future<void> updateSchedule(MaintenanceScheduleItem item) async {
    _data = _data.copyWith(
      schedules: _data.schedules
          .map((s) => s.id == item.id ? item : s)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteSchedule(String id) async {
    _data = _data.copyWith(
      schedules: _data.schedules.where((s) => s.id != id).toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deferSchedule(
    String id, {
    required DateTime newDueAt,
    required String reason,
  }) async {
    _data = _data.copyWith(
      schedules: _data.schedules.map((s) {
        if (s.id != id) return s;
        return s.copyWith(
          status: ScheduleStatus.deferred,
          originalDueAt: s.originalDueAt ?? s.dueAt,
          dueAt: newDueAt,
          deferredReason: reason,
        );
      }).toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> addMaintenanceRule(MaintenanceRule rule) async {
    // 다음 예정 자동 채우기
    var r = rule;
    if (r.nextDueAt == null &&
        r.nextDueMileage == null &&
        r.nextDueHours == null &&
        r.hasAnyInterval) {
      final base = r.lastServicedAt ?? DateTime.now();
      r = _evaluator.computeNextDue(
        rule: r,
        completedAt: base,
        mileageAtService: r.lastMileage,
        hoursAtService: r.lastHours,
      );
    }
    // 활성 일정 동기화
    final schedule = MaintenanceScheduleItem(
      id: newId(),
      equipmentId: r.equipmentId,
      title: r.title,
      dueAt: r.nextDueAt,
      dueMileage: r.nextDueMileage,
      dueHours: r.nextDueHours,
      ruleId: r.id,
      category: r.systemCategory,
      status: ScheduleStatus.upcoming,
      eventType: ScheduleEventType.manual,
    );
    _data = _data.copyWith(
      maintenanceRules: [..._data.maintenanceRules, r],
      schedules: [..._data.schedules, schedule],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateMaintenanceRule(MaintenanceRule rule) async {
    _data = _data.copyWith(
      maintenanceRules: _data.maintenanceRules
          .map((r) => r.id == rule.id ? rule : r)
          .toList(),
      schedules: _data.schedules.map((s) {
        if (s.ruleId != rule.id || s.status == ScheduleStatus.completed) {
          return s;
        }
        return s.copyWith(
          title: rule.title,
          dueAt: rule.nextDueAt,
          dueMileage: rule.nextDueMileage,
          dueHours: rule.nextDueHours,
          category: rule.systemCategory,
        );
      }).toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteMaintenanceRule(String id) async {
    _data = _data.copyWith(
      maintenanceRules: _data.maintenanceRules
          .where((r) => r.id != id)
          .toList(),
      schedules: _data.schedules
          .where((s) => s.ruleId != id || s.status == ScheduleStatus.completed)
          .toList(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateSettings(UserSettings settings) async {
    _data = _data.copyWith(settings: settings);
    await _persist();
    notifyListeners();
  }

  String exportJson({bool pretty = true}) =>
      _exportService.exportJson(_data, pretty: pretty);

  BackupPreview previewImport(String raw) => _exportService.preview(raw);

  Future<void> importJson(String raw, {bool replace = false}) async {
    // 안전: 가져오기 전 현재 데이터 백업
    final local = _storage;
    if (local is LocalStorage) {
      await local.savePreImportBackup(_data);
    }
    final snapshot = _data;
    try {
      final imported = _exportService.importJson(raw);
      _data = _exportService.mergeImport(
        current: snapshot,
        imported: imported,
        replace: replace,
      );
      await _persist();
      notifyListeners();
    } catch (e) {
      _data = snapshot;
      notifyListeners();
      rethrow;
    }
  }

  Future<bool> hasPreImportBackup() async {
    final local = _storage;
    if (local is! LocalStorage) return false;
    final backup = await local.loadPreImportBackup();
    return backup != null;
  }

  /// 가져오기 직전 자동 백업으로 복원.
  Future<bool> restorePreImportBackup() async {
    final local = _storage;
    if (local is! LocalStorage) return false;
    final backup = await local.loadPreImportBackup();
    if (backup == null) return false;
    _data = backup.copyWith(schemaVersion: UserAppData.currentSchemaVersion);
    await _persist();
    notifyListeners();
    return true;
  }

  List<MaintenanceRecord> maintenanceFor(String equipmentId) =>
      _data.maintenanceRecords
          .where((r) => r.equipmentId == equipmentId)
          .toList()
        ..sort((a, b) => b.performedAt.compareTo(a.performedAt));

  List<ExpenseRecord> expensesFor(String equipmentId) =>
      expenseRecords.where((e) => e.equipmentId == equipmentId).toList()
        ..sort((a, b) => b.date.compareTo(a.date));

  double totalExpenseFor(String equipmentId) =>
      expensesFor(equipmentId).fold<double>(0, (sum, e) => sum + e.amount);

  List<MaintenanceRule> rulesFor(String equipmentId) => _data.maintenanceRules
      .where((r) => r.equipmentId == equipmentId)
      .toList();
}
