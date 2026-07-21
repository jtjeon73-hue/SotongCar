import 'enums.dart';

/// 장비별 사용자 맞춤 점검주기 규칙.
class MaintenanceRule {
  const MaintenanceRule({
    required this.id,
    required this.equipmentId,
    required this.title,
    this.systemCategory,
    this.intervalDays,
    this.intervalKm,
    this.intervalHours,
    this.whicheverFirst = true,
    this.lastServicedAt,
    this.lastMileage,
    this.lastHours,
    this.nextDueAt,
    this.nextDueMileage,
    this.nextDueHours,
    this.harshCondition = false,
    this.memo,
    this.basedOnManual = true,
    this.active = true,
    this.seasonHints = const [],
    this.farmingSeasonBefore = false,
    this.farmingSeasonAfter = false,
    this.longStorage = false,
    this.farmMachineType,
  });

  final String id;
  final String equipmentId;
  final String title;
  final String? systemCategory;
  final int? intervalDays;
  final int? intervalKm;
  final double? intervalHours;
  final bool whicheverFirst;
  final DateTime? lastServicedAt;
  final int? lastMileage;
  final double? lastHours;
  final DateTime? nextDueAt;
  final int? nextDueMileage;
  final double? nextDueHours;
  final bool harshCondition;
  final String? memo;
  final bool basedOnManual;
  final bool active;
  final List<Season> seasonHints;
  final bool farmingSeasonBefore;
  final bool farmingSeasonAfter;
  final bool longStorage;
  final FarmMachineType? farmMachineType;

  bool get hasAnyInterval =>
      intervalDays != null || intervalKm != null || intervalHours != null;

  MaintenanceRule copyWith({
    String? id,
    String? equipmentId,
    String? title,
    String? systemCategory,
    int? intervalDays,
    int? intervalKm,
    double? intervalHours,
    bool? whicheverFirst,
    DateTime? lastServicedAt,
    int? lastMileage,
    double? lastHours,
    DateTime? nextDueAt,
    int? nextDueMileage,
    double? nextDueHours,
    bool? harshCondition,
    String? memo,
    bool? basedOnManual,
    bool? active,
    List<Season>? seasonHints,
    bool? farmingSeasonBefore,
    bool? farmingSeasonAfter,
    bool? longStorage,
    FarmMachineType? farmMachineType,
    bool clearNextDueAt = false,
    bool clearNextDueMileage = false,
    bool clearNextDueHours = false,
  }) {
    return MaintenanceRule(
      id: id ?? this.id,
      equipmentId: equipmentId ?? this.equipmentId,
      title: title ?? this.title,
      systemCategory: systemCategory ?? this.systemCategory,
      intervalDays: intervalDays ?? this.intervalDays,
      intervalKm: intervalKm ?? this.intervalKm,
      intervalHours: intervalHours ?? this.intervalHours,
      whicheverFirst: whicheverFirst ?? this.whicheverFirst,
      lastServicedAt: lastServicedAt ?? this.lastServicedAt,
      lastMileage: lastMileage ?? this.lastMileage,
      lastHours: lastHours ?? this.lastHours,
      nextDueAt: clearNextDueAt ? null : (nextDueAt ?? this.nextDueAt),
      nextDueMileage: clearNextDueMileage
          ? null
          : (nextDueMileage ?? this.nextDueMileage),
      nextDueHours: clearNextDueHours
          ? null
          : (nextDueHours ?? this.nextDueHours),
      harshCondition: harshCondition ?? this.harshCondition,
      memo: memo ?? this.memo,
      basedOnManual: basedOnManual ?? this.basedOnManual,
      active: active ?? this.active,
      seasonHints: seasonHints ?? this.seasonHints,
      farmingSeasonBefore: farmingSeasonBefore ?? this.farmingSeasonBefore,
      farmingSeasonAfter: farmingSeasonAfter ?? this.farmingSeasonAfter,
      longStorage: longStorage ?? this.longStorage,
      farmMachineType: farmMachineType ?? this.farmMachineType,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'title': title,
    'systemCategory': systemCategory,
    'intervalDays': intervalDays,
    'intervalKm': intervalKm,
    'intervalHours': intervalHours,
    'whicheverFirst': whicheverFirst,
    'lastServicedAt': lastServicedAt?.toIso8601String(),
    'lastMileage': lastMileage,
    'lastHours': lastHours,
    'nextDueAt': nextDueAt?.toIso8601String(),
    'nextDueMileage': nextDueMileage,
    'nextDueHours': nextDueHours,
    'harshCondition': harshCondition,
    'memo': memo,
    'basedOnManual': basedOnManual,
    'active': active,
    'seasonHints': seasonHints.map((e) => e.name).toList(),
    'farmingSeasonBefore': farmingSeasonBefore,
    'farmingSeasonAfter': farmingSeasonAfter,
    'longStorage': longStorage,
    'farmMachineType': farmMachineType?.name,
  };

  factory MaintenanceRule.fromJson(Map<String, dynamic> json) {
    return MaintenanceRule(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      systemCategory: json['systemCategory'] as String?,
      intervalDays: json['intervalDays'] as int?,
      intervalKm: json['intervalKm'] as int?,
      intervalHours: (json['intervalHours'] as num?)?.toDouble(),
      whicheverFirst: json['whicheverFirst'] as bool? ?? true,
      lastServicedAt: DateTime.tryParse(
        json['lastServicedAt'] as String? ?? '',
      ),
      lastMileage: json['lastMileage'] as int?,
      lastHours: (json['lastHours'] as num?)?.toDouble(),
      nextDueAt: DateTime.tryParse(json['nextDueAt'] as String? ?? ''),
      nextDueMileage: json['nextDueMileage'] as int?,
      nextDueHours: (json['nextDueHours'] as num?)?.toDouble(),
      harshCondition: json['harshCondition'] as bool? ?? false,
      memo: json['memo'] as String?,
      basedOnManual: json['basedOnManual'] as bool? ?? true,
      active: json['active'] as bool? ?? true,
      seasonHints: (json['seasonHints'] as List<dynamic>? ?? [])
          .map((e) => enumFromName(Season.values, e.toString(), Season.spring))
          .toList(),
      farmingSeasonBefore: json['farmingSeasonBefore'] as bool? ?? false,
      farmingSeasonAfter: json['farmingSeasonAfter'] as bool? ?? false,
      longStorage: json['longStorage'] as bool? ?? false,
      farmMachineType: json['farmMachineType'] == null
          ? null
          : enumFromName(
              FarmMachineType.values,
              json['farmMachineType'] as String?,
              FarmMachineType.other,
            ),
    );
  }
}

/// 주행거리·사용시간 변경 이력.
class MeterChangeRecord {
  const MeterChangeRecord({
    required this.id,
    required this.equipmentId,
    required this.kind,
    required this.previousValue,
    required this.newValue,
    required this.recordedAt,
    this.reason,
    this.exceptionAllowed = false,
    this.memo,
  });

