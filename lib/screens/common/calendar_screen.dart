import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/maintenance.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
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

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _focused = DateTime(now.year, now.month);
    _selected = DateTime(now.year, now.month, now.day);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final schedules = state.schedules;
    final daySchedules = _itemsForDay(_selected, schedules);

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
                  markedDays: {
                    for (final s in schedules)
                      if (s.dueAt != null)
                        DateTime(s.dueAt!.year, s.dueAt!.month, s.dueAt!.day),
                  },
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
          ...daySchedules.map(
            (s) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.event_note, color: BrandColors.teal),
                title: Text(s.title),
                subtitle: Text(s.memo ?? s.category ?? '일정'),
              ),
            ),
          ),
        const SizedBox(height: 16),
        SectionHeader(title: '전체 일정', subtitle: '${schedules.length}건'),
        if (schedules.isEmpty)
          const EmptyState(message: '등록된 일정이 없습니다.')
        else
          ...schedules.map(
            (s) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(s.title),
                subtitle: Text(
                  s.dueAt != null
                      ? DateFormat('yyyy.MM.dd').format(s.dueAt!)
                      : '날짜 미정',
                ),
              ),
            ),
          ),
      ],
    );
  }

  List<MaintenanceScheduleItem> _itemsForDay(
    DateTime? day,
    List<MaintenanceScheduleItem> all,
  ) {
    if (day == null) return const [];
    return all.where((s) {
      final d = s.dueAt;
      if (d == null) return false;
      return d.year == day.year && d.month == day.month && d.day == day.day;
    }).toList();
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
    final startWeekday = first.weekday % 7; // Sunday=0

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
