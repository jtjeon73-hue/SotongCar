import 'package:go_router/go_router.dart';

import '../models/enums.dart';
import '../screens/common/common_knowledge_category_screen.dart';
import '../screens/common/common_knowledge_detail_screen.dart';
import '../screens/common/common_knowledge_home_screen.dart';
import '../screens/common/learning_trail_screen.dart';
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

GoRouter createAppRouter({String initialLocation = '/common'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(path: '/', redirect: (context, state) => '/common'),
          // 구 장비관리 경로 → 공통지식 홈으로 안내
          ...[
            '/dashboard',
            '/equipment',
            '/today',
            '/calendar',
            '/history',
            '/costs',
            '/rules',
            '/backup',
            '/search',
          ].map(
            (path) => GoRoute(
              path: path,
              redirect: (context, state) => '/common',
            ),
          ),
          GoRoute(
            path: '/common/entry/:slug',
            builder: (context, state) => CommonKnowledgeDetailScreen(
              slug: state.pathParameters['slug']!,
            ),
          ),
          GoRoute(
            path: '/common/trail/:trailId',
            builder: (context, state) =>
                LearningTrailScreen(trailId: state.pathParameters['trailId']!),
          ),
          GoRoute(
            path: '/common/:categoryId',
            builder: (context, state) => CommonKnowledgeCategoryScreen(
              categoryId: state.pathParameters['categoryId']!,
            ),
          ),
          GoRoute(
            path: '/common',
            builder: (context, state) => const CommonKnowledgeHomeScreen(),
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