  final String id;
  final String equipmentId;
  final MeterKind kind;
  final double previousValue;
  final double newValue;
  final DateTime recordedAt;
  final String? reason;
  final bool exceptionAllowed;
  final String? memo;

  double get delta => newValue - previousValue;

  Map<String, dynamic> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'kind': kind.name,
    'previousValue': previousValue,
    'newValue': newValue,
    'recordedAt': recordedAt.toIso8601String(),
    'reason': reason,
    'exceptionAllowed': exceptionAllowed,
    'memo': memo,
  };

  factory MeterChangeRecord.fromJson(Map<String, dynamic> json) {
    return MeterChangeRecord(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String? ?? '',
      kind: enumFromName(
        MeterKind.values,
        json['kind'] as String?,
        MeterKind.mileage,
      ),
      previousValue: (json['previousValue'] as num?)?.toDouble() ?? 0,
      newValue: (json['newValue'] as num?)?.toDouble() ?? 0,
      recordedAt:
          DateTime.tryParse(json['recordedAt'] as String? ?? '') ??
          DateTime.now(),
      reason: json['reason'] as String?,
      exceptionAllowed: json['exceptionAllowed'] as bool? ?? false,
      memo: json['memo'] as String?,
    );
  }
}

/// 사용자 작업 계절·농번기 설정.
class UserSettings {
  const UserSettings({
    this.farmingSeasonMonths = const [3, 4, 5, 9, 10],
    this.workSeasons = const [Season.spring, Season.autumn],
    this.preferWhicheverFirst = true,
    this.remindDaysSoon = 14,
    this.remindKmSoon = 500,
    this.remindHoursSoon = 10,
  });

  final List<int> farmingSeasonMonths;
  final List<Season> workSeasons;
  final bool preferWhicheverFirst;
  final int remindDaysSoon;
  final int remindKmSoon;
  final double remindHoursSoon;

  UserSettings copyWith({
    List<int>? farmingSeasonMonths,
    List<Season>? workSeasons,
    bool? preferWhicheverFirst,
    int? remindDaysSoon,
    int? remindKmSoon,
    double? remindHoursSoon,
  }) {
    return UserSettings(
      farmingSeasonMonths: farmingSeasonMonths ?? this.farmingSeasonMonths,
      workSeasons: workSeasons ?? this.workSeasons,
      preferWhicheverFirst: preferWhicheverFirst ?? this.preferWhicheverFirst,
      remindDaysSoon: remindDaysSoon ?? this.remindDaysSoon,
      remindKmSoon: remindKmSoon ?? this.remindKmSoon,
      remindHoursSoon: remindHoursSoon ?? this.remindHoursSoon,
    );
  }

  Map<String, dynamic> toJson() => {
    'farmingSeasonMonths': farmingSeasonMonths,
    'workSeasons': workSeasons.map((e) => e.name).toList(),
    'preferWhicheverFirst': preferWhicheverFirst,
    'remindDaysSoon': remindDaysSoon,
    'remindKmSoon': remindKmSoon,
    'remindHoursSoon': remindHoursSoon,
  };

  factory UserSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const UserSettings();
    return UserSettings(
      farmingSeasonMonths:
          (json['farmingSeasonMonths'] as List<dynamic>? ?? [3, 4, 5, 9, 10])
              .map((e) => (e as num).toInt())
              .toList(),
      workSeasons: (json['workSeasons'] as List<dynamic>? ?? [])
          .map((e) => enumFromName(Season.values, e.toString(), Season.spring))
          .toList(),
      preferWhicheverFirst: json['preferWhicheverFirst'] as bool? ?? true,
      remindDaysSoon: json['remindDaysSoon'] as int? ?? 14,
      remindKmSoon: json['remindKmSoon'] as int? ?? 500,
      remindHoursSoon: (json['remindHoursSoon'] as num?)?.toDouble() ?? 10,
    );
  }
}
