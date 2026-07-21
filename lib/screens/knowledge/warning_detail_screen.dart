import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/content.dart';
import '../../services/content_catalog.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';

class WarningDetailScreen extends StatelessWidget {
  const WarningDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final w = ContentCatalog.instance.findByIdAs<WarningLight>(id);
    if (w == null) {
      return EmptyState(
        message: '경고등 정보를 찾을 수 없습니다.',
        actionLabel: '뒤로',
        onAction: () => context.pop(),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: w.title,
          subtitle: w.description,
          icon: Icons.warning_amber_outlined,
        ),
        RiskBadge(level: w.riskLevel),
        const SizedBox(height: 12),
        const SafetyBanner(
          message: '경고등이 켜지면 주행을 멈추고 매뉴얼을 확인하세요. 위험도가 높으면 즉시 정비소로 이동하세요.',
        ),
        const SizedBox(height: 20),
        if (w.colorHint != null) _section(context, '표시 색상', w.colorHint!),
        _section(context, '의미', w.meaning.isEmpty ? w.description : w.meaning),
        _section(
          context,
          '대응',
          w.action.isEmpty ? '제조사 매뉴얼을 확인하세요.' : w.action,
        ),
        if (w.safetyNotes != null) _section(context, '안전', w.safetyNotes!),
      ],
    );
  }

  Widget _section(BuildContext context, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(body),
        ],
      ),
    );
  }
}
