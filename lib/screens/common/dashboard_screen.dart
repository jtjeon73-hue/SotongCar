import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../models/enums.dart';
import '../../models/equipment.dart';
import '../../models/maintenance.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/complete_maintenance_dialog.dart';
import '../../widgets/condition_badge.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/meter_update_dialog.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    if (state.allEquipment.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionHeader(
            title: '대시보드',
            subtitle: '장비를 등록하면 점검·비용 현황이 표시됩니다',
            icon: Icons.dashboard_outlined,
          ),
          EmptyState(
            message: '등록된 장비가 없습니다.\n자동차 또는 농기계를 먼저 추가하세요.',
            icon: Icons.garage_outlined,
            actionLabel: '장비 등록',
            onAction: () => context.go('/equipment'),
          ),
        ],
      );
    }

    final fmt = NumberFormat('#,###');
    final money = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');
    final dateFmt = DateFormat('yyyy.MM.dd');

    final todayCount = state.activeSchedulesWithCondition
        .where((e) => e.$2 == InspectionCondition.dueToday)
        .length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: '대시보드',
          subtitle: state.selectedEquipment != null
              ? '선택 장비: ${state.selectedEquipment!.displayName}'
              : '전체 장비 ${state.allEquipment.length}대',
          icon: Icons.dashboard_outlined,
        ),
        ResponsiveGrid(
          minWidth: 140,
          children: [
            StatCard(
              label: '오늘 점검',
              value: '$todayCount',
              icon: Icons.today,
              accent: BrandColors.safetyOrange,
              onTap: () => context.go('/today'),
            ),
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
              label: '30일 이내',
              value: '${state.dueWithin30Days.length}',
              icon: Icons.calendar_month,
              accent: BrandColors.autoBlue,
              onTap: () => context.go('/calendar'),
            ),
            StatCard(
              label: '계기 임박',
              value: '${state.soonByMeter.length}',
              icon: Icons.speed,
              accent: BrandColors.teal,
              onTap: () => context.go('/today'),
            ),
            StatCard(
              label: '이번 달 비용',
              value: money.format(state.monthExpense),
              icon: Icons.payments_outlined,
              accent: BrandColors.teal,
              onTap: () => context.go('/costs'),
            ),
            StatCard(
              label: '올해 비용',
              value: money.format(state.yearExpense),
              icon: Icons.account_balance_wallet_outlined,
              accent: BrandColors.deepNavy,
              onTap: () => context.go('/costs'),
            ),
          ],
        ),
        const SizedBox(height: 28),
        SectionHeader(
          title: '내 장비',
          actionLabel: '관리',
          onAction: () => context.go('/equipment'),
        ),
        ...state.allEquipment.map((eq) {
          final schedules = state.activeSchedulesWithCondition
              .where((e) => e.$1.equipmentId == eq.id)
              .toList();
          MaintenanceScheduleItem? nearest;
          InspectionCondition? nearestCond;
          if (schedules.isNotEmpty) {
            schedules.sort((a, b) {
              final da = a.$1.dueAt ?? DateTime(9999);
              final db = b.$1.dueAt ?? DateTime(9999);
              return da.compareTo(db);
            });
            nearest = schedules.first.$1;
            nearestCond = schedules.first.$2;
          }
          final overdueCount = schedules
              .where((e) => e.$2 == InspectionCondition.overdue)
              .length;
          final recent = state.maintenanceFor(eq.id);
          final meter = eq is Vehicle
              ? '${fmt.format(eq.currentMileage)} km'
              : '${(eq as FarmMachine).currentHours.toStringAsFixed(1)} h';
          final typeLabel = eq is Vehicle
              ? eq.vehicleType.labelKo
              : (eq as FarmMachine).farmMachineType.labelKo;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: eq is Vehicle
                            ? const Color(0x1A1E5AA8)
                            : const Color(0x1A2E7D32),
                        child: Icon(
                          eq is Vehicle
                              ? Icons.directions_car
                              : Icons.agriculture,
                          color: eq is Vehicle
                              ? BrandColors.autoBlue
                              : BrandColors.agriGreen,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              eq.displayName,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '$typeLabel · $meter',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      if (overdueCount > 0)
                        Chip(
                          label: Text('초과 $overdueCount'),
                          backgroundColor: BrandColors.danger.withValues(
                            alpha: 0.12,
                          ),
                          labelStyle: const TextStyle(
                            color: BrandColors.danger,
                            fontSize: 12,
                          ),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                    ],
                  ),
                  if (nearest != null) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '가까운 일정: ${nearest.title}'
                            '${nearest.dueAt != null ? ' · ${dateFmt.format(nearest.dueAt!)}' : ''}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        if (nearestCond != null)
                          ConditionBadge(condition: nearestCond, dense: true),
                      ],
                    ),
                  ],
                  if (recent.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      '최근 정비: ${recent.first.title} · ${dateFmt.format(recent.first.performedAt)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: BrandColors.textSecondary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Semantics(
                        label: '계기 값 수정',
                        button: true,
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                MeterUpdateDialog.show(context, eq),
                            icon: const Icon(Icons.speed, size: 18),
                            label: Text(eq is Vehicle ? '주행거리' : '사용시간'),
                          ),
                        ),
                      ),
                      Semantics(
                        label: '정비 완료 등록',
                        button: true,
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () => CompleteMaintenanceDialog.show(
                              context,
                              equipmentId: eq.id,
                            ),
                            icon: const Icon(Icons.build, size: 18),
                            label: const Text('정비 완료'),
                          ),
                        ),
                      ),
                      Semantics(
                        label: '점검 체크리스트 열기',
                        button: true,
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              final checklists =
                                  state.contentCatalog.checklists;
                              if (checklists.isNotEmpty) {
                                context.go('/checklist/${checklists.first.id}');
                              } else {
                                context.go('/knowledge/safety-rules');
                              }
                            },
                            icon: const Icon(Icons.checklist, size: 18),
                            label: const Text('체크리스트'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        if (state.seasonRecommendations.isNotEmpty) ...[
          const SizedBox(height: 16),
          const SectionHeader(title: '계절·시기 추천', icon: Icons.wb_sunny_outlined),
          ...state.seasonRecommendations.map(
            (r) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(
                  r.domain == ContentDomain.farm
                      ? Icons.agriculture
                      : Icons.directions_car,
                  color: r.domain == ContentDomain.farm
                      ? BrandColors.agriGreen
                      : BrandColors.autoBlue,
                ),
                title: Text(r.title),
                subtitle: Text(r.description),
                isThreeLine: true,
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        SectionHeader(title: '빠른 이동'),
        ResponsiveGrid(
          minWidth: 140,
          children: [
            _QuickLink(
              label: '오늘 할 일',
              icon: Icons.today,
              color: BrandColors.safetyOrange,
              onTap: () => context.go('/today'),
            ),
            _QuickLink(
              label: '캘린더',
              icon: Icons.calendar_month,
              color: BrandColors.teal,
              onTap: () => context.go('/calendar'),
            ),
            _QuickLink(
              label: '점검주기',
              icon: Icons.rule_folder_outlined,
              color: BrandColors.autoBlue,
              onTap: () => context.go('/rules'),
            ),
            _QuickLink(
              label: '정비 이력',
              icon: Icons.history,
              color: BrandColors.deepNavy,
              onTap: () => context.go('/history'),
            ),
          ],
        ),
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
    return Semantics(
      label: label,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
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
      ),
    );
  }
}
