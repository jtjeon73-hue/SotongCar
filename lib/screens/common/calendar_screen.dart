import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../models/enums.dart';
import '../../models/equipment.dart';
import '../../models/maintenance.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/complete_maintenance_dialog.dart';
import '../../widgets/condition_badge.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _focused;
  DateTime? _selected;
  String _domainFilter = 'all'; // all | vehicle | farm
  ScheduleStatus? _statusFilter;
  String? _equipmentId;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _focused = DateTime(now.year, now.month);
    _selected = DateTime(now.year, now.month, now.day);
  }

  List<MaintenanceScheduleItem> _allVisible() {
    final state = AppScope.of(context);
    final items = <MaintenanceScheduleItem>[
      ...state.schedules,
      ...state.equipmentDateAlerts,
    ];
    final seen = <String>{};
    return items.where((s) {
      if (!seen.add(s.id)) return false;
      if (_statusFilter != null && s.status != _statusFilter) return false;
      if (_equipmentId != null && s.equipmentId != _equipmentId) return false;
      if (_domainFilter != 'all') {
        Equipment? eq;
        for (final e in state.allEquipment) {
          if (e.id == s.equipmentId) {
            eq = e;
            break;
          }
        }
        if (_domainFilter == 'vehicle' && eq is! Vehicle) return false;
        if (_domainFilter == 'farm' && eq is! FarmMachine) return false;
      }
      return true;
    }).toList();
  }

  List<MaintenanceScheduleItem> _itemsForDay(DateTime? day) {
    if (day == null) return const [];
    return _allVisible().where((s) {
      final d = s.dueAt;
      if (d == null) return false;
      return d.year == day.year && d.month == day.month && d.day == day.day;
    }).toList();
  }

  (IconData, Color) _marker(MaintenanceScheduleItem s) {
    final type = s.eventType;
    if (type == ScheduleEventType.insurance) {
      return (Icons.shield_outlined, BrandColors.autoBlue);
    }
    if (type == ScheduleEventType.vehicleExam ||
        type == ScheduleEventType.vehicleInspection) {
      return (Icons.fact_check_outlined, BrandColors.teal);
    }
    if (type == ScheduleEventType.farmInspection ||
        type == ScheduleEventType.farmingSeason) {
      return (Icons.agriculture, BrandColors.agriGreen);
    }
    if (type == ScheduleEventType.longStorage) {
      return (Icons.warehouse_outlined, BrandColors.textSecondary);
    }
    if (s.status == ScheduleStatus.overdue) {
      return (Icons.error_outline, BrandColors.danger);
    }
    if (s.status == ScheduleStatus.deferred) {
      return (Icons.schedule, const Color(0xFF607D8B));
    }
    if (s.isConsumable) {
      return (Icons.inventory_2_outlined, BrandColors.teal);
    }
    return (Icons.event_note, BrandColors.autoBlue);
  }

  Future<void> _onItemTap(MaintenanceScheduleItem s) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: const Text('정비 완료'),
              onTap: () => Navigator.pop(ctx, 'complete'),
            ),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('연기'),
              onTap: () => Navigator.pop(ctx, 'defer'),
            ),
            ListTile(
              leading: const Icon(Icons.edit_calendar),
              title: const Text('기한 수정'),
              onTap: () => Navigator.pop(ctx, 'edit'),
            ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline,
                color: BrandColors.danger,
              ),
              title: const Text('삭제'),
              onTap: () => Navigator.pop(ctx, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (action == null || !mounted) return;
    final state = AppScope.of(context);
    switch (action) {
      case 'complete':
        await CompleteMaintenanceDialog.show(
          context,
          equipmentId: s.equipmentId,
          title: s.title,
          scheduleId: s.id,
          ruleId: s.ruleId,
          category: s.category,
          consumableId: s.relatedConsumableId,
        );
      case 'defer':
        await _defer(s);
      case 'edit':
        await _editDue(s);
      case 'delete':
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('삭제 확인'),
            content: Text('"${s.title}" 일정을 삭제할까요?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('취소'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: BrandColors.danger,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('삭제'),
              ),
            ],
          ),
        );
        if (ok == true && mounted) await state.deleteSchedule(s.id);
    }
  }

  Future<void> _defer(MaintenanceScheduleItem s) async {
    final reasonCtrl = TextEditingController();
    var newDue = (s.dueAt ?? DateTime.now()).add(const Duration(days: 7));
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('일정 연기'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('새 기한'),
                subtitle: Text(DateFormat('yyyy.MM.dd').format(newDue)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: newDue,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
                  );
                  if (picked != null) setLocal(() => newDue = picked);
                },
              ),
              TextField(
                controller: reasonCtrl,
                decoration: const InputDecoration(labelText: '연기 사유'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('취소'),
            ),
            FilledButton(
              onPressed: () {
                if (reasonCtrl.text.trim().isEmpty) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('연기'),
            ),
          ],
        ),
      ),
    );
    if (ok == true && mounted) {
      await AppScope.of(
        context,
      ).deferSchedule(s.id, newDueAt: newDue, reason: reasonCtrl.text.trim());
    }
  }

  Future<void> _editDue(MaintenanceScheduleItem s) async {
    var due = s.dueAt ?? DateTime.now();
    final mileageCtrl = TextEditingController(
      text: s.dueMileage != null ? '${s.dueMileage}' : '',
    );
    final hoursCtrl = TextEditingController(
      text: s.dueHours != null ? '${s.dueHours}' : '',
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('기한 수정'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('예정일'),
                subtitle: Text(DateFormat('yyyy.MM.dd').format(due)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: due,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                  );
                  if (picked != null) setLocal(() => due = picked);
                },
              ),
              TextField(
                controller: mileageCtrl,
                decoration: const InputDecoration(labelText: '예정 주행거리 (km)'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              TextField(
                controller: hoursCtrl,
                decoration: const InputDecoration(labelText: '예정 사용시간 (h)'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('취소'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('저장'),
            ),
          ],
        ),
      ),
    );
    if (ok == true && mounted) {
      await AppScope.of(context).updateSchedule(
        s.copyWith(
          dueAt: due,
          dueMileage: int.tryParse(mileageCtrl.text) ?? s.dueMileage,
          dueHours: double.tryParse(hoursCtrl.text) ?? s.dueHours,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final schedules = _allVisible();
    final daySchedules = _itemsForDay(_selected);
    final marked = <DateTime>{
      for (final s in schedules)
        if (s.dueAt != null)
          DateTime(s.dueAt!.year, s.dueAt!.month, s.dueAt!.day),
    };

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: '캘린더',
          subtitle: DateFormat('yyyy년 M월').format(_focused),
          icon: Icons.calendar_month_outlined,
          actionLabel: '오늘',
          onAction: () {
            final now = DateTime.now();
            setState(() {
              _focused = DateTime(now.year, now.month);
              _selected = DateTime(now.year, now.month, now.day);
            });
          },
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'all', label: Text('전체')),
                ButtonSegment(value: 'vehicle', label: Text('자동차')),
                ButtonSegment(value: 'farm', label: Text('농기계')),
              ],
              selected: {_domainFilter},
              onSelectionChanged: (s) =>
                  setState(() => _domainFilter = s.first),
            ),
            DropdownButton<ScheduleStatus?>(
              value: _statusFilter,
              hint: const Text('상태'),
              items: [
                const DropdownMenuItem(value: null, child: Text('모든 상태')),
                ...ScheduleStatus.values.map(
                  (st) => DropdownMenuItem(value: st, child: Text(st.labelKo)),
                ),
              ],
              onChanged: (v) => setState(() => _statusFilter = v),
            ),
            DropdownButton<String?>(
              value: _equipmentId,
              hint: const Text('장비'),
              items: [
                const DropdownMenuItem(value: null, child: Text('모든 장비')),
                ...state.allEquipment.map(
                  (e) =>
                      DropdownMenuItem(value: e.id, child: Text(e.displayName)),
                ),
              ],
              onChanged: (v) => setState(() => _equipmentId = v),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() {
                        _focused = DateTime(_focused.year, _focused.month - 1);
                      }),
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Expanded(
                      child: Text(
                        DateFormat('yyyy.MM').format(_focused),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() {
                        _focused = DateTime(_focused.year, _focused.month + 1);
                      }),
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _MonthGrid(
                  focused: _focused,
                  selected: _selected,
                  markedDays: marked,
                  onSelect: (d) => setState(() => _selected = d),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        SectionHeader(
          title: _selected == null
              ? '일정'
              : '${DateFormat('M월 d일').format(_selected!)} 일정',
        ),
        if (daySchedules.isEmpty)
          const EmptyState(message: '선택한 날짜에 일정이 없습니다.', icon: Icons.event_busy)
        else
          ...daySchedules.map((s) {
            final marker = _marker(s);
            final cond = state.evaluator.evaluateSchedule(
              item: s,
              data: state.data,
            );
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(marker.$1, color: marker.$2),
                title: Text(s.title),
                subtitle: Text(s.memo ?? s.category ?? s.status.labelKo),
                trailing: ConditionBadge(condition: cond, dense: true),
                onTap: () => _onItemTap(s),
              ),
            );
          }),
        const SizedBox(height: 16),
        SectionHeader(title: '전체 일정', subtitle: '${schedules.length}건'),
        if (schedules.isEmpty)
          const EmptyState(message: '등록된 일정이 없습니다.')
        else
          ...schedules.map((s) {
            final marker = _marker(s);
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(marker.$1, color: marker.$2, size: 22),
                title: Text(s.title),
                subtitle: Text(
                  s.dueAt != null
                      ? DateFormat('yyyy.MM.dd').format(s.dueAt!)
                      : '날짜 미정',
                ),
                onTap: () => _onItemTap(s),
              ),
            );
          }),
      ],
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.focused,
    required this.selected,
    required this.markedDays,
    required this.onSelect,
  });

  final DateTime focused;
  final DateTime? selected;
  final Set<DateTime> markedDays;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(focused.year, focused.month, 1);
    final daysInMonth = DateTime(focused.year, focused.month + 1, 0).day;
    final startWeekday = first.weekday % 7;

    final cells = <Widget>[
      for (final label in ['일', '월', '화', '수', '목', '금', '토'])
        Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: label == '일'
                  ? BrandColors.danger
                  : BrandColors.textSecondary,
            ),
          ),
        ),
      for (var i = 0; i < startWeekday; i++) const SizedBox.shrink(),
      for (var d = 1; d <= daysInMonth; d++)
        _DayCell(
          day: d,
          isSelected:
              selected != null &&
              selected!.year == focused.year &&
              selected!.month == focused.month &&
              selected!.day == d,
          isMarked: markedDays.contains(
            DateTime(focused.year, focused.month, d),
          ),
          isSunday:
              DateTime(focused.year, focused.month, d).weekday ==
              DateTime.sunday,
          onTap: () => onSelect(DateTime(focused.year, focused.month, d)),
        ),
    ];

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: cells,
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.isSelected,
    required this.isMarked,
    required this.isSunday,
    required this.onTap,
  });

  final int day;
  final bool isSelected;
  final bool isMarked;
  final bool isSunday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isSelected ? BrandColors.autoBlue : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: TextStyle(
                color: isSelected
                    ? BrandColors.white
                    : (isSunday ? BrandColors.danger : BrandColors.textPrimary),
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            if (isMarked)
              Container(
                width: 5,
                height: 5,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? BrandColors.white : BrandColors.teal,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
