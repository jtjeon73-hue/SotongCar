import 'package:flutter/material.dart';

import '../theme/brand_colors.dart';

/// 사이드바 메뉴 한 항목.
class MenuItem {
  const MenuItem({
    required this.id,
    required this.title,
    required this.route,
    required this.icon,
    this.accentColor,
  });

  final String id;
  final String title;
  final String route;
  final IconData icon;
  final Color? accentColor;
}

/// 접을 수 있는 메뉴 그룹.
class MenuGroup {
  const MenuGroup({
    required this.id,
    required this.title,
    required this.icon,
    required this.items,
    this.accentColor = BrandColors.teal,
    this.initiallyExpanded = false,
  });

  final String id;
  final String title;
  final IconData icon;
  final List<MenuItem> items;
  final Color accentColor;
  final bool initiallyExpanded;
}

/// 앱 전체 메뉴 정의.
abstract final class AppMenus {
  static const common = MenuGroup(
    id: 'common',
    title: '공통',
    icon: Icons.grid_view_rounded,
    accentColor: BrandColors.teal,
    initiallyExpanded: true,
    items: [
      MenuItem(
        id: 'dashboard',
        title: '대시보드',
        route: '/dashboard',
        icon: Icons.dashboard_outlined,
      ),
      MenuItem(
        id: 'equipment',
        title: '장비 관리',
        route: '/equipment',
        icon: Icons.garage_outlined,
      ),
      MenuItem(
        id: 'today',
        title: '오늘 할 일',
        route: '/today',
        icon: Icons.today_outlined,
      ),
      MenuItem(
        id: 'calendar',
        title: '캘린더',
        route: '/calendar',
        icon: Icons.calendar_month_outlined,
      ),
      MenuItem(
        id: 'history',
        title: '정비 이력',
        route: '/history',
        icon: Icons.history,
      ),
      MenuItem(
        id: 'costs',
        title: '비용',
        route: '/costs',
        icon: Icons.payments_outlined,
      ),
      MenuItem(
        id: 'rules',
        title: '맞춤 점검주기',
        route: '/rules',
        icon: Icons.rule_folder_outlined,
      ),
      MenuItem(
        id: 'backup',
        title: '백업·복원',
        route: '/backup',
        icon: Icons.backup_outlined,
      ),
      MenuItem(id: 'search', title: '검색', route: '/search', icon: Icons.search),
    ],
  );

  static const vehicle = MenuGroup(
    id: 'vehicle',
    title: '자동차',
    icon: Icons.directions_car_outlined,
    accentColor: BrandColors.autoBlue,
    items: [
      MenuItem(
        id: 'vehicle-home',
        title: '자동차 홈',
        route: '/vehicle',
        icon: Icons.home_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'basics',
        title: '기본 지식',
        route: '/vehicle/basics',
        icon: Icons.menu_book_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'mileage',
        title: '주행거리 점검',
        route: '/vehicle/mileage',
        icon: Icons.speed,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'period',
        title: '기간별 점검',
        route: '/vehicle/period',
        icon: Icons.event_available_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'seasonal',
        title: '계절·시기별',
        route: '/vehicle/seasonal',
        icon: Icons.wb_sunny_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'engine',
        title: '엔진',
        route: '/vehicle/engine',
        icon: Icons.settings_suggest_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'cooling',
        title: '냉각계통',
        route: '/vehicle/cooling',
        icon: Icons.ac_unit,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'fuel',
        title: '연료계통',
        route: '/vehicle/fuel',
        icon: Icons.local_gas_station_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'battery',
        title: '배터리',
        route: '/vehicle/battery',
        icon: Icons.battery_charging_full,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'brakes',
        title: '브레이크',
        route: '/vehicle/brakes',
        icon: Icons.do_not_touch_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'tires',
        title: '타이어',
        route: '/vehicle/tires',
        icon: Icons.tire_repair,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'steering',
        title: '조향·서스펜션',
        route: '/vehicle/steering',
        icon: Icons.explore_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'transmission',
        title: '변속기',
        route: '/vehicle/transmission',
        icon: Icons.settings_input_component,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'ac',
        title: '에어컨',
        route: '/vehicle/ac',
        icon: Icons.thermostat,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'lights',
        title: '등화장치',
        route: '/vehicle/lights',
        icon: Icons.lightbulb_outline,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'consumables',
        title: '소모품',
        route: '/vehicle/consumables',
        icon: Icons.inventory_2_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'symptoms',
        title: '증상 가이드',
        route: '/vehicle/symptoms',
        icon: Icons.healing_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'warnings',
        title: '경고등',
        route: '/vehicle/warnings',
        icon: Icons.warning_amber_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'emergency',
        title: '응급 대응',
        route: '/vehicle/emergency',
        icon: Icons.emergency_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'wash',
        title: '세차·관리',
        route: '/vehicle/wash',
        icon: Icons.local_car_wash_outlined,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'used-car',
        title: '중고차 점검',
        route: '/vehicle/used-car',
        icon: Icons.car_rental,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'ev',
        title: '전기차',
        route: '/vehicle/ev',
        icon: Icons.ev_station,
        accentColor: BrandColors.autoBlue,
      ),
      MenuItem(
        id: 'inspection-tax',
        title: '검사·세금',
        route: '/vehicle/inspection-tax',
        icon: Icons.receipt_long_outlined,
        accentColor: BrandColors.autoBlue,
      ),
    ],
  );

