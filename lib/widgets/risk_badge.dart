import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../theme/brand_colors.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({super.key, required this.level, this.compact = false});

  final RiskLevel level;
  final bool compact;

  Color get _color => switch (level) {
    RiskLevel.info => BrandColors.info,
    RiskLevel.low => BrandColors.success,
    RiskLevel.medium => BrandColors.warning,
    RiskLevel.high => BrandColors.danger,
    RiskLevel.critical => const Color(0xFF7B1FA2),
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 8,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _color.withValues(alpha: 0.4)),
      ),
      child: Text(
        level.labelKo,
        style: TextStyle(
          color: _color,
          fontSize: compact ? 10 : 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
