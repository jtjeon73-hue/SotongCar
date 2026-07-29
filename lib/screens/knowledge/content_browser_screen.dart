import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/enums.dart';
import '../../services/content_catalog.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/content_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';

/// 카테고리/태그/메뉴 ID로 ContentCatalog를 필터하는 범용 브라우저.
class ContentBrowserScreen extends StatelessWidget {
  const ContentBrowserScreen({
    super.key,
    required this.title,
    required this.menuId,
    this.domain,
    this.subtitle,
    this.accentColor,
  });

  final String title;
  final String menuId;
  final ContentDomain? domain;
  final String? subtitle;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final catalog = ContentCatalog.instance;
    final entries = _collect(catalog);
    final accent =
        accentColor ??
        (domain == ContentDomain.farm
            ? BrandColors.agriGreen
            : domain == ContentDomain.vehicle
            ? BrandColors.autoBlue
            : BrandColors.teal);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: title,
          subtitle: subtitle ?? '${entries.length}건',
          icon: Icons.article_outlined,
        ),
        SafetyBanner(dense: true),
        const SizedBox(height: 16),
        if (entries.isEmpty)
          EmptyState(
            message: '아직 등록된 콘텐츠가 없습니다.\n콘텐츠가 추가되면 여기에 표시됩니다.',
            icon: Icons.menu_book_outlined,
            actionLabel: '공통지식 홈으로',
            onAction: () => context.go('/common'),
          )
        else
          ...entries.map((e) {
            return ContentListTile(
              title: e.title,
              subtitle: e.subtitle,
              domain: e.domain,
              riskLevel: e.riskLevel,
              leading: CircleAvatar(
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Icon(e.icon, color: accent, size: 20),
              ),
              onTap: () => context.go(e.route),
            );
          }),
      ],
    );
  }

  List<_BrowseEntry> _collect(ContentCatalog catalog) {
    final needle = menuId.toLowerCase().replaceAll('-', '');
    final result = <_BrowseEntry>[];

    bool matches({
      String? category,
      List<String> tags = const [],
      String? title,
      String? id,
    }) {
      final hay = [
        menuId,
        needle,
        category ?? '',
        id ?? '',
        title ?? '',
        ...tags,
      ].map((s) => s.toLowerCase().replaceAll('-', '').replaceAll('_', ''));
      return hay.any(
        (h) => h.isNotEmpty && (h.contains(needle) || needle.contains(h)),
      );
    }

    bool domainOk(ContentDomain d) => domain == null || d == domain;

    // Special content types by menu id
    if (menuId == 'warnings' || menuId == 'lights') {
      for (final w in catalog.warningLights) {
        if (!domainOk(w.domain)) continue;
        result.add(
          _BrowseEntry(
            title: w.title,
            subtitle: w.description,
            domain: w.domain,
            riskLevel: w.riskLevel,
            route: '/warning/${w.id}',
            icon: Icons.warning_amber_outlined,
          ),
        );
      }
    }

    if (menuId == 'symptoms') {
      final symptoms = domain == ContentDomain.farm
          ? catalog.farmSymptoms
          : domain == ContentDomain.vehicle
          ? catalog.vehicleSymptoms
          : catalog.allSymptoms;
      for (final s in symptoms) {
        result.add(
          _BrowseEntry(
            title: s.title,
            subtitle: s.description,
            domain: s.domain,
            riskLevel: s.riskLevel,
            route: '/symptom/${s.id}',
            icon: Icons.healing_outlined,
          ),
        );
      }
    }

    if (menuId == 'consumables') {
      final list = domain == ContentDomain.farm
          ? catalog.farmConsumables
          : domain == ContentDomain.vehicle
          ? catalog.vehicleConsumables
          : catalog.allConsumables;
      for (final c in list) {
        result.add(
          _BrowseEntry(
            title: c.title,
            subtitle: c.description,
            domain: c.domain,
            riskLevel: c.riskLevel,
            route: '/article/${c.id}',
            icon: Icons.inventory_2_outlined,
          ),
        );
      }
    }

    if (menuId == 'mileage') {
      for (final m in catalog.mileageSchedules) {
        result.add(
          _BrowseEntry(
            title: m.title,
            subtitle: '${m.mileageKm} km · ${m.description}',
            domain: m.domain,
            riskLevel: m.riskLevel,
            route: '/article/${m.id}',
            icon: Icons.speed,
          ),
        );
      }
    }

    if (menuId == 'hours') {
      for (final h in catalog.hourSchedules) {
        result.add(
          _BrowseEntry(
            title: h.title,
            subtitle: '${h.hours} h · ${h.description}',
            domain: h.domain,
            riskLevel: h.riskLevel,
            route: '/article/${h.id}',
            icon: Icons.timer_outlined,
          ),
        );
      }
    }

    if (menuId == 'seasonal') {
      for (final s in catalog.seasonalGuides) {
        if (!domainOk(s.domain) && s.domain != ContentDomain.common) continue;
        result.add(
          _BrowseEntry(
            title: s.title,
            subtitle: '${s.season.labelKo} · ${s.description}',
            domain: s.domain,
            riskLevel: s.riskLevel,
            route: '/article/${s.id}',
            icon: Icons.wb_sunny_outlined,
          ),
        );
      }
    }

    if (menuId == 'tools' || menuId == 'measuring') {
      for (final t in catalog.tools) {
        if (menuId == 'measuring' &&
            !matches(title: t.title, tags: [t.purpose], id: t.id)) {
          // still include if generic measuring keywords
          final text = '${t.title}${t.purpose}${t.description}'.toLowerCase();
          if (!text.contains('측정') &&
              !text.contains('계측') &&
              !text.contains('게이지') &&
              !text.contains('measur')) {
            continue;
          }
        }
        result.add(
          _BrowseEntry(
            title: t.title,
            subtitle: t.description,
            domain: t.domain,
            riskLevel: t.riskLevel,
            route: '/article/${t.id}',
            icon: Icons.build_outlined,
          ),
        );
      }
    }

    if (menuId == 'safety' ||
        menuId == 'safety-rules' ||
        menuId == 'emergency') {
      for (final s in catalog.safetyGuides) {
        if (menuId == 'emergency' &&
            !matches(
              category: s.category,
              title: s.title,
              tags: s.warnings,
              id: s.id,
            )) {
          final text = '${s.title}${s.category}${s.description}'.toLowerCase();
          if (!text.contains('응급') &&
              !text.contains('비상') &&
              !text.contains('긴급')) {
            continue;
          }
        }
        if (!domainOk(s.domain) && s.domain != ContentDomain.common) continue;
        result.add(
          _BrowseEntry(
            title: s.title,
            subtitle: s.description,
            domain: s.domain,
            riskLevel: s.riskLevel,
            route: '/article/${s.id}',
            icon: Icons.health_and_safety_outlined,
          ),
        );
      }
    }

    if (menuId == 'pre-work' || menuId == 'post-work' || menuId == 'wash') {
      for (final c in catalog.checklists) {
        if (!domainOk(c.domain) && c.domain != ContentDomain.common) continue;
        if (!matches(category: c.checklistType, title: c.title, id: c.id)) {
          final text = '${c.title}${c.checklistType}${c.description}'
              .toLowerCase();
          final ok = switch (menuId) {
            'pre-work' => text.contains('전') || text.contains('pre'),
            'post-work' => text.contains('후') || text.contains('post'),
            'wash' => text.contains('세차') || text.contains('wash'),
            _ => true,
          };
          if (!ok) continue;
        }
        result.add(
          _BrowseEntry(
            title: c.title,
            subtitle: c.description,
            domain: c.domain,
            riskLevel: c.riskLevel,
            route: '/checklist/${c.id}',
            icon: Icons.checklist,
          ),
        );
      }
    }

    if (menuId == 'units' || menuId == 'sources') {
      for (final g in catalog.glossaryTerms) {
        result.add(
          _BrowseEntry(
            title: g.title,
            subtitle: g.description,
            domain: g.domain,
            riskLevel: g.riskLevel,
            route: '/article/${g.id}',
            icon: Icons.menu_book_outlined,
          ),
        );
      }
    }

    // Articles filtered by tag / category / menu id
    final articles = domain == ContentDomain.farm
        ? catalog.farmArticles
        : domain == ContentDomain.vehicle
        ? catalog.vehicleArticles
        : catalog.allArticles;

    for (final a in articles) {
      if (!matches(
        category: a.category,
        tags: a.tags,
        title: a.title,
        id: a.id,
      )) {
        continue;
      }
      // avoid duplicates if already added via special handlers for same id
      if (result.any((e) => e.route.endsWith('/${a.id}'))) continue;
      result.add(
        _BrowseEntry(
          title: a.title,
          subtitle: a.description,
          domain: a.domain,
          riskLevel: a.riskLevel,
          route: '/article/${a.id}',
          icon: Icons.article_outlined,
        ),
      );
    }

    // Fallback: if nothing matched for subsystem pages, show domain articles
    if (result.isEmpty && domain != null) {
      for (final a in articles.take(50)) {
        result.add(
          _BrowseEntry(
            title: a.title,
            subtitle: a.description,
            domain: a.domain,
            riskLevel: a.riskLevel,
            route: '/article/${a.id}',
            icon: Icons.article_outlined,
          ),
        );
      }
      for (final c in catalog.checklists.where((c) => domainOk(c.domain))) {
        result.add(
          _BrowseEntry(
            title: c.title,
            subtitle: c.description,
            domain: c.domain,
            riskLevel: c.riskLevel,
            route: '/checklist/${c.id}',
            icon: Icons.checklist,
          ),
        );
      }
    }

    return result;
  }
}

class _BrowseEntry {
  const _BrowseEntry({
    required this.title,
    required this.subtitle,
    required this.domain,
    required this.route,
    required this.icon,
    this.riskLevel,
  });

  final String title;
  final String subtitle;
  final ContentDomain domain;
  final RiskLevel? riskLevel;
  final String route;
  final IconData icon;
}
