import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/app_data.dart';
import '../models/content.dart';
import '../models/equipment.dart';
import '../models/maintenance.dart';
import '../services/content_catalog.dart';
import '../services/export_service.dart';
import '../services/schedule_service.dart';
import '../services/storage/local_storage.dart';
import '../services/storage/storage_interface.dart';

/// 앱 전역 상태 (장비·정비·점검·대시보드).
class AppState extends ChangeNotifier {
  AppState({
    AppStorage? storage,
    ContentCatalog? catalog,
    ScheduleService? scheduleService,
    ExportService? exportService,
    Uuid? uuid,
  }) : _storage = storage ?? LocalStorage(),
       contentCatalog = catalog ?? ContentCatalog.instance,
       _exportService = exportService ?? const ExportService(),
       _uuid = uuid ?? const Uuid() {
    _scheduleService =
        scheduleService ?? ScheduleService(catalog: contentCatalog);
  }

  final AppStorage _storage;
  final ContentCatalog contentCatalog;
  final ExportService _exportService;
  final Uuid _uuid;
  late final ScheduleService _scheduleService;

  UserAppData _data = UserAppData.empty;
  bool _loading = true;
  String? _error;

  UserAppData get data => _data;
  bool get loading => _loading;
  String? get error => _error;
  ScheduleService get scheduleService => _scheduleService;

  List<Vehicle> get vehicles => _data.vehicles;
  List<FarmMachine> get farmMachines => _data.farmMachines;
  List<Equipment> get allEquipment => _data.allEquipment;
  List<MaintenanceRecord> get maintenanceRecords => _data.maintenanceRecords;
  List<InspectionRecord> get inspectionRecords => _data.inspectionRecords;
  List<MaintenanceScheduleItem> get schedules => _data.schedules;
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

  // --- 장비 CRUD ---

  Future<void> addVehicle(Vehicle vehicle) async {
    final list = [..._data.vehicles, vehicle];
    _data = _data.copyWith(
      vehicles: list,
      selectedEquipmentId: _data.selectedEquipmentId ?? vehicle.id,
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateVehicle(Vehicle vehicle) async {
    final list = _data.vehicles
        .map((v) => v.id == vehicle.id ? vehicle : v)
        .toList();
    _data = _data.copyWith(vehicles: list);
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
      maintenanceRecords: _data.maintenanceRecords
          .where((r) => r.equipmentId != id)
          .toList(),
      inspectionRecords: _data.inspectionRecords
          .where((r) => r.equipmentId != id)
          .toList(),
      schedules: _data.schedules.where((s) => s.equipmentId != id).toList(),
      clearSelectedEquipmentId: nextSelected == null,
      selectedEquipmentId: nextSelected,
    );
    await _persist();
    notifyListeners();
  }

  Future<void> addFarmMachine(FarmMachine machine) async {
    final list = [..._data.farmMachines, machine];
    _data = _data.copyWith(
      farmMachines: list,
      selectedEquipmentId: _data.selectedEquipmentId ?? machine.id,
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateFarmMachine(FarmMachine machine) async {
    final list = _data.farmMachines
        .map((m) => m.id == machine.id ? machine : m)
        .toList();
    _data = _data.copyWith(farmMachines: list);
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
      maintenanceRecords: _data.maintenanceRecords
          .where((r) => r.equipmentId != id)
          .toList(),
      inspectionRecords: _data.inspectionRecords
          .where((r) => r.equipmentId != id)
          .toList(),
      schedules: _data.schedules.where((s) => s.equipmentId != id).toList(),
      clearSelectedEquipmentId: nextSelected == null,
      selectedEquipmentId: nextSelected,
    );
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

  Future<void> updateMileage(String vehicleId, int mileage) async {
    final list = _data.vehicles
        .map((v) => v.id == vehicleId ? v.copyWith(currentMileage: mileage) : v)
        .toList();
    _data = _data.copyWith(vehicles: list);
    await _persist();
    notifyListeners();
  }

  Future<void> updateHours(String farmMachineId, double hours) async {
    final list = _data.farmMachines
        .map((m) => m.id == farmMachineId ? m.copyWith(currentHours: hours) : m)
        .toList();
    _data = _data.copyWith(farmMachines: list);
    await _persist();
    notifyListeners();
  }

  // --- 정비 ---

  Future<void> addMaintenance(MaintenanceRecord record) async {
    _data = _data.copyWith(
      maintenanceRecords: [..._data.maintenanceRecords, record],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateMaintenance(MaintenanceRecord record) async {
    final list = _data.maintenanceRecords
        .map((r) => r.id == record.id ? record : r)
        .toList();
    _data = _data.copyWith(maintenanceRecords: list);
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

  // --- 점검 기록 ---

  Future<void> addInspectionRecord(InspectionRecord record) async {
    _data = _data.copyWith(
      inspectionRecords: [..._data.inspectionRecords, record],
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateInspectionRecord(InspectionRecord record) async {
    final list = _data.inspectionRecords
        .map((r) => r.id == record.id ? record : r)
        .toList();
    _data = _data.copyWith(inspectionRecords: list);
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

  // --- 일정 ---

  Future<void> addSchedule(MaintenanceScheduleItem item) async {
    _data = _data.copyWith(schedules: [..._data.schedules, item]);
    await _persist();
    notifyListeners();
  }

  Future<void> updateSchedule(MaintenanceScheduleItem item) async {
    final list = _data.schedules
        .map((s) => s.id == item.id ? item : s)
        .toList();
    _data = _data.copyWith(schedules: list);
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

  // --- 가져오기/내보내기 ---

  String exportJson({bool pretty = true}) =>
      _exportService.exportJson(_data, pretty: pretty);

  Future<void> importJson(String raw, {bool replace = false}) async {
    final imported = _exportService.importJson(raw);
    _data = _exportService.mergeImport(
      current: _data,
      imported: imported,
      replace: replace,
    );
    await _persist();
    notifyListeners();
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
}
