import 'enums.dart';

part 'content_inspection.dart';
part 'content_schedules.dart';

DateTime? _parseDate(dynamic v) =>
    v == null ? null : DateTime.tryParse(v.toString());

List<String> _stringList(dynamic v) =>
    (v as List<dynamic>? ?? []).map((e) => e.toString()).toList();

/// 콘텐츠 출처 메타데이터.
class SourceReference {
  const SourceReference({
    required this.id,
    required this.title,
    this.publisher,
    this.url,
    this.notes,
    this.reviewedAt,
  });

  final String id;
  final String title;
  final String? publisher;
  final String? url;
  final String? notes;
  final DateTime? reviewedAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'publisher': publisher,
    'url': url,
    'notes': notes,
    'reviewedAt': reviewedAt?.toIso8601String(),
  };

  factory SourceReference.fromJson(Map<String, dynamic> json) {
    return SourceReference(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      publisher: json['publisher'] as String?,
      url: json['url'] as String?,
      notes: json['notes'] as String?,
      reviewedAt: DateTime.tryParse(json['reviewedAt'] as String? ?? ''),
    );
  }
}

Map<String, dynamic> _baseContentJson({
  required String id,
  required String title,
  required String description,
  required ContentDomain domain,
  RiskLevel? riskLevel,
  SourceReference? source,
  DateTime? writtenAt,
  DateTime? reviewedAt,
  String? safetyNotes,
  bool manufacturerManualPriority = true,
  List<String> relatedIds = const [],
  TrustStatus? trustStatus,
  DiyLevel? diyLevel,
}) => {
  'id': id,
  'title': title,
  'description': description,
  'domain': domain.name,
  if (riskLevel != null) 'riskLevel': riskLevel.name,
  'source': source?.toJson(),
  'writtenAt': writtenAt?.toIso8601String(),
  'reviewedAt': reviewedAt?.toIso8601String(),
  'safetyNotes': safetyNotes,
  'manufacturerManualPriority': manufacturerManualPriority,
  'relatedIds': relatedIds,
  if (trustStatus != null) 'trustStatus': trustStatus.name,
  if (diyLevel != null) 'diyLevel': diyLevel.name,
};

class KnowledgeArticle {
  const KnowledgeArticle({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.body = '',
    this.category,
    this.tags = const [],
    this.riskLevel,
    this.source,
    this.writtenAt,
    this.reviewedAt,
    this.safetyNotes,
    this.manufacturerManualPriority = true,
    this.relatedIds = const [],
    this.trustStatus,
    this.diyLevel,
  });

  final String id;
  final String title;
  final String description;
  final String body;
  final String? category;
  final List<String> tags;
  final ContentDomain domain;
  final RiskLevel? riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;
  final TrustStatus? trustStatus;
  final DiyLevel? diyLevel;

  Map<String, dynamic> toJson() => {
    ..._baseContentJson(
      id: id,
      title: title,
      description: description,
      domain: domain,
      riskLevel: riskLevel,
      source: source,
      writtenAt: writtenAt,
      reviewedAt: reviewedAt,
      safetyNotes: safetyNotes,
      manufacturerManualPriority: manufacturerManualPriority,
      relatedIds: relatedIds,
      trustStatus: trustStatus,
      diyLevel: diyLevel,
    ),
    'body': body,
    'category': category,
    'tags': tags,
  };

  factory KnowledgeArticle.fromJson(Map<String, dynamic> json) {
    return KnowledgeArticle(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      body: json['body'] as String? ?? '',
      category: json['category'] as String?,
      tags: _stringList(json['tags']),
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
      trustStatus: json['trustStatus'] == null
          ? null
          : enumFromName(
              TrustStatus.values,
              json['trustStatus'] as String?,
              TrustStatus.generalReference,
            ),
      diyLevel: json['diyLevel'] == null
          ? null
          : enumFromName(
              DiyLevel.values,
              json['diyLevel'] as String?,
              DiyLevel.visualCheck,
            ),
    );
  }
}

