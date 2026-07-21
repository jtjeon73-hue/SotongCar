part of 'content.dart';

/// 점검 체크리스트 개별 항목.
class InspectionChecklistItem {
  const InspectionChecklistItem({
    required this.id,
    required this.title,
    required this.description,
    this.howToCheck,
    this.normalState,
    this.abnormalState,
    this.riskLevel = RiskLevel.info,
    this.completed = false,
    this.memo,
    this.photoPath,
  });

  final String id;
  final String title;
  final String description;
  final String? howToCheck;
  final String? normalState;
  final String? abnormalState;
  final RiskLevel riskLevel;
  final bool completed;
  final String? memo;
  final String? photoPath;

  InspectionChecklistItem copyWith({
    String? id,
    String? title,
    String? description,
    String? howToCheck,
    String? normalState,
    String? abnormalState,
    RiskLevel? riskLevel,
    bool? completed,
    String? memo,
    String? photoPath,
  }) {
    return InspectionChecklistItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      howToCheck: howToCheck ?? this.howToCheck,
      normalState: normalState ?? this.normalState,
      abnormalState: abnormalState ?? this.abnormalState,
      riskLevel: riskLevel ?? this.riskLevel,
      completed: completed ?? this.completed,
      memo: memo ?? this.memo,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'howToCheck': howToCheck,
    'normalState': normalState,
    'abnormalState': abnormalState,
    'riskLevel': riskLevel.name,
    'completed': completed,
    'memo': memo,
    'photoPath': photoPath,
  };

  factory InspectionChecklistItem.fromJson(Map<String, dynamic> json) {
    return InspectionChecklistItem(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      howToCheck: json['howToCheck'] as String?,
      normalState: json['normalState'] as String?,
      abnormalState: json['abnormalState'] as String?,
      riskLevel: enumFromName(
        RiskLevel.values,
        json['riskLevel'] as String?,
        RiskLevel.info,
      ),
      completed: json['completed'] as bool? ?? false,
      memo: json['memo'] as String?,
      photoPath: json['photoPath'] as String?,
    );
  }
}

