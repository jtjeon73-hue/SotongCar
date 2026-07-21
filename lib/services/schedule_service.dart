import '../models/app_data.dart';
import '../models/content.dart';
import '../models/enums.dart';
import '../models/equipment.dart';
import '../models/maintenance.dart';
import 'content_catalog.dart';

/// 정비·소모품 예정/기한초과 계산.
class ScheduleService {
  ScheduleService({ContentCatalog? catalog})
    : _catalog = catalog ?? ContentCatalog.instance;

  final ContentCatalog _catalog;

  List<MaintenanceScheduleItem> activeSchedules(UserAppData data) {
    return data.schedules
        .where((s) => s.status != ScheduleStatus.completed)
        .toList();
  }

  List<MaintenanceScheduleItem> overdue({
    required UserAppData data,
    DateTime? now,
  }) {
    final n = now ?? DateTime.now();
    final result = <MaintenanceScheduleItem>[];
    for (final item in activeSchedules(data)) {
      final status = resolveStatus(item: item, data: data, now: n);
      if (status == ScheduleStatus.overdue) {
        result.add(item.copyWith(status: ScheduleStatus.overdue));
      }
    }
    _sortByUrgency(result, data, n);
    return result;
  }

  List<MaintenanceScheduleItem> dueWithin({
    required UserAppData data,
    required int days,
    DateTime? now,
  }) {
    final n = now ?? DateTime.now();
    final end = n.add(Duration(days: days));
    final result = <MaintenanceScheduleItem>[];
    for (final item in activeSchedules(data)) {
      final status = resolveStatus(item: item, data: data, now: n);
      if (status == ScheduleStatus.overdue) continue;
      if (item.dueAt != null &&
          !item.dueAt!.isBefore(n) &&
          !item.dueAt!.isAfter(end)) {
        result.add(item.copyWith(status: ScheduleStatus.upcoming));
        continue;
      }
      final equipment = _findEquipment(data, item.equipmentId);
      if (equipment is Vehicle && item.dueMileage != null) {
        final remaining = item.dueMileage! - equipment.currentMileage;
        if (remaining >= 0 && remaining <= days * 50) {
          result.add(item);
        }
      }
      if (equipment is FarmMachine && item.dueHours != null) {
        final remaining = item.dueHours! - equipment.currentHours;
        if (remaining >= 0 && remaining <= days.toDouble()) {
          result.add(item);
        }
      }
    }
    _sortByUrgency(result, data, n);
    return result;
  }

  List<MaintenanceScheduleItem> dueWithin7Days(UserAppData data) =>
      dueWithin(data: data, days: 7);

  List<MaintenanceScheduleItem> dueWithin30Days(UserAppData data) =>
      dueWithin(data: data, days: 30);

  MaintenanceScheduleItem? nextMaintenance(UserAppData data, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final items = activeSchedules(data)
        .where((s) => !s.isConsumable)
        .map(
          (s) => s.copyWith(
            status: resolveStatus(item: s, data: data, now: n),
          ),
        )
        .toList();
    if (items.isEmpty) return null;
    _sortByUrgency(items, data, n);
    return items.first;
  }

  MaintenanceScheduleItem? nextConsumable(UserAppData data, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final items = activeSchedules(data)
        .where((s) => s.isConsumable || s.relatedConsumableId != null)
        .map(
          (s) => s.copyWith(
            status: resolveStatus(item: s, data: data, now: n),
          ),
        )
        .toList();
    if (items.isEmpty) {
      return _inferNextConsumableFromCatalog(data, n);
    }
    _sortByUrgency(items, data, n);
    return items.first;
  }

  ScheduleStatus resolveStatus({
    required MaintenanceScheduleItem item,
    required UserAppData data,
    DateTime? now,
  }) {
    if (item.status == ScheduleStatus.completed ||
        item.status == ScheduleStatus.deferred) {
      return item.status;
    }
    final n = now ?? DateTime.now();
    if (item.dueAt != null && item.dueAt!.isBefore(n)) {
      return ScheduleStatus.overdue;
    }
    final equipment = _findEquipment(data, item.equipmentId);
    if (equipment is Vehicle && item.dueMileage != null) {
      if (equipment.currentMileage >= item.dueMileage!) {
        return ScheduleStatus.overdue;
      }
    }
    if (equipment is FarmMachine && item.dueHours != null) {
      if (equipment.currentHours >= item.dueHours!) {
        return ScheduleStatus.overdue;
      }
    }
    return ScheduleStatus.upcoming;
  }

