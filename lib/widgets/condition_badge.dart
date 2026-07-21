import 'package:flutter/material.dart';

import '../models/enums.dart';

/// 점검 상태 배지 — 아이콘 + 한글 라벨 + 색상.
class ConditionBadge extends StatelessWidget {
  const ConditionBadge({
    super.key,
    required this.condition,
    this.dense = false,
  });

  final InspectionCondition condition;
  final bool dense;

  static Color colorOf(InspectionCondition c) => switch (c) {
    InspectionCondition.normal => const Color(0xFF2E7D32),
    InspectionCondition.scheduled => const Color(0xFF1565C0),
    InspectionCondition.soon => const Color(0xFFEF6C00),
    InspectionCondition.dueToday => const Color(0xFFE65100),
    InspectionCondition.overdue => const Color(0xFFC62828),
    InspectionCondition.deferred => const Color(0xFF607D8B),
    InspectionCondition.completed => const Color(0xFF2E7D32),
    InspectionCondition.insufficientInfo => const Color(0xFF757575),
    InspectionCondition.needsReview => const Color(0xFF7B1FA2),
  };

  static IconData iconOf(InspectionCondition c) => switch (c) {
    InspectionCondition.normal => Icons.check_circle_outline,
    InspectionCondition.scheduled => Icons.event_outlined,
    InspectionCondition.soon => Icons.warning_amber_outlined,
    InspectionCondition.dueToday => Icons.today_outlined,
    InspectionCondition.overdue => Icons.error_outline,
    InspectionCondition.deferred => Icons.schedule_outlined,
    InspectionCondition.completed => Icons.task_alt,
    InspectionCondition.insufficientInfo => Icons.help_outline,
    InspectionCondition.needsReview => Icons.priority_high,
  };

  @override
  Widget build(BuildContext context) {
    final color = colorOf(condition);
    final pad = dense
        ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
        : const EdgeInsets.symmetric(horizontal: 10, vertical: 6);
    final iconSize = dense ? 14.0 : 16.0;
    final style = Theme.of(context).textTheme.labelSmall?.copyWith(
      color: color,
      fontWeight: FontWeight.w600,
      fontSize: dense ? 11 : 12,
    );

    return Semantics(
      label: '점검 상태 ${condition.labelKo}',
      child: Container(
        padding: pad,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(iconOf(condition), size: iconSize, color: color),
            const SizedBox(width: 4),
            Text(condition.labelKo, style: style),
          ],
        ),
      ),
    );
  }
}