  static const farm = MenuGroup(
    id: 'farm',
    title: '농기계',
    icon: Icons.agriculture_outlined,
    accentColor: BrandColors.agriGreen,
    items: [
      MenuItem(
        id: 'farm-home',
        title: '농기계 홈',
        route: '/farm',
        icon: Icons.home_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'basics',
        title: '기본 지식',
        route: '/farm/basics',
        icon: Icons.menu_book_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'pre-work',
        title: '작업 전 점검',
        route: '/farm/pre-work',
        icon: Icons.playlist_add_check,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'post-work',
        title: '작업 후 점검',
        route: '/farm/post-work',
        icon: Icons.fact_check_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'hours',
        title: '시간 기준 정비',
        route: '/farm/hours',
        icon: Icons.timer_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'seasonal',
        title: '계절·작기별',
        route: '/farm/seasonal',
        icon: Icons.eco_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'storage',
        title: '보관·동계',
        route: '/farm/storage',
        icon: Icons.warehouse_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'tractor',
        title: '트랙터',
        route: '/farm/tractor',
        icon: Icons.agriculture,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'cultivator',
        title: '경운기',
        route: '/farm/cultivator',
        icon: Icons.grass,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'tiller',
        title: '관리기',
        route: '/farm/tiller',
        icon: Icons.yard_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'transplanter',
        title: '이앙기',
        route: '/farm/transplanter',
        icon: Icons.spa_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'combine',
        title: '콤바인',
        route: '/farm/combine',
        icon: Icons.grain,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'brush',
        title: '예초기',
        route: '/farm/brush',
        icon: Icons.content_cut,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'sprayer',
        title: '동력분무기',
        route: '/farm/sprayer',
        icon: Icons.water_drop_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'pump',
        title: '양수기',
        route: '/farm/pump',
        icon: Icons.water,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'chainsaw',
        title: '체인톱',
        route: '/farm/chainsaw',
        icon: Icons.carpenter_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'rotary',
        title: '로터리',
        route: '/farm/rotary',
        icon: Icons.rotate_right,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'engine',
        title: '엔진',
        route: '/farm/engine',
        icon: Icons.settings_suggest_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'hydraulics',
        title: '유압',
        route: '/farm/hydraulics',
        icon: Icons.compress,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'pto',
        title: 'PTO',
        route: '/farm/pto',
        icon: Icons.settings_input_hdmi,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'battery',
        title: '배터리',
        route: '/farm/battery',
        icon: Icons.battery_charging_full,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'tires',
        title: '타이어·궤도',
        route: '/farm/tires',
        icon: Icons.tire_repair,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'consumables',
        title: '소모품',
        route: '/farm/consumables',
        icon: Icons.inventory_2_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'symptoms',
        title: '증상 가이드',
        route: '/farm/symptoms',
        icon: Icons.healing_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'safety',
        title: '안전',
        route: '/farm/safety',
        icon: Icons.health_and_safety_outlined,
        accentColor: BrandColors.agriGreen,
      ),
      MenuItem(
        id: 'transport',
        title: '이동·운반',
        route: '/farm/transport',
        icon: Icons.local_shipping_outlined,
        accentColor: BrandColors.agriGreen,
      ),
    ],
  );

  static const knowledge = MenuGroup(
    id: 'knowledge',
    title: '지식',
    icon: Icons.school_outlined,
    accentColor: BrandColors.teal,
    items: [
      MenuItem(
        id: 'oil',
        title: '오일',
        route: '/knowledge/oil',
        icon: Icons.opacity,
      ),
      MenuItem(
        id: 'battery',
        title: '배터리',
        route: '/knowledge/battery',
        icon: Icons.battery_full,
      ),
      MenuItem(
        id: 'tire',
        title: '타이어',
        route: '/knowledge/tire',
        icon: Icons.tire_repair,
      ),
      MenuItem(
        id: 'fuel',
        title: '연료',
        route: '/knowledge/fuel',
        icon: Icons.local_gas_station,
      ),
      MenuItem(
        id: 'tools',
        title: '공구',
        route: '/knowledge/tools',
        icon: Icons.build_outlined,
      ),
      MenuItem(
        id: 'measuring',
        title: '계측',
        route: '/knowledge/measuring',
        icon: Icons.straighten,
      ),
      MenuItem(
        id: 'units',
        title: '단위·환산',
        route: '/knowledge/units',
        icon: Icons.calculate_outlined,
      ),
      MenuItem(
        id: 'safety-rules',
        title: '안전 수칙',
        route: '/knowledge/safety-rules',
        icon: Icons.policy_outlined,
      ),
      MenuItem(
        id: 'shop-prep',
        title: '정비소 준비',
        route: '/knowledge/shop-prep',
        icon: Icons.storefront_outlined,
      ),
      MenuItem(
        id: 'sources',
        title: '출처·참고',
        route: '/knowledge/sources',
        icon: Icons.source_outlined,
      ),
    ],
  );

  static List<MenuGroup> get allGroups => [common, vehicle, farm, knowledge];

  static List<MenuItem> get allItems =>
      allGroups.expand((g) => g.items).toList();

  static MenuItem? findByRoute(String location) {
    final path = location.split('?').first;
    for (final item in allItems) {
      if (item.route == path) return item;
    }
    // 가장 긴 prefix 매칭
    MenuItem? best;
    for (final item in allItems) {
      if (path.startsWith(item.route) &&
          (best == null || item.route.length > best.route.length)) {
        best = item;
      }
    }
    return best;
  }

  static MenuItem? findById(String id) {
    for (final item in allItems) {
      if (item.id == id) return item;
    }
    return null;
  }
}