class Consumable {
  const Consumable({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.category,
    this.intervalKm,
    this.intervalHours,
    this.intervalMonths,
    this.riskLevel = RiskLevel.info,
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
  final String? category;
  final int? intervalKm;
  final double? intervalHours;
  final int? intervalMonths;
  final ContentDomain domain;
  final RiskLevel riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;

  Map<String, dynamic> toJson() => {
    ..._baseContentJson(
      id: id,
      title: title,
      description: description,
      domain: domain,
      riskLevel: riskLevel,
      source: source,
      writtenAt: writtenAt,
      reviewedAt: reviewedAt,
      safetyNotes: safetyNotes,
      manufacturerManualPriority: manufacturerManualPriority,
      relatedIds: relatedIds,
    ),
    'category': category,
    'intervalKm': intervalKm,
    'intervalHours': intervalHours,
    'intervalMonths': intervalMonths,
  };

  factory Consumable.fromJson(Map<String, dynamic> json) {
    return Consumable(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String?,
      intervalKm: json['intervalKm'] as int?,
      intervalHours: (json['intervalHours'] as num?)?.toDouble(),
      intervalMonths: json['intervalMonths'] as int?,
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.common,
      ),
      riskLevel: enumFromName(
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

class WarningLight {
  const WarningLight({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.meaning = '',
    this.action = '',
    this.colorHint,
    this.riskLevel = RiskLevel.medium,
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
  final String meaning;
  final String action;
  final String? colorHint;
  final ContentDomain domain;
  final RiskLevel riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;

  Map<String, dynamic> toJson() => {
    ..._baseContentJson(
      id: id,
      title: title,
      description: description,
      domain: domain,
      riskLevel: riskLevel,
      source: source,
      writtenAt: writtenAt,
      reviewedAt: reviewedAt,
      safetyNotes: safetyNotes,
      manufacturerManualPriority: manufacturerManualPriority,
      relatedIds: relatedIds,
    ),
    'meaning': meaning,
    'action': action,
    'colorHint': colorHint,
  };

  factory WarningLight.fromJson(Map<String, dynamic> json) {
    return WarningLight(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      action: json['action'] as String? ?? '',
      colorHint: json['colorHint'] as String?,
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.vehicle,
      ),
      riskLevel: enumFromName(
        RiskLevel.values,
        json['riskLevel'] as String?,
        RiskLevel.medium,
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

class SymptomGuide {
  const SymptomGuide({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.symptoms = const [],
    this.possibleCauses = const [],
    this.checks = const [],
    this.whenToStop,
    this.riskLevel = RiskLevel.medium,
    this.source,
    this.writtenAt,
    this.reviewedAt,
    this.safetyNotes,
    this.manufacturerManualPriority = true,
    this.relatedIds = const [],
    this.trustStatus,
    this.diyLevel,
    this.canMoveToSafePlace,
    this.expertChecks = const [],
    this.tellShop = const [],
  });

  final String id;
  final String title;
  final String description;
  final List<String> symptoms;
  final List<String> possibleCauses;
  final List<String> checks;
  final String? whenToStop;
  final ContentDomain domain;
  final RiskLevel riskLevel;
  final SourceReference? source;
  final DateTime? writtenAt;
  final DateTime? reviewedAt;
  final String? safetyNotes;
  final bool manufacturerManualPriority;
  final List<String> relatedIds;
  final TrustStatus? trustStatus;
  final DiyLevel? diyLevel;
  final bool? canMoveToSafePlace;
  final List<String> expertChecks;
  final List<String> tellShop;

  Map<String, dynamic> toJson() => {
    ..._baseContentJson(
      id: id,
      title: title,
      description: description,
      domain: domain,
      riskLevel: riskLevel,
      source: source,
      writtenAt: writtenAt,
      reviewedAt: reviewedAt,
      safetyNotes: safetyNotes,
      manufacturerManualPriority: manufacturerManualPriority,
      relatedIds: relatedIds,
      trustStatus: trustStatus,
      diyLevel: diyLevel,
    ),
    'symptoms': symptoms,
    'possibleCauses': possibleCauses,
    'checks': checks,
    'whenToStop': whenToStop,
    'canMoveToSafePlace': canMoveToSafePlace,
    'expertChecks': expertChecks,
    'tellShop': tellShop,
  };

  factory SymptomGuide.fromJson(Map<String, dynamic> json) {
    return SymptomGuide(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      symptoms: _stringList(json['symptoms']),
      possibleCauses: _stringList(json['possibleCauses']),
      checks: _stringList(json['checks']),
      whenToStop: json['whenToStop'] as String?,
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.common,
      ),
      riskLevel: enumFromName(
        RiskLevel.values,
        json['riskLevel'] as String?,
        RiskLevel.medium,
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
      trustStatus: json['trustStatus'] == null
          ? null
          : enumFromName(
              TrustStatus.values,
              json['trustStatus'] as String?,
              TrustStatus.generalReference,
            ),
      diyLevel: json['diyLevel'] == null
          ? null
          : enumFromName(
              DiyLevel.values,
              json['diyLevel'] as String?,
              DiyLevel.visualCheck,
            ),
      canMoveToSafePlace: json['canMoveToSafePlace'] as bool?,
      expertChecks: _stringList(json['expertChecks']),
      tellShop: _stringList(json['tellShop']),
    );
  }
}
