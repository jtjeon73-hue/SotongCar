import '../models/app_data.dart';
import '../models/enums.dart';
import '../models/equipment.dart';
import '../models/maintenance.dart';
import '../models/maintenance_rule.dart';

/// 점검 상태 판정 (날짜·거리·사용시간, 먼저 도래 조건).
class InspectionEvaluator {
  const InspectionEvaluator();

  InspectionCondition evaluateSchedule({
    required MaintenanceScheduleItem item,
    required UserAppData data,
    DateTime? now,
    int soonDays = 14,
    int soonKm = 500,
    double soonHours = 10,
    bool whicheverFirst = true,
  }) {
    if (item.status == ScheduleStatus.completed) {
      return InspectionCondition.completed;
    }
    if (item.status == ScheduleStatus.deferred) {
      return InspectionCondition.deferred;
    }

    final hasDate = item.dueAt != null;
    final hasMileage = item.dueMileage != null;
    final hasHours = item.dueHours != null;
    if (!hasDate && !hasMileage && !hasHours) {
      return InspectionCondition.needsReview;
    }

    final equipment = _find(data, item.equipmentId);
    if (equipment == null) {
      return InspectionCondition.insufficientInfo;
    }

    // 주행거리 주기가 있는데 자동차가 아니면 검토 필요
    if (hasMileage && equipment is! Vehicle) {
      return InspectionCondition.needsReview;
    }
    if (hasHours && equipment is! FarmMachine) {
      return InspectionCondition.needsReview;
    }

    final n = now ?? DateTime.now();
    final today = DateTime(n.year, n.month, n.day);

    var dateOverdue = false;
    var mileageOverdue = false;
    var hoursOverdue = false;
    var dateSoon = false;
    var mileageSoon = false;
    var hoursSoon = false;
    var dueToday = false;

    if (hasDate) {
      final dueDay = DateTime(
        item.dueAt!.year,
        item.dueAt!.month,
        item.dueAt!.day,
      );
      if (dueDay.isBefore(today)) {
        dateOverdue = true;
      } else if (dueDay == today) {
        dueToday = true;
      } else if (dueDay.difference(today).inDays <= soonDays) {
        dateSoon = true;
      }
    }

    if (equipment is Vehicle && hasMileage) {
      final remaining = item.dueMileage! - equipment.currentMileage;
      if (remaining <= 0) {
        mileageOverdue = true;
      } else if (remaining <= soonKm) {
        mileageSoon = true;
      }
    }

    if (equipment is FarmMachine && hasHours) {
      final remaining = item.dueHours! - equipment.currentHours;
      if (remaining <= 0) {
        hoursOverdue = true;
      } else if (remaining <= soonHours) {
        hoursSoon = true;
      }
    }

    // whicheverFirst=true: 날짜/거리/시간 중 하나라도 도래하면 적용
    // false: 날짜가 있으면 날짜만, 없으면 계기만
    final overdue = whicheverFirst
        ? (dateOverdue || mileageOverdue || hoursOverdue)
        : (hasDate ? dateOverdue : (mileageOverdue || hoursOverdue));
    final soon = whicheverFirst
        ? (dateSoon || mileageSoon || hoursSoon)
        : (hasDate ? dateSoon : (mileageSoon || hoursSoon));

    if (overdue) {
      return InspectionCondition.overdue;
    }
    if (dueToday && (whicheverFirst || hasDate)) {
      return InspectionCondition.dueToday;
    }
    if (soon) {
      return InspectionCondition.soon;
    }
    if (hasDate || hasMileage || hasHours) {
      return InspectionCondition.scheduled;
    }
    return InspectionCondition.normal;
  }

  InspectionCondition evaluateRule({
    required MaintenanceRule rule,
    required UserAppData data,
    DateTime? now,
  }) {
    if (!rule.active) return InspectionCondition.needsReview;
    if (!rule.hasAnyInterval) return InspectionCondition.needsReview;
    if (rule.lastServicedAt == null &&
        rule.lastMileage == null &&
        rule.lastHours == null &&
        rule.nextDueAt == null &&
        rule.nextDueMileage == null &&
        rule.nextDueHours == null) {
      return InspectionCondition.insufficientInfo;
    }

    final synthetic = MaintenanceScheduleItem(
      id: 'rule_${rule.id}',
      equipmentId: rule.equipmentId,
      title: rule.title,
      dueAt: rule.nextDueAt,
      dueMileage: rule.nextDueMileage,
      dueHours: rule.nextDueHours,
      ruleId: rule.id,
    );
    final settings = data.settings;
    return evaluateSchedule(
      item: synthetic,
      data: data,
      now: now,
      soonDays: settings.remindDaysSoon,
      soonKm: settings.remindKmSoon,
      soonHours: settings.remindHoursSoon,
      whicheverFirst: rule.whicheverFirst,
    );
  }

  /// 규칙 기준으로 다음 점검 예정값을 계산.
  MaintenanceRule computeNextDue({
    required MaintenanceRule rule,
    required DateTime completedAt,
    int? mileageAtService,
    double? hoursAtService,
  }) {
    DateTime? nextAt;
    int? nextKm;
    double? nextHours;
    if (rule.intervalDays != null) {
      nextAt = completedAt.add(Duration(days: rule.intervalDays!));
    }
    if (rule.intervalKm != null && mileageAtService != null) {
      nextKm = mileageAtService + rule.intervalKm!;
    }
    if (rule.intervalHours != null && hoursAtService != null) {
      nextHours = hoursAtService + rule.intervalHours!;
    }
    return rule.copyWith(
      lastServicedAt: completedAt,
      lastMileage: mileageAtService ?? rule.lastMileage,
      lastHours: hoursAtService ?? rule.lastHours,
      nextDueAt: nextAt,
      nextDueMileage: nextKm,
      nextDueHours: nextHours,
    );
  }

  Equipment? _find(UserAppData data, String id) {
    for (final e in data.allEquipment) {
      if (e.id == id) return e;
    }
    return null;
  }
}
