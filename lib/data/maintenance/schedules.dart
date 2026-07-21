import 'package:sotong_car/models/content.dart';
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/data/common_source.dart';

final List<MileageSchedule> mileageSchedules = [
  MileageSchedule(
    id: 'ms-001',
    title: '5,000km — 1차 기본 점검',
    description:
        '신차 초기·짧은 주기 점검으로 엔진오일·필터·타이어·등화 상태를 확인합니다. '
        '도심 단거리 위주 운행은 오일 열화가 빨라질 수 있어 주기 단축을 고려하세요. '
        '이상 소음·누유·경고등은 특정 고장이 아닌 점검 필요의 가능한 원인일 수 있습니다.',
    mileageKm: 5000,
    items: [
      '엔진오일·오일 레벨·누유 육안 점검',
      '타이어 공기압·마모·편마모 확인',
      '브레이크 패드 두께·디스크 상태',
      '와이퍼·워셔액·등화·경고등 점검',
      '배터리 단자·냉각수 레벨(냉각 후) 확인',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-002',
    title: '10,000km — 정기 소모품 교환',
    description:
        '많은 차종에서 1차 엔진오일·오일 필터 교환 시점입니다. '
        '에어 필터·브레이크 상태도 함께 점검하면 이후 주행 안전에 도움이 됩니다. '
        '하이브리드·전기차는 HV 계통 DIY 점검 없이 12V·냉각·타이어 위주로 확인하세요.',
    mileageKm: 10000,
    items: [
      '엔진오일·오일 필터 교환',
      '에어 필터 상태 점검(필요 시 교환)',
      '브레이크 패드·디스크·액량',
      '타이어 로테이션·밸런스 점검',
      '서스펜션·조향계 누유·유격',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-003',
    title: '20,000km — 흡기·실내·제동 점검',
    description:
        '에어·캐빈 필터 교환, 브레이크·서스펜션 본격 점검 시점입니다. '
        '진동·소음·연비 악화는 여러 부품 마모의 가능한 원인이 될 수 있어 '
        '단일 항목만 보지 말고 종합 점검을 권장합니다.',
    mileageKm: 20000,
    items: [
      '에어 필터·캐빈 필터 교환',
      '브레이크 패드·로터·액 상태',
      '구동 벨트·텐셔너·풀리',
      '휠 정렬·타이어 마모 패턴',
      '배터리 전압·충전 상태',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '휠·브레이크 작업 시 잭 스탠드로 차체를 보조 지지하세요.',
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-004',
    title: '30,000km — 연료·냉각·미션 점검',
    description:
        '연료 필터·냉각수 농도·ATF 상태 등 동력전달·냉각 계통을 점검합니다. '
        '변속 충격·과열·냉각수 감소는 각각 다른 계통 이상의 가능한 원인일 수 있습니다. '
        '차종별 권장 항목이 크게 다르므로 설명서를 우선 확인하세요.',
    mileageKm: 30000,
    items: [
      '연료 필터 상태(차종별 교환 주기)',
      '냉각수 농도·레벨·호스 노후',
      'ATF·미션 오일 레벨·색·냄새',
      '점화 플러그·점화 코일(가솔린)',
      '서스펜션·볼조인트·누유',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-005',
    title: '40,000km — 제동·구동계 중간 점검',
    description:
        '브레이크액 교환·구동 벨트·미션 오일 등 중간 정비 시점입니다. '
        '제동력 저하·슬립·소음은 패드·액·디스크 복합 마모의 가능한 원인일 수 있습니다. '
        '디젤 차량은 DPF·EGR 관련 경고 이력도 함께 확인하세요.',
    mileageKm: 40000,
    items: [
      '브레이크액 교환(점검 기준)',
      '구동 벨트·워터 펌프(동시 교환 여부)',
      '미션·디퍼렌셜 오일(해당 차종)',
      '연료계·배기계 누유·경고 이력',
      '에어컨 냉매·필터·성능',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '브레이크·휠 작업 시 잭 스탠드 사용과 토크 규격 준수를 지키세요.',
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-006',
    title: '60,000km — 점화·냉각·미션 본격 교환',
    description:
        '점화 플러그·브레이크액·냉각수·ATF 등 장기 소모품 교환 시점입니다. '
        '시동 불량·과열·변속 이상은 여러 소모품 노후의 가능한 원인이 될 수 있습니다. '
        '교환 주기는 운행 환경·차종에 따라 앞당겨질 수 있습니다.',
    mileageKm: 60000,
    items: [
      '점화 플러그·점화계(가솔린·LPG)',
      '브레이크액·냉각수 교환',
      'ATF·미션·디퍼렌셜 오일',
      '연료 필터·인젝터 상태',
      '서스펜션·조향·구동축 누유',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-007',
    title: '80,000km — 구동·냉각·전장 종합',
    description:
        '구동 벨트·미션 오일·배터리 등 고주행 차량의 종합 점검 시점입니다. '
        '충전 경고·에어컨 약함·조향 소음은 각기 다른 계통 이상의 가능한 원인입니다. '
        '전기차는 HV 배터리·고전압 케이블 DIY 점검 없이 일반 소모품 위주로 확인하세요.',
    mileageKm: 80000,
    items: [
      '구동 벨트·텐셔너·아이들러',
      'ATF·CVT·미션 오일(차종별)',
      '배터리 CCA·충전·교체 검토',
      '에어컨 가스 누설·성능(전문 점검)',
      '서스펜션·볼조인트·누유·유격',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '전기차·하이브리드 HV 계통은 사용자 DIY 분해·측정을 하지 마세요.',
    manufacturerManualPriority: true,
  ),
  MileageSchedule(
    id: 'ms-008',
    title: '100,000km — 타이밍·대형 정비 검토',
    description:
        '타이밍 벨트·워터 펌프·클러치 등 고비용·고위험 정비 시점입니다. '
        '벨트 파손·과열·출력 저하는 각각 심각한 손상의 가능한 원인이 될 수 있어 '
        '설명서 교환 주기를 넘기지 않도록 관리하세요. '
        '타이밍 벨트 작업은 전문 정비소를 권장합니다.',
    mileageKm: 100000,
    items: [
      '타이밍 벨트·체인·텐셔너(해당 엔진)',
      '워터 펌프·서모스탯(동시 교환 검토)',
      '클러치·CVT·미션 상태',
      '연료·배기·DPF·촉매(디젤·가솔린)',
      '서스펜션·조향·브레이크 전체',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.critical,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '타이밍 벨트·미션 대형 작업은 DIY보다 전문 정비를 권장합니다. '
        '휠·하부 작업 시 잭 스탠드를 사용하세요.',
    manufacturerManualPriority: true,
  ),
];

final List<HourSchedule> hourSchedules = [
  HourSchedule(
    id: 'hs-001',
    title: '50시간 — 일일·주간 점검',
    description:
        '농번기 시작 전·작업 직후 기본 점검으로 누유·체결·안전 장치를 확인합니다. '
        '소음·진동·연료 냄새는 여러 부품 이상의 가능한 원인일 수 있습니다. '
        'PTO·샤프트·회전부 작업은 반드시 엔진 정지 후에 하세요.',
    hours: 50,
    items: [
      '엔진오일·유압·냉각수 레벨(냉각·정지 후)',
      '연료·유압·냉각 누유 육안(손으로 막지 않기)',
      '타이어·휠 볼트·3점 링크 핀·클립',
      'PTO 덮개·안전핀·샤프트 볼트',
      '에어 클리너·그리스 주유구 주유',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '유압 누유를 손으로 확인하지 마세요. '
        'PTO·회전부 점검은 엔진 정지·PTO 분리 후에만 하세요.',
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-002',
    title: '100시간 — 엔진·필터 1차 교환',
    description:
        '많은 농기계에서 1차 엔진오일·오일 필터 교환 시점입니다. '
        '에어 필터·연료 필터 상태도 함께 확인하면 시동·출력 문제 예방에 도움이 됩니다. '
        '출력 저하·흑연은 흡기·연료·점화 계통 이상의 가능한 원인일 수 있습니다.',
    hours: 100,
    items: [
      '엔진오일·오일 필터 교환',
      '에어 클리너 청소·교환',
      '연료 필터·수분 분리기 점검',
      'V벨트·구동 벨트 장력·균열',
      '배터리·단자·충전 상태',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-003',
    title: '200시간 — 작업기·구동계 점검',
    description:
        '로터리 날·회전날·벨트·그리스 등 작업기와 구동계 중간 점검 시점입니다. '
        '진동·이탈·경운 불균일은 날 마모·베어링·볼트 풀림의 가능한 원인일 수 있습니다. '
        '작업기 분해·날 교환은 PTO 분리·엔진 정지 후에만 수행하세요.',
    hours: 200,
    items: [
      '로터리·쟁기 날 마모·볼트 체결',
      '관리기 회전날·베어링 소음',
      'PTO 샤프트·U-joint 그리스',
      '연료 필터·호스·클램프',
      '점화 플러그(가솔린 기종)',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '작업기 날·PTO 작업은 엔진 가동 중 절대 하지 마세요.',
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-004',
    title: '250시간 — 유압·냉각 중간 점검',
    description:
        '유압유·냉각수·필터 상태를 본격 점검하는 시점입니다. '
        '작동 느림·과열·냉각수 감소는 유압·냉각 계통 이상의 가능한 원인일 수 있습니다. '
        '유압 호스·피팅은 가압·가동 상태에서 만지지 마세요.',
    hours: 250,
    items: [
      '유압유 레벨·색·냄새·필터',
      '유압 호스·O-ring 누유(육안만)',
      '냉각수 농도·라디에이터 fin 청소',
      'HST·미션 오일 레벨',
      '3점 링크·실린더 핀·그리스',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '유압 누유를 손·얼굴로 막거나 가압 상태에서 조이지 마세요. '
        '뜨거운 냉각계는 식힌 뒤 개방하세요.',
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-005',
    title: '500시간 — 유압·냉각·미션 교환',
    description:
        '유압유·유압 필터·냉각수·HST 오일 등 장기 교환 시점입니다. '
        '펌프 소음·조향 무거움·미션 슬립은 오일 노후의 가능한 원인일 수 있습니다. '
        '오일 규격 혼용은 펌프·밸브 손상 위험이 있으니 설명서를 따르세요.',
    hours: 500,
    items: [
      '유압유·유압 필터 교환',
      '냉각수 교환·호스·클램프',
      'HST·미션 오일(해당 기종)',
      '구동·V벨트·텐셔너',
      '연료 호스·탱크 이물·누유',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-006',
    title: '750시간 — 작업기·방제·전장 점검',
    description:
        '콤바인·분무기·예초기 등 부착 장비와 전장 계통을 종합 점검합니다. '
        '분무 불균일·충전 불량·작업기 진동은 각기 다른 소모품·전장 이상의 가능한 원인입니다. '
        '농약·연료 작업 시 보호구와 환기를 확보하세요.',
    hours: 750,
    items: [
      '분무기 노즐·호스·펌프·누설',
      '예초기·체인톱 날·체인·오일',
      '발전기·알터네이터·배선·퓨즈',
      '작업기 베어링·오일씰·그리스',
      '좌석·안전벨트·ROPS·후사경',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '방제·연료 작업 시 보호구 착용, PTO·회전부는 엔진 정지 후 점검하세요.',
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-007',
    title: '1,000시간 — 대형 정비·누적 점검',
    description:
        '고시간 누적 후 엔진·유압·미션·작업기를 종합 점검·교환하는 시점입니다. '
        '복합 증상(출력 저하+진동+누유)은 여러 계통 동시 노후의 가능한 원인일 수 있습니다. '
        '대형 수리 전 정비 이력·누유 위치를 기록해 두면 진단에 도움이 됩니다.',
    hours: 1000,
    items: [
      '엔진오일·필터·연료·에어 필터',
      '유압유·필터·호스·실린더 누유',
      'HST·미션·브레이크(해당 기종)',
      'PTO·클러치·샤프트·베어링',
      '작업기 날·볼트·베어링 전체',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.critical,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        'PTO·유압·회전부 작업은 엔진 정지·압력 해제 후에만 하세요. '
        '유압 누유를 손으로 막지 마세요.',
    manufacturerManualPriority: true,
  ),
  HourSchedule(
    id: 'hs-008',
    title: '1,500시간 — 시즌 종료·장기 보관 전',
    description:
        '농번 종료·겨울 보관 전 종합 점검으로 다음 시즌 대비를 합니다. '
        '장기 보관 중 연료 변질·배터리 방전·유압 누유는 방치 손상의 가능한 원인이 될 수 있습니다. '
        '보관 전 연료 처리·배터리 분리·타이어 공기압을 설명서에 맞게 준비하세요.',
    hours: 1500,
    items: [
      '연료 탱크·필터·안정제(보관 시)',
      '배터리 전압·단자·보관 방법',
      '유압·냉각·엔진 누유 최종 점검',
      '작업기 세척·그리스·방청',
      '타이어·휠·주차 브레이크·핀',
    ],
    domain: ContentDomain.farm,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
];

final List<SeasonalGuide> seasonalGuides = [
  SeasonalGuide(
    id: 'sz-001',
    title: '봄 — 농번·출퇴근 전 점검',
    description:
        '해빙·황사·농번 시작 전 차량·농기계를 일괄 점검합니다. '
        '겨울 방치 후 배터리·타이어·냉각수·유압 누유는 각각 다른 계통 이상의 가능한 원인일 수 있습니다. '
        '장마·볕·먼지가 많은 시기를 대비해 필터·와이퍼도 미리 확인하세요.',
    season: Season.spring,
    items: [
      '배터리·시동·충전 상태',
      '타이어 공기압·편마모·스터드 잔존(해당 시)',
      '와이퍼·워셔액·에어·캐빈 필터',
      '농기계 PTO·샤프트·작업기 체결',
      '에어컨 미리 가동·냄새·풍량 점검',
    ],
    domain: ContentDomain.common,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-002',
    title: '여름 — 냉각·에어컨·과열 대비',
    description:
        '고온·에어컨 풀가동·장시간 공회전 시즌에 냉각·공조 계통을 집중 관리합니다. '
        '과열·에어컨 약함·냉각 팬 소음은 냉각수·라디에이터·냉매 각각의 가능한 원인일 수 있습니다. '
        '농기계는 라디에이터 fin 먼지와 유압 오일 온도도 함께 확인하세요.',
    season: Season.summer,
    items: [
      '냉각수 농도·레벨·호스·라디에이터',
      '에어컨 필터·냉매·컨덴서 주변 청결',
      '타이어 공기압(고온 팽창)·트레드',
      '농기계 라디에이터·냉각 팬·먼지',
      '실내·트렁크 소화기·비상키트',
    ],
    domain: ContentDomain.common,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '뜨거운 냉각계·라디에이터 캡 개방 시 화상 위험이 있습니다.',
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-003',
    title: '장마철 — 습기·침수·부식 대비',
    description:
        '빗길·진흙·침수 위험이 높은 시기에 제동·전장·하부를 점검합니다. '
        '브레이크 약함·경고등·시동 불량은 습기·침수·단자 부식의 가능한 원인일 수 있습니다. '
        '침수·물에 잠긴 후에는 즉시 사용을 중단하고 전문 점검을 받으세요.',
    season: Season.rainy,
    items: [
      '브레이크 패드·디스크·액·ABS 경고',
      '타이어 트레드·배수·공기압',
      '배터리·퓨즈·배선·흔들림·부식',
      '와이퍼·등화·흡기·에어 필터',
      '하부·머플러·연료·유압 누유(육안)',
    ],
    domain: ContentDomain.common,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '침수·깊은 물 통과 후 HV·12V 계통 DIY 분해 없이 정비소 점검을 받으세요. '
        '유압·연료 누유를 손으로 막지 마세요.',
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-004',
    title: '가을 — 수확·낙엽·야간 운행',
    description:
        '수확·낙엽·일몰 이른 시기에 등화·와이퍼·필터·작업기를 점검합니다. '
        '시야 불량·출력 저하·연료 문제는 등화·흡기·연료 계통 이상의 가능한 원인일 수 있습니다. '
        '콤바인·트랙터 야간 작업 시 조명·후사경·ROPS를 확인하세요.',
    season: Season.autumn,
    items: [
      '헤드·브레이크·후미·작업등',
      '와이퍼·유리·워셔액',
      '에어·연료 필터·배기·DPF(디젤)',
      '농기계 작업등·경광등·후사경',
      '타이어·체인·4WD·디퍼렌셜(해당 시)',
    ],
    domain: ContentDomain.common,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-005',
    title: '겨울 — 시동·냉각·실내 난방',
    description:
        '저온 시동·히터·부동액 농도·타이어를 집중 점검합니다. '
        '시동 불량·히터 약함·과열은 배터리·냉각수·서모스탯 각각의 가능한 원인일 수 있습니다. '
        '전기차·하이브리드는 HV 예열·충전 상태는 앱·설명서로 확인하고 DIY 개방은 피하세요.',
    season: Season.winter,
    items: [
      '배터리 CCA·단자·보조 배터리(해당)',
      '부동액 농도·레벨·히터·서모스탯',
      '겨울 타이어·스터드·공기압',
      '와이퍼·결빙·워셔액(동결 방지)',
      '실내 필터·공기 순환·유리 김 서림',
    ],
    domain: ContentDomain.common,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '전기차·하이브리드 HV 계통 DIY 점검·개방을 하지 마세요.',
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-006',
    title: '장거리 운행 전 — 차량 종합 점검',
    description:
        '고속도로·장시간 운행 전 타이어·제동·냉각·전장·비상용품을 점검합니다. '
        '진동·과열·연료 경고는 고속·장시간 부하의 가능한 원인일 수 있어 '
        '출발 전 정비소 점검을 권장합니다.',
    season: Season.longTrip,
    items: [
      '타이어·스페어·공기압·볼트 토크',
      '브레이크·액·패드·디스크',
      '엔진오일·냉각수·ATF·워셔액',
      '배터리·등화·와이퍼·경고등',
      '삼각대·공구·응급키트·보험·견인',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '타이어·휠 작업 시 잭 스탠드로 보조 지지하세요.',
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-007',
    title: '휴가철 — 장기 주차·캠핑·견인',
    description:
        '장기 주차·캠핑카·트레일러 견인 전후 점검 가이드입니다. '
        '방전·브레이크 닳음·과열은 장기 주차·견인 부하의 가능한 원인일 수 있습니다. '
        '견인 시 차종별 허용 중량·브레이크 보조 규정을 설명서에서 확인하세요.',
    season: Season.vacation,
    items: [
      '장기 주차 배터리·타이어 flat spot',
      '견인·트레일러 히치·배선·등화',
      '브레이크·미션·냉각(견인 차량)',
      '캠핑·전기 사용 12V·인버터(과부하 주의)',
      '에어컨·냉장·보조 배터리(해당)',
    ],
    domain: ContentDomain.vehicle,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  SeasonalGuide(
    id: 'sz-008',
    title: '폭설·한파 전후 — 한랭·제설 대비',
    description:
        '폭설·한파·제설 작업 전후 차량·농기계를 점검합니다. '
        '시동 불량·유압 느림·배터리 방전은 저온·점도 증가·방전의 가능한 원인일 수 있습니다. '
        '제설 작업 시 PTO·블레이드는 엔진 정지 후 점검하고 보호구를 착용하세요.',
    season: Season.snowCold,
    items: [
      '배터리·시동 보조액·예열(디젤)',
      '겨울 타이어·체인·4WD·디퍼렌셜',
      '부동액·유압·엔진오일 점도(해당 기종)',
      '와이퍼·히터·유리·도어 고무',
      '농기계 제설 날·PTO·연료·방동',
    ],
    domain: ContentDomain.common,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '제설·PTO 작업은 엔진 가동 중 손·도구를 넣지 마세요. '
        '유압·연료 누유를 손으로 막지 마세요.',
    manufacturerManualPriority: true,
  ),
];
