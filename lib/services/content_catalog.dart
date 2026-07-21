import 'package:sotong_car/data/farm_machine/farm_articles.dart' as farm_data;
import 'package:sotong_car/data/glossary/glossary.dart' as glossary_data;
import 'package:sotong_car/data/maintenance/checklists.dart' as checklist_data;
import 'package:sotong_car/data/maintenance/consumables.dart'
    as consumable_data;
import 'package:sotong_car/data/maintenance/schedules.dart' as schedule_data;
import 'package:sotong_car/data/safety/safety_guides.dart' as safety_data;
import 'package:sotong_car/data/symptoms/farm_symptoms.dart'
    as farm_symptom_data;
import 'package:sotong_car/data/symptoms/vehicle_symptoms.dart'
    as vehicle_symptom_data;
import 'package:sotong_car/data/symptoms/warning_lights.dart' as warning_data;
import 'package:sotong_car/data/tools/tools.dart' as tool_data;
import 'package:sotong_car/data/vehicle/vehicle_articles.dart' as vehicle_data;
import 'package:sotong_car/models/content.dart';

/// 정적 지식 콘텐츠 카탈로그 (싱글톤).
class ContentCatalog {
  ContentCatalog._();

  static final ContentCatalog instance = ContentCatalog._();

  List<KnowledgeArticle> get vehicleArticles => vehicle_data.vehicleArticles;
  List<KnowledgeArticle> get farmArticles => farm_data.farmArticles;

  List<KnowledgeArticle> get allArticles => [
    ...vehicleArticles,
    ...farmArticles,
  ];

  List<Consumable> get vehicleConsumables => consumable_data.vehicleConsumables;
  List<Consumable> get farmConsumables => consumable_data.farmConsumables;
  List<Consumable> get allConsumables => [
    ...vehicleConsumables,
    ...farmConsumables,
  ];

  List<MileageSchedule> get mileageSchedules => schedule_data.mileageSchedules;
  List<HourSchedule> get hourSchedules => schedule_data.hourSchedules;
  List<SeasonalGuide> get seasonalGuides => schedule_data.seasonalGuides;

  List<InspectionChecklist> get checklists => checklist_data.checklists;

  List<WarningLight> get warningLights => warning_data.warningLights;

  List<SymptomGuide> get vehicleSymptoms =>
      vehicle_symptom_data.vehicleSymptoms;
  List<SymptomGuide> get farmSymptoms => farm_symptom_data.farmSymptoms;
  List<SymptomGuide> get allSymptoms => [...vehicleSymptoms, ...farmSymptoms];

  List<ToolGuide> get tools => tool_data.tools;
  List<SafetyGuide> get safetyGuides => safety_data.safetyGuides;
  List<GlossaryTerm> get glossaryTerms => glossary_data.glossaryTerms;

  /// 카테고리별 건수.
  Map<String, int> get counts => {
    'vehicleArticles': vehicleArticles.length,
    'farmArticles': farmArticles.length,
    'vehicleConsumables': vehicleConsumables.length,
    'farmConsumables': farmConsumables.length,
    'mileageSchedules': mileageSchedules.length,
    'hourSchedules': hourSchedules.length,
    'seasonalGuides': seasonalGuides.length,
    'checklists': checklists.length,
    'warningLights': warningLights.length,
    'vehicleSymptoms': vehicleSymptoms.length,
    'farmSymptoms': farmSymptoms.length,
    'tools': tools.length,
    'safetyGuides': safetyGuides.length,
    'glossaryTerms': glossaryTerms.length,
    'allArticles': allArticles.length,
    'allConsumables': allConsumables.length,
    'allSymptoms': allSymptoms.length,
  };

  Object? findById(String id) {
    for (final a in allArticles) {
      if (a.id == id) return a;
    }
    for (final c in allConsumables) {
      if (c.id == id) return c;
    }
    for (final w in warningLights) {
      if (w.id == id) return w;
    }
    for (final s in allSymptoms) {
      if (s.id == id) return s;
    }
    for (final c in checklists) {
      if (c.id == id) return c;
    }
    for (final t in tools) {
      if (t.id == id) return t;
    }
    for (final s in safetyGuides) {
      if (s.id == id) return s;
    }
    for (final g in glossaryTerms) {
      if (g.id == id) return g;
    }
    for (final m in mileageSchedules) {
      if (m.id == id) return m;
    }
    for (final h in hourSchedules) {
      if (h.id == id) return h;
    }
    for (final s in seasonalGuides) {
      if (s.id == id) return s;
    }
    return null;
  }

  T? findByIdAs<T>(String id) {
    final found = findById(id);
    if (found is T) return found;
    return null;
  }

  /// ID 중복 등 기본 검증. 문제 메시지를 반환.
  List<String> validate({bool requireNonEmpty = false}) {
    final issues = <String>[];
    final seen = <String>{};

    void checkId(String id, String bucket) {
      if (id.isEmpty) {
        issues.add('$bucket: 빈 ID');
        return;
      }
      if (!seen.add(id)) {
        issues.add('중복 ID: $id ($bucket)');
      }
    }

    for (final a in allArticles) {
      checkId(a.id, 'article');
    }
    for (final c in allConsumables) {
      checkId(c.id, 'consumable');
    }
    for (final w in warningLights) {
      checkId(w.id, 'warningLight');
    }
    for (final s in allSymptoms) {
      checkId(s.id, 'symptom');
    }
    for (final c in checklists) {
      checkId(c.id, 'checklist');
    }
    for (final t in tools) {
      checkId(t.id, 'tool');
    }
    for (final s in safetyGuides) {
      checkId(s.id, 'safety');
    }
    for (final g in glossaryTerms) {
      checkId(g.id, 'glossary');
    }
    for (final m in mileageSchedules) {
      checkId(m.id, 'mileageSchedule');
    }
    for (final h in hourSchedules) {
      checkId(h.id, 'hourSchedule');
    }
    for (final s in seasonalGuides) {
      checkId(s.id, 'seasonalGuide');
    }

    if (requireNonEmpty) {
      for (final entry in counts.entries) {
        if (entry.key.startsWith('all')) continue;
        if (entry.value == 0) {
          issues.add('${entry.key}: 콘텐츠가 비어 있음');
        }
      }
    }

    return issues;
  }

  bool get isValid => validate().isEmpty;
}
