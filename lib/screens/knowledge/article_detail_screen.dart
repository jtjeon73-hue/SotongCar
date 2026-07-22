import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../data/vehicle/vehicle_core10.dart';
import '../../models/content.dart';
import '../../models/enums.dart';
import '../../services/content_catalog.dart';
import '../../services/content_trust.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';
import '../../widgets/trust_diy_badges.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key, required this.id});

  final String id;

  static const _core10Order = [
    'va-030',
    'va-001',
    'va-010',
    'va-005',
    'va-019',
    'va-004',
    'va-033',
    'va-029',
    'va-024',
    'va-021',
  ];

  @override
  Widget build(BuildContext context) {
    final item = ContentCatalog.instance.findById(id);
    if (item == null) {
      return EmptyState(
        message: '콘텐츠를 찾을 수 없습니다. ($id)',
        actionLabel: '뒤로',
        onAction: () => context.pop(),
      );
    }

    final risk = _riskOf(item);
    final manualPriority = _manualPriorityOf(item);
    final showProminentSafety =
        risk == RiskLevel.high || risk == RiskLevel.critical;
    final trust = _trustOf(item);
    final diy = _diyOf(item, risk);

    return ListView(
      key: const PageStorageKey('article-detail-scroll'),
      padding: const EdgeInsets.all(20),
      children: [
        ..._header(context, item),
        const SizedBox(height: 8),
        TrustDiyBadges(
          trustStatus: trust,
          diyLevel: diy,
          manufacturerManualPriority: manualPriority,
        ),
        if (manualPriority) ...[
          const SizedBox(height: 12),
          const SafetyBanner(
            message: '제조사 사용설명서의 점검·정비 주기를 우선하세요. 본 내용은 일반 참고용입니다.',
          ),
        ],
        if (showProminentSafety) ...[
          const SizedBox(height: 12),
          SafetyBanner(
            message: risk == RiskLevel.critical
                ? '위험: 즉시 작업을 중단하고 전문가·제조사 지침을 확인하세요.'
                : '주의: 안전 수칙을 반드시 지키고, 확신이 없으면 전문가에게 맡기세요.',
          ),
        ] else ...[
          const SizedBox(height: 12),
          const SafetyBanner(dense: true),
        ],
        const SizedBox(height: 20),
        ..._body(context, item),
        if (item is KnowledgeArticle) ..._articleNav(context, item),
      ],
    );
  }

  TrustStatus _trustOf(Object item) {
    if (item is KnowledgeArticle) {
      return trustStatusFor(
        explicit: item.trustStatus,
        reviewedAt: item.reviewedAt,
      );
    }
    return TrustStatus.generalReference;
  }

  DiyLevel _diyOf(Object item, RiskLevel? risk) {
    if (item is KnowledgeArticle && item.diyLevel != null) {
      return item.diyLevel!;
    }
    return diyLevelForRisk(risk);
  }

  List<Widget> _header(BuildContext context, Object item) {
    final title = _titleOf(item);
    final desc = _descOf(item);
    final risk = _riskOf(item);
    return [
      SectionHeader(title: title, subtitle: desc),
      if (risk != null)
        Align(
          alignment: Alignment.centerLeft,
          child: RiskBadge(level: risk),
        ),
    ];
  }

  List<Widget> _body(BuildContext context, Object item) {
    final widgets = <Widget>[];

    if (item is KnowledgeArticle) {
      if (item.safetyNotes != null && item.safetyNotes!.isNotEmpty) {
        widgets.add(
          Semantics(
            label: '경고 및 안전',
            child: _block(context, '안전 참고', item.safetyNotes!),
          ),
        );
      }
      final text = item.body.isEmpty ? item.description : item.body;
      widgets.addAll(_sectionedBody(context, text));
      if (item.tags.isNotEmpty) {
        widgets.add(
          Wrap(
            spacing: 6,
            children: item.tags.map((t) => Chip(label: Text(t))).toList(),
          ),
        );
      }
      final sources = item.resolvedSources;
      if (sources.isNotEmpty) {
        widgets.add(_sources(context, sources));
      }
    } else if (item is Consumable) {
      widgets.add(_block(context, '설명', item.description));
      final intervals = <String>[
        if (item.intervalKm != null) '${item.intervalKm} km',
        if (item.intervalHours != null) '${item.intervalHours} h',
        if (item.intervalMonths != null) '${item.intervalMonths}개월',
      ];
      if (intervals.isNotEmpty) {
        widgets.add(_block(context, '권장 주기', intervals.join(' / ')));
      }
      if (item.safetyNotes != null) {
        widgets.add(_block(context, '안전', item.safetyNotes!));
      }
    } else if (item is ToolGuide) {
      widgets.add(
        _block(
          context,
          '용도',
          item.purpose.isEmpty ? item.description : item.purpose,
        ),
      );
      if (item.beforeUse.isNotEmpty) {
        widgets.add(_listBlock(context, '사용 전', item.beforeUse));
      }
      if (item.usage.isNotEmpty) {
        widgets.add(_listBlock(context, '사용법', item.usage));
      }
      if (item.misuse.isNotEmpty) {
        widgets.add(_listBlock(context, '주의 (오용)', item.misuse));
      }
      if (item.safety.isNotEmpty) {
        widgets.add(_listBlock(context, '안전', item.safety));
      }
    } else if (item is SafetyGuide) {
      widgets.add(_block(context, '설명', item.description));
      if (item.steps.isNotEmpty) {
        widgets.add(_listBlock(context, '절차', item.steps));
      }
      if (item.warnings.isNotEmpty) {
        widgets.add(_listBlock(context, '경고', item.warnings));
      }
    } else if (item is GlossaryTerm) {
      widgets.add(_block(context, '설명', item.description));
      if (item.koreanName != null || item.englishName != null) {
        widgets.add(
          _block(
            context,
            '명칭',
            [
              if (item.koreanName != null) 'KR: ${item.koreanName}',
              if (item.englishName != null) 'EN: ${item.englishName}',
              if (item.abbreviation != null) '약어: ${item.abbreviation}',
            ].join('\n'),
          ),
        );
      }
    } else if (item is MileageSchedule) {
      widgets.add(_block(context, '설명', item.description));
      widgets.add(_block(context, '기준 거리', '${item.mileageKm} km'));
      if (item.items.isNotEmpty) {
        widgets.add(_listBlock(context, '점검 항목', item.items));
      }
    } else if (item is HourSchedule) {
      widgets.add(_block(context, '설명', item.description));
      widgets.add(_block(context, '기준 시간', '${item.hours} h'));
      if (item.items.isNotEmpty) {
        widgets.add(_listBlock(context, '점검 항목', item.items));
      }
    } else if (item is SeasonalGuide) {
      widgets.add(_block(context, '설명', item.description));
      widgets.add(_block(context, '시기', item.season.labelKo));
      if (item.items.isNotEmpty) {
        widgets.add(_listBlock(context, '점검 항목', item.items));
      }
    } else {
      widgets.add(_block(context, '내용', item.toString()));
    }

    return widgets;
  }

  List<Widget> _sectionedBody(BuildContext context, String text) {
    final lines = text.replaceAll('\r\n', '\n').split('\n');
    final sections = <({String title, StringBuffer body})>[];
    String current = '본문';
    var buf = StringBuffer();
    for (final raw in lines) {
      final line = raw.trimRight();
      if (line.startsWith('## ')) {
        if (buf.isNotEmpty || sections.isEmpty) {
          sections.add((title: current, body: buf));
        }
        current = line.substring(3).trim();
        buf = StringBuffer();
      } else {
        if (buf.isNotEmpty) buf.writeln();
        buf.write(line);
      }
    }
    sections.add((title: current, body: buf));
    return [
      for (final s in sections)
        if (s.body.toString().trim().isNotEmpty)
          Semantics(
            label: '섹션 ${s.title}',
            child: _block(context, s.title, s.body.toString().trim()),
          ),
    ];
  }

  List<Widget> _articleNav(BuildContext context, KnowledgeArticle item) {
    final idx = _core10Order.indexOf(item.id);
    final prevId = idx > 0 ? _core10Order[idx - 1] : null;
    final nextId = idx >= 0 && idx < _core10Order.length - 1
        ? _core10Order[idx + 1]
        : null;
    final related = <String>[
      for (final rid in item.relatedIds)
        if (ContentCatalog.instance.findById(rid) != null) rid,
    ];

    return [
      const SizedBox(height: 8),
      if (prevId != null || nextId != null)
        Semantics(
          label: '이전 다음 콘텐츠',
          child: Row(
            children: [
              if (prevId != null)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.go('/article/$prevId'),
                    icon: const Icon(Icons.chevron_left),
                    label: Text('이전', overflow: TextOverflow.ellipsis),
                  ),
                )
              else
                const Spacer(),
              const SizedBox(width: 8),
              if (nextId != null)
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: () => context.go('/article/$nextId'),
                    icon: const Icon(Icons.chevron_right),
                    label: const Text('다음', overflow: TextOverflow.ellipsis),
                  ),
                )
              else
                const Spacer(),
            ],
          ),
        ),
      if (related.isNotEmpty) ...[
        const SizedBox(height: 16),
        Text('연관 콘텐츠', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final rid in related)
              ActionChip(
                label: Text(_titleForId(rid), overflow: TextOverflow.ellipsis),
                onPressed: () => context.go('/article/$rid'),
              ),
          ],
        ),
      ],
      const SizedBox(height: 16),
      Semantics(
        label: '뒤로 가기',
        button: true,
        child: TextButton.icon(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/vehicle/engine');
            }
          },
          icon: const Icon(Icons.arrow_back),
          label: const Text('뒤로'),
        ),
      ),
      const SizedBox(height: 24),
    ];
  }

  String _titleForId(String rid) {
    final found = ContentCatalog.instance.findById(rid);
    if (found is KnowledgeArticle) return found.title;
    final core = vehicleCore10ById[rid];
    return core?.title ?? rid;
  }

  Widget _block(BuildContext context, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: BrandColors.autoBlue.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(6),
              border: Border(
                left: BorderSide(color: BrandColors.autoBlue, width: 3),
              ),
            ),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: BrandColors.deepNavy,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SelectableText(
            body,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _listBlock(BuildContext context, String title, List<String> items) {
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
                  Expanded(child: SelectableText(e)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sources(BuildContext context, List<SourceReference> sources) {
    return Semantics(
      label: '공식 출처',
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16, top: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('공식 출처', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (var i = 0; i < sources.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _sourceCard(context, sources[i]),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sourceCard(BuildContext context, SourceReference source) {
    final date = source.reviewedAt != null
        ? DateFormat('yyyy.MM.dd').format(source.reviewedAt!)
        : null;
    final statusColor = switch (source.verificationStatus) {
      SourceVerificationStatus.verified => BrandColors.success,
      SourceVerificationStatus.needsReview => BrandColors.warning,
      SourceVerificationStatus.generalReference => BrandColors.textSecondary,
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: BrandColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: BrandColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Chip(
                label: Text(
                  source.verificationStatus.labelKo,
                  style: TextStyle(color: statusColor, fontSize: 12),
                ),
                visualDensity: VisualDensity.compact,
                side: BorderSide(color: statusColor.withValues(alpha: 0.4)),
              ),
              Text(
                source.title,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          if (source.publisher != null) ...[
            const SizedBox(height: 6),
            SelectableText(
              '기관/문서: ${source.publisher}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (source.supportsContent != null) ...[
            const SizedBox(height: 4),
            SelectableText(
              '뒷받침 내용: ${source.supportsContent}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (source.url != null) ...[
            const SizedBox(height: 4),
            SelectableText(
              source.url!,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: BrandColors.autoBlue),
            ),
          ],
          if (date != null) ...[
            const SizedBox(height: 4),
            Text('확인일: $date', style: Theme.of(context).textTheme.bodySmall),
          ],
          if (source.notes != null) ...[
            const SizedBox(height: 4),
            SelectableText(
              source.notes!,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: BrandColors.textSecondary),
            ),
          ],
        ],
      ),
    );
  }

  String _titleOf(Object item) {
    if (item is KnowledgeArticle) return item.title;
    if (item is Consumable) return item.title;
    if (item is ToolGuide) return item.title;
    if (item is SafetyGuide) return item.title;
    if (item is GlossaryTerm) return item.title;
    if (item is MileageSchedule) return item.title;
    if (item is HourSchedule) return item.title;
    if (item is SeasonalGuide) return item.title;
    return '상세';
  }

  String _descOf(Object item) {
    if (item is KnowledgeArticle) return item.description;
    if (item is Consumable) return item.description;
    if (item is ToolGuide) return item.description;
    if (item is SafetyGuide) return item.description;
    if (item is GlossaryTerm) return item.description;
    if (item is MileageSchedule) return item.description;
    if (item is HourSchedule) return item.description;
    if (item is SeasonalGuide) return item.description;
    return '';
  }

  RiskLevel? _riskOf(Object item) {
    if (item is KnowledgeArticle) return item.riskLevel;
    if (item is Consumable) return item.riskLevel;
    if (item is ToolGuide) return item.riskLevel;
    if (item is SafetyGuide) return item.riskLevel;
    if (item is GlossaryTerm) return item.riskLevel;
    if (item is MileageSchedule) return item.riskLevel;
    if (item is HourSchedule) return item.riskLevel;
    if (item is SeasonalGuide) return item.riskLevel;
    return null;
  }

  bool _manualPriorityOf(Object item) {
    if (item is KnowledgeArticle) return item.manufacturerManualPriority;
    if (item is Consumable) return item.manufacturerManualPriority;
    if (item is ToolGuide) return item.manufacturerManualPriority;
    if (item is SafetyGuide) return item.manufacturerManualPriority;
    if (item is GlossaryTerm) return item.manufacturerManualPriority;
    if (item is MileageSchedule) return item.manufacturerManualPriority;
    if (item is HourSchedule) return item.manufacturerManualPriority;
    if (item is SeasonalGuide) return item.manufacturerManualPriority;
    return true;
  }
}
