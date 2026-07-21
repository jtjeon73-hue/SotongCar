import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final fmt = NumberFormat('#,###');
    final money = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');

    final thisMonth = DateTime.now();
    final monthCost = state.expenseRecords
        .where(
          (e) =>
              e.date.year == thisMonth.year && e.date.month == thisMonth.month,
        )
        .fold<double>(0, (s, e) => s + e.amount);

    final selected = state.selectedEquipment;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: '대시보드',
          subtitle: selected != null
              ? '선택 장비: ${selected.displayName}'
              : '장비를 등록하면 맞춤 일정이 표시됩니다',
          icon: Icons.dashboard_outlined,
        ),
        ResponsiveGrid(
          minWidth: 160,
          children: [
            StatCard(
              label: '기한 초과',
              value: '${state.overdueItems.length}',
              icon: Icons.warning_amber,
              accent: BrandColors.danger,
              onTap: () => context.go('/today'),
            ),
            StatCard(
              label: '7일 이내',
              value: '${state.dueWithin7Days.length}',
              icon: Icons.event,
              accent: BrandColors.warning,
              onTap: () => context.go('/today'),
            ),
            StatCard(
              label: '장비 수',
              value: '${state.allEquipment.length}',
              icon: Icons.garage_outlined,
              accent: BrandColors.autoBlue,
              onTap: () => context.go('/equipment'),
            ),
            StatCard(
              label: '이번 달 비용',
              value: money.format(monthCost),
              icon: Icons.payments_outlined,
              accent: BrandColors.teal,
              onTap: () => context.go('/costs'),
            ),
          ],
        ),
        const SizedBox(height: 28),
        SectionHeader(
          title: '다음 일정',
          actionLabel: '전체',
          onAction: () => context.go('/calendar'),
        ),
        if (state.nextMaintenance == null && state.nextConsumable == null)
          const EmptyState(
            message: '예정된 일정이 없습니다. 장비와 일정을 등록해 보세요.',
            icon: Icons.event_busy,
          )
        else ...[
          if (state.nextMaintenance != null)
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0x1A1E5AA8),
                  child: Icon(Icons.build, color: BrandColors.autoBlue),
                ),
                title: Text(state.nextMaintenance!.title),
                subtitle: Text(
                  state.nextMaintenance!.dueAt != null
                      ? DateFormat(
                          'yyyy.MM.dd',
                        ).format(state.nextMaintenance!.dueAt!)
                      : (state.nextMaintenance!.dueMileage != null
                            ? '${fmt.format(state.nextMaintenance!.dueMileage)} km'
                            : '일정 미정'),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/today'),
              ),
            ),
          if (state.nextConsumable != null)
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0x1A00897B),
                  child: Icon(Icons.inventory_2, color: BrandColors.teal),
                ),
                title: Text(state.nextConsumable!.title),
                subtitle: const Text('소모품'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/today'),
              ),
            ),
        ],
        const SizedBox(height: 28),
        SectionHeader(title: '빠른 이동'),
        ResponsiveGrid(
          minWidth: 140,
          children: [
            _QuickLink(
              label: '자동차',
              icon: Icons.directions_car,
              color: BrandColors.autoBlue,
              onTap: () => context.go('/vehicle'),
            ),
            _QuickLink(
              label: '농기계',
              icon: Icons.agriculture,
              color: BrandColors.agriGreen,
              onTap: () => context.go('/farm'),
            ),
            _QuickLink(
              label: '정비 이력',
              icon: Icons.history,
              color: BrandColors.teal,
              onTap: () => context.go('/history'),
            ),
            _QuickLink(
              label: '검색',
              icon: Icons.search,
              color: BrandColors.deepNavy,
              onTap: () => context.go('/search'),
            ),
          ],
        ),
        const SizedBox(height: 28),
        SectionHeader(
          title: '최근 정비',
          actionLabel: '더보기',
          onAction: () => context.go('/history'),
        ),
        if (state.maintenanceRecords.isEmpty)
          const EmptyState(message: '정비 이력이 없습니다.', icon: Icons.history)
        else
          ...state.maintenanceRecords.take(5).map((r) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(r.title),
                subtitle: Text(
                  DateFormat('yyyy.MM.dd').format(r.performedAt) +
                      (r.cost > 0 ? ' · ${money.format(r.cost)}' : ''),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/history'),
              ),
            );
          }),
      ],
    );
  }
}

class _QuickLink extends StatelessWidget {
  const _QuickLink({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: BrandColors.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: BrandColors.divider),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
      ),
    );
  }
}
