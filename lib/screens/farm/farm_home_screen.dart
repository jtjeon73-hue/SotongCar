import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../navigation/menu_items.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';

class FarmHomeScreen extends StatelessWidget {
  const FarmHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = AppMenus.farm.items.where((i) => i.id != 'farm-home');

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionHeader(
          title: '농기계 관리',
          subtitle: '기종·계통별 점검과 안전 가이드',
          icon: Icons.agriculture_outlined,
        ),
        const SafetyBanner(message: '농기계 작업 전 반드시 제조사 매뉴얼과 안전 수칙을 확인하세요.'),
        const SizedBox(height: 20),
        ResponsiveGrid(
          minWidth: 160,
          children: [
            for (final item in items)
              _DomainTile(
                title: item.title,
                icon: item.icon,
                color: BrandColors.agriGreen,
                onTap: () => context.go(item.route),
              ),
          ],
        ),
      ],
    );
  }
}

class _DomainTile extends StatelessWidget {
  const _DomainTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: BrandColors.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: BrandColors.divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
