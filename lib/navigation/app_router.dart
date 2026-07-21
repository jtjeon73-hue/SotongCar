import 'package:go_router/go_router.dart';

import '../models/enums.dart';
import '../screens/common/backup_screen.dart';
import '../screens/common/calendar_screen.dart';
import '../screens/common/costs_screen.dart';
import '../screens/common/dashboard_screen.dart';
import '../screens/common/equipment_screen.dart';
import '../screens/common/history_screen.dart';
import '../screens/common/rules_screen.dart';
import '../screens/common/search_screen.dart';
import '../screens/common/today_screen.dart';
import '../screens/farm/farm_home_screen.dart';
import '../screens/knowledge/article_detail_screen.dart';
import '../screens/knowledge/checklist_screen.dart';
import '../screens/knowledge/content_browser_screen.dart';
import '../screens/knowledge/symptom_detail_screen.dart';
import '../screens/knowledge/warning_detail_screen.dart';
import '../screens/vehicle/vehicle_home_screen.dart';
import '../theme/brand_colors.dart';
import '../widgets/app_shell.dart';
import 'menu_items.dart';

GoRouter createAppRouter({String initialLocation = '/dashboard'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(path: '/', redirect: (context, state) => '/dashboard'),
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/equipment',
            builder: (context, state) => const EquipmentScreen(),
          ),
          GoRoute(
            path: '/today',
            builder: (context, state) => const TodayScreen(),
          ),
          GoRoute(
            path: '/calendar',
            builder: (context, state) => const CalendarScreen(),
          ),
          GoRoute(
            path: '/history',
            builder: (context, state) => const HistoryScreen(),
          ),
          GoRoute(
            path: '/costs',
            builder: (context, state) => const CostsScreen(),
          ),
          GoRoute(
            path: '/rules',
            builder: (context, state) => const RulesScreen(),
          ),
          GoRoute(
            path: '/backup',
            builder: (context, state) => const BackupScreen(),
          ),
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: '/vehicle',
            builder: (context, state) => const VehicleHomeScreen(),
          ),
          ..._vehicleSectionRoutes(),
          GoRoute(
            path: '/farm',
            builder: (context, state) => const FarmHomeScreen(),
          ),
          ..._farmSectionRoutes(),
          ..._knowledgeSectionRoutes(),
          GoRoute(
            path: '/article/:id',
            builder: (context, state) =>
                ArticleDetailScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/checklist/:id',
            builder: (context, state) =>
                ChecklistScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/warning/:id',
            builder: (context, state) =>
                WarningDetailScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/symptom/:id',
            builder: (context, state) =>
                SymptomDetailScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
}

List<RouteBase> _vehicleSectionRoutes() {
  const sections = [
    'basics',
    'mileage',
    'period',
    'seasonal',
    'engine',
    'cooling',
    'fuel',
    'battery',
    'brakes',
    'tires',
    'steering',
    'transmission',
    'ac',
    'lights',
    'consumables',
    'symptoms',
    'warnings',
    'emergency',
    'wash',
    'used-car',
    'ev',
    'inspection-tax',
  ];

  return [
    for (final id in sections)
      GoRoute(
        path: '/vehicle/$id',
        builder: (context, state) {
          final item = AppMenus.vehicle.items.firstWhere((e) => e.id == id);
          return ContentBrowserScreen(
            title: item.title,
            menuId: id,
            domain: ContentDomain.vehicle,
            accentColor: BrandColors.autoBlue,
          );
        },
      ),
  ];
}

List<RouteBase> _farmSectionRoutes() {
  const sections = [
    'basics',
    'pre-work',
    'post-work',
    'hours',
    'seasonal',
    'storage',
    'tractor',
    'cultivator',
    'tiller',
    'transplanter',
    'combine',
    'brush',
    'sprayer',
    'pump',
    'chainsaw',
    'rotary',
    'engine',
    'hydraulics',
    'pto',
    'battery',
    'tires',
    'consumables',
    'symptoms',
    'safety',
    'transport',
  ];

  return [
    for (final id in sections)
      GoRoute(
        path: '/farm/$id',
        builder: (context, state) {
          final item = AppMenus.farm.items.firstWhere((e) => e.id == id);
          return ContentBrowserScreen(
            title: item.title,
            menuId: id,
            domain: ContentDomain.farm,
            accentColor: BrandColors.agriGreen,
          );
        },
      ),
  ];
}

List<RouteBase> _knowledgeSectionRoutes() {
  const sections = [
    'oil',
    'battery',
    'tire',
    'fuel',
    'tools',
    'measuring',
    'units',
    'safety-rules',
    'shop-prep',
    'sources',
  ];

  return [
    for (final id in sections)
      GoRoute(
        path: '/knowledge/$id',
        builder: (context, state) {
          final item = AppMenus.knowledge.items.firstWhere((e) => e.id == id);
          return ContentBrowserScreen(
            title: item.title,
            menuId: id,
            domain: ContentDomain.common,
            accentColor: BrandColors.teal,
          );
        },
      ),
  ];
}
