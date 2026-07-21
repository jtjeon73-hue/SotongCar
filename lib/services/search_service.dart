import '../models/app_data.dart';
import '../models/enums.dart';
import 'content_catalog.dart';

enum SearchResultKind {
  article,
  consumable,
  warningLight,
  symptom,
  checklist,
  tool,
  safety,
  glossary,
  mileageSchedule,
  hourSchedule,
  seasonalGuide,
  vehicle,
  farmMachine,
  maintenanceRecord,
  schedule,
}

class SearchResult {
  const SearchResult({
    required this.kind,
    required this.id,
    required this.title,
    required this.snippet,
    this.domain,
    this.riskLevel,
    this.score = 0,
  });

  final SearchResultKind kind;
  final String id;
  final String title;
  final String snippet;
  final ContentDomain? domain;
  final RiskLevel? riskLevel;
  final int score;
}

/// 지식 콘텐츠 + 사용자 장비/이력 통합 검색.
class SearchService {
  SearchService({ContentCatalog? catalog})
    : _catalog = catalog ?? ContentCatalog.instance;

  final ContentCatalog _catalog;

  List<SearchResult> search(
    String query, {
    UserAppData? userData,
    ContentDomain? domainFilter,
    RiskLevel? riskFilter,
    int limit = 50,
  }) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];

    final results = <SearchResult>[];

    void add({
      required SearchResultKind kind,
      required String id,
      required String title,
      required String snippet,
      ContentDomain? domain,
      RiskLevel? riskLevel,
      required List<String> haystack,
    }) {
      if (domainFilter != null && domain != null && domain != domainFilter) {
        return;
      }
      if (riskFilter != null && riskLevel != null && riskLevel != riskFilter) {
        return;
      }
      final score = _score(q, haystack);
      if (score <= 0) return;
      results.add(
        SearchResult(
          kind: kind,
          id: id,
          title: title,
          snippet: snippet,
          domain: domain,
          riskLevel: riskLevel,
          score: score,
        ),
      );
    }

    for (final a in _catalog.allArticles) {
      add(
        kind: SearchResultKind.article,
        id: a.id,
        title: a.title,
        snippet: a.description,
        domain: a.domain,
        riskLevel: a.riskLevel,
        haystack: [a.title, a.description, a.body, a.category ?? '', ...a.tags],
      );
    }
    for (final c in _catalog.allConsumables) {
      add(
        kind: SearchResultKind.consumable,
        id: c.id,
        title: c.title,
        snippet: c.description,
        domain: c.domain,
        riskLevel: c.riskLevel,
        haystack: [c.title, c.description, c.category ?? ''],
      );
    }
    for (final w in _catalog.warningLights) {
      add(
        kind: SearchResultKind.warningLight,
        id: w.id,
        title: w.title,
        snippet: w.meaning.isNotEmpty ? w.meaning : w.description,
        domain: w.domain,
        riskLevel: w.riskLevel,
        haystack: [w.title, w.description, w.meaning, w.action],
      );
    }
    for (final s in _catalog.allSymptoms) {
      add(
        kind: SearchResultKind.symptom,
        id: s.id,
        title: s.title,
        snippet: s.description,
        domain: s.domain,
        riskLevel: s.riskLevel,
        haystack: [
          s.title,
          s.description,
          ...s.symptoms,
          ...s.possibleCauses,
          ...s.checks,
        ],
      );
    }
    for (final c in _catalog.checklists) {
      add(
        kind: SearchResultKind.checklist,
        id: c.id,
        title: c.title,
        snippet: c.description,
        domain: c.domain,
        riskLevel: c.riskLevel,
        haystack: [
          c.title,
          c.description,
          c.checklistType ?? '',
          ...c.items.map((i) => i.title),
        ],
      );
    }
    for (final t in _catalog.tools) {
      add(
        kind: SearchResultKind.tool,
        id: t.id,
        title: t.title,
        snippet: t.description,
        domain: t.domain,
        riskLevel: t.riskLevel,
        haystack: [t.title, t.description, t.purpose, ...t.usage],
      );
    }
    for (final s in _catalog.safetyGuides) {
      add(
        kind: SearchResultKind.safety,
        id: s.id,
        title: s.title,
        snippet: s.description,
        domain: s.domain,
        riskLevel: s.riskLevel,
        haystack: [s.title, s.description, s.category ?? '', ...s.warnings],
      );
    }
    for (final g in _catalog.glossaryTerms) {
      add(
        kind: SearchResultKind.glossary,
        id: g.id,
        title: g.title,
        snippet: g.description,
        domain: g.domain,
        riskLevel: g.riskLevel,
        haystack: [
          g.title,
          g.description,
          g.koreanName ?? '',
          g.englishName ?? '',
          g.abbreviation ?? '',
        ],
      );
    }
    for (final m in _catalog.mileageSchedules) {
      add(
        kind: SearchResultKind.mileageSchedule,
        id: m.id,
        title: m.title,
        snippet: m.description,
        domain: m.domain,
        riskLevel: m.riskLevel,
        haystack: [m.title, m.description, ...m.items, '${m.mileageKm}km'],
      );
    }
    for (final h in _catalog.hourSchedules) {
      add(
        kind: SearchResultKind.hourSchedule,
        id: h.id,
        title: h.title,
        snippet: h.description,
        domain: h.domain,
        riskLevel: h.riskLevel,
        haystack: [h.title, h.description, ...h.items, '${h.hours}h'],
      );
    }
    for (final s in _catalog.seasonalGuides) {
      add(
        kind: SearchResultKind.seasonalGuide,
        id: s.id,
        title: s.title,
        snippet: s.description,
        domain: s.domain,
        riskLevel: s.riskLevel,
        haystack: [s.title, s.description, s.season.labelKo, ...s.items],
      );
    }

    if (userData != null) {
      for (final v in userData.vehicles) {
        add(
          kind: SearchResultKind.vehicle,
          id: v.id,
          title: v.displayName,
          snippet: '${v.maker} ${v.model} (${v.year})',
          domain: ContentDomain.vehicle,
          haystack: [
            v.nickname,
            v.maker,
            v.model,
            v.memo ?? '',
            v.vehicleType.labelKo,
          ],
        );
      }
      for (final f in userData.farmMachines) {
        add(
          kind: SearchResultKind.farmMachine,
          id: f.id,
          title: f.displayName,
          snippet: '${f.maker} ${f.model} (${f.year})',
          domain: ContentDomain.farm,
          haystack: [
            f.nickname,
            f.maker,
            f.model,
            f.memo ?? '',
            f.farmMachineType.labelKo,
            f.storagePlace ?? '',
            ...f.attachments,
          ],
        );
      }
      for (final r in userData.maintenanceRecords) {
        add(
          kind: SearchResultKind.maintenanceRecord,
          id: r.id,
          title: r.title,
          snippet: r.memo ?? r.category ?? '',
          haystack: [
            r.title,
            r.category ?? '',
            r.memo ?? '',
            r.shop ?? '',
            ...r.parts,
          ],
        );
      }
      for (final s in userData.schedules) {
        add(
          kind: SearchResultKind.schedule,
          id: s.id,
          title: s.title,
          snippet: s.memo ?? s.category ?? '',
          haystack: [s.title, s.memo ?? '', s.category ?? ''],
        );
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    if (results.length <= limit) return results;
    return results.sublist(0, limit);
  }

  int _score(String q, List<String> fields) {
    var score = 0;
    for (final field in fields) {
      final f = field.toLowerCase();
      if (f.isEmpty) continue;
      if (f == q) {
        score += 100;
      } else if (f.startsWith(q)) {
        score += 60;
      } else if (f.contains(q)) {
        score += 30;
      }
      for (final token in q.split(RegExp(r'\s+'))) {
        if (token.length < 2) continue;
        if (f.contains(token)) score += 10;
      }
    }
    return score;
  }
}
