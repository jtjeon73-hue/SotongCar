import 'package:uuid/uuid.dart';

import '../models/app_data.dart';
import '../models/enums.dart';
import '../models/maintenance.dart';
import '../models/maintenance_rule.dart';
import 'inspection_evaluator.dart';

/// 정비 완료 → 이력 등록 → 다음 일정 자동 생성.
class MaintenanceWorkflow {
  MaintenanceWorkflow({InspectionEvaluator? evaluator, Uuid? uuid})
    : _evaluator = evaluator ?? const InspectionEvaluator(),
      _uuid = uuid ?? const Uuid();

  final InspectionEvaluator _evaluator;
  final Uuid _uuid;

  /// 정비 완료 처리 결과.
  ({
    UserAppData data,
    MaintenanceRecord record,
    MaintenanceScheduleItem? nextSchedule,
  })
  complete({
    required UserAppData data,
    required String equipmentId,
    required String title,
    required DateTime performedAt,
    int? mileageAtService,
    double? hoursAtService,
    double cost = 0,
    List<String> parts = const [],
    String? shop,
    String? memo,
    String? category,
    String? consumableId,
    String? ruleId,
    String? scheduleId,
    bool createNext = true,
    int? overrideIntervalDays,
    int? overrideIntervalKm,
    double? overrideIntervalHours,
  }) {
    final recordId = _uuid.v4();
    MaintenanceRule? rule;
    if (ruleId != null) {
      for (final r in data.maintenanceRules) {
        if (r.id == ruleId) {
          rule = r;
          break;
        }
      }
    }

    DateTime? nextDueAt;
    int? nextDueMileage;
    double? nextDueHours;

    if (createNext) {
      if (rule != null) {
        final updated = _evaluator.computeNextDue(
          rule: rule,
          completedAt: performedAt,
          mileageAtService: mileageAtService,
          hoursAtService: hoursAtService,
        );
        nextDueAt = updated.nextDueAt;
        nextDueMileage = updated.nextDueMileage;
        nextDueHours = updated.nextDueHours;
        rule = updated;
      } else {
        final days = overrideIntervalDays;
        final km = overrideIntervalKm;
        final hours = overrideIntervalHours;
        if (days != null) {
          nextDueAt = performedAt.add(Duration(days: days));
        }
        if (km != null && mileageAtService != null) {
          nextDueMileage = mileageAtService + km;
        }
        if (hours != null && hoursAtService != null) {
          nextDueHours = hoursAtService + hours;
        }
      }
    }

    final record = MaintenanceRecord(
      id: recordId,
      equipmentId: equipmentId,
      title: title,
      performedAt: performedAt,
      category: category,
      mileageAtService: mileageAtService,
      hoursAtService: hoursAtService,
      cost: cost,
      parts: parts,
      shop: shop,
      memo: memo,
      consumableId: consumableId,
      nextDueAt: nextDueAt,
      nextDueMileage: nextDueMileage,
      nextDueHours: nextDueHours,
    );

    var schedules = [...data.schedules];
    if (scheduleId != null) {
      schedules = schedules
          .map(
            (s) => s.id == scheduleId
                ? s.copyWith(
                    status: ScheduleStatus.completed,
                    completedAt: performedAt,
                    maintenanceRecordId: recordId,
                  )
                : s,
          )
          .toList();
    }

    // 동일 장비·제목의 미완료 일정 중복 방지: 활성 중 같은 ruleId/제목 완료 처리
    schedules = schedules.map((s) {
      if (s.status == ScheduleStatus.completed) return s;
      if (s.equipmentId != equipmentId) return s;
      final sameRule = ruleId != null && s.ruleId == ruleId;
      final sameTitle = s.title == title && s.ruleId == null && ruleId == null;
      if (sameRule || sameTitle) {
        return s.copyWith(
          status: ScheduleStatus.completed,
          completedAt: performedAt,
          maintenanceRecordId: recordId,
        );
      }
      return s;
    }).toList();

    MaintenanceScheduleItem? nextSchedule;
    if (createNext &&
        (nextDueAt != null || nextDueMileage != null || nextDueHours != null)) {
      final exists = schedules.any(
        (s) =>
            s.status != ScheduleStatus.completed &&
            s.equipmentId == equipmentId &&
            ((ruleId != null && s.ruleId == ruleId) ||
                (ruleId == null &&
                    s.title == title &&
                    s.dueAt == nextDueAt &&
                    s.dueMileage == nextDueMileage &&
                    s.dueHours == nextDueHours)),
      );
      if (!exists) {
        nextSchedule = MaintenanceScheduleItem(
          id: _uuid.v4(),
          equipmentId: equipmentId,
          title: title,
          dueAt: nextDueAt,
          dueMileage: nextDueMileage,
          dueHours: nextDueHours,
          ruleId: ruleId,
          relatedConsumableId: consumableId,
          isConsumable: consumableId != null,
          category: category,
          status: ScheduleStatus.upcoming,
          eventType: ScheduleEventType.maintenanceBooking,
          maintenanceRecordId: recordId,
        );
        schedules = [...schedules, nextSchedule];
      }
    }

    var rules = data.maintenanceRules;
    final updatedRule = rule;
    if (updatedRule != null) {
      rules = rules
          .map((r) => r.id == updatedRule.id ? updatedRule : r)
          .toList();
    }

    final nextData = data.copyWith(
      maintenanceRecords: [...data.maintenanceRecords, record],
      schedules: schedules,
      maintenanceRules: rules,
      schemaVersion: UserAppData.currentSchemaVersion,
    );

    return (data: nextData, record: record, nextSchedule: nextSchedule);
  }
}
