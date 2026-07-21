import '../models/enums.dart';

/// 위험도에 따른 기본 자가정비 수준 추정 (콘텐츠에 명시값이 없을 때).
DiyLevel diyLevelForRisk(RiskLevel? risk) {
  return switch (risk) {
    RiskLevel.critical => DiyLevel.diyProhibited,
    RiskLevel.high => DiyLevel.professionalRecommended,
    RiskLevel.medium => DiyLevel.toolsRequired,
    RiskLevel.low => DiyLevel.basicInspection,
    RiskLevel.info || null => DiyLevel.visualCheck,
  };
}

/// 검토일 기준 신뢰 상태 추정.
TrustStatus trustStatusFor({
  TrustStatus? explicit,
  DateTime? reviewedAt,
  DateTime? now,
}) {
  if (explicit != null) return explicit;
  final n = now ?? DateTime.now();
  if (reviewedAt == null) return TrustStatus.generalReference;
  final days = n.difference(reviewedAt).inDays;
  if (days > 540) return TrustStatus.needsLatestCheck;
  return TrustStatus.reviewed;
}
