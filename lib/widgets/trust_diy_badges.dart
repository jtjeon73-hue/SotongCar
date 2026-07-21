import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../theme/brand_colors.dart';

/// TrustStatus / DiyLevel 칩 배지.
class TrustStatusChip extends StatelessWidget {
  const TrustStatusChip({
    super.key,
    this.status = TrustStatus.generalReference,
  });

  final TrustStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      TrustStatus.reviewed => BrandColors.success,
      TrustStatus.generalReference => BrandColors.textSecondary,
      TrustStatus.manufacturerConfirmNeeded => BrandColors.warning,
      TrustStatus.needsLatestCheck => BrandColors.autoBlue,
    };
    return Chip(
      avatar: Icon(Icons.verified_outlined, size: 16, color: color),
      label: Text(status.labelKo),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      backgroundColor: color.withValues(alpha: 0.08),
      labelStyle: TextStyle(color: color, fontSize: 12),
    );
  }
}

class DiyLevelChip extends StatelessWidget {
  const DiyLevelChip({super.key, required this.level});

  final DiyLevel level;

  @override
  Widget build(BuildContext context) {
    final color = switch (level) {
      DiyLevel.visualCheck => BrandColors.success,
      DiyLevel.basicInspection => BrandColors.teal,
      DiyLevel.toolsRequired => BrandColors.autoBlue,
      DiyLevel.professionalRecommended => BrandColors.warning,
      DiyLevel.diyProhibited => BrandColors.danger,
    };
    return Chip(
      avatar: Icon(Icons.build_circle_outlined, size: 16, color: color),
      label: Text(level.labelKo),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      backgroundColor: color.withValues(alpha: 0.08),
      labelStyle: TextStyle(color: color, fontSize: 12),
    );
  }
}

/// Trust + DIY를 한 줄에 표시.
class TrustDiyBadges extends StatelessWidget {
  const TrustDiyBadges({
    super.key,
    this.trustStatus = TrustStatus.generalReference,
    this.diyLevel,
    this.manufacturerManualPriority,
  });

  final TrustStatus trustStatus;
  final DiyLevel? diyLevel;
  final bool? manufacturerManualPriority;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      children: [
        TrustStatusChip(status: trustStatus),
        if (manufacturerManualPriority == true)
          Chip(
            avatar: const Icon(
              Icons.menu_book_outlined,
              size: 16,
              color: BrandColors.autoBlue,
            ),
            label: const Text('사용설명서 우선'),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            side: BorderSide(
              color: BrandColors.autoBlue.withValues(alpha: 0.4),
            ),
            backgroundColor: BrandColors.autoBlue.withValues(alpha: 0.08),
            labelStyle: const TextStyle(
              color: BrandColors.autoBlue,
              fontSize: 12,
            ),
          ),
        if (diyLevel != null) DiyLevelChip(level: diyLevel!),
      ],
    );
  }
}
