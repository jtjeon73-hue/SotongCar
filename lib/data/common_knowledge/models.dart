/// 공통 기계지식 데이터 모델.
library;

enum CommonKnowledgeCategoryId {
  history,
  howMachinesWork,
  powerSources,
  powerTransmission,
  steeringBraking,
  electricElectronics,
  controlAutomation,
  safetyTech,
  maintenancePrinciples,
  symptomUnderstanding,
  farmIndustrial,
  futureTech,
}

enum AudienceLevel { beginner, interested, practitioner }

enum ContentFormat {
  article,
  timeline,
  whyQuestion,
  mythFact,
  comparison,
  principle,
  machineGuide,
  futureTech,
  learningTrail,
}

class CommonKnowledgeCategory {
  const CommonKnowledgeCategory({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.description,
    required this.icon,
    this.order = 0,
  });
  final CommonKnowledgeCategoryId id;
  final String title;
  final String shortTitle;
  final String description;
  final String icon;
  final int order;
}

class CommonKnowledgeEntry {
  const CommonKnowledgeEntry({
    required this.id,
    required this.slug,
    required this.title,
    required this.shortDescription,
    required this.categoryId,
    this.format = ContentFormat.article,
    this.audience = AudienceLevel.beginner,
    this.sections = const [],
    this.examples = const [],
    this.cautions = const [],
    this.relatedIds = const [],
    this.sourceNote,
    this.reviewedAt,
    this.safetyWarning,
    this.keyTakeaway,
    this.order = 0,
  });
  final String id;
  final String slug;
  final String title;
  final String shortDescription;
  final CommonKnowledgeCategoryId categoryId;
  final ContentFormat format;
  final AudienceLevel audience;
  final List<ContentSection> sections;
  final List<String> examples;
  final List<String> cautions;
  final List<String> relatedIds;
  final String? sourceNote;
  final DateTime? reviewedAt;
  final String? safetyWarning;
  final String? keyTakeaway;
  final int order;
}

class ContentSection {
  const ContentSection({
    required this.title,
    required this.body,
    this.subsections = const [],
  });
  final String title;
  final String body;
  final List<ContentSection> subsections;
}

class LearningTrail {
  const LearningTrail({
    required this.id,
    required this.title,
    required this.description,
    required this.steps,
  });
  final String id;
  final String title;
  final String description;
  final List<LearningTrailStep> steps;
}

class LearningTrailStep {
  const LearningTrailStep({
    required this.order,
    required this.title,
    required this.targetId,
    this.description,
  });
  final int order;
  final String title;
  final String targetId;
  final String? description;
}

class OfficialSource {
  const OfficialSource({
    required this.id,
    required this.name,
    required this.url,
    this.description,
  });
  final String id;
  final String name;
  final String url;
  final String? description;
}
