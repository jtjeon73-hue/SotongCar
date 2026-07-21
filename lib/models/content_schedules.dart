part of 'content.dart';

/// 주행거리 기준 점검 일정 콘텐츠.
class MileageSchedule {
  const MileageSchedule({
    required this.id,
    required this.title,
    required this.description,
    required this.mileageKm,
    this.items = const [],
    this.domain = ContentDomain.vehicle,
    this.riskLevel,
    this.source,
    this.writtenAt,
    this.reviewedAt,
    this.safetyNotes,
    this.manufacturerManualPriority = true,
    this.relatedIds = const [],
  });

  final String id;
  final String title;
  final String description;
  final int mileageKm;
  final List<String> items;
  final ContentDomain domain;
  final RiskLevel? riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'mileageKm': mileageKm,
    'items': items,
    'domain': domain.name,
    'riskLevel': riskLevel?.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory MileageSchedule.fromJson(Map<String, dynamic> json) {
    return MileageSchedule(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      mileageKm: json['mileageKm'] as int? ?? 0,
      items: _stringList(json['items']),
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.vehicle,
      ),
      riskLevel: json['riskLevel'] == null
          ? null
          : enumFromName(
              RiskLevel.values,
              json['riskLevel'] as String?,
              RiskLevel.info,
            ),
      source: json['source'] == null
          ? null
          : SourceReference.fromJson(json['source'] as Map<String, dynamic>),
      writtenAt: _parseDate(json['writtenAt']),
      reviewedAt: _parseDate(json['reviewedAt']),
      safetyNotes: json['safetyNotes'] as String?,
      manufacturerManualPriority:
          json['manufacturerManualPriority'] as bool? ?? true,
      relatedIds: _stringList(json['relatedIds']),
    );
  }
}

/// 사용시간 기준 점검 일정 콘텐츠.
class HourSchedule {
  const HourSchedule({
    required this.id,
    required this.title,
    required this.description,
    required this.hours,
    this.items = const [],
    this.domain = ContentDomain.farm,
    this.riskLevel,
    this.source,
    this.writtenAt,
    this.reviewedAt,
    this.safetyNotes,
    this.manufacturerManualPriority = true,
    this.relatedIds = const [],
  });

  final String id;
  final String title;
  final String description;
  final double hours;
  final List<String> items;
  final ContentDomain domain;
  final RiskLevel? riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'hours': hours,
    'items': items,
    'domain': domain.name,
    'riskLevel': riskLevel?.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory HourSchedule.fromJson(Map<String, dynamic> json) {
    return HourSchedule(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      hours: (json['hours'] as num?)?.toDouble() ?? 0,
      items: _stringList(json['items']),
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.farm,
      ),
      riskLevel: json['riskLevel'] == null
          ? null
          : enumFromName(
              RiskLevel.values,
              json['riskLevel'] as String?,
              RiskLevel.info,
            ),
      source: json['source'] == null
          ? null
          : SourceReference.fromJson(json['source'] as Map<String, dynamic>),
      writtenAt: _parseDate(json['writtenAt']),
      reviewedAt: _parseDate(json['reviewedAt']),
      safetyNotes: json['safetyNotes'] as String?,
      manufacturerManualPriority:
          json['manufacturerManualPriority'] as bool? ?? true,
      relatedIds: _stringList(json['relatedIds']),
    );
  }
}

/// 계절·시기별 관리 가이드.
class SeasonalGuide {
  const SeasonalGuide({
    required this.id,
    required this.title,
    required this.description,
    required this.season,
    this.items = const [],
    this.domain = ContentDomain.common,
    this.riskLevel,
    this.source,
    this.writtenAt,
    this.reviewedAt,
    this.safetyNotes,
    this.manufacturerManualPriority = true,
    this.relatedIds = const [],
  });

  final String id;
  final String title;
  final String description;
  final Season season;
  final List<String> items;
  final ContentDomain domain;
  final RiskLevel? riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'season': season.name,
    'items': items,
    'domain': domain.name,
    'riskLevel': riskLevel?.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory SeasonalGuide.fromJson(Map<String, dynamic> json) {
    return SeasonalGuide(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      season: enumFromName(
        Season.values,
        json['season'] as String?,
        Season.spring,
      ),
      items: _stringList(json['items']),
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.common,
      ),
      riskLevel: json['riskLevel'] == null
          ? null
          : enumFromName(
              RiskLevel.values,
              json['riskLevel'] as String?,
              RiskLevel.info,
            ),
      source: json['source'] == null
          ? null
          : SourceReference.fromJson(json['source'] as Map<String, dynamic>),
      writtenAt: _parseDate(json['writtenAt']),
      reviewedAt: _parseDate(json['reviewedAt']),
      safetyNotes: json['safetyNotes'] as String?,
      manufacturerManualPriority:
          json['manufacturerManualPriority'] as bool? ?? true,
      relatedIds: _stringList(json['relatedIds']),
    );
  }
}
