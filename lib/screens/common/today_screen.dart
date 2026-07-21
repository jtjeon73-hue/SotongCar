import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../models/enums.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.todayItems;
    final overdue = state.overdueItems;
    final soon = state.dueWithin7Days;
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
        else ...[
          if (overdue.isNotEmpty) ...[
            Text(
              '기한 초과 (${overdue.length})',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: BrandColors.danger),
            ),
            const SizedBox(height: 8),
            ...overdue.map(
              (s) => _ScheduleCard(
                title: s.title,
                subtitle: s.dueAt != null
                    ? '기한 ${dateFmt.format(s.dueAt!)}'
                    : s.status.labelKo,
                accent: BrandColors.danger,
              ),
            ),
            const SizedBox(height: 20),
          ],
          if (soon.isNotEmpty) ...[
            Text(
              '7일 이내 (${soon.length})',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: BrandColors.warning),
            ),
            const SizedBox(height: 8),
            ...soon.map(
              (s) => _ScheduleCard(
                title: s.title,
                subtitle: s.dueAt != null
                    ? dateFmt.format(s.dueAt!)
                    : s.category ?? '예정',
                accent: BrandColors.warning,
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: accent.withValues(alpha: 0.12),
          child: Icon(Icons.event, color: accent, size: 20),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
