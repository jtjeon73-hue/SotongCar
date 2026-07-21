import 'enums.dart';

/// 정비·비용·일정 사용자 기록.
class MaintenanceRecord {
  const MaintenanceRecord({
    required this.id,
    required this.equipmentId,
    required this.title,
    required this.performedAt,
    this.category,
    this.mileageAtService,
    this.hoursAtService,
    this.cost = 0,
    this.parts = const [],
    this.shop,
    this.memo,
    this.consumableId,
    this.nextDueAt,
    this.nextDueMileage,
    this.nextDueHours,
  });

  final String id;
  final String equipmentId;
  final String title;
  final DateTime performedAt;
  final String? category;
  final int? mileageAtService;
  final double? hoursAtService;
  final double cost;
  final List<String> parts;
  final String? shop;
  final String? memo;
  final String? consumableId;
  final DateTime? nextDueAt;
  final int? nextDueMileage;
  final double? nextDueHours;

  MaintenanceRecord copyWith({
    String? id,
    String? equipmentId,
    String? title,
    DateTime? performedAt,
    String? category,
    int? mileageAtService,
    double? hoursAtService,
    double? cost,
    List<String>? parts,
    String? shop,
    String? memo,
    String? consumableId,
    DateTime? nextDueAt,
    int? nextDueMileage,
    double? nextDueHours,
  }) {
    return MaintenanceRecord(
      id: id ?? this.id,
      equipmentId: equipmentId ?? this.equipmentId,
      title: title ?? this.title,
      performedAt: performedAt ?? this.performedAt,
      category: category ?? this.category,
      mileageAtService: mileageAtService ?? this.mileageAtService,
      hoursAtService: hoursAtService ?? this.hoursAtService,
      cost: cost ?? this.cost,
      parts: parts ?? this.parts,
      shop: shop ?? this.shop,
      memo: memo ?? this.memo,
      consumableId: consumableId ?? this.consumableId,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      nextDueMileage: nextDueMileage ?? this.nextDueMileage,
      nextDueHours: nextDueHours ?? this.nextDueHours,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'title': title,
    'performedAt': performedAt.toIso8601String(),
    'category': category,
    'mileageAtService': mileageAtService,
    'hoursAtService': hoursAtService,
    'cost': cost,
    'parts': parts,
    'shop': shop,
    'memo': memo,
    'consumableId': consumableId,
    'nextDueAt': nextDueAt?.toIso8601String(),
    'nextDueMileage': nextDueMileage,
    'nextDueHours': nextDueHours,
  };

  factory MaintenanceRecord.fromJson(Map<String, dynamic> json) {
    return MaintenanceRecord(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String,
      title: json['title'] as String? ?? '',
      performedAt:
          DateTime.tryParse(json['performedAt'] as String? ?? '') ??
          DateTime.now(),
      category: json['category'] as String?,
      mileageAtService: json['mileageAtService'] as int?,
      hoursAtService: (json['hoursAtService'] as num?)?.toDouble(),
      cost: (json['cost'] as num?)?.toDouble() ?? 0,
      parts: (json['parts'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      shop: json['shop'] as String?,
      memo: json['memo'] as String?,
      consumableId: json['consumableId'] as String?,
      nextDueAt: DateTime.tryParse(json['nextDueAt'] as String? ?? ''),
      nextDueMileage: json['nextDueMileage'] as int?,
      nextDueHours: (json['nextDueHours'] as num?)?.toDouble(),
    );
  }
}

/// 비용 기록. 정비 이력에서 파생 가능.
class ExpenseRecord {
  const ExpenseRecord({
    required this.id,
    required this.equipmentId,
    required this.title,
    required this.amount,
    required this.date,
    this.category,
    this.maintenanceRecordId,
    this.memo,
  });

  final String id;
  final String equipmentId;
  final String title;
  final double amount;
  final DateTime date;
  final String? category;
  final String? maintenanceRecordId;
  final String? memo;

  factory ExpenseRecord.fromMaintenance(MaintenanceRecord record) {
    return ExpenseRecord(
      id: 'exp_${record.id}',
      equipmentId: record.equipmentId,
      title: record.title,
      amount: record.cost,
      date: record.performedAt,
      category: record.category,
      maintenanceRecordId: record.id,
      memo: record.memo,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'title': title,
    'amount': amount,
    'date': date.toIso8601String(),
    'category': category,
    'maintenanceRecordId': maintenanceRecordId,
    'memo': memo,
  };

  factory ExpenseRecord.fromJson(Map<String, dynamic> json) {
    return ExpenseRecord(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String,
      title: json['title'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      category: json['category'] as String?,
      maintenanceRecordId: json['maintenanceRecordId'] as String?,
      memo: json['memo'] as String?,
    );
  }
}

/// 사용자 정비·점검 예정 항목.
class MaintenanceScheduleItem {
  const MaintenanceScheduleItem({
    required this.id,
    required this.equipmentId,
    required this.title,
    this.status = ScheduleStatus.upcoming,
    this.dueAt,
    this.dueMileage,
    this.dueHours,
    this.relatedConsumableId,
    this.ruleId,
    this.memo,
    this.completedAt,
    this.category,
    this.isConsumable = false,
    this.originalDueAt,
    this.deferredReason,
    this.eventType,
    this.maintenanceRecordId,
  });

  final String id;
  final String equipmentId;
  final String title;
  final ScheduleStatus status;
  final DateTime? dueAt;
  final int? dueMileage;
  final double? dueHours;
  final String? relatedConsumableId;
  final String? ruleId;
  final String? memo;
  final DateTime? completedAt;
  final String? category;
  final bool isConsumable;
  final DateTime? originalDueAt;
  final String? deferredReason;
  final ScheduleEventType? eventType;
  final String? maintenanceRecordId;

  MaintenanceScheduleItem copyWith({
    String? id,
    String? equipmentId,
    String? title,
    ScheduleStatus? status,
    DateTime? dueAt,
    int? dueMileage,
    double? dueHours,
    String? relatedConsumableId,
    String? ruleId,
    String? memo,
    DateTime? completedAt,
    String? category,
    bool? isConsumable,
    DateTime? originalDueAt,
    String? deferredReason,
    ScheduleEventType? eventType,
    String? maintenanceRecordId,
  }) {
    return MaintenanceScheduleItem(
      id: id ?? this.id,
      equipmentId: equipmentId ?? this.equipmentId,
      title: title ?? this.title,
      status: status ?? this.status,
      dueAt: dueAt ?? this.dueAt,
      dueMileage: dueMileage ?? this.dueMileage,
      dueHours: dueHours ?? this.dueHours,
      relatedConsumableId: relatedConsumableId ?? this.relatedConsumableId,
      ruleId: ruleId ?? this.ruleId,
      memo: memo ?? this.memo,
      completedAt: completedAt ?? this.completedAt,
      category: category ?? this.category,
      isConsumable: isConsumable ?? this.isConsumable,
      originalDueAt: originalDueAt ?? this.originalDueAt,
      deferredReason: deferredReason ?? this.deferredReason,
      eventType: eventType ?? this.eventType,
      maintenanceRecordId: maintenanceRecordId ?? this.maintenanceRecordId,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'title': title,
    'status': status.name,
    'dueAt': dueAt?.toIso8601String(),
    'dueMileage': dueMileage,
    'dueHours': dueHours,
    'relatedConsumableId': relatedConsumableId,
    'ruleId': ruleId,
    'memo': memo,
    'completedAt': completedAt?.toIso8601String(),
    'category': category,
    'isConsumable': isConsumable,
    'originalDueAt': originalDueAt?.toIso8601String(),
    'deferredReason': deferredReason,
    'eventType': eventType?.name,
    'maintenanceRecordId': maintenanceRecordId,
  };

  factory MaintenanceScheduleItem.fromJson(Map<String, dynamic> json) {
    return MaintenanceScheduleItem(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String,
      title: json['title'] as String? ?? '',
      status: enumFromName(
        ScheduleStatus.values,
        json['status'] as String?,
        ScheduleStatus.upcoming,
      ),
      dueAt: DateTime.tryParse(json['dueAt'] as String? ?? ''),
      dueMileage: json['dueMileage'] as int?,
      dueHours: (json['dueHours'] as num?)?.toDouble(),
      relatedConsumableId: json['relatedConsumableId'] as String?,
      ruleId: json['ruleId'] as String?,
      memo: json['memo'] as String?,
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? ''),
      category: json['category'] as String?,
      isConsumable: json['isConsumable'] as bool? ?? false,
      originalDueAt: DateTime.tryParse(json['originalDueAt'] as String? ?? ''),
      deferredReason: json['deferredReason'] as String?,
      eventType: json['eventType'] == null
          ? null
          : enumFromName(
              ScheduleEventType.values,
              json['eventType'] as String?,
              ScheduleEventType.manual,
            ),
      maintenanceRecordId: json['maintenanceRecordId'] as String?,
    );
  }
}
