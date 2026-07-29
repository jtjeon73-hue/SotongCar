import 'models.dart';
import 'ck_history.dart';
import 'ck_how_machines_work.dart';
import 'ck_power_sources.dart';
import 'ck_power_transmission.dart';
import 'ck_steering_braking.dart';
import 'ck_electric_electronics.dart';
import 'ck_control_automation.dart';
import 'ck_safety_tech.dart';
import 'ck_advanced_vehicle_tech.dart';
import 'ck_maintenance_principles.dart';
import 'ck_symptom_understanding.dart';
import 'ck_farm_industrial.dart';
import 'ck_future_tech.dart';
import 'ck_why_questions.dart';
import 'ck_myths_facts.dart';

export 'models.dart';
export 'categories.dart';
export 'official_sources.dart';
export 'ck_history.dart';
export 'ck_how_machines_work.dart';
export 'ck_power_sources.dart';
export 'ck_power_transmission.dart';
export 'ck_steering_braking.dart';
export 'ck_electric_electronics.dart';
export 'ck_control_automation.dart';
export 'ck_safety_tech.dart';
export 'ck_advanced_vehicle_tech.dart';
export 'ck_maintenance_principles.dart';
export 'ck_symptom_understanding.dart';
export 'ck_farm_industrial.dart';
export 'ck_future_tech.dart';
export 'ck_why_questions.dart';
export 'ck_myths_facts.dart';
export 'ck_learning_trails.dart';

final List<CommonKnowledgeEntry> allCommonKnowledgeEntries = [
  ...ckHistoryEntries,
  ...ckHowMachinesWorkEntries,
  ...ckPowerSourcesEntries,
  ...ckPowerTransmissionEntries,
  ...ckSteeringBrakingEntries,
  ...ckElectricElectronicsEntries,
  ...ckControlAutomationEntries,
  ...ckSafetyTechEntries,
  ...ckAdvancedVehicleTechEntries,
  ...ckMaintenancePrinciplesEntries,
  ...ckSymptomUnderstandingEntries,
  ...ckFarmIndustrialEntries,
  ...ckFutureTechEntries,
  ...ckWhyQuestionEntries,
  ...ckMythsFactsEntries,
];

List<CommonKnowledgeEntry> entriesForCategory(CommonKnowledgeCategoryId id) =>
    allCommonKnowledgeEntries.where((e) => e.categoryId == id).toList();

CommonKnowledgeEntry? entryById(String id) {
  for (final e in allCommonKnowledgeEntries) {
    if (e.id == id) return e;
  }
  return null;
}

CommonKnowledgeEntry? entryBySlug(String slug) {
  for (final e in allCommonKnowledgeEntries) {
    if (e.slug == slug) return e;
  }
  return null;
}
