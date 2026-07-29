import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/common_knowledge/all_common_knowledge.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/section_header.dart';

class CommonKnowledgeCategoryScreen extends StatefulWidget {
  const CommonKnowledgeCategoryScreen({super.key, required this.categoryId});
  final String categoryId;

  @override
  State<CommonKnowledgeCategoryScreen> createState() =>
      _CommonKnowledgeCategoryScreenState();
}

class _CommonKnowledgeCategoryScreenState
    extends State<CommonKnowledgeCategoryScreen> {
  ContentFormat? _filterFormat;

  @override
  Widget build(BuildContext context) {
    final catId = CommonKnowledgeCategoryId.values.firstWhere(
      (e) => e.name == widget.categoryId,
      orElse: () => CommonKnowledgeCategoryId.history,
    );
    final category = commonKnowledgeCategories.firstWhere(
      (c) => c.id == catId,
      orElse: () => commonKnowledgeCategories.first,
    );

    List<CommonKnowledgeEntry> entries = [];
    try {
      entries = entriesForCategory(catId);
    } catch (_) {}

    final filtered = _filterFormat == null
        ? entries
        : entries.where((e) => e.format == _filterFormat).toList();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Breadcrumb
        _Breadcrumb(categoryTitle: category.title),
        const SizedBox(height: 20),

        SectionHeader(title: category.title, subtitle: category.description),
        const SizedBox(height: 16),

        // Filter chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _FilterChip(
              label: '전체',
              selected: _filterFormat == null,
              onTap: () => setState(() => _filterFormat = null),
            ),
            _FilterChip(
              label: '원리',
              selected: _filterFormat == ContentFormat.principle,
              onTap: () =>
                  setState(() => _filterFormat = ContentFormat.principle),
            ),
            _FilterChip(
              label: '비교',
              selected: _filterFormat == ContentFormat.comparison,
              onTap: () =>
                  setState(() => _filterFormat = ContentFormat.comparison),
            ),
            _FilterChip(
              label: '왜그럴까',
              selected: _filterFormat == ContentFormat.whyQuestion,
              onTap: () =>
                  setState(() => _filterFormat = ContentFormat.whyQuestion),
            ),
            _FilterChip(
              label: '오해와사실',
              selected: _filterFormat == ContentFormat.mythFact,
              onTap: () =>
                  setState(() => _filterFormat = ContentFormat.mythFact),
            ),
            _FilterChip(
              label: '타임라인',
              selected: _filterFormat == ContentFormat.timeline,
              onTap: () =>
                  setState(() => _filterFormat = ContentFormat.timeline),
            ),
          ],
        ),
        const SizedBox(height: 20),

        if (filtered.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Text('아직 등록된 글이 없습니다.'),
            ),
          )
        else
          ...filtered.map((entry) => _EntryCard(entry: entry)),
      ],
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.categoryTitle});
  final String categoryTitle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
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
          categoryTitle,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: BrandColors.textSecondary),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? BrandColors.teal : BrandColors.surfaceCard,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? BrandColors.teal : BrandColors.divider,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: selected ? BrandColors.white : BrandColors.textPrimary,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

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

class _EntryCard extends StatelessWidget {
  const _EntryCard({required this.entry});
  final CommonKnowledgeEntry entry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: BrandColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.go('/common/entry/${entry.slug}'),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: BrandColors.divider),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: BrandColors.teal.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              _formatLabel(entry.format),
                              style: const TextStyle(
                                fontSize: 11,
                                color: BrandColors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: BrandColors.deepNavy,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        entry.shortDescription,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: BrandColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: BrandColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
