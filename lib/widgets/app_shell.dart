import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../navigation/menu_items.dart';
import '../theme/brand_colors.dart';
import 'brand_logo.dart';
import 'offline_notice_banner.dart';

/// 반응형 앱 셸: 데스크톱 사이드바 / 모바일 드로어+하단 네비.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _sidebarCollapsed = false;
  late final Set<String> _expandedGroups;

  @override
  void initState() {
    super.initState();
    _expandedGroups = {
      for (final g in AppMenus.allGroups)
        if (g.initiallyExpanded) g.id,
    };
  }

  static const _mobileNavRoutes = ['/common', '/vehicle', '/farm'];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 1100;
    final isTablet = width >= 800 && width < 1100;
    final isMobile = width < 800;
    final narrow = isTablet || _sidebarCollapsed;
    final location = GoRouterState.of(context).uri.path;
    final current = AppMenus.findByRoute(location);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: BrandColors.surface,
      drawer: isMobile
          ? Drawer(
              child: _Sidebar(
                narrow: false,
                expandedGroups: _expandedGroups,
                location: location,
                onToggleGroup: _toggleGroup,
                onNavigate: (route) {
                  Navigator.of(context).pop();
                  context.go(route);
                },
                onCollapseToggle: null,
              ),
            )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: narrow ? 72 : 280,
              child: _Sidebar(
                narrow: narrow,
                expandedGroups: _expandedGroups,
                location: location,
                onToggleGroup: _toggleGroup,
                onNavigate: (route) => context.go(route),
                onCollapseToggle: isDesktop
                    ? () =>
                          setState(() => _sidebarCollapsed = !_sidebarCollapsed)
                    : null,
              ),
            ),
          Expanded(
            child: Column(
              children: [
                _TopBar(
                  title: current?.title ?? _titleForPath(location),
                  showMenu: isMobile,
                  showBack:
                      location.startsWith('/article/') ||
                      location.startsWith('/checklist/') ||
                      location.startsWith('/warning/') ||
                      location.startsWith('/symptom/') ||
                      location.startsWith('/common/entry/') ||
                      location.startsWith('/common/trail/') ||
                      (location.startsWith('/common/') &&
                          location != '/common'),
                  onMenu: () => _scaffoldKey.currentState?.openDrawer(),
                  onBack: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/common');
                    }
                  },
                ),
                const OfflineNoticeBanner(compact: true),
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMobile
          ? NavigationBar(
              selectedIndex: _mobileIndex(location),
              onDestinationSelected: (i) {
                if (i == 3) {
                  _scaffoldKey.currentState?.openDrawer();
                  return;
                }
                context.go(_mobileNavRoutes[i]);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.auto_stories_outlined),
                  selectedIcon: Icon(Icons.auto_stories),
                  label: '공통',
                ),
                NavigationDestination(
                  icon: Icon(Icons.directions_car_outlined),
                  selectedIcon: Icon(Icons.directions_car),
                  label: '자동차',
                ),
                NavigationDestination(
                  icon: Icon(Icons.agriculture_outlined),
                  selectedIcon: Icon(Icons.agriculture),
                  label: '농기계',
                ),
                NavigationDestination(icon: Icon(Icons.menu), label: '더보기'),
              ],
            )
          : null,
    );
  }

  void _toggleGroup(String id) {
    setState(() {
      if (_expandedGroups.contains(id)) {
        _expandedGroups.remove(id);
      } else {
        _expandedGroups.add(id);
      }
    });
  }

  int _mobileIndex(String location) {
    for (var i = 0; i < _mobileNavRoutes.length; i++) {
      if (location == _mobileNavRoutes[i] ||
          location.startsWith('${_mobileNavRoutes[i]}/')) {
        return i;
      }
    }
    return 3;
  }

  String _titleForPath(String path) {
    if (path.startsWith('/common/entry/')) return '공통지식 상세';
    if (path.startsWith('/common/trail/')) return '탐색경로';
    if (path.startsWith('/common/') && path != '/common') return '공통 기계지식';
    if (path == '/common') return '공통 기계지식 홈';
    if (path.startsWith('/article/')) return '기사 상세';
    if (path.startsWith('/checklist/')) return '체크리스트';
    if (path.startsWith('/warning/')) return '경고등';
    if (path.startsWith('/symptom/')) return '증상';
    return 'SotongCar';
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.showMenu,
    required this.showBack,
    required this.onMenu,
    required this.onBack,
  });

  final String title;
  final bool showMenu;
  final bool showBack;
  final VoidCallback onMenu;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BrandColors.white,
      elevation: 0,
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: BrandColors.divider)),
        ),
        child: Row(
          children: [
            if (showBack)
              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
                tooltip: '뒤로',
              ),
            if (showMenu)
              IconButton(
                onPressed: onMenu,
                icon: const Icon(Icons.menu),
                tooltip: '메뉴',
              ),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.narrow,
    required this.expandedGroups,
    required this.location,
    required this.onToggleGroup,
    required this.onNavigate,
    required this.onCollapseToggle,
  });

  final bool narrow;
  final Set<String> expandedGroups;
  final String location;
  final ValueChanged<String> onToggleGroup;
  final ValueChanged<String> onNavigate;
  final VoidCallback? onCollapseToggle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BrandColors.deepNavy,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(narrow ? 12 : 16, 16, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: BrandLogo(compact: narrow, size: narrow ? 36 : 40),
                  ),
                  if (onCollapseToggle != null && !narrow)
                    IconButton(
                      onPressed: onCollapseToggle,
                      icon: const Icon(
                        Icons.chevron_left,
                        color: Colors.white70,
                      ),
                      tooltip: '접기',
                    ),
                  if (onCollapseToggle != null && narrow)
                    IconButton(
                      onPressed: onCollapseToggle,
                      icon: const Icon(
                        Icons.chevron_right,
                        color: Colors.white70,
                      ),
                      tooltip: '펼치기',
                    ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF1A3355), height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  for (final group in AppMenus.allGroups)
                    _MenuGroupView(
                      group: group,
                      narrow: narrow,
                      expanded: expandedGroups.contains(group.id),
                      location: location,
                      onToggle: () => onToggleGroup(group.id),
                      onNavigate: onNavigate,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                DateFormat('yyyy.MM.dd').format(DateTime.now()),
                style: const TextStyle(color: Color(0xFF6A7A8A), fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuGroupView extends StatelessWidget {
  const _MenuGroupView({
    required this.group,
    required this.narrow,
    required this.expanded,
    required this.location,
    required this.onToggle,
    required this.onNavigate,
  });

  final MenuGroup group;
  final bool narrow;
  final bool expanded;
  final String location;
  final VoidCallback onToggle;
  final ValueChanged<String> onNavigate;

  bool _isSelected(MenuItem item) {
    if (item.route == location) return true;
    if (item.route != '/' &&
        location.startsWith('${item.route}/') &&
        item.route.split('/').length >= 2) {
      return false;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (narrow) {
      return Column(
        children: [
          Tooltip(
            message: group.title,
            child: InkWell(
              onTap: onToggle,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: expanded
                      ? group.accentColor.withValues(alpha: 0.25)
                      : null,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(group.icon, color: group.accentColor, size: 22),
              ),
            ),
          ),
          if (expanded)
            for (final item in group.items)
              Tooltip(
                message: item.title,
                child: InkWell(
                  onTap: () => onNavigate(item.route),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 2,
                      horizontal: 8,
                    ),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _isSelected(item)
                          ? (item.accentColor ?? group.accentColor).withValues(
                              alpha: 0.35,
                            )
                          : null,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      item.icon,
                      color: _isSelected(item)
                          ? BrandColors.white
                          : const Color(0xFFB0C0D0),
                      size: 20,
                    ),
                  ),
                ),
              ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 12, 6),
            child: Row(
              children: [
                Icon(group.icon, size: 18, color: group.accentColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    group.title,
                    style: TextStyle(
                      color: group.accentColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                Icon(
                  expanded ? Icons.expand_less : Icons.expand_more,
                  color: const Color(0xFF8A9AAB),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        if (expanded)
          for (final item in group.items)
            _MenuTile(
              item: item,
              accent: item.accentColor ?? group.accentColor,
              selected:
                  _isSelected(item) ||
                  (item.route != '/vehicle' &&
                      item.route != '/farm' &&
                      location == item.route) ||
                  location == item.route,
              onTap: () => onNavigate(item.route),
            ),
      ],
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.item,
    required this.accent,
    required this.selected,
    required this.onTap,
  });

  final MenuItem item;
  final Color accent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: Material(
        color: selected ? accent.withValues(alpha: 0.35) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(
                  item.icon,
                  size: 18,
                  color: selected ? BrandColors.white : const Color(0xFFB0C0D0),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      color: selected
                          ? BrandColors.white
                          : const Color(0xFFD0D8E0),
                      fontSize: 13.5,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
