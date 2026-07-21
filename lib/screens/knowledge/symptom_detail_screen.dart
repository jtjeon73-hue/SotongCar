import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/content.dart';
import '../../services/content_catalog.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';

class SymptomDetailScreen extends StatelessWidget {
  const SymptomDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final s = ContentCatalog.instance.findByIdAs<SymptomGuide>(id);
    if (s == null) {
      return EmptyState(
        message: '증상 가이드를 찾을 수 없습니다.',
        actionLabel: '뒤로',
        onAction: () => context.pop(),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: s.title,
          subtitle: s.description,
          icon: Icons.healing_outlined,
        ),
        RiskBadge(level: s.riskLevel),
        const SizedBox(height: 12),
        const SafetyBanner(dense: true),
        const SizedBox(height: 16),
        if (s.symptoms.isNotEmpty) _list(context, '증상', s.symptoms),
        if (s.possibleCauses.isNotEmpty)
          _list(context, '가능한 원인', s.possibleCauses),
        if (s.checks.isNotEmpty) _list(context, '확인 사항', s.checks),
        if (s.whenToStop != null) _block(context, '즉시 중단해야 할 때', s.whenToStop!),
        if (s.safetyNotes != null) _block(context, '안전', s.safetyNotes!),
      ],
    );
  }

  Widget _block(BuildContext context, String title, String body) {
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

  Widget _list(BuildContext context, String title, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('· '),
                  Expanded(child: Text(e)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
