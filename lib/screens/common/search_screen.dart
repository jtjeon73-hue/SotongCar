import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/enums.dart';
import '../../services/search_service.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/section_header.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _search = SearchService();
  List<SearchResult> _results = const [];
  ContentDomain? _domain;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runSearch(String q) {
    final state = AppScope.of(context);
    setState(() {
      _results = _search.search(q, userData: state.data, domainFilter: _domain);
    });
  }

  void _openResult(SearchResult r) {
    switch (r.kind) {
      case SearchResultKind.article:
      case SearchResultKind.consumable:
      case SearchResultKind.tool:
      case SearchResultKind.safety:
      case SearchResultKind.glossary:
      case SearchResultKind.mileageSchedule:
      case SearchResultKind.hourSchedule:
      case SearchResultKind.seasonalGuide:
        context.go('/article/${r.id}');
      case SearchResultKind.warningLight:
        context.go('/warning/${r.id}');
      case SearchResultKind.symptom:
        context.go('/symptom/${r.id}');
      case SearchResultKind.checklist:
        context.go('/checklist/${r.id}');
      case SearchResultKind.vehicle:
      case SearchResultKind.farmMachine:
        context.go('/equipment');
      case SearchResultKind.maintenanceRecord:
        context.go('/history');
      case SearchResultKind.schedule:
        context.go('/calendar');
    }
  }

  String _kindLabel(SearchResultKind kind) => switch (kind) {
    SearchResultKind.article => '기사',
    SearchResultKind.consumable => '소모품',
    SearchResultKind.warningLight => '경고등',
    SearchResultKind.symptom => '증상',
    SearchResultKind.checklist => '체크리스트',
    SearchResultKind.tool => '공구',
    SearchResultKind.safety => '안전',
    SearchResultKind.glossary => '용어',
    SearchResultKind.mileageSchedule => '거리 일정',
    SearchResultKind.hourSchedule => '시간 일정',
    SearchResultKind.seasonalGuide => '계절',
    SearchResultKind.vehicle => '자동차',
    SearchResultKind.farmMachine => '농기계',
    SearchResultKind.maintenanceRecord => '정비',
    SearchResultKind.schedule => '일정',
  };

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionHeader(
          title: '검색',
          subtitle: '지식·장비·이력을 한곳에서 검색',
          icon: Icons.search,
        ),
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: '키워드 입력…',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _controller.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      setState(() => _results = const []);
                    },
                  ),
          ),
          onChanged: (v) {
            setState(() {});
            _runSearch(v);
          },
          onSubmitted: _runSearch,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            FilterChip(
              label: const Text('전체'),
              selected: _domain == null,
              onSelected: (_) {
                setState(() => _domain = null);
                _runSearch(_controller.text);
              },
            ),
            FilterChip(
              label: const Text('자동차'),
              selected: _domain == ContentDomain.vehicle,
              onSelected: (_) {
                setState(() => _domain = ContentDomain.vehicle);
                _runSearch(_controller.text);
              },
            ),
            FilterChip(
              label: const Text('농기계'),
              selected: _domain == ContentDomain.farm,
              onSelected: (_) {
                setState(() => _domain = ContentDomain.farm);
                _runSearch(_controller.text);
              },
            ),
            FilterChip(
              label: const Text('공통'),
              selected: _domain == ContentDomain.common,
              onSelected: (_) {
                setState(() => _domain = ContentDomain.common);
                _runSearch(_controller.text);
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
        if (_controller.text.trim().isEmpty)
          const EmptyState(message: '검색어를 입력하세요.', icon: Icons.search)
        else if (_results.isEmpty)
          const EmptyState(message: '검색 결과가 없습니다.', icon: Icons.search_off)
        else
          ..._results.map(
            (r) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: BrandColors.teal.withValues(alpha: 0.12),
                  child: Text(
                    _kindLabel(r.kind).characters.first,
                    style: const TextStyle(
                      color: BrandColors.teal,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                title: Text(r.title),
                subtitle: Text(
                  '${_kindLabel(r.kind)} · ${r.snippet}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: r.riskLevel != null
                    ? RiskBadge(level: r.riskLevel!, compact: true)
                    : const Icon(Icons.chevron_right),
                onTap: () => _openResult(r),
              ),
            ),
          ),
      ],
    );
  }
}
