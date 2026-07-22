/// 장비·콘텐츠·일정에 사용하는 공통 열거형.
library;

enum EquipmentCategory { vehicle, farmMachine }

enum VehicleType {
  passenger,
  suv,
  van,
  truck,
  compact,
  electric,
  hybrid,
  other,
}

enum FarmMachineType {
  tractor,
  cultivator,
  tiller,
  transplanter,
  combine,
  brushCutter,
  powerSprayer,
  waterPump,
  chainsaw,
  rotary,
  other,
}

enum FuelType { gasoline, diesel, lpg, electric, hybrid, other }

enum TransmissionType { automatic, manual, cvt, dct, other }

enum RiskLevel { info, low, medium, high, critical }

enum ContentDomain { vehicle, farm, common }

enum Season {
  spring,
  summer,
  rainy,
  autumn,
  winter,
  longTrip,
  vacation,
  snowCold,
}

enum ScheduleStatus { upcoming, overdue, completed, deferred }

/// 점검 항목의 실사용 판정 상태.
enum InspectionCondition {
  normal,
  scheduled,
  soon,
  dueToday,
  overdue,
  deferred,
  completed,
  insufficientInfo,
  needsReview,
}

/// 자가정비 가능 수준.
enum DiyLevel {
  visualCheck,
  basicInspection,
  toolsRequired,
  professionalRecommended,
  diyProhibited,
}

/// 콘텐츠 신뢰·검토 상태.
enum TrustStatus {
  reviewed,
  generalReference,
  manufacturerConfirmNeeded,
  needsLatestCheck,
}

/// 출처 항목별 검증 상태 (실제 확인한 공식 자료만 verified).
enum SourceVerificationStatus { verified, needsReview, generalReference }

enum MeterKind { mileage, hours }

enum ScheduleEventType {
  vehicleInspection,
  farmInspection,
  insurance,
  vehicleExam,
  maintenanceBooking,
  farmingSeason,
  longStorage,
  checklist,
  manual,
}

extension EquipmentCategoryX on EquipmentCategory {
  String get labelKo => switch (this) {
    EquipmentCategory.vehicle => '자동차',
    EquipmentCategory.farmMachine => '농기계',
  };
}

extension VehicleTypeX on VehicleType {
  String get labelKo => switch (this) {
    VehicleType.passenger => '승용차',
    VehicleType.suv => 'SUV',
    VehicleType.van => '승합차',
    VehicleType.truck => '화물차',
    VehicleType.compact => '경차',
    VehicleType.electric => '전기차',
    VehicleType.hybrid => '하이브리드',
    VehicleType.other => '기타',
  };
}

extension FarmMachineTypeX on FarmMachineType {
  String get labelKo => switch (this) {
    FarmMachineType.tractor => '트랙터',
    FarmMachineType.cultivator => '경운기',
    FarmMachineType.tiller => '관리기',
    FarmMachineType.transplanter => '이앙기',
    FarmMachineType.combine => '콤바인',
    FarmMachineType.brushCutter => '예초기',
    FarmMachineType.powerSprayer => '동력분무기',
    FarmMachineType.waterPump => '양수기',
    FarmMachineType.chainsaw => '체인톱',
    FarmMachineType.rotary => '로터리',
    FarmMachineType.other => '기타',
  };
}

extension FuelTypeX on FuelType {
  String get labelKo => switch (this) {
    FuelType.gasoline => '가솔린',
    FuelType.diesel => '디젤',
    FuelType.lpg => 'LPG',
    FuelType.electric => '전기',
    FuelType.hybrid => '하이브리드',
    FuelType.other => '기타',
  };
}

extension TransmissionTypeX on TransmissionType {
  String get labelKo => switch (this) {
    TransmissionType.automatic => '자동',
    TransmissionType.manual => '수동',
    TransmissionType.cvt => 'CVT',
    TransmissionType.dct => 'DCT',
    TransmissionType.other => '기타',
  };
}

extension RiskLevelX on RiskLevel {
  String get labelKo => switch (this) {
    RiskLevel.info => '참고',
    RiskLevel.low => '낮음',
    RiskLevel.medium => '보통',
    RiskLevel.high => '높음',
    RiskLevel.critical => '위험',
  };
}

extension ContentDomainX on ContentDomain {
  String get labelKo => switch (this) {
    ContentDomain.vehicle => '자동차',
    ContentDomain.farm => '농기계',
    ContentDomain.common => '공통',
  };
}

extension SeasonX on Season {
  String get labelKo => switch (this) {
    Season.spring => '봄',
    Season.summer => '여름',
    Season.rainy => '장마철',
    Season.autumn => '가을',
    Season.winter => '겨울',
    Season.longTrip => '장거리 운행 전',
    Season.vacation => '휴가철',
    Season.snowCold => '폭설·한파 전후',
  };
}

extension ScheduleStatusX on ScheduleStatus {
  String get labelKo => switch (this) {
    ScheduleStatus.upcoming => '예정',
    ScheduleStatus.overdue => '기한 초과',
    ScheduleStatus.completed => '완료',
    ScheduleStatus.deferred => '연기',
  };
}

extension InspectionConditionX on InspectionCondition {
  String get labelKo => switch (this) {
    InspectionCondition.normal => '정상',
    InspectionCondition.scheduled => '예정',
    InspectionCondition.soon => '임박',
    InspectionCondition.dueToday => '오늘 점검',
    InspectionCondition.overdue => '기한 초과',
    InspectionCondition.deferred => '사용자 연기',
    InspectionCondition.completed => '완료',
    InspectionCondition.insufficientInfo => '정보 부족',
    InspectionCondition.needsReview => '검토 필요',
  };

  String get iconHint => switch (this) {
    InspectionCondition.normal => 'check_circle',
    InspectionCondition.scheduled => 'event',
    InspectionCondition.soon => 'warning_amber',
    InspectionCondition.dueToday => 'today',
    InspectionCondition.overdue => 'error',
    InspectionCondition.deferred => 'schedule',
    InspectionCondition.completed => 'task_alt',
    InspectionCondition.insufficientInfo => 'help_outline',
    InspectionCondition.needsReview => 'priority_high',
  };
}

extension DiyLevelX on DiyLevel {
  String get labelKo => switch (this) {
    DiyLevel.visualCheck => '운전자 육안확인 가능',
    DiyLevel.basicInspection => '기본 점검 가능',
    DiyLevel.toolsRequired => '적절한 공구와 지식 필요',
    DiyLevel.professionalRecommended => '전문가 정비 권장',
    DiyLevel.diyProhibited => '자가작업 금지',
  };
}

extension TrustStatusX on TrustStatus {
  String get labelKo => switch (this) {
    TrustStatus.reviewed => '검토 완료',
    TrustStatus.generalReference => '일반 참고',
    TrustStatus.manufacturerConfirmNeeded => '제조사 확인 필요',
    TrustStatus.needsLatestCheck => '최신 확인 필요',
  };
}

extension SourceVerificationStatusX on SourceVerificationStatus {
  String get labelKo => switch (this) {
    SourceVerificationStatus.verified => '확인됨(verified)',
    SourceVerificationStatus.needsReview => '추가확인 필요(needsReview)',
    SourceVerificationStatus.generalReference => '일반참고(generalReference)',
  };
}

T enumFromName<T extends Enum>(List<T> values, String? name, T fallback) {
  if (name == null) return fallback;
  for (final v in values) {
    if (v.name == name) return v;
  }
  return fallback;
}
