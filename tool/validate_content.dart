// ignore_for_file: avoid_print
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/services/content_catalog.dart';

void main() {
  final catalog = ContentCatalog.instance;
  final errors = <String>[];
  final warnings = <String>[];

  final allIds = <String, String>{};

  void register(String kind, String id, String title, String description) {
    if (id.trim().isEmpty) {
      errors.add('[$kind] 빈 ID');
      return;
    }
    if (title.trim().isEmpty) {
      errors.add('[$kind:$id] 빈 제목');
    }
    if (description.trim().isEmpty) {
      errors.add('[$kind:$id] 빈 설명');
    }
    if (allIds.containsKey(id)) {
      errors.add('중복 ID: $id ($kind / ${allIds[id]})');
    } else {
      allIds[id] = kind;
    }
  }

  for (final a in catalog.allArticles) {
    register('article', a.id, a.title, a.description);
    if (!a.manufacturerManualPriority) {
      warnings.add('[article:${a.id}] 제조사 설명서 우선 안내 미설정');
    }
    if (a.source == null) {
      errors.add('[article:${a.id}] 출처 누락');
    }
    if (a.domain == ContentDomain.vehicle && !a.id.startsWith('va-')) {
      warnings.add('[article:${a.id}] 자동차 분류 접두사 권장(va-)');
    }
    if (a.domain == ContentDomain.farm && !a.id.startsWith('fa-')) {
      warnings.add('[article:${a.id}] 농기계 분류 접두사 권장(fa-)');
    }
    for (final rid in a.relatedIds) {
      // related may point to future IDs; warn only
      if (rid.trim().isEmpty) {
        errors.add('[article:${a.id}] 빈 relatedId');
      }
    }
  }

  for (final c in catalog.allConsumables) {
    register('consumable', c.id, c.title, c.description);
    if (c.source == null) errors.add('[consumable:${c.id}] 출처 누락');
    if (!c.manufacturerManualPriority) {
      warnings.add('[consumable:${c.id}] 제조사 설명서 우선 미설정');
    }
  }

  for (final w in catalog.warningLights) {
    register('warning', w.id, w.title, w.description);
    if ((w.safetyNotes == null || w.safetyNotes!.trim().isEmpty) &&
        (w.riskLevel == RiskLevel.high || w.riskLevel == RiskLevel.critical)) {
      errors.add('[warning:${w.id}] 고위험 안전경고 누락');
    }
    if (w.source == null) errors.add('[warning:${w.id}] 출처 누락');
  }

  for (final s in catalog.allSymptoms) {
    register('symptom', s.id, s.title, s.description);
    if (s.possibleCauses.isEmpty) {
      errors.add('[symptom:${s.id}] 가능한 원인 누락');
    }
    if (s.source == null) errors.add('[symptom:${s.id}] 출처 누락');
  }

  for (final c in catalog.checklists) {
    register('checklist', c.id, c.title, c.description);
    if (c.items.isEmpty) errors.add('[checklist:${c.id}] 점검항목 누락');
    if (c.source == null) errors.add('[checklist:${c.id}] 출처 누락');
  }

  for (final t in catalog.tools) {
    register('tool', t.id, t.title, t.description);
    if (t.source == null) errors.add('[tool:${t.id}] 출처 누락');
  }

  for (final s in catalog.safetyGuides) {
    register('safety', s.id, s.title, s.description);
    if (s.description.trim().length < 20 && s.warnings.isEmpty) {
      errors.add('[safety:${s.id}] 안전 내용이 너무 짧음');
    }
    if (s.source == null) errors.add('[safety:${s.id}] 출처 누락');
  }

  for (final g in catalog.glossaryTerms) {
    register('glossary', g.id, g.title, g.description);
  }

  for (final m in catalog.mileageSchedules) {
    register('mileage', m.id, m.title, m.description);
  }
  for (final h in catalog.hourSchedules) {
    register('hours', h.id, h.title, h.description);
  }
  for (final s in catalog.seasonalGuides) {
    register('seasonal', s.id, s.title, s.description);
  }

  // Duplicate content text check (exact title+description)
  final fingerprints = <String, String>{};
  for (final entry in [
    ...catalog.allArticles.map(
      (e) => ('article', e.id, e.title, e.description),
    ),
    ...catalog.allConsumables.map(
      (e) => ('consumable', e.id, e.title, e.description),
    ),
    ...catalog.allSymptoms.map(
      (e) => ('symptom', e.id, e.title, e.description),
    ),
  ]) {
    final fp = '${entry.$3}||${entry.$4}';
    if (fingerprints.containsKey(fp)) {
      errors.add('동일 콘텐츠 반복: ${entry.$1}:${entry.$2} / ${fingerprints[fp]}');
    } else {
      fingerprints[fp] = '${entry.$1}:${entry.$2}';
    }
  }

  // 단정적 고장진단 표현
  final badPhrases = ['고장입니다', '확진', '무조건 교체', '반드시 이 부품'];
  for (final a in catalog.allArticles) {
    final text = '${a.title}${a.description}${a.body}';
    for (final p in badPhrases) {
      if (text.contains(p)) {
        errors.add('[article:${a.id}] 단정적 표현: $p');
      }
    }
    if (a.reviewedAt == null) {
      warnings.add('[article:${a.id}] 검토일 누락');
    }
  }
  for (final s in catalog.allSymptoms) {
    final text = '${s.title}${s.description}${s.possibleCauses.join()}';
    for (final p in badPhrases) {
      if (text.contains(p)) {
        errors.add('[symptom:${s.id}] 단정적 표현: $p');
      }
    }
    if (s.riskLevel == RiskLevel.high || s.riskLevel == RiskLevel.critical) {
      if ((s.safetyNotes == null || s.safetyNotes!.isEmpty) &&
          (s.whenToStop == null || s.whenToStop!.isEmpty)) {
        errors.add('[symptom:${s.id}] 고위험 안전/중단 안내 누락');
      }
      if (s.diyLevel == DiyLevel.visualCheck ||
          s.diyLevel == DiyLevel.basicInspection) {
        warnings.add('[symptom:${s.id}] 고위험에 낮은 자가정비 수준 지정');
      }
    }
    if (s.reviewedAt == null) {
      warnings.add('[symptom:${s.id}] 검토일 누락');
    }
  }

  for (final c in catalog.allConsumables) {
    if ((c.intervalKm != null && c.intervalKm! <= 0) ||
        (c.intervalMonths != null && c.intervalMonths! <= 0) ||
        (c.intervalHours != null && c.intervalHours! <= 0)) {
      errors.add('[consumable:${c.id}] 잘못된 주기(0 또는 음수)');
    }
  }

  // Related ID validity (soft: only error if related starts with known prefixes)
  final knownPrefixes = [
    'va-',
    'fa-',
    'vc-',
    'fc-',
    'wl-',
    'vs-',
    'fs-',
    'cl-',
    'tg-',
    'sg-',
    'gl-',
    'ms-',
    'hs-',
    'sz-',
  ];
  for (final a in catalog.allArticles) {
    for (final rid in a.relatedIds) {
      final looksInternal = knownPrefixes.any(rid.startsWith);
      if (looksInternal && !allIds.containsKey(rid)) {
        errors.add('[article:${a.id}] 잘못된 관련 ID: $rid');
      }
    }
  }

  final minima = <String, int>{
    'vehicleArticles': 35,
    'farmArticles': 40,
    'vehicleConsumables': 20,
    'farmConsumables': 20,
    'warningLights': 15,
    'vehicleSymptoms': 20,
    'farmSymptoms': 20,
    'checklists': 12,
    'tools': 20,
    'safetyGuides': 20,
    'glossaryTerms': 80,
  };

  final counts = catalog.counts;
  for (final e in minima.entries) {
    final actual = counts[e.key] ?? 0;
    if (actual < e.value) {
      errors.add('콘텐츠 부족: ${e.key} = $actual (최소 ${e.value})');
    }
  }

  print('=== SotongCar Content Validation ===');
  for (final e in counts.entries) {
    print('  ${e.key}: ${e.value}');
  }
  print('warnings: ${warnings.length}');
  for (final w in warnings) {
    print('  WARN: $w');
  }
  print('errors: ${errors.length}');
  for (final err in errors) {
    print('  ERROR: $err');
  }

  if (errors.isNotEmpty) {
    throw StateError('콘텐츠 검증 실패: ${errors.length}건');
  }
  print('OK: 콘텐츠 검증 통과');
}
