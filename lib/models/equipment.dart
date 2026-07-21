import 'enums.dart';

/// 자동차·농기계 공통 장비 모델.
abstract class Equipment {
  const Equipment({
    required this.id,
    required this.nickname,
    required this.maker,
    required this.model,
    required this.year,
    required this.fuelType,
    this.lastInspectionAt,
    this.memo,
    this.colorHex,
    this.iconKey,
  });

  final String id;
  final String nickname;
  final String maker;
  final String model;
  final int year;
  final FuelType fuelType;
  final DateTime? lastInspectionAt;
  final String? memo;
  final String? colorHex;
  final String? iconKey;

  EquipmentCategory get category;

  String get displayName => nickname.isNotEmpty ? nickname : '$maker $model';

  Map<String, dynamic> toJson();
}

class Vehicle extends Equipment {
  const Vehicle({
    required super.id,
    required super.nickname,
    required super.maker,
    required super.model,
    required super.year,
    required this.vehicleType,
    required super.fuelType,
    required this.transmission,
    required this.currentMileage,
    required this.registeredAt,
    super.lastInspectionAt,
    this.inspectionDueAt,
    this.insuranceExpiresAt,
    super.memo,
    super.colorHex,
    super.iconKey,
  });

  final VehicleType vehicleType;
  final TransmissionType transmission;
  final int currentMileage;
  final DateTime registeredAt;
  final DateTime? inspectionDueAt;
  final DateTime? insuranceExpiresAt;

  @override
  EquipmentCategory get category => EquipmentCategory.vehicle;

  Vehicle copyWith({
    String? id,
    String? nickname,
    String? maker,
    String? model,
    int? year,
    VehicleType? vehicleType,
    FuelType? fuelType,
    TransmissionType? transmission,
    int? currentMileage,
    DateTime? registeredAt,
    DateTime? lastInspectionAt,
    DateTime? inspectionDueAt,
    DateTime? insuranceExpiresAt,
    String? memo,
    String? colorHex,
    String? iconKey,
  }) {
    return Vehicle(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      maker: maker ?? this.maker,
      model: model ?? this.model,
      year: year ?? this.year,
      vehicleType: vehicleType ?? this.vehicleType,
      fuelType: fuelType ?? this.fuelType,
      transmission: transmission ?? this.transmission,
      currentMileage: currentMileage ?? this.currentMileage,
      registeredAt: registeredAt ?? this.registeredAt,
      lastInspectionAt: lastInspectionAt ?? this.lastInspectionAt,
      inspectionDueAt: inspectionDueAt ?? this.inspectionDueAt,
      insuranceExpiresAt: insuranceExpiresAt ?? this.insuranceExpiresAt,
      memo: memo ?? this.memo,
      colorHex: colorHex ?? this.colorHex,
      iconKey: iconKey ?? this.iconKey,
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'type': 'vehicle',
    'id': id,
    'nickname': nickname,
    'maker': maker,
    'model': model,
    'year': year,
    'vehicleType': vehicleType.name,
    'fuelType': fuelType.name,
    'transmission': transmission.name,
    'currentMileage': currentMileage,
    'registeredAt': registeredAt.toIso8601String(),
    'lastInspectionAt': lastInspectionAt?.toIso8601String(),
    'inspectionDueAt': inspectionDueAt?.toIso8601String(),
    'insuranceExpiresAt': insuranceExpiresAt?.toIso8601String(),
    'memo': memo,
    'colorHex': colorHex,
    'iconKey': iconKey,
  };

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] as String,
      nickname: json['nickname'] as String? ?? '',
      maker: json['maker'] as String? ?? '',
      model: json['model'] as String? ?? '',
      year: json['year'] as int? ?? DateTime.now().year,
      vehicleType: enumFromName(
        VehicleType.values,
        json['vehicleType'] as String?,
        VehicleType.other,
      ),
      fuelType: enumFromName(
        FuelType.values,
        json['fuelType'] as String?,
        FuelType.other,
      ),
      transmission: enumFromName(
        TransmissionType.values,
        json['transmission'] as String?,
        TransmissionType.other,
      ),
      currentMileage: json['currentMileage'] as int? ?? 0,
      registeredAt:
          DateTime.tryParse(json['registeredAt'] as String? ?? '') ??
          DateTime.now(),
      lastInspectionAt: DateTime.tryParse(
        json['lastInspectionAt'] as String? ?? '',
      ),
      inspectionDueAt: DateTime.tryParse(
        json['inspectionDueAt'] as String? ?? '',
      ),
      insuranceExpiresAt: DateTime.tryParse(
        json['insuranceExpiresAt'] as String? ?? '',
      ),
      memo: json['memo'] as String?,
      colorHex: json['colorHex'] as String?,
      iconKey: json['iconKey'] as String?,
    );
  }
}

