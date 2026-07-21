import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../theme/brand_colors.dart';
import 'risk_badge.dart';

class ContentListTile extends StatelessWidget {
  const ContentListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.domain,
    this.riskLevel,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final ContentDomain? domain;
  final RiskLevel? riskLevel;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  Color get _domainColor => switch (domain) {
    ContentDomain.vehicle => BrandColors.autoBlue,
    ContentDomain.farm => BrandColors.agriGreen,
    ContentDomain.common || null => BrandColors.teal,
  };

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading:
            leading ??
            CircleAvatar(
              backgroundColor: _domainColor.withValues(alpha: 0.12),
              child: Icon(
                switch (domain) {
                  ContentDomain.vehicle => Icons.directions_car_outlined,
                  ContentDomain.farm => Icons.agriculture_outlined,
                  _ => Icons.article_outlined,
                },
                color: _domainColor,
                size: 20,
              ),
            ),
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: subtitle == null || subtitle!.isEmpty
            ? null
            : Text(subtitle!, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing:
            trailing ??
            (riskLevel != null
                ? RiskBadge(level: riskLevel!, compact: true)
                : const Icon(Icons.chevron_right)),
      ),
    );
  }
}
