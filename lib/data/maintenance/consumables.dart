import 'package:sotong_car/models/content.dart';
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/data/common_source.dart';

final List<Consumable> vehicleConsumables = [
  Consumable(
    id: 'vc-001',
    title: '엔진오일',
    description:
        '엔진 내부 마찰을 줄이고 열을 식히는 핵심 윤활유입니다. '
        '주행거리·운행 패턴·기후에 따라 점도가 달라지며, '
        '교환 주기를 넘기면 윤활 성능 저하로 엔진 마모가 빨라질 수 있습니다. '
        '오일색이 검게 변하거나 점도가 묽어진 것만으로는 상태를 단정할 수 없으므로 '
        '제조사 권장 주기와 점검 게이지·오일 레벨을 함께 확인하세요. '
        '디젤·터보·하이브리드 등 파워트레인에 맞는 규격을 사용해야 합니다.',
    domain: ContentDomain.vehicle,
    category: '엔진',
    intervalKm: 10000,
    intervalMonths: 12,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-002',
    title: '오일 필터',
    description:
        '엔진오일 속 미세 이물질·슬러지를 걸러내는 필터입니다. '
        '막히거나 포화되면 오일 순환 저하로 엔진 보호 효과가 떨어질 수 있습니다. '
        '오일 교환 시 함께 교체하는 것이 일반적이며, '
        '필터 체결 불량은 누유·오일 압력 이상의 가능한 원인이 될 수 있습니다. '
        '오일 교환 작업 전 엔진을 충분히 식힌 뒤 작업하세요.',
    domain: ContentDomain.vehicle,
    category: '엔진',
    intervalKm: 10000,
    intervalMonths: 12,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-003',
    title: '에어 필터',
    description:
        '흡입 공기의 먼지·이물질을 걸러 엔진 연소 효율을 돕습니다. '
        '오염이 심하면 출력 저하·연비 악화·가속 불량의 가능한 원인이 될 수 있습니다. '
        '도심·비포장·황사 지역은 교환 주기를 앞당기는 것이 좋습니다. '
        '필터 표면을 두드려 먼지를 털어내는 방식은 일시적이며, '
        '제조사 권장에 따라 교체하는 것이 안전합니다.',
    domain: ContentDomain.vehicle,
    category: '흡기',
    intervalKm: 20000,
    intervalMonths: 24,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-004',
    title: '에어컨·실내 필터(캐빈 필터)',
    description:
        '외부 공기를 실내로 들어올 때 미세먼지·꽃가루·냄새를 걸러냅니다. '
        '오염되면 에어컨 풍량 감소·실내 냄새·유리 김 서림의 가능한 원인이 될 수 있습니다. '
        '장마철·봄철·다목적 차량은 더 자주 점검하는 것이 좋습니다. '
        '필터 위치와 교환 방법은 차종마다 다르므로 설명서를 먼저 확인하세요.',
    domain: ContentDomain.vehicle,
    category: '실내·공조',
    intervalKm: 15000,
    intervalMonths: 12,
    riskLevel: RiskLevel.info,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-005',
    title: '연료 필터',
    description:
        '연료 펌프·인젝터로 들어가는 이물질·수분을 걸러냅니다. '
        '막히면 시동 불량·출력 저하·경고등 점등의 가능한 원인이 될 수 있습니다. '
        '디젤 차량은 수분 분리기 겸용 필터가 있는 경우가 많아 주기 관리가 더 중요합니다. '
        '연료계 작업 시 화기·정전기 주의와 환기를 확보하세요.',
    domain: ContentDomain.vehicle,
    category: '연료',
    intervalKm: 40000,
    intervalMonths: 36,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '연료계 작업 시 엔진·배기계 주변 화기 사용을 금지하고 환기를 확보하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-006',
    title: '점화 플러그',
    description:
        '희박 혼합기에 점화 스파크를 만들어 연소를 시작합니다. '
        '마모·오염 시 시동 불량·실화·연비 악화·경고등의 가능한 원인이 될 수 있습니다. '
        '가솔린·LPG 차량에 해당하며, 점화 코일·케이블 상태도 함께 점검하세요. '
        '플러그 토크와 갭은 제조사 규격을 따르지 않으면 누압·손상 위험이 있습니다.',
    domain: ContentDomain.vehicle,
    category: '점화',
    intervalKm: 60000,
    intervalMonths: 48,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-007',
    title: '브레이크 패드',
    description:
        '디스크·드럼과 마찰해 차량을 감속·정지시키는 마모품입니다. '
        '두께가 얇아지면 제동력 저하·소음·진동·디스크 손상의 가능한 원인이 될 수 있습니다. '
        '도심 단거리·언덕길·견인 운행은 마모가 빨라질 수 있습니다. '
        '패드만 교환해도 되는 경우와 디스크 동시 교환이 필요한 경우가 있으니 '
        '정비소 점검 결과와 설명서를 참고하세요.',
    domain: ContentDomain.vehicle,
    category: '제동',
    intervalKm: 30000,
    intervalMonths: 24,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '휠·브레이크 작업 시 잭만으로 지지하지 말고 잭 스탠드로 보조 지지하세요. '
        '시운전 전 페달 감과 누유 여부를 확인하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-008',
    title: '브레이크액',
    description:
        '유압식 제동계에서 압력을 전달하는 흡습성 유체입니다. '
        '수분 함량이 높아지면 끓는점이 낮아져 장시간 제동·고온 환경에서 '
        '제동력 저하의 가능한 원인이 될 수 있습니다. '
        '색 변화만으로 상태를 판단하기 어려우므로 교환 주기·점검 기준을 따르세요. '
        '누유·페달이 스펀지처럼 느껴지면 즉시 정비를 받으세요.',
    domain: ContentDomain.vehicle,
    category: '제동',
    intervalKm: 60000,
    intervalMonths: 24,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '브레이크액은 도장·플라스틱을 손상시킬 수 있습니다. '
        '누유 시 환기를 확보하고 전문 정비를 권장합니다.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-009',
    title: '냉각수(부동액)',
    description:
        '엔진·히터·터보 등의 열을 라디에이터로 보내 과열을 막습니다. '
        '농도·부족·노후화는 과열·히터 불량·냉각수 누유의 가능한 원인이 될 수 있습니다. '
        '차종별로 Long Life·무기산 등 종류가 다르므로 임의 혼합은 피하세요. '
        '냉각계는 엔진 냉각 후 압력이 낮을 때 레벨을 확인하는 것이 안전합니다.',
    domain: ContentDomain.vehicle,
    category: '냉각',
    intervalKm: 60000,
    intervalMonths: 48,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '뜨거운 냉각계는 압력이 있어 개방 시 화상 위험이 있습니다. 엔진을 식힌 뒤 작업하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-010',
    title: '자동변속기 오일(ATF)',
    description:
        '자동변속기 내부 클러치·밸브·기어를 윤활하고 열을 냅니다. '
        '오염·열화 시 변속 충격·슬립·경고등의 가능한 원인이 될 수 있습니다. '
        '교환 방식(교환·플러시)과 규격(Dexron, CVT 전용 등)은 차종마다 다릅니다. '
        '주행 거동이 이상하면 오일 상태만 보지 말고 전문 점검을 받으세요.',
    domain: ContentDomain.vehicle,
    category: '동력전달',
    intervalKm: 80000,
    intervalMonths: 48,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-011',
    title: '배터리(12V)',
    description:
        '시동·전장·조명에 전력을 공급하는 납·AGM·EFB 등 12V 계통 배터리입니다. '
        '용량 저하·단자 부식은 시동 불량·전압 경고의 가능한 원인이 될 수 있습니다. '
        '단거리·방전·고온·저온 환경은 수명을 단축시킬 수 있습니다. '
        '전기차·하이브리드의 고전압(HV) 배터리는 사용자 DIY 교환·개방 대상이 아닙니다.',
    domain: ContentDomain.vehicle,
    category: '전기',
    intervalMonths: 48,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '전기차·하이브리드 고전압(HV) 계통은 절연 장갑·전문 장비 없이 '
        '임의로 분해·측정·교환하지 마세요. 12V 보조 배터리만 사용자 교환 범위입니다.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-012',
    title: '와이퍼 블레이드',
    description:
        '앞·뒤 유리의 빗물·이물질을 제거해 시야를 확보합니다. '
        '고무 노후는 줄무늬·소음·닦임 불량의 가능한 원인이 될 수 있습니다. '
        '여름철 자외선·겨울철 결빙제도 수명에 영향을 줍니다. '
        '암·어댑터 타입이 차종별로 다르므로 호환 규격을 확인하세요.',
    domain: ContentDomain.vehicle,
    category: '외장',
    intervalMonths: 12,
    riskLevel: RiskLevel.info,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-013',
    title: '타이어',
    description:
        '접지·제동·승차감을 담당하는 마모품으로, 법정 잔깊이(1.6mm) 이하 사용은 위험합니다. '
        '편마모·공기압 부족·진동은 조향·제동 이상의 가능한 원인이 될 수 있습니다. '
        '위치 교환(로테이션)과 휠 밸런스는 수명과 안전에 도움이 됩니다. '
        '겨울·여름용 등 계절 타이어는 사용 환경에 맞게 선택하세요.',
    domain: ContentDomain.vehicle,
    category: '타이어·휠',
    intervalKm: 50000,
    intervalMonths: 60,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '잭으로 들어 올린 뒤 타이어 작업 시 반드시 잭 스탠드로 차체를 보조 지지하세요. '
        '너트 토크는 설명서 규격을 따르세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-014',
    title: '타이밍 벨트',
    description:
        '크랭크축과 캠축 회전을 맞춰 밸브·피스톤 간섭을 막는 구동 벨트입니다. '
        '파단 시 엔진 손상의 가능한 원인이 될 수 있어 교환 주기 준수가 중요합니다. '
        '타이밍 체인·가솔린 직분사 등 벨트가 없는 엔진도 있으니 '
        '본인 차량 구동 방식을 먼저 확인하세요. '
        '워터 펌프·텐셔너 동시 교환을 권장하는 차종이 많습니다.',
    domain: ContentDomain.vehicle,
    category: '엔진',
    intervalKm: 100000,
    intervalMonths: 84,
    riskLevel: RiskLevel.critical,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '타이밍 벨트 작업은 엔진 전면 분해가 필요한 고난도 정비입니다. '
        'DIY보다 전문 정비소·딜러 점검을 권장합니다.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-015',
    title: '구동 벨트(외부)',
    description:
        '발전기·에어컨·파워스티어링 펌프 등 보조 장치를 구동합니다. '
        '균열·광택·소음은 충전 불량·에어컨 미작동·조향 무거움의 가능한 원인이 될 수 있습니다. '
        '자동 텐셔너·아이들러 풀리 상태도 함께 확인하세요. '
        '벨트 라우팅은 차종별로 다르므로 설명서 도면을 참고하세요.',
    domain: ContentDomain.vehicle,
    category: '엔진',
    intervalKm: 80000,
    intervalMonths: 60,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-016',
    title: '미션·디퍼렌셜 오일',
    description:
        '수동변속기·CVT 일부·앞·뒤 디fferential 기어를 윤활합니다. '
        '오염·부족은 변속감 이상·소음·기어 손상의 가능한 원인이 될 수 있습니다. '
        '사륜·하이브리드·전기차는 구동축·감속기 오일이 별도일 수 있습니다. '
        '규격(GL-4, GL-5, 전용 오일 등)을 잘못 넣으면 부품 손상 위험이 있습니다.',
    domain: ContentDomain.vehicle,
    category: '동력전달',
    intervalKm: 60000,
    intervalMonths: 48,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-017',
    title: '파워스티어링 오일',
    description:
        '유압·전동식 스티어링 계통의 윤활·냉각 역할을 합니다. '
        '전동식(EPS) 차량은 별도 오일이 없을 수 있습니다. '
        '레벨 부족·오염은 조향 소음·무거움·누유의 가능한 원인이 될 수 있습니다. '
        '호스·펌프·랙 상태와 함께 점검하는 것이 좋습니다.',
    domain: ContentDomain.vehicle,
    category: '조향',
    intervalKm: 80000,
    intervalMonths: 60,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-018',
    title: '워셔액',
    description:
        '앞·뒤 유리 세정과 노면 이물질 제거에 사용합니다. '
        '부족하면 세정 불가·펌프 손상의 가능한 원인이 될 수 있습니다. '
        '겨울철에는 동결 방지형을 사용하고, 여름에는 벌레·나무 수액 제거용 세정제를 고려하세요. '
        '부동액과 혼동하지 않도록 보관·주입 시 라벨을 확인하세요.',
    domain: ContentDomain.vehicle,
    category: '외장',
    intervalMonths: 6,
    riskLevel: RiskLevel.info,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-019',
    title: '브레이크 디스크(로터)',
    description:
        '패드와 함께 마찰 제동을 수행하는 마모품입니다. '
        '홈·변색·두께 한계 초과는 제동 편차·소음·진동의 가능한 원인이 될 수 있습니다. '
        '패드 교환만으로는 해결되지 않는 경우가 있어 측정·육안 점검이 필요합니다. '
        '디스크 가공(터닝) 가능 여부는 두께와 손상 정도에 따라 다릅니다.',
    domain: ContentDomain.vehicle,
    category: '제동',
    intervalKm: 60000,
    intervalMonths: 48,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '디스크·휠 작업 시 잭 스탠드로 차체를 보조 지지하고, 토크 규격을 준수하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-020',
    title: '에어컨 가스(냉매)',
    description:
        '에어컨 압축기 순환을 통해 냉방을 담당합니다. '
        '누설·부족은 냉기 약함·컴프레서 과부하의 가능한 원인이 될 수 있습니다. '
        '단순 보충만으로는 근본 원인(호스·O링·콘덴서)이 남을 수 있습니다. '
        '냉매 종류(R134a, R1234yf 등)는 차종별로 다르며 혼용·오충전은 금물입니다.',
    domain: ContentDomain.vehicle,
    category: '실내·공조',
    intervalMonths: 60,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '냉매 취급·회수·충전은 전용 장비와 자격이 필요합니다. DIY 개방·주입은 권장하지 않습니다.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-021',
    title: 'DPF·촉매 관련 첨가제(디젤)',
    description:
        '디젤 차량의 DPF 재생 보조·연료계 청소용으로 사용되는 소모성 첨가제입니다. '
        '경고등·재생 불량·출력 저하의 가능한 원인이 쌓인 그을음일 때 '
        '정비소 권고에 따라 사용하는 경우가 있습니다. '
        '임의 과다 사용은 연료계·촉매에 악영향을 줄 수 있으므로 '
        '설명서·정비 이력과 함께 판단하세요.',
    domain: ContentDomain.vehicle,
    category: '배기·환경',
    intervalKm: 20000,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'vc-022',
    title: '전구·퓨즈(전장 소모품)',
    description:
        '헤드램프·브레이크등·실내등 등 조명과 회로 보호에 쓰이는 소모품입니다. '
        '불량 전구·퓨즈는 특정 회로 미작동의 가능한 원인이 될 수 있습니다. '
        'LED·HID 일체형 램프는 교체 방식이 다르며, '
        '전구 교환 시 핸들·커버 분해 순서를 설명서에서 확인하세요. '
        '전기차 고전압 계통과는 별개의 12V 전장 범위입니다.',
    domain: ContentDomain.vehicle,
    category: '전기',
    intervalMonths: 36,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
];

final List<Consumable> farmConsumables = [
  Consumable(
    id: 'fc-001',
    title: '농기계 엔진오일',
    description:
        '트랙터·경운기·관리기 등 농기계 엔진의 윤활·냉각·청정을 담당합니다. '
        '먼지·고온·장시간 공회전은 오일 열화를 빠르게 진행시킬 수 있습니다. '
        '출력 저하·블랙 스모크·오일 소모 증가는 점검 필요의 가능한 원인이 될 수 있습니다. '
        '디젤·가솔린·2행정 등 기종별 규격(SAE, API, JASO)을 반드시 확인하세요.',
    domain: ContentDomain.farm,
    category: '엔진',
    intervalHours: 100,
    intervalMonths: 12,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-002',
    title: '유압유(HST·작업장치)',
    description:
        '리프트·조향·PTO 구동·작업기 유압 실린더에 압력과 윤활을 공급합니다. '
        '오염·수분 유입·점도 이상은 작동 느림·소음·펌프 손상의 가능한 원인이 될 수 있습니다. '
        '농기계 전용 유압유 규격을 사용하고 임의 대체를 피하세요. '
        '누유는 손으로 막거나 가압 상태에서 누출 지점을 만지지 마세요.',
    domain: ContentDomain.farm,
    category: '유압',
    intervalHours: 500,
    intervalMonths: 24,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '유압 누유 점검 시 손·얼굴을 분사 경로에 두지 마세요. '
        '엔진 가동·가압 상태에서 호스·피팅을 만지거나 조이지 마세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-003',
    title: '유압 필터',
    description:
        '유압유 속 금속·먼지·슬러지를 걸러 펌프·밸브·실린더를 보호합니다. '
        '막힘·포화는 유압 응답 지연·과열·부품 마모의 가능한 원인이 될 수 있습니다. '
        '유압유 교환·대량 수리 후에는 필터 교체를 권장하는 기종이 많습니다. '
        '필터 교체 시 유압탱크 주변 청결과 이물 유입 방지가 중요합니다.',
    domain: ContentDomain.farm,
    category: '유압',
    intervalHours: 500,
    intervalMonths: 24,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-004',
    title: '연료 필터·수분 분리기',
    description:
        '농기계 연료의 이물질·수분·슬러지를 제거해 인젝터·펌프를 보호합니다. '
        '막힘·수분 축적은 시동 불량·출력 저하·경고등의 가능한 원인이 될 수 있습니다. '
        '경유 보관 탱크·주유 시 이물 유입에 특히 취약합니다. '
        '필터 교체 전 연료계 압력을 해제하고 화기를 멀리하세요.',
    domain: ContentDomain.farm,
    category: '연료',
    intervalHours: 200,
    intervalMonths: 12,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '연료 작업 시 환기를 확보하고, 엔진·배기계 주변 화기 사용을 금지하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-005',
    title: '에어 클리너·에어 필터',
    description:
        '농경지 먼지·짚·토양 입자가 흡입되지 않도록 걸러냅니다. '
        '막히면 출력 저하·연료 소모 증가·흑연·블랙 스모크의 가능한 원인이 될 수 있습니다. '
        '건식·습식·듀얼 등 필터 형식에 따라 청소·교환 방법이 다릅니다. '
        '압축 공기로 불어낼 때는 안전 고글을 착용하고 필터 손상에 주의하세요.',
    domain: ContentDomain.farm,
    category: '흡기',
    intervalHours: 100,
    intervalMonths: 6,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-006',
    title: '그리스(다목적)',
    description:
        '핀·볼조인트·PTO·3점 링크 등 마찰부의 마모를 줄입니다. '
        '부족하면 소음·유격·갑작스런 파손의 가능한 원인이 될 수 있습니다. '
        '리튬·칼슘·몰리브덴 등 그리스 종류를 혼용하지 마세요. '
        '그리스 주유구 위치는 기종별 설명서를 참고하세요.',
    domain: ContentDomain.farm,
    category: '윤활',
    intervalHours: 50,
    intervalMonths: 6,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-007',
    title: 'PTO 샤프트·U-joint 그리스',
    description:
        '동력전달축(PTO 샤프트)의 십자 조인트·슬리브 윤활에 사용합니다. '
        '그리스 부족·건조는 진동·소음·조인트 파손의 가능한 원인이 될 수 있습니다. '
        '작업기 연결·분리 전에는 반드시 엔진을 끄고 PTO 레버를 중립으로 두세요. '
        '가동 중 손·옷·머리카락이 PTO에 말릴 수 있어 보호 덮개를 유지하세요.',
    domain: ContentDomain.farm,
    category: '동력전달',
    intervalHours: 50,
    intervalMonths: 6,
    riskLevel: RiskLevel.critical,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        'PTO·샤프트 그리스 주입·볼트 체결은 엔진 정지·PTO 분리 상태에서만 하세요. '
        '가동 중 절대 손을 넣지 마세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-008',
    title: '로터리 날(쟁기·경운 날)',
    description:
        '토양을 깊게 뒤집거나 경운하는 로터리·쟁기의 마모품입니다. '
        '마모·균열·변형은 작업 깊이 불균일·진동·이탈의 가능한 원인이 될 수 있습니다. '
        '돌·뿌리·금속 이물질에 의한 손상이 잦으므로 작업 전 지면 점검이 필요합니다. '
        '날 교환·볼트 체결은 작업기 분리·엔진 정지 후에 수행하세요.',
    domain: ContentDomain.farm,
    category: '작업기',
    intervalHours: 200,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '작업기 날·볼트 작업 시 PTO를 분리하고 엔진을 끈 상태에서만 작업하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-009',
    title: '경운기·관리기 V벨트',
    description:
        '엔진 동력을 미션·작업기로 전달하는 고무 벨트입니다. '
        '균열·광택·슬립은 출력 전달 손실·소음·과열의 가능한 원인이 될 수 있습니다. '
        '장력 조정과 풀리 정렬이 수명에 큰 영향을 줍니다. '
        '벨트 교환 시 손가락·옷이 회전부에 끼이지 않도록 엔진을 끄세요.',
    domain: ContentDomain.farm,
    category: '동력전달',
    intervalHours: 300,
    intervalMonths: 24,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-010',
    title: '체인톱 체인·바 오일',
    description:
        '체인톱 가이드 바와 체인 마찰부를 윤활해 과열·마모를 줄입니다. '
        '오일 부족·오염은 체인 파단·바 손상·절단력 저하의 가능한 원인이 될 수 있습니다. '
        '전용 체인 바 오일을 사용하고 엔진 오일 등 임의 대체는 피하세요. '
        '연료·오일 혼합비는 2행정 엔진 설명서를 따르세요.',
    domain: ContentDomain.farm,
    category: '예초·벌목',
    intervalHours: 10,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '체인톱 작업 시 보호복·안전화·헬멧을 착용하고, 절단 방향·발 위치를 항상 확인하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-011',
    title: '농기계 냉각수(부동액)',
    description:
        '수란·라디에이터·워터 펌프를 통해 엔진 과열을 방지합니다. '
        '농번기 장시간 작업·먼지 막힘은 냉각 효율 저하의 가능한 원인이 될 수 있습니다. '
        '라디에이터 fin(핀)은 압력 세척 시 변형되지 않게 주의하세요. '
        '냉각수는 엔진 냉각 후 레벨을 확인하는 것이 안전합니다.',
    domain: ContentDomain.farm,
    category: '냉각',
    intervalHours: 500,
    intervalMonths: 24,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '뜨거운 냉각계 개방 시 고온 액체·증기 분출로 화상 위험이 있습니다.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-012',
    title: '농기계 배터리(12V)',
    description:
        '시동 모터·전장·조명·계기판에 전력을 공급합니다. '
        '방전·단자 부식·진동은 시동 불량·충전 경고의 가능한 원인이 될 수 있습니다. '
        '겨울철·장기 보관 후에는 전압과 단자 체결을 점검하세요. '
        '대형 트랙터의 일부 전장은 24V 병렬일 수 있으니 규격을 확인하세요.',
    domain: ContentDomain.farm,
    category: '전기',
    intervalMonths: 36,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-013',
    title: '엔진 오일 필터',
    description:
        '농기계 엔진오일의 슬러지·카본·금속 미립을 걸러냅니다. '
        '필터 포화는 오일 압력 이상·엔진 보호 저하의 가능한 원인이 될 수 있습니다. '
        '오일 교환 시 함께 교체하는 것이 일반적입니다. '
        '필터 체결 시 개스킷·O링 손상과 과조임에 주의하세요.',
    domain: ContentDomain.farm,
    category: '엔진',
    intervalHours: 100,
    intervalMonths: 12,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-014',
    title: '미션·HST 오일',
    description:
        '변속·주행·조향 일체형(HST) 등 동력전달 계통을 윤활합니다. '
        '오염·부족은 주행 이상·조향 무거움·펌프 손상의 가능한 원인이 될 수 있습니다. '
        '엔진오일과 유압유·HST 전용 오일은 서로 다른 규격인 경우가 많습니다. '
        '오일 종류 혼용은 보증·성능에 영향을 줄 수 있습니다.',
    domain: ContentDomain.farm,
    category: '동력전달',
    intervalHours: 500,
    intervalMonths: 24,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-015',
    title: '예초기 줄·날(낫줄·블레이드)',
    description:
        '예초·제초 작업에서 풀·덤불을 절단하는 소모품입니다. '
        '마모·파손은 절단력 저하·이상 진동·작업기 이탈의 가능한 원인이 될 수 있습니다. '
        '돌·철사·금속 이물질 접촉 시 즉시 교체·점검이 필요합니다. '
        '날 교환 시 스풀·헤드가 회전하지 않도록 엔진·전원을 끄세요.',
    domain: ContentDomain.farm,
    category: '예초·벌목',
    intervalHours: 20,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '예초기 날·줄 교환 시 스파크·화기와 발·손 위치를 확인하고 보호 안경을 착용하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-016',
    title: '동력분무기 노zzle(노즐)',
    description:
        '농약·비료 액을 일정 입자로 분무하는 소모품입니다. '
        '막힘·마모는 분무 불균일·드리프트·약효 저하의 가능한 원인이 될 수 있습니다. '
        '약제 종류·점도에 맞는 노즐 구경을 선택하세요. '
        '농약 취급 시 보호구·환기·라벨 지침을 반드시 따르세요.',
    domain: ContentDomain.farm,
    category: '방제',
    intervalHours: 50,
    intervalMonths: 12,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '농약 분무·세척 시 호흡기·장갑 등 보호구를 착용하고, 바람·주변 작물을 확인하세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-017',
    title: '트랙터·콤바인 구동 벨트',
    description:
        '냉각 팬·발전기·알터네이터·일부 작업기 구동에 사용됩니다. '
        '균열·광택·탈락은 충전 불량·과열·작업 중단의 가능한 원인이 될 수 있습니다. '
        '자동 텐셔너·아이들러 풀리와 함께 점검하세요. '
        '벨트 교환·장력 조정은 엔진 정지 후에만 수행하세요.',
    domain: ContentDomain.farm,
    category: '엔진',
    intervalHours: 400,
    intervalMonths: 36,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-018',
    title: '연료 호스·클램프',
    description:
        '연료 탱크에서 엔진까지 연료를 전달하는 고무·금속 호스와 체결 부품입니다. '
        '노후·균열·클램프 풀림은 연료 누출·시동 불량의 가능한 원인이 될 수 있습니다. '
        '경유 누출은 화재 위험이 있으므로 냄새·젖은 흔적 발견 시 즉시 사용을 중단하세요. '
        '호스 교체 시 연료계 압력을 해제하고 화기를 멀리하세요.',
    domain: ContentDomain.farm,
    category: '연료',
    intervalHours: 500,
    intervalMonths: 60,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '연료 누출 의심 시 엔진·화기를 끄고 환기한 뒤 전문 정비를 받으세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-019',
    title: '점화 플러그(가솔린 농기계)',
    description:
        '관리기·예초기·양수기 등 가솔린 엔진의 연소를 시작합니다. '
        '오염·갭 이상은 시동 불량·출력 저하·과다 연료 소모의 가능한 원인이 될 수 있습니다. '
        '2행정·4행정 엔진에 따라 점검 항목이 다릅니다. '
        '플러그 제거·장착 시 실린더 이물 유입을 막으세요.',
    domain: ContentDomain.farm,
    category: '점화',
    intervalHours: 200,
    intervalMonths: 24,
    riskLevel: RiskLevel.low,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-020',
    title: '로터리·쟁기 베어링·오일씰',
    description:
        '작업기 회전축의 마찰을 줄이고 먼지·수분 유입을 막습니다. '
        '베어링 소음·그리스 누유·유격은 진동·과열·작업기 파손의 가능한 원인이 될 수 있습니다. '
        '침수·돌 충격 후에는 조기 점검이 필요합니다. '
        '분해·주입은 작업기 분리·엔진 정지 상태에서 수행하세요.',
    domain: ContentDomain.farm,
    category: '작업기',
    intervalHours: 300,
    riskLevel: RiskLevel.medium,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-021',
    title: '유압 호스·O-ring',
    description:
        '유압 실린더·밸브·펌프를 연결하는 고압 호스와 밀봉 부품입니다. '
        '균열·부풀음·누유는 작업 중단·화재·부상의 가능한 원인이 될 수 있습니다. '
        '호스 길이·압력 등급·피팅 규격은 반드시 동일 등급으로 교체하세요. '
        '누유를 손으로 막거나 가압 상태에서 조이지 마세요.',
    domain: ContentDomain.farm,
    category: '유압',
    intervalHours: 500,
    intervalMonths: 36,
    riskLevel: RiskLevel.critical,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes:
        '유압 호스·피팅 작업은 압력 해제·엔진 정지 후에만 하세요. '
        '손·신체를 분사 경로에 두지 마세요.',
    manufacturerManualPriority: true,
  ),
  Consumable(
    id: 'fc-022',
    title: '관리기 로터리 회전날',
    description:
        '관리기·경운기 후부 로터리가 토양을 부숴 경운하는 날입니다. '
        '마모·변형·볼트 풀림은 경운 불균일·이탈·주변 부상의 가능한 원인이 될 수 있습니다. '
        '돌·뿌리·쓰레기 충격 후 육안 점검을 권장합니다. '
        '날·볼트 교환은 PTO 분리·엔진 정지 후에만 하세요.',
    domain: ContentDomain.farm,
    category: '작업기',
    intervalHours: 150,
    riskLevel: RiskLevel.high,
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    safetyNotes: '회전날 작업 시 PTO를 분리하고, 잔류 회전이 멈춘 뒤에만 손을 가까이 대세요.',
    manufacturerManualPriority: true,
  ),
];
