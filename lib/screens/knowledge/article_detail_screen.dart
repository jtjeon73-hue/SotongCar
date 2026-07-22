import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../models/content.dart';
import '../../models/enums.dart';
import '../../services/content_catalog.dart';
import '../../services/content_trust.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';
import '../../widgets/trust_diy_badges.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key, required this.id});

  final String id;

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
        widgets.add(_block(context, '안전 참고', item.safetyNotes!));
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
      if (item.source != null) {
        widgets.add(_source(context, item.source!));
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
          _block(context, s.title, s.body.toString().trim()),
    ];
  }

  Widget _block(BuildContext context, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(body, style: Theme.of(context).textTheme.bodyMedium),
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
                  Expanded(child: Text(e)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _source(BuildContext context, SourceReference source) {
    final date = source.reviewedAt != null
        ? DateFormat('yyyy.MM.dd').format(source.reviewedAt!)
        : null;
    return _block(
      context,
      '출처',
      [
        source.title,
        if (source.publisher != null) source.publisher!,
        if (source.url != null) source.url!,
        if (date != null) '검토: $date',
        if (source.notes != null) source.notes!,
      ].join('\n'),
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
