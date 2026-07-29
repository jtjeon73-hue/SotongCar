import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/common_knowledge/all_common_knowledge.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/section_header.dart';

IconData _mapIcon(String iconStr) {
  switch (iconStr) {
    case 'history_edu':
      return Icons.history_edu;
    case 'settings':
      return Icons.settings;
    case 'bolt':
      return Icons.bolt;
    case 'sync':
      return Icons.sync_alt;
    case 'directions_car':
      return Icons.directions_car;
    case 'electrical_services':
      return Icons.electrical_services;
    case 'tune':
      return Icons.tune;
    case 'health_and_safety':
      return Icons.health_and_safety;
    case 'build':
      return Icons.build;
    case 'troubleshoot':
      return Icons.troubleshoot;
    case 'agriculture':
      return Icons.agriculture;
    case 'rocket_launch':
      return Icons.rocket_launch;
    default:
      return Icons.article;
  }
}

class CommonKnowledgeHomeScreen extends StatelessWidget {
  const CommonKnowledgeHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final crossCount = width >= 1100 ? 3 : (width >= 700 ? 2 : 1);
    final categories = commonKnowledgeCategories;

    List<LearningTrail> trails = [];
    List<CommonKnowledgeEntry> whyEntries = [];
    List<CommonKnowledgeEntry> mythEntries = [];
    try {
      trails = ckLearningTrails.take(4).toList();
      whyEntries = allCommonKnowledgeEntries
          .where((e) => e.format == ContentFormat.whyQuestion)
          .take(6)
          .toList();
      mythEntries = allCommonKnowledgeEntries
          .where((e) => e.format == ContentFormat.mythFact)
          .take(4)
          .toList();
    } catch (_) {}

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Hero
        _HeroSection(),
        const SizedBox(height: 32),

        // Categories
        const SectionHeader(
          title: '분야별 탐색',
          subtitle: '12가지 분야에서 기계·자동차의 원리와 지식을 배워보세요.',
          icon: Icons.category_outlined,
        ),
        const SizedBox(height: 12),
        _CategoryGrid(categories: categories, crossCount: crossCount),
        const SizedBox(height: 40),

        // Learning Trails
        if (trails.isNotEmpty) ...[
          const SectionHeader(
            title: '추천 탐색경로',
            subtitle: '단계별로 따라가며 체계적으로 학습하세요.',
            icon: Icons.route_outlined,
          ),
          const SizedBox(height: 12),
          _TrailCards(trails: trails, crossCount: crossCount > 2 ? 2 : 1),
          const SizedBox(height: 40),
        ],

        // Why questions
        if (whyEntries.isNotEmpty) ...[
          const SectionHeader(
            title: '왜 그럴까?',
            subtitle: '기계에 대한 궁금증을 풀어봅니다.',
            icon: Icons.help_outline,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in whyEntries)
                ActionChip(
                  label: Text(entry.title),
                  avatar: const Icon(Icons.help_outline, size: 18),
                  onPressed: () => context.go('/common/entry/${entry.slug}'),
                ),
            ],
          ),
          const SizedBox(height: 40),
        ],

        // Myth fact
        if (mythEntries.isNotEmpty) ...[
          const SectionHeader(
            title: '오해와 사실',
            subtitle: '흔한 오해를 바로잡아 드립니다.',
            icon: Icons.fact_check_outlined,
          ),
          const SizedBox(height: 12),
          _MythFactCards(entries: mythEntries, crossCount: crossCount),
        ],
      ],
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            BrandColors.teal.withValues(alpha: 0.08),
            BrandColors.autoBlue.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: BrandColors.teal.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_stories, size: 32, color: BrandColors.teal),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '자동차·기계 공통지식',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: BrandColors.deepNavy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '자동차·농기계·일반기계의 역사, 원리, 기술발전, 안전, 관리지식을\n'
            '연결해서 살펴봅니다. 누구나 쉽게 이해할 수 있도록 풀어 썼습니다.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: BrandColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({required this.categories, required this.crossCount});
  final List<CommonKnowledgeCategory> categories;
  final int crossCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: crossCount == 1 ? 3.2 : 2.4,
      ),
      itemBuilder: (context, i) {
        final cat = categories[i];
        int entryCount = 0;
        try {
          entryCount = entriesForCategory(cat.id).length;
        } catch (_) {}
        return _CategoryCard(category: cat, entryCount: entryCount);
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.entryCount});
  final CommonKnowledgeCategory category;
  final int entryCount;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BrandColors.surfaceCard,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go('/common/${category.id.name}'),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: BrandColors.divider),
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 48,
                decoration: BoxDecoration(
                  color: BrandColors.teal,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: BrandColors.teal.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _mapIcon(category.icon),
                  color: BrandColors.teal,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      category.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: BrandColors.deepNavy,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: BrandColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (entryCount > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '$entryCount개 글',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: BrandColors.teal),
                        ),
                      ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: BrandColors.textSecondary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrailCards extends StatelessWidget {
  const _TrailCards({required this.trails, required this.crossCount});
  final List<LearningTrail> trails;
  final int crossCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: trails.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: crossCount == 1 ? 3.5 : 2.8,
      ),
      itemBuilder: (context, i) {
        final trail = trails[i];
        return Material(
          color: BrandColors.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => context.go('/common/trail/${trail.id}'),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: BrandColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.route,
                        size: 18,
                        color: BrandColors.teal,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          trail.title,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    trail.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: BrandColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${trail.steps.length}단계',
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: BrandColors.teal),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MythFactCards extends StatelessWidget {
  const _MythFactCards({required this.entries, required this.crossCount});
  final List<CommonKnowledgeEntry> entries;
  final int crossCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: entries.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossCount > 2 ? 2 : crossCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: crossCount == 1 ? 3.5 : 2.8,
      ),
      itemBuilder: (context, i) {
        final entry = entries[i];
        return Material(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.fact_check,
                        size: 18,
                        color: BrandColors.safetyOrange,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          entry.title,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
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
          ),
        );
      },
    );
  }
}
