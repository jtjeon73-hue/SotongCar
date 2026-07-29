import 'models.dart';

final List<CommonKnowledgeEntry> ckFutureTechEntries = [
  CommonKnowledgeEntry(
    id: 'ck-ft-001',
    slug: 'future-ev',
    title: '전기차의 미래',
    shortDescription: '배터리 전기차의 현재 수준과 앞으로의 발전 방향을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 1,
    keyTakeaway:
        '전기차는 배터리 가격 하락과 충전 인프라 확대로 빠르게 보급되고 있지만, 충전 시간과 주행거리는 여전히 개선 중입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-002', 'ck-ft-003'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '1회 충전으로 400~600km 주행이 가능한 전기차가 양산되고 있습니다. '
            '급속 충전기 보급으로 30분 내 80% 충전이 가능해졌습니다. '
            '회생 제동, 히트펌프 등 에너지 효율 기술이 적용되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '혹한기에는 배터리 성능이 20~30% 저하되어 주행거리가 줄어듭니다. '
            '시골 지역이나 장거리 고속도로의 충전 인프라는 아직 부족합니다. '
            '배터리 원자재(리튬, 코발트) 공급망 안정성과 가격 변동이 과제입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '주행 중 배기가스가 없어 도시 대기질 개선에 기여합니다. '
            '엔진 대비 부품 수가 적어 유지관리 비용이 낮습니다. '
            '전기모터의 즉각적인 토크 응답으로 가속 성능이 뛰어납니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '배터리 열폭주에 의한 화재 위험이 존재하며 BMS 기술이 핵심입니다. '
            '폐배터리 재활용 기술과 시스템이 아직 성숙 단계에 이르지 못했습니다. '
            '발전 에너지원이 화석연료이면 전체 탄소 배출 저감 효과가 제한됩니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '전고체 배터리 상용화로 충전 시간 단축과 안전성 향상이 기대됩니다. '
            '800V 아키텍처와 초급속 충전 기술로 10분 내 충전이 현실화될 전망입니다. '
            'V2G 기술로 전기차가 이동형 에너지 저장장치 역할을 하게 됩니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-002',
    slug: 'future-hydrogen',
    title: '수소 연료전지 전망',
    shortDescription: '수소 연료전지 기술의 현황과 자동차·산업 분야 활용 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 2,
    keyTakeaway: '수소 연료전지는 긴 주행거리와 빠른 충전이 강점이나 수소 인프라와 비용이 과제입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-001', 'ck-ft-003'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '수소 연료전지 승용차가 양산되어 1회 충전 600km 이상 주행이 가능합니다. '
            '수소 버스와 트럭이 시범 운행되며 대중교통과 물류에 적용되고 있습니다. '
            '수소충전소가 주요 도시를 중심으로 확대되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '수소충전소 수가 충분하지 않아 장거리 여행 시 충전 계획이 필요합니다. '
            '그린 수소 생산 비용이 아직 높습니다. '
            '연료전지 스택의 내구성과 백금 촉매 비용 절감이 과제입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '충전 시간이 3~5분으로 내연기관 주유와 비슷하게 빠릅니다. '
            '배출물은 순수한 물뿐이어서 탄소 배출이 제로입니다. '
            '대형 상용차에서 배터리 대비 중량과 공간 효율이 유리합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '수소는 가연성 기체로 누출 시 폭발 위험이 있어 안전 기술이 중요합니다. '
            '현재 대부분의 수소가 천연가스 개질로 생산되어 탄소 중립 효과가 제한적입니다. '
            '연료전지 시스템 가격이 배터리 전기차보다 높아 보급에 장벽이 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '그린 수소 생산 비용이 하락하면 수소 경제의 경쟁력이 높아질 전망입니다. '
            '수소 연료전지 트랙터와 건설기계 개발이 진행되고 있습니다. '
            '수소 저장 기술 발전으로 인프라 효율성이 개선될 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-003',
    slug: 'future-solid-state-battery',
    title: '전고체 전지',
    shortDescription: '차세대 배터리로 주목받는 전고체 전지의 원리와 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 3,
    keyTakeaway: '전고체 전지는 액체 전해질을 고체로 대체하여 안전성과 에너지 밀도를 높일 수 있는 차세대 배터리입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-001', 'ck-ft-002'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '소규모 샘플 수준의 전고체 전지가 제작되어 성능이 검증되고 있습니다. '
            '일부 전자기기용 소형 전고체 전지가 시범 생산되고 있습니다. '
            '주요 자동차 제조사와 배터리 기업이 대규모 투자를 진행하고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '양산 기술이 확립되지 않아 비용이 기존 리튬이온 배터리보다 훨씬 높습니다. '
            '고체 전해질과 전극 사이 계면 저항 문제가 완전히 해결되지 않았습니다. '
            '충방전 반복 시 고체 전해질의 균열 발생이 수명 저하의 원인입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '인화성 액체 전해질이 없어 열폭주와 화재 위험이 크게 줄어듭니다. '
            '에너지 밀도가 높아 같은 무게로 더 먼 거리를 주행할 수 있습니다. '
            '고온·저온 환경에서의 성능 저하가 적어 다양한 기후에서 안정적입니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '대량 생산 공정이 기존과 완전히 달라 새로운 설비 투자가 필요합니다. '
            '고체 전해질 소재별 장단점이 달라 표준화가 아직 이루어지지 않았습니다. '
            '상용화 시점이 계속 지연되고 있어 시장 진입 시기에 불확실성이 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '2020년대 후반부터 자동차용 전고체 전지 양산이 시작될 것으로 전망됩니다. '
            '충전 시간 10분 이내, 주행거리 800km 이상이 기술 목표입니다. '
            '전고체 전지가 실현되면 전기차의 대중화가 한층 가속될 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-004',
    slug: 'future-sdv',
    title: 'SDV(소프트웨어 정의 차량)',
    shortDescription: '소프트웨어가 자동차 핵심 가치를 결정하는 SDV 개념과 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 4,
    keyTakeaway: 'SDV는 소프트웨어가 자동차 기능을 정의하고 업데이트하는 차세대 자동차 패러다임입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-005', 'ck-ft-006'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            'OTA 업데이트로 차량 기능을 원격으로 추가하거나 개선할 수 있습니다. '
            '일부 기능을 구독형 서비스로 제공하는 모델이 등장했습니다. '
            '중앙 집중형 컴퓨팅 아키텍처(통합 ECU)를 채택하는 차량이 늘고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '대부분의 기존 차량은 분산형 ECU 구조여서 통합 소프트웨어 업데이트가 어렵습니다. '
            '차량용 운영체제의 표준화가 이루어지지 않아 제조사마다 플랫폼이 다릅니다. '
            '소프트웨어 결함에 의한 대규모 리콜 위험이 새로운 과제입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '소비자는 차량 구매 후에도 새로운 기능을 소프트웨어 업데이트로 받을 수 있습니다. '
            '제조사는 차량 출시 후에도 지속적인 수익을 창출할 수 있습니다. '
            '결함 수정이 원격으로 가능해 리콜 비용과 시간을 크게 줄일 수 있습니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '사이버 보안 위협이 증가하여 해킹에 의한 차량 제어 탈취 위험이 있습니다. '
            '소프트웨어 오류가 안전에 직접 영향을 미칠 수 있어 철저한 검증이 필요합니다. '
            '구독형 기능에 대한 소비자 저항과 규제 논의가 진행 중입니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '자동차 산업이 소프트웨어·서비스업으로 전환될 전망입니다. '
            '차량용 앱 생태계가 형성되어 서드파티 서비스가 등장할 수 있습니다. '
            'AI 기반 개인화 서비스가 운전자의 습관에 맞춰 차량을 최적화할 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-005',
    slug: 'future-vehicle-ai',
    title: '차량용 AI',
    shortDescription: '자동차에 적용되는 인공지능 기술의 현황과 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 5,
    keyTakeaway: '차량용 AI는 자율주행, 음성 비서, 예측 정비 등에 활용되며 자동차의 지능화를 이끌고 있습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-004', 'ck-ft-006'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            'AI 기반 음성 비서가 내비게이션, 음악, 차량 설정 등을 자연어로 제어합니다. '
            'ADAS의 카메라 영상을 AI가 실시간 분석하여 보행자·차량·차선을 인식합니다. '
            '운전자 모니터링 시스템이 졸음과 부주의를 AI로 감지합니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '완전 자율주행(레벨 5)은 아직 실현되지 않았으며 특정 조건에서만 자동 운전이 가능합니다. '
            'AI 판단의 윤리적 문제에 대한 합의가 이루어지지 않았습니다. '
            '차량용 AI 반도체의 전력 소비와 발열 관리가 과제입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '360도 센서 융합 판단이 가능해 사고 예방에 기여합니다. '
            '빅데이터 기반 예측 정비로 고장을 사전에 감지하여 정비 비용을 줄입니다. '
            '개인화된 운전 경험을 자동으로 제공합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            'AI 모델의 편향이나 오류가 안전 사고로 이어질 가능성이 있습니다. '
            '대량의 운행 데이터 수집에 따른 개인정보 보호 문제가 있습니다. '
            'AI 블랙박스 특성으로 사고 원인 규명과 법적 책임이 불명확할 수 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '대규모 언어 모델이 차량에 탑재되어 자연스러운 대화형 인터페이스가 될 전망입니다. '
            '엣지 AI 칩 발전으로 차내에서 고성능 AI 처리가 가능해질 것입니다. '
            'AI가 교통 흐름 전체를 최적화하여 도시 교통 혼잡을 줄이는 데 기여할 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-006',
    slug: 'future-autonomous-driving',
    title: '자율주행',
    shortDescription: '자율주행 기술의 현재 수준과 완전 자율주행까지의 과제를 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 6,
    keyTakeaway: '자율주행은 레벨 2~3이 상용화되었으나 완전 자율주행까지는 기술적·법적 과제가 남아 있습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-005', 'ck-ft-007'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '고속도로에서 차선 유지와 앞차 추종을 자동 수행하는 레벨 2+ 시스템이 보편화되었습니다. '
            '일부 차종에서 특정 조건에서 핸들에서 손을 떼는 레벨 3가 허용되었습니다. '
            '로보택시가 제한된 도시 구역에서 시범 운행되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '악천후에서의 센서 성능 저하가 완전히 해결되지 않았습니다. '
            '공사 구간 등 예외 상황에 대한 대응이 부족합니다. '
            '자율주행 사고 시 법적 책임 소재에 대한 국제적 합의가 부족합니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '인간 운전 대비 사고율을 획기적으로 줄일 수 있는 잠재력이 있습니다. '
            '고령자, 장애인 등의 이동성을 크게 개선할 수 있습니다. '
            '차량 공유와 결합하여 도시 교통 효율을 높이고 주차 공간을 줄일 수 있습니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '센서와 AI의 한계로 인한 사고 사례가 보고되고 있습니다. '
            '운전자의 과신으로 인한 부주의 사고(자동화 함정)가 위험합니다. '
            '해킹에 의한 차량 제어 탈취가 심각한 보안 위협이 될 수 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '고정밀 지도, V2X 통신, AI 발전이 결합되어 자율주행 영역이 확대될 것입니다. '
            '농업 분야에서는 자율주행 트랙터가 먼저 실용화될 가능성이 높습니다. '
            '2030년대에 보다 광범위한 적용이 예상됩니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-007',
    slug: 'future-v2x',
    title: 'V2X(차량 사물 통신)',
    shortDescription: '차량과 인프라가 통신하는 V2X 기술의 현황과 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 7,
    keyTakeaway: 'V2X는 차량이 주변 환경과 실시간 통신하여 안전성과 교통 효율을 높이는 차세대 통신 기술입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-006', 'ck-ft-004'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            'C-V2X 기술이 5G 네트워크를 활용하여 시범 서비스되고 있습니다. '
            '일부 지역에서 교차로 신호 정보를 차량에 전달하는 V2I 서비스가 운영됩니다. '
            '긴급 차량 접근 경고 등 안전 서비스가 시범 적용되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            'V2X 통신 표준의 통일이 완전히 이루어지지 않았습니다. '
            'V2X 장착 차량 비율이 낮아 네트워크 효과가 충분하지 않습니다. '
            '도로변 통신 장비 설치 비용과 유지 관리가 과제입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '사각지대 위험을 미리 경고받을 수 있습니다. '
            '신호 최적화로 정차 없이 교차로를 통과하는 그린 웨이브가 가능해집니다. '
            '자율주행의 안전성을 보완하는 핵심 기술입니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '통신 해킹이나 가짜 메시지로 잘못된 정보를 보내는 공격이 가능합니다. '
            '통신 지연이 생명과 직결되므로 초저지연 기술이 필수적입니다. '
            '모든 차량과 인프라가 지원해야 최대 효과를 발휘하는 보급 과제가 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '6G 통신과 결합하여 더 빠르고 안정적인 V2X 서비스가 가능해질 전망입니다. '
            '자율주행 트럭의 군집 주행에 V2V 통신이 핵심 역할을 할 것입니다. '
            '스마트 시티 인프라와 연계되어 교통 전체를 최적화할 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-008',
    slug: 'future-unmanned-farm',
    title: '무인 농기계',
    shortDescription: '자율주행 기술이 적용된 무인 농기계의 현황과 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 8,
    keyTakeaway: '무인 농기계는 GPS와 센서로 자동 작업하여 농업 인력 부족 문제를 해결할 핵심 기술입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-009', 'ck-ft-010'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            'RTK-GPS 기반 자동조향 트랙터가 직진 작업을 자동으로 수행합니다. '
            '일부 트랙터는 설정한 경로를 따라 무인으로 경작합니다. '
            '자율 콤바인이 시범 운영되어 수확 무인화가 시험되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '복잡한 지형이나 예외 상황에서의 대처 능력이 부족합니다. '
            '무인 농기계의 도로 주행에 대한 법적 규정이 정비되지 않았습니다. '
            '고령 농업인의 디지털 기술 습득과 초기 투자 비용이 진입 장벽입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '농촌 고령화와 인력 부족 문제를 근본적으로 해결할 수 있습니다. '
            '24시간 작업이 가능하여 적기 작업을 놓치지 않습니다. '
            '정밀 작업으로 농약과 비료 사용을 최적화하여 환경 부담을 줄입니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '무인 운행 중 사람이나 동물과의 충돌 위험에 대한 안전 대책이 필요합니다. '
            '통신 두절 시 안전하게 정지하는 페일세이프 기능이 필수적입니다. '
            '초기 도입 비용이 높아 소규모 농가의 접근이 어렵습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '여러 대의 무인 농기계가 협업하는 군집 시스템이 개발될 것입니다. '
            'AI 판단력 향상으로 잡초와 작물을 구분하고 선택적 제초가 가능해질 전망입니다. '
            '공동 사용 모델로 소규모 농가도 무인 기계를 활용할 수 있을 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-009',
    slug: 'future-agri-robot',
    title: '농업 로봇',
    shortDescription: '수확, 제초, 모니터링에 활용되는 농업 로봇의 현황을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 9,
    keyTakeaway: '농업 로봇은 세밀한 농작업을 자동화하는 미래 기술로, 정밀 농업 구현의 핵심입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-008', 'ck-ft-010'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '일부 과일을 카메라로 인식하고 로봇 팔로 수확하는 시제품이 등장했습니다. '
            '제초 로봇이 AI로 잡초를 식별하여 선택적으로 제거하는 기술이 시험 중입니다. '
            '온실에서 작물 상태를 촬영·분석하는 모니터링 로봇이 활용되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '복잡한 형태의 작물은 수확 정확도와 속도가 아직 부족합니다. '
            '야외 환경의 비, 바람, 진흙에서 안정적 운영이 어렵습니다. '
            '로봇 한 대의 가격이 높아 경제성이 확보되지 않은 경우가 많습니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '반복 작업을 24시간 수행할 수 있습니다. '
            '정밀 농업을 구현하여 농약·비료 사용을 최소화합니다. '
            '데이터를 수집·분석하여 최적의 재배 전략 수립에 기여합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '섬세한 작물 취급이 필요한 작업에서 손상률이 아직 높습니다. '
            '작물별 전용 로봇이 필요해 범용성이 떨어집니다. '
            '전력 공급과 충전 인프라가 노지 환경에서는 부족합니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '소프트 로보틱스 기술로 섬세한 과일 수확이 가능해질 전망입니다. '
            '군집 로봇이 넓은 농경지를 분담하여 작업하는 시스템이 개발될 것입니다. '
            '구독형 서비스로 소규모 농가도 로봇을 이용할 수 있을 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-010',
    slug: 'future-drone',
    title: '드론(농업·산업용)',
    shortDescription: '농업과 산업 분야에서 활용되는 드론 기술의 현황과 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 10,
    keyTakeaway: '드론은 방제, 촬영, 측량 등에 활용되며 접근이 어려운 곳에서 효율적인 작업을 수행합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-008', 'ck-ft-009'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '농약 살포 드론이 실용화되어 대규모 농경지에서 방제 작업에 사용됩니다. '
            '다분광 카메라 드론으로 작물 생육 상태를 원격 진단합니다. '
            '산업 현장에서 시설 점검, 측량, 배송 등에 드론이 활용되고 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '배터리 용량 한계로 비행 시간이 20~40분 수준입니다. '
            '바람이 강하거나 비가 오면 비행이 제한됩니다. '
            '비행 규제(고도, 공역, 조종사 자격)가 활용 확대의 걸림돌입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '사람이 접근하기 어려운 경사지나 넓은 면적을 빠르게 처리합니다. '
            '약제를 정밀하게 살포하여 약제 사용량을 줄이고 환경 부담을 낮춥니다. '
            '고해상도 영상으로 시설물 균열이나 작물 병해를 조기에 발견합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '추락 사고 시 주변 사람이나 재산에 피해를 줄 수 있습니다. '
            '농약 드론은 풍향에 따라 비의도 지역에 약제가 날릴 수 있습니다. '
            '소음과 사생활 침해 문제로 주거 지역 운용에 제한이 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '수소 드론 등 장시간 비행이 가능한 드론이 개발되고 있습니다. '
            '자율비행 드론 편대가 협업하여 대규모 작업을 수행할 것입니다. '
            'UTM(무인기 교통 관리) 시스템이 구축되면 도심 물류 배송이 현실화될 전망입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-011',
    slug: 'future-smart-farm',
    title: '스마트팜',
    shortDescription: 'ICT 기술이 결합된 스마트팜의 현황과 발전 방향을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 11,
    keyTakeaway: '스마트팜은 IoT, AI, 빅데이터로 재배 환경을 자동 제어하여 생산성과 품질을 높이는 미래 농업입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-008', 'ck-ft-009'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            'IoT 센서로 온실 온도, 습도, CO2 농도를 실시간 모니터링합니다. '
            '자동 관수, 환기, 차광 시스템이 설정값에 따라 작동합니다. '
            '스마트폰으로 원격 모니터링과 제어가 가능합니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '노지(야외) 환경의 스마트 농업은 변수가 많아 제어가 어렵습니다. '
            '초기 설치 비용이 높아 소규모 농가의 진입 장벽이 있습니다. '
            '수집된 데이터를 활용한 AI 의사결정 시스템은 아직 초기 단계입니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '환경 제어 최적화로 작물 수확량과 품질을 크게 높일 수 있습니다. '
            '물과 에너지 사용을 최적화하여 비용을 절감합니다. '
            '원격 관리로 노동력을 줄이고 농업인의 삶의 질을 향상시킵니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '시스템 장애 시 작물 피해가 클 수 있어 비상 대비가 필요합니다. '
            '사이버 보안 위협으로 원격 제어 시스템이 공격받을 수 있습니다. '
            '기술 의존도가 높아져 농업인의 전통적 재배 경험이 약화될 수 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            'AI가 기상 예보와 생육 데이터를 분석하여 재배 전략을 자동 추천할 것입니다. '
            '수직 농장(실내 농업)이 도시 근교에 확대될 전망입니다. '
            '블록체인 기반 이력 추적으로 농산물 신뢰도가 높아질 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-012',
    slug: 'future-cobot',
    title: '협동 로봇(코봇)',
    shortDescription: '사람과 함께 작업하는 협동 로봇의 특징과 활용 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 12,
    keyTakeaway: '협동 로봇은 안전 기능이 내장되어 사람과 같은 공간에서 작업하며 중소기업 자동화의 핵심입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-013', 'ck-ft-014'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '안전 펜스 없이 사람 옆에서 조립, 포장, 검사 등을 수행합니다. '
            '직관적인 티칭(끌어서 경로 입력)으로 비전문가도 작업을 설정할 수 있습니다. '
            '다양한 엔드이펙터(그리퍼, 드라이버)를 교체하여 여러 작업에 활용합니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '안전을 위해 속도와 힘이 제한되어 산업용 로봇보다 작업 속도가 느립니다. '
            '복잡한 조립 작업이나 무거운 부품 취급에는 한계가 있습니다. '
            '비정형 환경에서의 판단력이 아직 부족합니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '설치 공간이 작아 기존 생산 라인에 쉽게 도입할 수 있습니다. '
            '인건비 대비 투자 회수 기간이 짧아 중소기업에 적합합니다. '
            '반복적이고 단조로운 작업에서 작업자를 해방시켜 부가가치 업무에 집중할 수 있게 합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '안전 기능이 있어도 날카로운 공구를 사용할 때는 추가 안전 조치가 필요합니다. '
            '사람과의 작업 조율이 복잡해지면 효율이 떨어질 수 있습니다. '
            '소프트웨어 업데이트 관리와 사이버 보안 대책이 필요합니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            'AI 비전이 결합되어 비정형 부품도 자동으로 인식하고 처리할 것입니다. '
            '농업 분야에서 과일 수확, 묘목 이식 등에 협동 로봇이 활용될 전망입니다. '
            '이동형 협동 로봇(모바일 코봇)이 공장 내 여러 공정을 순회하며 작업할 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-013',
    slug: 'future-ai-vision',
    title: 'AI 비전 검사',
    shortDescription: 'AI 기반 시각 검사 기술의 현황과 제조업·농업 적용 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 13,
    keyTakeaway: 'AI 비전 검사는 카메라와 딥러닝으로 불량품을 자동 감지하여 품질 관리를 혁신합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-012', 'ck-ft-014'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '제조 라인에서 표면 결함, 치수 편차를 카메라로 촬영하고 AI가 실시간 판정합니다. '
            '반도체, 디스플레이, 자동차 부품 등 고정밀 검사에 적용되고 있습니다. '
            '농산물 선별에서도 크기, 색상, 결함을 자동으로 분류합니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '학습 데이터가 부족한 희귀 불량 유형은 검출률이 낮을 수 있습니다. '
            '조명, 카메라 각도 등 환경 변화에 민감하여 설치 조건이 까다롭습니다. '
            '복잡한 3D 형상의 검사에는 아직 기술적 한계가 있습니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '사람 검사 대비 속도가 빠르고 일관된 기준으로 판정합니다. '
            '24시간 피로 없이 검사하여 불량품 유출을 최소화합니다. '
            '검사 데이터 축적으로 공정 개선 인사이트를 제공합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '과검(정상품을 불량으로 판정)과 미검(불량을 놓침)의 균형 조정이 필요합니다. '
            'AI 모델의 판정 근거를 사람이 이해하기 어려운 경우가 있습니다. '
            '초기 학습 데이터 확보와 모델 튜닝에 전문 인력이 필요합니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '소량의 데이터로도 학습 가능한 퓨샷 러닝이 보급될 전망입니다. '
            '자율주행 농기계와 결합하여 작물 병해를 실시간 감지하고 대응할 것입니다. '
            '엣지 AI로 클라우드 없이 현장에서 즉시 판정하는 시스템이 확산될 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-014',
    slug: 'future-digital-twin',
    title: '디지털 트윈과 예지 보전',
    shortDescription: '가상 복제 기술과 고장 예측 정비의 현황과 전망을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 14,
    keyTakeaway: '디지털 트윈은 실제 기계를 가상에 복제하여 고장을 예측하고 최적 정비 시점을 결정하는 기술입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-015', 'ck-ft-013'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '대규모 발전소, 항공기 엔진 등에서 디지털 트윈이 실제 운영에 사용되고 있습니다. '
            '진동, 온도 센서 데이터를 AI로 분석하여 베어링 교체 시점을 예측합니다. '
            '시뮬레이션으로 공정 변경을 사전에 테스트할 수 있습니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '디지털 트윈 구축에 필요한 3D 모델링과 센서 인프라 비용이 높습니다. '
            '중소기업이나 농가에서는 도입 사례가 아직 소수입니다. '
            '정확한 예측을 위해서는 충분한 운전 데이터 축적이 필요합니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '고장 전 미리 정비하여 예기치 않은 가동 중단을 방지합니다. '
            '정비 부품을 미리 준비할 수 있어 재고 관리가 효율적입니다. '
            '가상 시뮬레이션으로 시행착오 없이 최적 운전 조건을 찾을 수 있습니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '센서 오류가 잘못된 예측으로 이어져 불필요한 정비를 유발할 수 있습니다. '
            '디지털 트윈 모델과 실제 기계 사이에 차이가 발생할 수 있습니다. '
            '사이버 보안 침해 시 가상 모델 데이터가 유출될 위험이 있습니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            '클라우드 기반 디지털 트윈이 중소기업에도 합리적 비용으로 보급될 전망입니다. '
            '자동차 정비에서도 차량 디지털 트윈이 정비 이력과 상태를 관리할 것입니다. '
            '트랙터 등 농기계의 디지털 트윈으로 원격 고장 진단이 가능해질 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ft-015',
    slug: 'future-edge-ai',
    title: '엣지 AI',
    shortDescription: '기기 자체에서 AI를 실행하는 엣지 AI의 현황과 기계 분야 적용을 살펴봅니다.',
    categoryId: CommonKnowledgeCategoryId.futureTech,
    format: ContentFormat.futureTech,
    audience: AudienceLevel.beginner,
    order: 15,
    keyTakeaway: '엣지 AI는 클라우드 없이 기기 자체에서 AI를 처리하여 실시간 판단과 프라이버시 보호를 실현합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-ft-014', 'ck-ft-005'],
    sections: [
      ContentSection(
        title: '현재 가능한 것',
        body:
            '자동차 ADAS 시스템이 차내 칩에서 실시간으로 영상을 분석합니다. '
            '산업용 카메라에 AI 칩이 내장되어 불량 검사를 즉시 수행합니다. '
            '스마트 센서가 진동 데이터를 자체 분석하여 이상을 감지합니다.',
      ),
      ContentSection(
        title: '아직 제한적인 것',
        body:
            '엣지 기기의 연산 능력이 클라우드 대비 제한적이어서 복잡한 모델 실행이 어렵습니다. '
            'AI 모델 업데이트와 관리가 클라우드보다 복잡합니다. '
            '전력 제약이 있는 환경(배터리 구동)에서는 AI 처리 강도에 한계가 있습니다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '네트워크 지연 없이 실시간 판단이 가능하여 안전 시스템에 적합합니다. '
            '데이터를 외부로 전송하지 않아 개인정보와 영업비밀을 보호합니다. '
            '인터넷 연결이 불안정한 농촌이나 공장에서도 안정적으로 작동합니다.',
      ),
      ContentSection(
        title: '위험과 한계',
        body:
            '엣지 기기의 보안 취약점이 발견되면 원격 업데이트가 어려울 수 있습니다. '
            '기기마다 다른 하드웨어에 AI 모델을 최적화하는 작업이 필요합니다. '
            '엣지 기기 고장 시 현장 교체가 필요하여 유지 관리 비용이 발생합니다.',
      ),
      ContentSection(
        title: '앞으로',
        body:
            'NPU(신경망 처리 장치) 성능 향상으로 더 복잡한 AI 모델이 엣지에서 실행될 것입니다. '
            '자율주행 농기계와 산업 로봇에 엣지 AI가 표준으로 탑재될 전망입니다. '
            '연합 학습 기술로 데이터를 공유하지 않고도 모델 성능을 향상시킬 수 있을 것입니다.',
      ),
    ],
  ),
];
