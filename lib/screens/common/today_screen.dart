import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../models/enums.dart';
import '../../models/maintenance.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/complete_maintenance_dialog.dart';
import '../../widgets/condition_badge.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.todayItems;
    final dateFmt = DateFormat('yyyy.MM.dd');

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionHeader(
          title: '오늘 할 일',
          subtitle: '기한 초과·임박 일정과 장비 알림',
          icon: Icons.today_outlined,
        ),
        if (items.isEmpty)
          EmptyState(
            message: '오늘 처리할 일정이 없습니다.',
            icon: Icons.check_circle_outline,
            actionLabel: '캘린더 보기',
            onAction: () => context.go('/calendar'),
          )
        else
          ...items.map((s) {
            final cond = state.evaluator.evaluateSchedule(
              item: s,
              data: state.data,
            );
            return _ScheduleCard(
              item: s,
              condition: cond,
              subtitle: s.dueAt != null
                  ? '기한 ${dateFmt.format(s.dueAt!)}'
                  : (s.category ?? s.status.labelKo),
              onComplete: () => CompleteMaintenanceDialog.show(
                context,
                equipmentId: s.equipmentId,
                title: s.title,
                scheduleId: s.id,
                ruleId: s.ruleId,
                category: s.category,
                consumableId: s.relatedConsumableId,
              ),
              onDefer: () => _defer(context, s),
            );
          }),
      ],
    );
  }

  Future<void> _defer(BuildContext context, MaintenanceScheduleItem s) async {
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
    if (ok == true && context.mounted) {
      await AppScope.of(
        context,
      ).deferSchedule(s.id, newDueAt: newDue, reason: reasonCtrl.text.trim());
    }
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({
    required this.item,
    required this.condition,
    required this.subtitle,
    required this.onComplete,
    required this.onDefer,
  });

  final MaintenanceScheduleItem item;
  final InspectionCondition condition;
  final String subtitle;
  final VoidCallback onComplete;
  final VoidCallback onDefer;

  @override
  Widget build(BuildContext context) {
    final accent = ConditionBadge.colorOf(condition);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              leading: CircleAvatar(
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Icon(
                  ConditionBadge.iconOf(condition),
                  color: accent,
                  size: 20,
                ),
              ),
              title: Text(item.title),
              subtitle: Text(subtitle),
              trailing: ConditionBadge(condition: condition, dense: true),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Semantics(
                    label: '정비 완료',
                    button: true,
                    child: SizedBox(
                      height: 48,
                      child: FilledButton.tonalIcon(
                        onPressed: onComplete,
                        icon: const Icon(Icons.check, size: 18),
                        label: const Text('완료'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Semantics(
                    label: '일정 연기',
                    button: true,
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: onDefer,
                        icon: const Icon(Icons.schedule, size: 18),
                        label: const Text('연기'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
