import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../data/common_knowledge/all_common_knowledge.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/safety_banner.dart';

String _formatLabel(ContentFormat format) {
  switch (format) {
    case ContentFormat.article:
      return '기사';
    case ContentFormat.timeline:
      return '타임라인';
    case ContentFormat.whyQuestion:
      return '왜그럴까';
    case ContentFormat.mythFact:
      return '오해와사실';
    case ContentFormat.comparison:
      return '비교';
    case ContentFormat.principle:
      return '원리';
    case ContentFormat.machineGuide:
      return '기계가이드';
    case ContentFormat.futureTech:
      return '미래기술';
    case ContentFormat.learningTrail:
      return '탐색경로';
  }
}

class CommonKnowledgeDetailScreen extends StatelessWidget {
  const CommonKnowledgeDetailScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context) {
    CommonKnowledgeEntry? entry;
    try {
      entry = entryBySlug(slug);
    } catch (_) {}

    if (entry == null) {
      return const Center(child: Text('글을 찾을 수 없습니다.'));
    }

    final category = commonKnowledgeCategories.firstWhere(
      (c) => c.id == entry!.categoryId,
      orElse: () => commonKnowledgeCategories.first,
    );

    List<CommonKnowledgeEntry> categoryEntries = [];
    try {
      categoryEntries = entriesForCategory(entry.categoryId);
    } catch (_) {}
    final currentIndex = categoryEntries.indexWhere((e) => e.id == entry!.id);
    final prevEntry = currentIndex > 0
        ? categoryEntries[currentIndex - 1]
        : null;
    final nextEntry =
        currentIndex >= 0 && currentIndex < categoryEntries.length - 1
        ? categoryEntries[currentIndex + 1]
        : null;

    List<CommonKnowledgeEntry> relatedEntries = [];
    try {
      relatedEntries = entry.relatedIds
          .map((id) {
            try {
              return entryById(id);
            } catch (_) {
              return null;
            }
          })
          .whereType<CommonKnowledgeEntry>()
          .take(4)
          .toList();
    } catch (_) {}

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Breadcrumb
        _Breadcrumb(
          categoryTitle: category.title,
          entryTitle: entry.title,
          categoryId: entry.categoryId.name,
        ),
        const SizedBox(height: 20),

        // Format badge
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: BrandColors.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _formatLabel(entry.format),
                style: const TextStyle(
                  fontSize: 12,
                  color: BrandColors.teal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Title
        SelectableText(
          entry.title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: BrandColors.deepNavy,
          ),
        ),
        const SizedBox(height: 8),
        SelectableText(
          entry.shortDescription,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: BrandColors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),

        // Safety warning
        if (entry.safetyWarning != null) ...[
          SafetyBanner(message: entry.safetyWarning!),
          const SizedBox(height: 20),
        ],

        // Sections
        for (final section in entry.sections) ...[
          _SectionWidget(section: section),
          const SizedBox(height: 16),
        ],

        // Examples
        if (entry.examples.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            '예시',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: BrandColors.deepNavy,
            ),
          ),
          const SizedBox(height: 8),
          for (final ex in entry.examples)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontSize: 16)),
                  Expanded(child: SelectableText(ex)),
                ],
              ),
            ),
          const SizedBox(height: 16),
        ],

        // Cautions
        if (entry.cautions.isNotEmpty) ...[
          Text(
            '주의사항',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: BrandColors.safetyOrange,
            ),
          ),
          const SizedBox(height: 8),
          for (final c in entry.cautions)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber,
                    size: 16,
                    color: BrandColors.safetyOrange,
                  ),
                  const SizedBox(width: 6),
                  Expanded(child: SelectableText(c)),
                ],
              ),
            ),
          const SizedBox(height: 16),
        ],

        // Key takeaway
        if (entry.keyTakeaway != null) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: BrandColors.teal.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: BrandColors.teal.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      size: 18,
                      color: BrandColors.teal,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '핵심 요약',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: BrandColors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SelectableText(
                  entry.keyTakeaway!,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],

        // Source note & reviewed
        if (entry.sourceNote != null || entry.reviewedAt != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (entry.sourceNote != null)
                  SelectableText(
                    '출처: ${entry.sourceNote}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: BrandColors.textSecondary,
                    ),
                  ),
                if (entry.reviewedAt != null)
                  Text(
                    '검토일: ${DateFormat('yyyy.MM.dd').format(entry.reviewedAt!)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: BrandColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),

        // Related entries
        if (relatedEntries.isNotEmpty) ...[
          const Divider(height: 32),
          Text(
            '관련 글',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final rel in relatedEntries)
                SizedBox(
                  width: 240,
                  child: Material(
                    color: BrandColors.surfaceCard,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => context.go('/common/entry/${rel.slug}'),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: BrandColors.divider),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rel.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              rel.shortDescription,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: BrandColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
        ],

        // Prev/Next navigation
        Row(
          children: [
            if (prevEntry != null)
              Expanded(
                child: _NavButton(
                  label: '이전: ${prevEntry.title}',
                  icon: Icons.arrow_back,
                  onTap: () => context.go('/common/entry/${prevEntry.slug}'),
                  alignment: CrossAxisAlignment.start,
                ),
              )
            else
              const Spacer(),
            const SizedBox(width: 12),
            if (nextEntry != null)
              Expanded(
                child: _NavButton(
                  label: '다음: ${nextEntry.title}',
                  icon: Icons.arrow_forward,
                  onTap: () => context.go('/common/entry/${nextEntry.slug}'),
                  alignment: CrossAxisAlignment.end,
                ),
              )
            else
              const Spacer(),
          ],
        ),
        const SizedBox(height: 16),

        // Back to category
        Center(
          child: TextButton.icon(
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/common/${entry!.categoryId.name}');
              }
            },
            icon: const Icon(Icons.arrow_back),
            label: Text('${category.shortTitle} 목록으로'),
          ),
        ),
      ],
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({
    required this.categoryTitle,
    required this.entryTitle,
    required this.categoryId,
  });
  final String categoryTitle;
  final String entryTitle;
  final String categoryId;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        InkWell(
          onTap: () => context.go('/common'),
          child: Text(
            '공통지식 홈',
            style: style?.copyWith(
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
        InkWell(
          onTap: () => context.go('/common/$categoryId'),
          child: Text(
            categoryTitle,
            style: style?.copyWith(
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
          entryTitle,
          style: style?.copyWith(color: BrandColors.textSecondary),
        ),
      ],
    );
  }
}

class _SectionWidget extends StatelessWidget {
  const _SectionWidget({required this.section, this.depth = 0});
  final ContentSection section;
  final int depth;

  @override
  Widget build(BuildContext context) {
    final titleStyle = depth == 0
        ? Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)
        : Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (section.title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(section.title, style: titleStyle),
          ),
        if (section.body.isNotEmpty)
          SelectableText(
            section.body,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.7),
          ),
        for (final sub in section.subsections)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 12),
            child: _SectionWidget(section: sub, depth: depth + 1),
          ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.alignment,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BrandColors.surfaceCard,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: BrandColors.divider),
          ),
          child: Column(
            crossAxisAlignment: alignment,
            children: [
              Icon(icon, size: 18, color: BrandColors.teal),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: BrandColors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
