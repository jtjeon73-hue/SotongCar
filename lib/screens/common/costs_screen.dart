import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';

class CostsScreen extends StatefulWidget {
  const CostsScreen({super.key});

  @override
  State<CostsScreen> createState() => _CostsScreenState();
}

class _CostsScreenState extends State<CostsScreen> {
  bool _yearly = false;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final expenses = state.expenseRecords;
    final money = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');
    final now = DateTime.now();

    final periodTotal = expenses
        .where(
          (e) => _yearly
              ? e.date.year == now.year
              : (e.date.year == now.year && e.date.month == now.month),
        )
        .fold<double>(0, (s, e) => s + e.amount);

    final allTotal = expenses.fold<double>(0, (s, e) => s + e.amount);

    final byMonth = <String, double>{};
    for (final e in expenses) {
      final key = DateFormat('yyyy.MM').format(e.date);
      byMonth[key] = (byMonth[key] ?? 0) + e.amount;
    }
    final months = byMonth.keys.toList()..sort((a, b) => b.compareTo(a));

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: '비용',
          subtitle: '정비 이력에서 집계된 비용',
          icon: Icons.payments_outlined,
        ),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('월간')),
            ButtonSegment(value: true, label: Text('연간')),
          ],
          selected: {_yearly},
          onSelectionChanged: (s) => setState(() => _yearly = s.first),
        ),
        const SizedBox(height: 16),
        ResponsiveGrid(
          minWidth: 180,
          children: [
            StatCard(
              label: _yearly ? '올해 합계' : '이번 달 합계',
              value: money.format(periodTotal),
              icon: Icons.calendar_today,
              accent: BrandColors.teal,
            ),
            StatCard(
              label: '전체 합계',
              value: money.format(allTotal),
              icon: Icons.account_balance_wallet_outlined,
              accent: BrandColors.autoBlue,
            ),
            StatCard(
              label: '기록 수',
              value: '${expenses.length}',
              icon: Icons.receipt_long,
              accent: BrandColors.agriGreen,
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionHeader(title: '월별 합계'),
        if (months.isEmpty)
          const EmptyState(message: '비용 기록이 없습니다. 정비 이력에 비용을 입력하세요.')
        else
          ...months.take(24).map((key) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.bar_chart, color: BrandColors.teal),
                title: Text(key),
                trailing: Text(
                  money.format(byMonth[key]),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            );
          }),
        const SizedBox(height: 20),
        const SectionHeader(title: '최근 비용'),
        if (expenses.isEmpty)
          const SizedBox.shrink()
        else
          ...([...expenses]..sort((a, b) => b.date.compareTo(a.date)))
              .take(15)
              .map(
                (e) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(e.title),
                    subtitle: Text(DateFormat('yyyy.MM.dd').format(e.date)),
                    trailing: Text(money.format(e.amount)),
                  ),
                ),
              ),
      ],
    );
  }
}
