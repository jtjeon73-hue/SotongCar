import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/common_knowledge/all_common_knowledge.dart';
import '../../theme/brand_colors.dart';

class LearningTrailScreen extends StatelessWidget {
  const LearningTrailScreen({super.key, required this.trailId});
  final String trailId;

  @override
  Widget build(BuildContext context) {
    LearningTrail? trail;
    try {
      trail = ckLearningTrails.firstWhere((t) => t.id == trailId);
    } catch (_) {}

    if (trail == null) {
      return const Center(child: Text('탐색경로를 찾을 수 없습니다.'));
    }

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Breadcrumb
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            InkWell(
              onTap: () => context.go('/common'),
              child: Text(
                '공통지식 홈',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: BrandColors.teal,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Icon(
                Icons.chevron_right,
                size: 16,
                color: BrandColors.textSecondary,
              ),
            ),
            Text(
              trail.title,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: BrandColors.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Title
        Text(
          trail.title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: BrandColors.deepNavy,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          trail.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: BrandColors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '총 ${trail.steps.length}단계',
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: BrandColors.teal),
        ),
        const SizedBox(height: 24),

        // Progress bar (visual only)
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: 0,
            backgroundColor: BrandColors.divider,
            color: BrandColors.teal,
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 24),

        // Steps
        for (var i = 0; i < trail.steps.length; i++) ...[
          _StepCard(step: trail.steps[i], index: i),
          if (i < trail.steps.length - 1)
            Center(
              child: Container(
                width: 2,
                height: 24,
                color: BrandColors.divider,
              ),
            ),
        ],
        const SizedBox(height: 24),

        Center(
          child: TextButton.icon(
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/common');
              }
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('공통지식 홈으로'),
          ),
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.step, required this.index});
  final LearningTrailStep step;
  final int index;

  @override
  Widget build(BuildContext context) {
    CommonKnowledgeEntry? targetEntry;
    try {
      targetEntry = entryById(step.targetId);
    } catch (_) {}

    return Material(
      color: BrandColors.surfaceCard,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: targetEntry != null
            ? () => context.go('/common/entry/${targetEntry!.slug}')
            : null,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: BrandColors.divider),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: BrandColors.teal.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: BrandColors.teal,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (step.description != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        step.description!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: BrandColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (targetEntry != null)
                const Icon(
                  Icons.chevron_right,
                  color: BrandColors.textSecondary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