class FarmMachine extends Equipment {
  const FarmMachine({
    required super.id,
    required super.nickname,
    required this.farmMachineType,
    required super.maker,
    required super.model,
    required super.year,
    required super.fuelType,
    required this.currentHours,
    required this.purchasedAt,
    super.lastInspectionAt,
    this.workSeasons = const [],
    this.storagePlace,
    this.attachments = const [],
    super.memo,
    super.colorHex,
    super.iconKey,
  });

  final FarmMachineType farmMachineType;
  final double currentHours;
  final DateTime purchasedAt;
  final List<Season> workSeasons;
  final String? storagePlace;
  final List<String> attachments;

  @override
  EquipmentCategory get category => EquipmentCategory.farmMachine;

  FarmMachine copyWith({
    String? id,
    String? nickname,
    FarmMachineType? farmMachineType,
    String? maker,
    String? model,
    int? year,
    FuelType? fuelType,
    double? currentHours,
    DateTime? purchasedAt,
    DateTime? lastInspectionAt,
    List<Season>? workSeasons,
    String? storagePlace,
    List<String>? attachments,
    String? memo,
    String? colorHex,
    String? iconKey,
  }) {
    return FarmMachine(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      farmMachineType: farmMachineType ?? this.farmMachineType,
      maker: maker ?? this.maker,
      model: model ?? this.model,
      year: year ?? this.year,
      fuelType: fuelType ?? this.fuelType,
      currentHours: currentHours ?? this.currentHours,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      lastInspectionAt: lastInspectionAt ?? this.lastInspectionAt,
      workSeasons: workSeasons ?? this.workSeasons,
      storagePlace: storagePlace ?? this.storagePlace,
      attachments: attachments ?? this.attachments,
      memo: memo ?? this.memo,
      colorHex: colorHex ?? this.colorHex,
      iconKey: iconKey ?? this.iconKey,
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'type': 'farmMachine',
    'id': id,
    'nickname': nickname,
    'farmMachineType': farmMachineType.name,
    'maker': maker,
    'model': model,
    'year': year,
    'fuelType': fuelType.name,
    'currentHours': currentHours,
    'purchasedAt': purchasedAt.toIso8601String(),
    'lastInspectionAt': lastInspectionAt?.toIso8601String(),
    'workSeasons': workSeasons.map((s) => s.name).toList(),
    'storagePlace': storagePlace,
    'attachments': attachments,
    'memo': memo,
    'colorHex': colorHex,
    'iconKey': iconKey,
  };

  factory FarmMachine.fromJson(Map<String, dynamic> json) {
    final seasons = (json['workSeasons'] as List<dynamic>? ?? [])
        .map((e) => enumFromName(Season.values, e as String?, Season.spring))
        .toList();
    return FarmMachine(
      id: json['id'] as String,
      nickname: json['nickname'] as String? ?? '',
      farmMachineType: enumFromName(
        FarmMachineType.values,
        json['farmMachineType'] as String?,
        FarmMachineType.other,
      ),
      maker: json['maker'] as String? ?? '',
      model: json['model'] as String? ?? '',
      year: json['year'] as int? ?? DateTime.now().year,
      fuelType: enumFromName(
        FuelType.values,
        json['fuelType'] as String?,
        FuelType.other,
      ),
      currentHours: (json['currentHours'] as num?)?.toDouble() ?? 0,
      purchasedAt:
          DateTime.tryParse(json['purchasedAt'] as String? ?? '') ??
          DateTime.now(),
      lastInspectionAt: DateTime.tryParse(
        json['lastInspectionAt'] as String? ?? '',
      ),
      workSeasons: seasons,
      storagePlace: json['storagePlace'] as String?,
      attachments: (json['attachments'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      memo: json['memo'] as String?,
      colorHex: json['colorHex'] as String?,
      iconKey: json['iconKey'] as String?,
    );
  }
}

Equipment equipmentFromJson(Map<String, dynamic> json) {
  final type = json['type'] as String?;
  if (type == 'farmMachine') return FarmMachine.fromJson(json);
  return Vehicle.fromJson(json);
}