class InspectionChecklist {
  const InspectionChecklist({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.checklistType,
    this.items = const [],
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
  final String? checklistType;
  final List<InspectionChecklistItem> items;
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
    'domain': domain.name,
    'checklistType': checklistType,
    'items': items.map((e) => e.toJson()).toList(),
    'riskLevel': riskLevel?.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory InspectionChecklist.fromJson(Map<String, dynamic> json) {
    return InspectionChecklist(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      checklistType: json['checklistType'] as String?,
      items: (json['items'] as List<dynamic>? ?? [])
          .map(
            (e) => InspectionChecklistItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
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

/// 사용자가 완료한 체크리스트 기록.
class InspectionRecord {
  const InspectionRecord({
    required this.id,
    required this.equipmentId,
    required this.checklistId,
    required this.completedAt,
    this.title,
    this.itemResults = const [],
    this.memo,
    this.passed,
  });

  final String id;
  final String equipmentId;
  final String checklistId;
  final DateTime completedAt;
  final String? title;
  final List<InspectionChecklistItem> itemResults;
  final String? memo;
  final bool? passed;

  InspectionRecord copyWith({
    String? id,
    String? equipmentId,
    String? checklistId,
    DateTime? completedAt,
    String? title,
    List<InspectionChecklistItem>? itemResults,
    String? memo,
    bool? passed,
  }) {
    return InspectionRecord(
      id: id ?? this.id,
      equipmentId: equipmentId ?? this.equipmentId,
      checklistId: checklistId ?? this.checklistId,
      completedAt: completedAt ?? this.completedAt,
      title: title ?? this.title,
      itemResults: itemResults ?? this.itemResults,
      memo: memo ?? this.memo,
      passed: passed ?? this.passed,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'checklistId': checklistId,
    'completedAt': completedAt.toIso8601String(),
    'title': title,
    'itemResults': itemResults.map((e) => e.toJson()).toList(),
    'memo': memo,
    'passed': passed,
  };

  factory InspectionRecord.fromJson(Map<String, dynamic> json) {
    return InspectionRecord(
      id: json['id'] as String,
      equipmentId: json['equipmentId'] as String,
      checklistId: json['checklistId'] as String,
      completedAt:
          DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
      title: json['title'] as String?,
      itemResults: (json['itemResults'] as List<dynamic>? ?? [])
          .map(
            (e) => InspectionChecklistItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      memo: json['memo'] as String?,
      passed: json['passed'] as bool?,
    );
  }
}

class ToolGuide {
  const ToolGuide({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.purpose = '',
    this.beforeUse = const [],
    this.usage = const [],
    this.misuse = const [],
    this.safety = const [],
    this.storage,
    this.forVehicle = true,
    this.forFarm = true,
    this.expertOnly = false,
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
  final String purpose;
  final List<String> beforeUse;
  final List<String> usage;
  final List<String> misuse;
  final List<String> safety;
  final String? storage;
  final bool forVehicle;
  final bool forFarm;
  final bool expertOnly;
  final ContentDomain domain;
  final RiskLevel riskLevel;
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
    'domain': domain.name,
    'purpose': purpose,
    'beforeUse': beforeUse,
    'usage': usage,
    'misuse': misuse,
    'safety': safety,
    'storage': storage,
    'forVehicle': forVehicle,
    'forFarm': forFarm,
    'expertOnly': expertOnly,
    'riskLevel': riskLevel.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory ToolGuide.fromJson(Map<String, dynamic> json) {
    return ToolGuide(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      purpose: json['purpose'] as String? ?? '',
      beforeUse: _stringList(json['beforeUse']),
      usage: _stringList(json['usage']),
      misuse: _stringList(json['misuse']),
      safety: _stringList(json['safety']),
      storage: json['storage'] as String?,
      forVehicle: json['forVehicle'] as bool? ?? true,
      forFarm: json['forFarm'] as bool? ?? true,
      expertOnly: json['expertOnly'] as bool? ?? false,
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

class SafetyGuide {
  const SafetyGuide({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.category,
    this.steps = const [],
    this.warnings = const [],
    this.riskLevel = RiskLevel.high,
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
  final List<String> steps;
  final List<String> warnings;
  final ContentDomain domain;
  final RiskLevel riskLevel;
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
    'domain': domain.name,
    'category': category,
    'steps': steps,
    'warnings': warnings,
    'riskLevel': riskLevel.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory SafetyGuide.fromJson(Map<String, dynamic> json) {
    return SafetyGuide(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String?,
      steps: _stringList(json['steps']),
      warnings: _stringList(json['warnings']),
      domain: enumFromName(
        ContentDomain.values,
        json['domain'] as String?,
        ContentDomain.common,
      ),
      riskLevel: enumFromName(
        RiskLevel.values,
        json['riskLevel'] as String?,
        RiskLevel.high,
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

class GlossaryTerm {
  const GlossaryTerm({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.koreanName,
    this.englishName,
    this.abbreviation,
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
  final String? koreanName;
  final String? englishName;
  final String? abbreviation;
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
    'domain': domain.name,
    'koreanName': koreanName,
    'englishName': englishName,
    'abbreviation': abbreviation,
    'riskLevel': riskLevel?.name,
    'source': source?.toJson(),
    'writtenAt': writtenAt?.toIso8601String(),
    'reviewedAt': reviewedAt?.toIso8601String(),
    'safetyNotes': safetyNotes,
    'manufacturerManualPriority': manufacturerManualPriority,
    'relatedIds': relatedIds,
  };

  factory GlossaryTerm.fromJson(Map<String, dynamic> json) {
    return GlossaryTerm(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      koreanName: json['koreanName'] as String?,
      englishName: json['englishName'] as String?,
      abbreviation: json['abbreviation'] as String?,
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
