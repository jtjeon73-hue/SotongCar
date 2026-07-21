import 'content.dart';
import 'equipment.dart';
import 'maintenance.dart';
import 'maintenance_rule.dart';

/// 사용자 로컬 앱 데이터 컨테이너 (schemaVersion 2).
class UserAppData {
  const UserAppData({
    this.schemaVersion = currentSchemaVersion,
    this.vehicles = const [],
    this.farmMachines = const [],
    this.maintenanceRecords = const [],
    this.inspectionRecords = const [],
    this.schedules = const [],
    this.maintenanceRules = const [],
    this.meterChanges = const [],
    this.settings = const UserSettings(),
    this.selectedEquipmentId,
  });

  static const int currentSchemaVersion = 2;

  final int schemaVersion;
  final List<Vehicle> vehicles;
  final List<FarmMachine> farmMachines;
  final List<MaintenanceRecord> maintenanceRecords;
  final List<InspectionRecord> inspectionRecords;
  final List<MaintenanceScheduleItem> schedules;
  final List<MaintenanceRule> maintenanceRules;
  final List<MeterChangeRecord> meterChanges;
  final UserSettings settings;
  final String? selectedEquipmentId;

  static const empty = UserAppData();

  List<Equipment> get allEquipment => [...vehicles, ...farmMachines];

  Equipment? get selectedEquipment {
    final id = selectedEquipmentId;
    if (id == null) return null;
    for (final e in allEquipment) {
      if (e.id == id) return e;
    }
    return null;
  }

  List<ExpenseRecord> get expenseRecords => maintenanceRecords
      .where((r) => r.cost > 0)
      .map(ExpenseRecord.fromMaintenance)
      .toList();

  UserAppData copyWith({
    int? schemaVersion,
    List<Vehicle>? vehicles,
    List<FarmMachine>? farmMachines,
    List<MaintenanceRecord>? maintenanceRecords,
    List<InspectionRecord>? inspectionRecords,
    List<MaintenanceScheduleItem>? schedules,
    List<MaintenanceRule>? maintenanceRules,
    List<MeterChangeRecord>? meterChanges,
    UserSettings? settings,
    String? selectedEquipmentId,
    bool clearSelectedEquipmentId = false,
  }) {
    return UserAppData(
      schemaVersion: schemaVersion ?? this.schemaVersion,
      vehicles: vehicles ?? this.vehicles,
      farmMachines: farmMachines ?? this.farmMachines,
      maintenanceRecords: maintenanceRecords ?? this.maintenanceRecords,
      inspectionRecords: inspectionRecords ?? this.inspectionRecords,
      schedules: schedules ?? this.schedules,
      maintenanceRules: maintenanceRules ?? this.maintenanceRules,
      meterChanges: meterChanges ?? this.meterChanges,
      settings: settings ?? this.settings,
      selectedEquipmentId: clearSelectedEquipmentId
          ? null
          : (selectedEquipmentId ?? this.selectedEquipmentId),
    );
  }

  Map<String, dynamic> toJson() => {
    'schemaVersion': schemaVersion,
    'vehicles': vehicles.map((e) => e.toJson()).toList(),
    'farmMachines': farmMachines.map((e) => e.toJson()).toList(),
    'maintenanceRecords': maintenanceRecords.map((e) => e.toJson()).toList(),
    'inspectionRecords': inspectionRecords.map((e) => e.toJson()).toList(),
    'schedules': schedules.map((e) => e.toJson()).toList(),
    'maintenanceRules': maintenanceRules.map((e) => e.toJson()).toList(),
    'meterChanges': meterChanges.map((e) => e.toJson()).toList(),
    'settings': settings.toJson(),
    'selectedEquipmentId': selectedEquipmentId,
  };

  factory UserAppData.fromJson(Map<String, dynamic> json) {
    final version = json['schemaVersion'] as int? ?? 1;
    return UserAppData(
      schemaVersion: version >= currentSchemaVersion
          ? currentSchemaVersion
          : version,
      vehicles: (json['vehicles'] as List<dynamic>? ?? [])
          .map((e) => Vehicle.fromJson(e as Map<String, dynamic>))
          .toList(),
      farmMachines: (json['farmMachines'] as List<dynamic>? ?? [])
          .map((e) => FarmMachine.fromJson(e as Map<String, dynamic>))
          .toList(),
      maintenanceRecords: (json['maintenanceRecords'] as List<dynamic>? ?? [])
          .map((e) => MaintenanceRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      inspectionRecords: (json['inspectionRecords'] as List<dynamic>? ?? [])
          .map((e) => InspectionRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      schedules: (json['schedules'] as List<dynamic>? ?? [])
          .map(
            (e) => MaintenanceScheduleItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      maintenanceRules: (json['maintenanceRules'] as List<dynamic>? ?? [])
          .map((e) => MaintenanceRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      meterChanges: (json['meterChanges'] as List<dynamic>? ?? [])
          .map((e) => MeterChangeRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      settings: UserSettings.fromJson(
        json['settings'] as Map<String, dynamic>?,
      ),
      selectedEquipmentId: json['selectedEquipmentId'] as String?,
    );
  }
}
