import 'package:sotong_car/data/farm_machine/farm_articles.dart';
import 'package:sotong_car/data/glossary/glossary.dart';
import 'package:sotong_car/data/maintenance/checklists.dart';
import 'package:sotong_car/data/maintenance/consumables.dart';
import 'package:sotong_car/data/maintenance/schedules.dart';
import 'package:sotong_car/data/safety/safety_guides.dart';
import 'package:sotong_car/data/symptoms/farm_symptoms.dart';
import 'package:sotong_car/data/symptoms/vehicle_symptoms.dart';
import 'package:sotong_car/data/symptoms/warning_lights.dart';
import 'package:sotong_car/data/tools/tools.dart';
import 'package:sotong_car/data/vehicle/vehicle_articles.dart';

/// 콘텐츠 카테고리별 건수 보고용.
class ContentStats {
  ContentStats._();

  static int get vehicleArticlesCount => vehicleArticles.length;
  static int get farmArticlesCount => farmArticles.length;
  static int get vehicleConsumablesCount => vehicleConsumables.length;
  static int get farmConsumablesCount => farmConsumables.length;
  static int get mileageSchedulesCount => mileageSchedules.length;
  static int get hourSchedulesCount => hourSchedules.length;
  static int get seasonalGuidesCount => seasonalGuides.length;
  static int get checklistsCount => checklists.length;
  static int get warningLightsCount => warningLights.length;
  static int get vehicleSymptomsCount => vehicleSymptoms.length;
  static int get farmSymptomsCount => farmSymptoms.length;
  static int get toolsCount => tools.length;
  static int get safetyGuidesCount => safetyGuides.length;
  static int get glossaryTermsCount => glossaryTerms.length;

  static int get totalCount =>
      vehicleArticlesCount +
      farmArticlesCount +
      vehicleConsumablesCount +
      farmConsumablesCount +
      mileageSchedulesCount +
      hourSchedulesCount +
      seasonalGuidesCount +
      checklistsCount +
      warningLightsCount +
      vehicleSymptomsCount +
      farmSymptomsCount +
      toolsCount +
      safetyGuidesCount +
      glossaryTermsCount;

  /// 카테고리명 → 건수 맵 (리포팅·디버그용).
  static Map<String, int> get asMap => <String, int>{
    'vehicleArticles': vehicleArticlesCount,
    'farmArticles': farmArticlesCount,
    'vehicleConsumables': vehicleConsumablesCount,
    'farmConsumables': farmConsumablesCount,
    'mileageSchedules': mileageSchedulesCount,
    'hourSchedules': hourSchedulesCount,
    'seasonalGuides': seasonalGuidesCount,
    'checklists': checklistsCount,
    'warningLights': warningLightsCount,
    'vehicleSymptoms': vehicleSymptomsCount,
    'farmSymptoms': farmSymptomsCount,
    'tools': toolsCount,
    'safetyGuides': safetyGuidesCount,
    'glossaryTerms': glossaryTermsCount,
    'total': totalCount,
  };
}
