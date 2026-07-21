import '../models/app_data.dart';
import '../models/enums.dart';

class SeasonRecommendation {
  const SeasonRecommendation({
    required this.id,
    required this.title,
    required this.description,
    required this.domain,
    this.priority = 0,
  });

  final String id;
  final String title;
  final String description;
  final ContentDomain domain;
  final int priority;
}

/// 현재 월·등록 장비 기반 계절·농번기 추천.
class SeasonalRecommendationService {
  const SeasonalRecommendationService();

  List<SeasonRecommendation> recommend({
    required UserAppData data,
    DateTime? now,
  }) {
    final n = now ?? DateTime.now();
    final month = n.month;
    final items = <SeasonRecommendation>[];
    final hasVehicle = data.vehicles.isNotEmpty;
    final hasFarm = data.farmMachines.isNotEmpty;
    final farmingMonths = data.settings.farmingSeasonMonths;

    if (hasVehicle) {
      if (month >= 3 && month <= 5) {
        items.add(
          const SeasonRecommendation(
            id: 'v-spring',
            title: '봄철 황사·필터 점검',
            description:
                '에어클리너·에어컨필터 오염을 확인하고, 와이퍼·워셔액을 점검하세요. 주기는 차량 설명서를 우선합니다.',
            domain: ContentDomain.vehicle,
            priority: 2,
          ),
        );
      }
      if (month >= 6 && month <= 7) {
        items.add(
          const SeasonRecommendation(
            id: 'v-rain',
            title: '장마철 와이퍼·타이어·등화',
            description: '와이퍼 고무, 타이어 홈 깊이·공기압, 전조등·미등을 확인하세요. 침수 도로 운행은 피하세요.',
            domain: ContentDomain.vehicle,
            priority: 3,
          ),
        );
      }
      if (month >= 7 && month <= 8) {
        items.add(
          const SeasonRecommendation(
            id: 'v-summer',
            title: '여름철 냉각·에어컨·배터리',
            description:
                '냉각수 수준과 누수, 에어컨 성능, 배터리 상태를 확인하세요. 과열 시 안전 장소에 정차하세요.',
            domain: ContentDomain.vehicle,
            priority: 3,
          ),
        );
      }
      if (month == 11 || month == 12 || month <= 2) {
        items.add(
          const SeasonRecommendation(
            id: 'v-winter',
            title: '겨울철 냉각수·배터리·타이어',
            description:
                '부동액 농도, 배터리, 타이어 상태와 비상용품을 확인하세요. 장기 미운행 후에는 시동·누유를 점검하세요.',
            domain: ContentDomain.vehicle,
            priority: 3,
          ),
        );
      }
      items.add(
        const SeasonRecommendation(
          id: 'v-longtrip',
          title: '장거리 운행 전 점검',
          description: '엔진오일, 냉각수, 타이어, 브레이크, 등화, 워셔액을 확인하고 설명서의 장거리 점검을 따르세요.',
          domain: ContentDomain.vehicle,
          priority: 1,
        ),
      );
    }

    if (hasFarm) {
      final inFarming = farmingMonths.contains(month);
      if (month >= 2 && month <= 4) {
        items.add(
          const SeasonRecommendation(
            id: 'f-spring',
            title: '봄 농번기 전 시운전',
            description:
                '배터리, 오일, 냉각수, 타이어·궤도, 작업기, 안전장치와 PTO 커버를 확인하세요. 기종 설명서를 우선합니다.',
            domain: ContentDomain.farm,
            priority: 4,
          ),
        );
      }
      if (month >= 4 && month <= 6) {
        items.add(
          const SeasonRecommendation(
            id: 'f-transplant',
            title: '모내기 전 이앙·작업기 점검',
            description: '이앙기·작업기 연결부, 유압, 볼트·너트를 확인하고 작업 전 체크리스트를 완료하세요.',
            domain: ContentDomain.farm,
            priority: 3,
          ),
        );
      }
      if (month >= 7 && month <= 8) {
        items.add(
          const SeasonRecommendation(
            id: 'f-summer',
            title: '여름 고온·우천 관리',
            description:
                '과열 예방, 에어클리너·냉각계통 청소, 습기·부식에 주의하세요. 엔진 가동 중 회전체에 접근하지 마세요.',
            domain: ContentDomain.farm,
            priority: 3,
          ),
        );
      }
      if (month >= 9 && month <= 11) {
        items.add(
          const SeasonRecommendation(
            id: 'f-harvest',
            title: '수확기 전·화재예방',
            description: '콤바인 등 수확기 먼지·볏짚 제거, 작업등, 벨트·체인을 점검하고 화재 위험을 줄이세요.',
            domain: ContentDomain.farm,
            priority: 4,
          ),
        );
      }
      if (!inFarming || month == 12 || month <= 2) {
        items.add(
          const SeasonRecommendation(
            id: 'f-storage',
            title: '겨울철 장기보관·재가동',
            description:
                '세척·건조·윤활, 연료·배터리 관리, 타이어 하중을 확인하고 재사용 전 점검을 하세요. 보관 방법은 설명서를 따릅니다.',
            domain: ContentDomain.farm,
            priority: 3,
          ),
        );
      }
      if (inFarming) {
        items.add(
          const SeasonRecommendation(
            id: 'f-busy',
            title: '농번기 중 일일·작업 전후 점검',
            description: '작업 전 연료·오일·누유·안전커버, 작업 후 흙·과열·파손 여부를 기록하세요.',
            domain: ContentDomain.farm,
            priority: 2,
          ),
        );
      }
    }

    // 장기 미운행 차량 힌트
    for (final v in data.vehicles) {
      final last = v.lastInspectionAt;
      if (last != null && n.difference(last).inDays > 90) {
        items.add(
          SeasonRecommendation(
            id: 'v-idle-${v.id}',
            title: '${v.displayName} 장기 미운행 후 점검',
            description: '시동·누유·타이어·배터리·브레이크를 확인하고 필요 시 전문가 점검을 받으세요.',
            domain: ContentDomain.vehicle,
            priority: 2,
          ),
        );
      }
    }

    items.sort((a, b) => b.priority.compareTo(a.priority));
    return items;
  }
}
