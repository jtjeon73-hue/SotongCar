import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/content.dart';
import '../../models/enums.dart';
import '../../services/content_catalog.dart';
import '../../services/content_trust.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';
import '../../widgets/trust_diy_badges.dart';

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

    final showProminentSafety =
        s.riskLevel == RiskLevel.high || s.riskLevel == RiskLevel.critical;
    final neverDo = _neverDoNotes(s.safetyNotes);
    final trust = trustStatusFor(
      explicit: s.trustStatus,
      reviewedAt: s.reviewedAt,
    );
    final diy = s.diyLevel ?? diyLevelForRisk(s.riskLevel);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: s.title,
          subtitle: s.description,
          icon: Icons.healing_outlined,
        ),
        RiskBadge(level: s.riskLevel),
        const SizedBox(height: 8),
        TrustDiyBadges(
          trustStatus: trust,
          diyLevel: diy,
          manufacturerManualPriority: s.manufacturerManualPriority,
        ),
        if (s.manufacturerManualPriority) ...[
          const SizedBox(height: 12),
          const SafetyBanner(
            message:
                '제조사 사용설명서의 점검·정비 주기를 우선하세요. 본 내용은 일반 참고용입니다. 증상만으로 고장을 확정하지 마세요.',
          ),
        ],
        if (showProminentSafety) ...[
          const SizedBox(height: 12),
          SafetyBanner(
            message: s.riskLevel == RiskLevel.critical
                ? '위험: 즉시 작업을 중단하고 전문가·제조사 지침을 확인하세요.'
                : '주의: 안전 수칙을 반드시 지키고, 확신이 없으면 전문가에게 맡기세요.',
          ),
        ] else ...[
          const SizedBox(height: 12),
          const SafetyBanner(dense: true),
        ],
        if (s.canMoveToSafePlace != null) ...[
          const SizedBox(height: 12),
          _block(
            context,
            '안전한 장소로 이동',
            s.canMoveToSafePlace!
                ? '상황이 허락하면 안전한 장소로 이동한 뒤 점검하세요.'
                : '이동이 위험할 수 있습니다. 가능하면 정차·전원 차단 후 도움을 요청하세요.',
          ),
        ],
        const SizedBox(height: 16),
        if (s.symptoms.isNotEmpty) _list(context, '증상', s.symptoms),
        if (s.possibleCauses.isNotEmpty)
          _list(context, '가능한 원인 (확정이 아님)', s.possibleCauses),
        if (s.checks.isNotEmpty) _list(context, '사용자가 안전하게 확인할 항목', s.checks),
        if (s.expertChecks.isNotEmpty)
          _list(context, '전문가 점검 항목', s.expertChecks),
        if (s.tellShop.isNotEmpty) _list(context, '정비소에 전달할 정보', s.tellShop),
        if (s.whenToStop != null) _block(context, '즉시 중단해야 할 때', s.whenToStop!),
        if (neverDo.isNotEmpty) _list(context, '하지 말아야 할 것', neverDo),
        if (s.safetyNotes != null && neverDo.isEmpty)
          _block(context, '안전', s.safetyNotes!),
        if (s.safetyNotes != null && neverDo.isNotEmpty)
          _block(context, '안전 참고', s.safetyNotes!),
      ],
    );
  }

  /// safetyNotes에서 "금지/하지 말/절대" 문장을 분리.
  List<String> _neverDoNotes(String? notes) {
    if (notes == null || notes.trim().isEmpty) return const [];
    final parts = notes
        .split(RegExp(r'[\n;·•]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .where(
          (e) =>
              e.contains('금지') ||
              e.contains('하지 말') ||
              e.contains('절대') ||
              e.contains('말아야'),
        )
        .toList();
    return parts;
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