  /// 장비 검사·보험 등 날짜 기반 알림.
  List<MaintenanceScheduleItem> equipmentDateAlerts(
    UserAppData data, {
    DateTime? now,
  }) {
    final n = now ?? DateTime.now();
    final alerts = <MaintenanceScheduleItem>[];
    for (final v in data.vehicles) {
      if (v.inspectionDueAt != null) {
        alerts.add(
          MaintenanceScheduleItem(
            id: 'alert_insp_${v.id}',
            equipmentId: v.id,
            title: '${v.displayName} 자동차 검사',
            dueAt: v.inspectionDueAt,
            category: 'inspection',
            status: v.inspectionDueAt!.isBefore(n)
                ? ScheduleStatus.overdue
                : ScheduleStatus.upcoming,
          ),
        );
      }
      if (v.insuranceExpiresAt != null) {
        alerts.add(
          MaintenanceScheduleItem(
            id: 'alert_ins_${v.id}',
            equipmentId: v.id,
            title: '${v.displayName} 보험 만료',
            dueAt: v.insuranceExpiresAt,
            category: 'insurance',
            status: v.insuranceExpiresAt!.isBefore(n)
                ? ScheduleStatus.overdue
                : ScheduleStatus.upcoming,
          ),
        );
      }
    }
    _sortByUrgency(alerts, data, n);
    return alerts;
  }

  MaintenanceScheduleItem? _inferNextConsumableFromCatalog(
    UserAppData data,
    DateTime now,
  ) {
    final equipment =
        data.selectedEquipment ??
        (data.allEquipment.isNotEmpty ? data.allEquipment.first : null);
    if (equipment == null) return null;

    final consumables = equipment is Vehicle
        ? _catalog.vehicleConsumables
        : _catalog.farmConsumables;
    if (consumables.isEmpty) return null;

    MaintenanceScheduleItem? best;

    for (final c in consumables) {
      final last = _latestConsumableRecord(data, equipment.id, c);
      final dueAt = _dueAtFor(c, equipment, last);
      final dueMileage = equipment is Vehicle && c.intervalKm != null
          ? (last?.mileageAtService ?? 0) + c.intervalKm!
          : null;
      final dueHours = equipment is FarmMachine && c.intervalHours != null
          ? (last?.hoursAtService ?? 0) + c.intervalHours!
          : null;

      final candidate = MaintenanceScheduleItem(
        id: 'inferred_${c.id}_${equipment.id}',
        equipmentId: equipment.id,
        title: c.title,
        dueAt: dueAt,
        dueMileage: dueMileage,
        dueHours: dueHours,
        relatedConsumableId: c.id,
        isConsumable: true,
        category: c.category,
      );

      if (best == null || _isSooner(candidate, best, equipment)) {
        best = candidate;
      }
    }

    if (best == null) return null;
    return best.copyWith(
      status: resolveStatus(item: best, data: data, now: now),
    );
  }

  MaintenanceRecord? _latestConsumableRecord(
    UserAppData data,
    String equipmentId,
    Consumable c,
  ) {
    MaintenanceRecord? last;
    for (final r in data.maintenanceRecords) {
      if (r.equipmentId != equipmentId) continue;
      if (r.consumableId != c.id && r.title != c.title) continue;
      if (last == null || r.performedAt.isAfter(last.performedAt)) {
        last = r;
      }
    }
    return last;
  }

  DateTime? _dueAtFor(
    Consumable c,
    Equipment equipment,
    MaintenanceRecord? last,
  ) {
    if (c.intervalMonths == null) return null;
    final base =
        last?.performedAt ??
        (equipment is Vehicle
            ? equipment.registeredAt
            : (equipment as FarmMachine).purchasedAt);
    return DateTime(base.year, base.month + c.intervalMonths!, base.day);
  }

  bool _isSooner(
    MaintenanceScheduleItem a,
    MaintenanceScheduleItem b,
    Equipment equipment,
  ) {
    if (a.dueAt != null && b.dueAt != null) {
      return a.dueAt!.isBefore(b.dueAt!);
    }
    if (equipment is Vehicle && a.dueMileage != null && b.dueMileage != null) {
      return a.dueMileage! < b.dueMileage!;
    }
    if (equipment is FarmMachine && a.dueHours != null && b.dueHours != null) {
      return a.dueHours! < b.dueHours!;
    }
    if (a.dueAt != null && b.dueAt == null) return true;
    return false;
  }

  Equipment? _findEquipment(UserAppData data, String id) {
    for (final e in data.allEquipment) {
      if (e.id == id) return e;
    }
    return null;
  }

  void _sortByUrgency(
    List<MaintenanceScheduleItem> items,
    UserAppData data,
    DateTime now,
  ) {
    items.sort((a, b) {
      final sa = resolveStatus(item: a, data: data, now: now);
      final sb = resolveStatus(item: b, data: data, now: now);
      if (sa == ScheduleStatus.overdue && sb != ScheduleStatus.overdue) {
        return -1;
      }
      if (sb == ScheduleStatus.overdue && sa != ScheduleStatus.overdue) {
        return 1;
      }
      final da = a.dueAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final db = b.dueAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return da.compareTo(db);
    });
  }
}
