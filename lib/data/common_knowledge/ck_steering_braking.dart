import 'models.dart';

final List<CommonKnowledgeEntry> ckSteeringBrakingEntries = [
  CommonKnowledgeEntry(
    id: 'ck-sb-001',
    slug: 'steering-principle',
    title: '조향 원리',
    shortDescription: '핸들 회전이 바퀴 방향으로 전달되는 기본 메커니즘을 이해합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 1,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '조향은 운전자의 핸들 입력을 기어 메커니즘으로 변환하여 바퀴 방향을 바꾸는 과정이다.',
    sections: [
      ContentSection(
        title: '조향의 기본 개념',
        body:
            '조향 장치는 운전자가 핸들을 돌리면 그 회전력을 앞바퀴에 전달하여 차량의 진행 방향을 바꾸는 시스템입니다. '
            '스티어링 칼럼, 스티어링 기어박스, 타이로드, 너클 등 여러 부품이 연결되어 작동합니다. '
            '핸들의 회전 운동은 기어박스에서 직선 운동으로 변환되어 바퀴를 좌우로 움직입니다.',
      ),
      ContentSection(
        title: '애커만 조향 기하학',
        body:
            '차량이 커브를 돌 때 안쪽 바퀴와 바깥쪽 바퀴는 서로 다른 반경을 그려야 합니다. '
            '애커만 기하학은 이 문제를 해결하기 위해 안쪽 바퀴의 조향각을 바깥쪽보다 크게 설정합니다. '
            '이를 통해 타이어 마모를 줄이고 안정적인 선회가 가능해집니다.',
      ),
      ContentSection(
        title: '조향비와 응답성',
        body:
            '조향비는 핸들 회전 각도 대비 바퀴의 회전 각도 비율을 의미합니다. '
            '조향비가 낮으면 적은 핸들 조작으로 큰 방향 전환이 가능하지만 미세 조작이 어렵습니다. '
            '승용차는 보통 12:1~20:1 범위의 조향비를 사용하며, 트럭이나 농기계는 더 높은 비율을 적용합니다.',
      ),
    ],
    examples: ['승용차 핸들을 1.5바퀴 돌려 유턴하는 경우', '포크리프트의 후륜 조향'],
    cautions: ['조향 장치 이상 시 즉시 정비소 방문 필요'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-002',
    slug: 'rack-and-pinion',
    title: '랙 앤 피니언',
    shortDescription: '가장 널리 사용되는 조향 기어 방식인 랙 앤 피니언의 구조와 작동 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 2,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '랙 앤 피니언은 회전 운동을 직선 운동으로 변환하는 단순하고 효율적인 조향 기어이다.',
    sections: [
      ContentSection(
        title: '구조와 작동',
        body:
            '피니언 기어가 스티어링 샤프트 끝에 장착되어 있고, 이 기어가 수평으로 놓인 랙(톱니 막대)과 맞물립니다. '
            '핸들을 돌리면 피니언이 회전하면서 랙을 좌우로 이동시키고, 랙 양 끝에 연결된 타이로드가 바퀴를 움직입니다. '
            '구조가 단순하여 무게가 가볍고 응답성이 좋습니다.',
      ),
      ContentSection(
        title: '장점과 적용',
        body:
            '부품 수가 적어 제조 비용이 낮고 정비가 간편합니다. '
            '직접적인 기계 연결로 핸들 느낌이 노면 정보를 잘 전달합니다. '
            '대부분의 승용차와 소형 상용차에 표준으로 적용됩니다.',
      ),
      ContentSection(
        title: '다른 방식과의 비교',
        body:
            '볼 너트 방식은 대형 트럭이나 중장비에 사용되며 큰 조향력을 제공하지만 응답성이 느립니다. '
            '웜 기어 방식은 과거 승용차에 많이 쓰였으나 현재는 거의 사용되지 않습니다. '
            '랙 앤 피니언은 경량화와 효율성에서 가장 우수한 평가를 받습니다.',
      ),
    ],
    examples: ['현대 아반떼, 기아 K5 등 대부분 승용차'],
    cautions: ['랙 부츠 손상 시 이물질 유입으로 기어 손상 가능'],
    relatedIds: ['ck-sb-001'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-003',
    slug: 'hydraulic-power-steering',
    title: '유압 파워스티어링',
    shortDescription: '유압을 이용하여 조향력을 보조하는 시스템의 구조와 작동 원리를 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 3,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '유압 파워스티어링은 엔진 구동 펌프가 만드는 유압으로 조향 보조력을 제공한다.',
    sections: [
      ContentSection(
        title: '시스템 구성',
        body:
            '엔진 벨트로 구동되는 유압 펌프, 오일 저장 탱크, 유압 호스, 스티어링 기어박스 내 유압 실린더로 구성됩니다. '
            '펌프가 오일을 고압으로 압송하면 기어박스 내부의 피스톤이 움직여 조향력을 보조합니다. '
            '운전자가 핸들을 돌리는 방향에 따라 밸브가 유압 흐름을 제어합니다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '강한 보조력으로 대형 차량에서도 가벼운 핸들 조작이 가능합니다. '
            '엔진이 항상 펌프를 구동하므로 연비에 불리하며 파워스티어링 오일 누유가 발생할 수 있습니다. '
            '저속에서는 충분한 보조력을 제공하지만 고속에서는 핸들이 지나치게 가벼워질 수 있습니다.',
      ),
      ContentSection(
        title: '유지보수',
        body:
            '파워스티어링 오일 양과 상태를 정기적으로 점검해야 합니다. '
            '오일이 부족하면 펌프 소음이 발생하고 핸들이 무거워집니다. '
            '호스 연결부와 실 부분의 누유 여부를 확인하는 것이 중요합니다.',
      ),
    ],
    examples: ['대형 트럭, 버스, 구형 승용차'],
    cautions: ['오일 부족 상태로 장시간 운행하면 펌프 소착 위험'],
    relatedIds: ['ck-sb-001', 'ck-sb-004'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-004',
    slug: 'electric-power-steering',
    title: '전동 파워스티어링(EPS)',
    shortDescription: '전기 모터를 이용한 조향 보조 시스템으로 현대 차량의 표준 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 4,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'EPS는 전기 모터로 조향력을 보조하며 속도 감응 제어가 가능하다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '토크 센서가 운전자의 핸들 조작력을 감지하면 ECU가 전기 모터에 적절한 보조력을 지시합니다. '
            '모터는 스티어링 칼럼, 피니언, 또는 랙에 직접 장착되어 보조력을 전달합니다. '
            '차속 센서 정보를 함께 활용하여 저속에서는 가볍게, 고속에서는 묵직하게 핸들 느낌을 조절합니다.',
      ),
      ContentSection(
        title: '유압식 대비 장점',
        body:
            '엔진 구동 펌프가 없어 연비가 개선되고 구조가 단순합니다. '
            '오일 누유 문제가 없으며 전자 제어로 다양한 주행 모드 설정이 가능합니다. '
            '자율주행과 차선유지보조(LKA) 같은 ADAS 기능 구현의 기반이 됩니다.',
      ),
      ContentSection(
        title: '종류',
        body:
            '칼럼 어시스트(C-EPS)는 소형차에, 피니언 어시스트(P-EPS)는 중형차에 주로 사용됩니다. '
            '랙 어시스트(R-EPS)는 대형 세단이나 SUV에 적용되어 직접적인 보조력을 전달합니다. '
            '듀얼 피니언 방식은 조향 감각과 보조력을 독립적으로 최적화할 수 있습니다.',
      ),
    ],
    examples: ['현대 아이오닉, 기아 EV6 등 최신 전기차'],
    cautions: ['EPS 경고등 점등 시 즉시 점검 필요'],
    relatedIds: ['ck-sb-003'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-005',
    slug: 'wheel-alignment',
    title: '휠 얼라인먼트',
    shortDescription: '바퀴의 각도를 정밀하게 조정하여 주행 안정성과 타이어 수명을 확보합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 5,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '휠 얼라인먼트는 캠버, 캐스터, 토 각도를 조정하여 직진성과 타이어 수명을 최적화한다.',
    sections: [
      ContentSection(
        title: '3대 각도 요소',
        body:
            '캠버(Camber)는 정면에서 봤을 때 바퀴의 기울기로, 선회 시 접지력에 영향을 줍니다. '
            '캐스터(Caster)는 측면에서 본 조향축 기울기로, 직진 복원력을 결정합니다. '
            '토(Toe)는 위에서 봤을 때 바퀴의 벌어짐/오므림 정도로, 직진 안정성과 타이어 마모에 직접 연관됩니다.',
      ),
      ContentSection(
        title: '언제 점검해야 하나',
        body:
            '차량이 한쪽으로 쏠리거나 핸들이 비뚤어진 상태로 직진할 때 점검이 필요합니다. '
            '타이어 한쪽만 비정상적으로 마모되는 경우도 얼라인먼트 이상을 의심해야 합니다. '
            '현가장치 부품 교체 후에는 반드시 얼라인먼트를 재조정해야 합니다.',
      ),
      ContentSection(
        title: '농기계에서의 적용',
        body:
            '트랙터는 전륜 토 조정이 주요 항목이며, 작업기 장착 시 하중 변화로 각도가 틀어질 수 있습니다. '
            '농기계는 비포장도로 주행이 많아 정기 점검 주기가 승용차보다 짧습니다. '
            '잘못된 얼라인먼트는 조향 불안정과 타이어 조기 마모를 유발합니다.',
      ),
    ],
    examples: ['연석 충돌 후 직진 시 핸들 쏠림 현상'],
    cautions: ['타이어 편마모가 심하면 얼라인먼트 전 타이어 교체 우선'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-006',
    slug: 'farm-machine-steering',
    title: '농기계 조향 특성',
    shortDescription: '트랙터와 농기계의 조향 방식은 승용차와 다른 특수한 구조를 가지고 있습니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 6,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '농기계는 굴절 조향, 후륜 조향 등 작업 환경에 맞는 특수 조향 방식을 사용한다.',
    sections: [
      ContentSection(
        title: '굴절 조향',
        body:
            '굴절식 조향은 차체 중앙의 힌지를 기준으로 전후 프레임이 접히는 방식입니다. '
            '로더, 그레이더 등 중장비에 많이 사용되며 좁은 회전반경이 장점입니다. '
            '유압 실린더가 프레임을 밀고 당겨 조향하므로 큰 힘을 발휘합니다.',
      ),
      ContentSection(
        title: '후륜 조향과 4륜 조향',
        body:
            '콤바인은 후륜 조향을 사용하여 수확부가 진행 방향을 직접 향하게 합니다. '
            '일부 대형 트랙터는 4륜 조향으로 매우 좁은 선회가 가능합니다. '
            '후륜 조향은 저속에서는 유리하지만 고속에서는 불안정할 수 있어 주의가 필요합니다.',
      ),
      ContentSection(
        title: '자동 조향 시스템',
        body:
            'GPS 기반 자동 조향은 트랙터가 정해진 경로를 cm 단위로 정밀하게 따라갑니다. '
            '작업자의 피로를 줄이고 중복 작업과 미작업 구간을 최소화합니다. '
            'RTK-GPS를 적용하면 2.5cm 이내의 정밀도로 직선 및 곡선 경로를 추종합니다.',
      ),
    ],
    examples: ['굴절식 휠 로더의 좁은 작업장 선회', 'GPS 자동조향 트랙터의 밭 갈기'],
    cautions: ['굴절 조향 차량은 차체 접힘부에 사람이 접근하지 않도록 주의'],
    relatedIds: ['ck-sb-001'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-007',
    slug: 'heavy-steering-causes',
    title: '조향이 무거워지는 원인',
    shortDescription: '핸들이 갑자기 무거워지는 여러 원인과 대처 방법을 정리합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 7,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '조향 무거움은 파워스티어링 고장, 타이어 공기압 부족, 얼라인먼트 불량 등 다양한 원인이 있다.',
    sections: [
      ContentSection(
        title: '파워스티어링 관련 원인',
        body:
            '유압식은 오일 부족이나 펌프 고장, 벨트 느슨함이 주요 원인입니다. '
            'EPS는 모터 고장, 토크 센서 불량, ECU 오류로 보조력이 상실될 수 있습니다. '
            '경고등이 함께 점등되는 경우 즉시 정비가 필요합니다.',
      ),
      ContentSection(
        title: '타이어와 현가장치 원인',
        body:
            '타이어 공기압이 낮으면 접지 면적이 넓어져 핸들이 무거워집니다. '
            '볼조인트나 타이로드 엔드의 마모도 조향 저항을 증가시킵니다. '
            '서스펜션 부품의 고착이나 녹 발생도 원인이 될 수 있습니다.',
      ),
      ContentSection(
        title: '응급 대처',
        body:
            '주행 중 갑자기 핸들이 무거워지면 안전한 곳에 정차하고 비상등을 켭니다. '
            '타이어 공기압을 먼저 확인하고, 이상이 없으면 파워스티어링 오일(유압식) 또는 경고등(EPS)을 점검합니다. '
            '자가 진단이 어려우면 견인하여 정비소로 이동하는 것이 안전합니다.',
      ),
    ],
    examples: ['겨울철 시동 직후 핸들 무거움', '오일 누유 후 조향 보조 상실'],
    cautions: ['조향 보조 완전 상실 시 무리하게 운전하지 말 것'],
    relatedIds: ['ck-sb-003', 'ck-sb-004'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-008',
    slug: 'friction-braking-principle',
    title: '마찰 제동 원리',
    shortDescription: '브레이크의 기본 원리인 마찰을 통한 운동에너지 변환을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 8,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '마찰 제동은 패드와 로터의 마찰로 운동에너지를 열에너지로 변환하여 감속한다.',
    sections: [
      ContentSection(
        title: '에너지 변환',
        body:
            '달리는 차량은 운동에너지를 가지고 있으며, 브레이크는 이를 마찰열로 변환하여 감속시킵니다. '
            '마찰재(패드)가 회전체(로터 또는 드럼)에 밀착하여 마찰력을 발생시킵니다. '
            '발생하는 열은 매우 높아 고성능 차량에서는 로터가 빨갛게 달아오르기도 합니다.',
      ),
      ContentSection(
        title: '마찰 계수와 제동력',
        body:
            '제동력은 마찰 계수와 패드가 로터를 누르는 힘의 곱으로 결정됩니다. '
            '마찰 계수는 패드 재질, 온도, 습도에 따라 변합니다. '
            '빗길에서는 로터 표면의 수막이 마찰 계수를 낮춰 제동 거리가 길어집니다.',
      ),
      ContentSection(
        title: '마찰재의 종류',
        body:
            '유기질(Non-Asbestos Organic) 패드는 조용하고 로터 마모가 적어 일반 승용차에 사용됩니다. '
            '세미메탈릭 패드는 금속 함량이 높아 고온 성능이 좋지만 소음이 발생할 수 있습니다. '
            '세라믹 패드는 분진이 적고 온도 안정성이 뛰어나 고급 차량에 적용됩니다.',
      ),
    ],
    examples: ['고속도로 내리막에서 지속 제동 시 로터 온도 400℃ 이상 상승'],
    cautions: ['브레이크 패드 마모 한계선 도달 시 즉시 교체'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-009',
    slug: 'disc-drum-brake',
    title: '디스크 브레이크와 드럼 브레이크',
    shortDescription: '두 가지 대표적 브레이크 형식의 구조적 차이와 각각의 장단점을 비교합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    format: ContentFormat.comparison,
    order: 9,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '디스크는 냉각과 성능에서 우수하고, 드럼은 자기배력과 비용에서 유리하다.',
    sections: [
      ContentSection(
        title: '디스크 브레이크',
        body:
            '로터(디스크)를 캘리퍼 내부의 패드가 양쪽에서 눌러 제동합니다. '
            '개방형 구조로 냉각 효율이 뛰어나 고온에서도 안정적인 제동력을 유지합니다. '
            '현대 승용차의 전륜, 그리고 중급 이상 차량은 4륜 모두에 디스크를 적용합니다.',
      ),
      ContentSection(
        title: '드럼 브레이크',
        body:
            '원통형 드럼 안쪽에서 브레이크 슈가 바깥으로 벌어지며 마찰을 발생시킵니다. '
            '자기배력(Self-energizing) 효과로 적은 유압으로도 강한 제동력을 낼 수 있습니다. '
            '밀폐 구조라 열 방출이 불리하지만 비용이 저렴하여 소형차 후륜이나 상용차에 사용됩니다.',
      ),
      ContentSection(
        title: '혼합 적용',
        body:
            '많은 승용차가 전륜 디스크, 후륜 드럼 조합을 사용합니다. '
            '제동 시 하중이 전방으로 이동하므로 전륜에 성능 좋은 디스크를 배치합니다. '
            '후륜 드럼은 주차 브레이크 기능을 겸하기에 유리한 구조입니다.',
      ),
    ],
    examples: ['경차의 전륜 디스크·후륜 드럼 조합'],
    cautions: ['드럼 브레이크는 열 축적에 취약하므로 장거리 내리막에서 주의'],
    relatedIds: ['ck-sb-008'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-010',
    slug: 'hydraulic-brake',
    title: '유압 브레이크',
    shortDescription: '파스칼의 원리를 이용하여 제동력을 전달하는 유압 브레이크 시스템을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 10,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '유압 브레이크는 파스칼의 원리로 페달 힘을 증폭하여 4개 바퀴에 동시 전달한다.',
    sections: [
      ContentSection(
        title: '파스칼의 원리 적용',
        body:
            '밀폐된 유체에 가해진 압력은 모든 방향으로 동일하게 전달됩니다. '
            '마스터 실린더에서 발생한 유압이 브레이크 호스를 통해 각 바퀴의 캘리퍼나 휠 실린더에 전달됩니다. '
            '피스톤 면적 차이를 이용하여 페달 힘을 수십 배로 증폭시킬 수 있습니다.',
      ),
      ContentSection(
        title: '배력 장치(부스터)',
        body:
            '진공 배력장치는 엔진 흡기 매니폴드의 부압을 이용하여 페달 힘을 증폭합니다. '
            '전기차는 진공이 없으므로 전동 부스터나 전자식 브레이크를 사용합니다. '
            '부스터 고장 시에도 유압 회로 자체는 작동하지만 페달이 매우 무거워집니다.',
      ),
      ContentSection(
        title: '이중 회로 시스템',
        body:
            '안전을 위해 유압 회로를 전후 또는 대각선으로 2개로 분리합니다. '
            '한쪽 회로가 누유되어도 나머지 회로로 최소한의 제동이 가능합니다. '
            '브레이크 오일(DOT 규격)은 흡습성이 있어 정기적 교환이 필요합니다.',
      ),
    ],
    examples: ['브레이크 오일 교환 주기 2년/4만 km'],
    cautions: ['브레이크 오일에 수분이 많으면 베이퍼 록 현상 발생 위험'],
    relatedIds: ['ck-sb-008', 'ck-sb-009'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-011',
    slug: 'abs-anti-lock',
    title: 'ABS(잠김 방지 브레이크 시스템)',
    shortDescription: '급제동 시 바퀴 잠김을 방지하여 조향 능력을 유지하는 ABS의 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 11,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'ABS는 바퀴 잠김 직전에 유압을 빠르게 조절하여 제동 중에도 조향을 가능하게 한다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '각 바퀴의 휠 스피드 센서가 회전 속도를 감지합니다. '
            'ECU가 특정 바퀴의 급격한 감속(잠김 직전)을 인지하면 해당 바퀴의 유압을 순간적으로 감소시킵니다. '
            '초당 수십 회 유압을 가감하여 바퀴가 잠기지 않도록 하면서 최대 제동력을 유지합니다.',
      ),
      ContentSection(
        title: '핵심 구성',
        body:
            '하이드롤릭 유닛(HCU)에는 솔레노이드 밸브와 모터 펌프가 내장되어 있습니다. '
            '휠 스피드 센서는 톤 링의 회전을 전자기적으로 감지합니다. '
            'ABS ECU는 센서 신호를 분석하여 밸브 개폐 시점을 결정합니다.',
      ),
      ContentSection(
        title: '한계와 보완 시스템',
        body:
            'ABS는 타이어 접지력 이상의 제동력을 만들어내지는 못합니다. '
            '빙판이나 자갈길에서는 잠긴 바퀴가 오히려 더 짧은 제동거리를 가질 수 있지만 조향이 불가능해집니다. '
            'ESC(차체 자세 제어)와 EBD(전자 제동력 배분)가 ABS를 보완합니다.',
      ),
    ],
    examples: ['빗길 급제동 시 페달의 맥동 느낌이 ABS 작동 신호'],
    cautions: ['ABS 경고등 점등 시 ABS 미작동 상태이므로 즉시 점검'],
    relatedIds: ['ck-sb-010'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-012',
    slug: 'braking-distance',
    title: '제동 거리',
    shortDescription: '속도, 노면, 타이어 상태 등에 따라 달라지는 제동 거리의 원리를 이해합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 12,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '제동 거리는 속도의 제곱에 비례하며, 공주 거리와 실제 제동 거리의 합이다.',
    sections: [
      ContentSection(
        title: '정지 거리의 구성',
        body:
            '정지 거리는 공주 거리(반응 시간 동안 이동한 거리)와 제동 거리(브레이크 작동 후 멈출 때까지 거리)의 합입니다. '
            '평균 반응 시간은 약 0.7~1초이며 이 동안 차량은 속도에 비례하여 전진합니다. '
            '시속 100km에서 반응 시간 1초면 약 28m를 그대로 달립니다.',
      ),
      ContentSection(
        title: '속도와 제동 거리 관계',
        body:
            '제동 거리는 속도의 제곱에 비례합니다. 속도가 2배이면 제동 거리는 4배가 됩니다. '
            '시속 60km의 건조 노면 제동 거리는 약 20m이지만, 시속 120km에서는 약 80m로 늘어납니다. '
            '이 관계는 운동에너지 공식(½mv²)에서 비롯됩니다.',
      ),
      ContentSection(
        title: '영향 요소',
        body:
            '노면 상태(건조/젖음/빙판), 타이어 마모도, 브레이크 성능이 주요 변수입니다. '
            '빗길에서는 제동 거리가 건조 노면 대비 약 1.5~2배 늘어납니다. '
            '적재 하중이 클수록 운동에너지가 커져 제동 거리가 길어지며, 트럭과 농기계에서 특히 중요합니다.',
      ),
    ],
    examples: ['시속 60km 건조 노면: 공주 17m + 제동 20m = 정지 37m'],
    cautions: ['안전거리는 항상 정지 거리 이상으로 확보할 것'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-013',
    slug: 'engine-brake',
    title: '엔진 브레이크',
    shortDescription: '엔진의 압축 저항을 이용한 보조 제동 방법과 활용 상황을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 13,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '엔진 브레이크는 스로틀 닫힘 상태에서 엔진 압축 저항으로 감속하는 보조 제동이다.',
    sections: [
      ContentSection(
        title: '원리',
        body:
            '가속 페달을 놓으면 스로틀이 닫히면서 엔진 흡입 저항이 발생합니다. '
            '이 저항이 구동축을 통해 바퀴에 전달되어 감속 효과를 냅니다. '
            '디젤 엔진은 압축비가 높아 가솔린 엔진보다 엔진 브레이크 효과가 큽니다.',
      ),
      ContentSection(
        title: '활용 상황',
        body:
            '긴 내리막길에서 풋 브레이크만 사용하면 과열로 페이드 현상이 발생할 수 있습니다. '
            '저단 기어로 변속하여 엔진 브레이크를 적극 활용하면 풋 브레이크 부담을 줄입니다. '
            '대형 트럭은 배기 브레이크나 리타더를 추가로 장착하여 보조 제동력을 강화합니다.',
      ),
      ContentSection(
        title: '전기차에서의 차이',
        body:
            '전기차는 내연기관이 없으므로 전통적 엔진 브레이크가 불가능합니다. '
            '대신 회생제동 시스템이 유사한 감속 효과를 제공하며 에너지도 회수합니다. '
            '원페달 드라이빙 모드에서는 가속 페달만으로 가감속이 모두 가능합니다.',
      ),
    ],
    examples: ['산길 내리막에서 2단 유지로 속도 제어'],
    cautions: ['엔진 브레이크만으로는 완전 정지 불가, 반드시 풋 브레이크 병용'],
    relatedIds: ['ck-sb-014'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-014',
    slug: 'regenerative-braking',
    title: '회생 제동',
    shortDescription: '전기차와 하이브리드 차량에서 제동 에너지를 전기로 회수하는 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 14,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '회생 제동은 모터를 발전기로 전환하여 운동에너지를 전기에너지로 회수한다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '감속 시 구동 모터가 발전기 역할로 전환되어 바퀴의 회전력으로 전기를 생산합니다. '
            '발전 시 모터에 역기전력이 발생하여 저항이 생기며 이것이 감속력이 됩니다. '
            '회수된 전기는 배터리에 충전되어 주행 거리를 연장시킵니다.',
      ),
      ContentSection(
        title: '효율과 한계',
        body:
            '도심 주행처럼 정지와 출발이 잦은 환경에서 에너지 회수 효율이 높습니다. '
            '고속에서 급제동 시에는 회생 제동만으로 부족하여 마찰 브레이크가 함께 작동합니다. '
            '배터리가 완충 상태이면 회생 제동이 제한되므로 내리막 주행 시 주의가 필요합니다.',
      ),
      ContentSection(
        title: '운전 감각',
        body:
            '회생 제동 강도를 패들 시프트나 설정 메뉴로 조절할 수 있는 차량이 많습니다. '
            '강한 회생 제동은 원페달 드라이빙을 가능하게 하여 도심에서 편리합니다. '
            '처음에는 일반 차량과 다른 감속 느낌에 적응 기간이 필요합니다.',
      ),
    ],
    examples: ['현대 아이오닉 5의 i-Pedal 모드'],
    cautions: ['회생 제동 과신 금지, 급정지 시 반드시 브레이크 페달 사용'],
    relatedIds: ['ck-sb-013'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-015',
    slug: 'farm-independent-brake',
    title: '농기계 독립 브레이크',
    shortDescription: '트랙터의 좌우 독립 브레이크는 농작업에서 좁은 선회를 도와줍니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 15,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '독립 브레이크는 한쪽 뒷바퀴만 제동하여 좁은 회전반경을 만들지만 도로에서는 위험하다.',
    sections: [
      ContentSection(
        title: '구조와 작동',
        body:
            '트랙터에는 좌우 뒷바퀴 각각에 독립된 브레이크 페달이 있습니다. '
            '한쪽 페달만 밟으면 해당 바퀴가 제동되면서 차체가 그 방향으로 급선회합니다. '
            '두론(headland)에서 180도 방향 전환 시 작업 효율을 높여줍니다.',
      ),
      ContentSection(
        title: '사용 장면',
        body:
            '밭 끝에서 빠른 방향 전환이 필요할 때 독립 브레이크를 사용합니다. '
            '경사지 작업에서 한쪽 바퀴가 미끄러질 때 보조적으로 활용하기도 합니다. '
            '작업 속도(10km/h 이하)에서만 사용하는 것이 안전합니다.',
      ),
      ContentSection(
        title: '도로 주행 시 주의',
        body:
            '도로 주행 시에는 반드시 좌우 페달을 연결 잠금장치로 결합해야 합니다. '
            '분리된 상태로 고속 주행 중 한쪽만 밟으면 차체가 회전하여 전복 위험이 큽니다. '
            '매년 트랙터 사고 중 상당수가 독립 브레이크 연결 잠금 미체결로 발생합니다.',
      ),
    ],
    examples: ['논두렁에서 180도 선회 시 독립 브레이크 활용'],
    cautions: ['도로 주행 전 좌우 브레이크 페달 연결 잠금 반드시 확인'],
    relatedIds: ['ck-sb-006'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-016',
    slug: 'brake-fade-overheat',
    title: '브레이크 과열과 페이드 현상',
    shortDescription: '지속적 제동으로 브레이크가 과열되면 제동력이 급격히 저하되는 현상입니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 16,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '브레이크 페이드는 과열로 마찰 계수가 급감하여 제동력이 떨어지는 위험한 현상이다.',
    sections: [
      ContentSection(
        title: '페이드 현상',
        body:
            '긴 내리막에서 브레이크를 계속 밟으면 패드 온도가 비정상적으로 올라갑니다. '
            '고온에서 패드 표면의 수지 성분이 가스화되어 패드와 로터 사이에 가스막이 형성됩니다. '
            '이 가스막이 마찰을 방해하여 페달을 세게 밟아도 제동력이 급격히 떨어집니다.',
      ),
      ContentSection(
        title: '베이퍼 록 현상',
        body:
            '브레이크 오일이 과열되면 오일 내부에 기포가 발생합니다. '
            '기포는 압축되므로 유압이 제대로 전달되지 않아 페달이 바닥까지 밟힙니다. '
            '페이드보다 더 위험한 상황으로 제동이 거의 불가능해질 수 있습니다.',
      ),
      ContentSection(
        title: '예방과 대처',
        body:
            '내리막에서는 저단 기어를 이용한 엔진 브레이크를 적극 활용합니다. '
            '브레이크를 짧게 강하게 밟고 놓기를 반복하는 것이 계속 밟는 것보다 안전합니다. '
            '페이드 발생 시 비상차로가 있으면 진입하고, 엔진 브레이크와 주차 브레이크를 병용합니다.',
      ),
    ],
    examples: ['산악 도로 10km 내리막 연속 제동'],
    cautions: ['브레이크에서 탄 냄새가 나면 즉시 정차하여 냉각'],
    relatedIds: ['ck-sb-008', 'ck-sb-013'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-017',
    slug: 'suspension-role',
    title: '현가장치(서스펜션)의 역할',
    shortDescription: '서스펜션은 노면 충격을 흡수하고 타이어 접지력을 유지하는 핵심 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 17,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '서스펜션은 승차감, 조종 안정성, 타이어 접지력 유지라는 세 가지 역할을 수행한다.',
    sections: [
      ContentSection(
        title: '기본 역할',
        body:
            '노면의 요철을 흡수하여 차체와 탑승자에게 전달되는 충격을 최소화합니다. '
            '선회, 가속, 제동 시 차체의 움직임(롤, 피치, 요)을 제어합니다. '
            '바퀴가 항상 노면에 밀착하도록 하여 구동력과 제동력 전달을 최적화합니다.',
      ),
      ContentSection(
        title: '구성 요소',
        body:
            '스프링은 충격을 흡수하고 차체 높이를 유지하는 탄성 부재입니다. '
            '쇼크 업소버(댐퍼)는 스프링의 진동을 감쇠하여 차체가 계속 흔들리는 것을 방지합니다. '
            '링크, 암, 부시 등은 바퀴의 움직임 궤적을 결정하는 기하학적 구조물입니다.',
      ),
      ContentSection(
        title: '서스펜션과 안전',
        body:
            '서스펜션이 노후되면 제동 거리가 늘어나고 급격한 차선 변경 시 차체 제어가 어려워집니다. '
            '쇼크 업소버 누유나 부시 균열은 정기 점검으로 발견할 수 있습니다. '
            '방지턱을 넘을 때 큰 소리가 나거나 차체가 과도하게 흔들리면 점검이 필요합니다.',
      ),
    ],
    examples: ['과속방지턱 통과 시 충격 흡수 과정'],
    cautions: ['쇼크 업소버 누유 시 제동 성능 저하 가능'],
    relatedIds: ['ck-sb-018'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-018',
    slug: 'spring-shock-absorber',
    title: '스프링과 쇼크 업소버',
    shortDescription: '서스펜션의 핵심인 스프링과 쇼크 업소버의 역할 분담을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 18,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '스프링은 에너지를 저장·방출하고 쇼크 업소버는 그 진동을 감쇠시킨다.',
    sections: [
      ContentSection(
        title: '스프링의 종류',
        body:
            '코일 스프링은 가장 널리 사용되며 설계 자유도가 높습니다. '
            '판 스프링(리프 스프링)은 구조가 간단하고 하중 지지력이 커서 트럭과 트랙터에 사용됩니다. '
            '에어 스프링은 공기압으로 강성을 조절하여 하중 변화에 유연하게 대응합니다.',
      ),
      ContentSection(
        title: '쇼크 업소버 원리',
        body:
            '쇼크 업소버는 내부의 오일이 작은 구멍(오리피스)을 통과할 때 발생하는 저항으로 진동을 감쇠합니다. '
            '복통형(Twin-tube)은 일반 승용차, 단통형(Monotube)은 고성능 차량에 주로 적용됩니다. '
            '가스 충전 방식은 캐비테이션을 방지하여 거친 노면에서도 안정적으로 작동합니다.',
      ),
      ContentSection(
        title: '교환 시기',
        body:
            '주행 거리 8~10만 km 정도에서 쇼크 업소버 성능이 저하되기 시작합니다. '
            '차량이 과속방지턱 후 2회 이상 진동하면 감쇠력이 부족한 것입니다. '
            '쇼크 업소버 본체에 오일 흘린 자국이 있으면 교체 시기입니다.',
      ),
    ],
    examples: ['코일오버 서스펜션(코일 스프링 + 쇼크 업소버 일체형)'],
    cautions: ['좌우 쇼크 업소버는 반드시 동시에 교환'],
    relatedIds: ['ck-sb-017'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-019',
    slug: 'independent-vs-rigid-axle',
    title: '독립 현가와 차축식 현가',
    shortDescription: '두 가지 대표 현가 방식의 구조 차이와 각각의 장단점을 비교합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    format: ContentFormat.comparison,
    order: 19,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '독립 현가는 승차감과 조종성이 좋고, 차축식은 내구성과 하중 지지가 유리하다.',
    sections: [
      ContentSection(
        title: '독립 현가',
        body:
            '좌우 바퀴가 서로 독립적으로 움직여 한쪽 바퀴의 충격이 반대쪽에 전달되지 않습니다. '
            '맥퍼슨 스트럿, 더블 위시본, 멀티링크 등 다양한 형식이 있습니다. '
            '승용차의 전륜은 거의 모두 독립 현가를 채택하고 있습니다.',
      ),
      ContentSection(
        title: '차축식(리지드 액슬) 현가',
        body:
            '좌우 바퀴가 하나의 차축으로 연결되어 한쪽 바퀴의 움직임이 반대쪽에 영향을 줍니다. '
            '구조가 단순하고 내구성이 뛰어나 트럭, 버스, 트랙터에 널리 사용됩니다. '
            '하중 변화에도 휠 얼라인먼트가 잘 유지되는 장점이 있습니다.',
      ),
      ContentSection(
        title: '농기계 적용',
        body:
            '트랙터 후륜은 대부분 차축식으로 무거운 작업기 하중을 안정적으로 지지합니다. '
            '전륜은 일부 모델에서 독립 현가를 적용하여 비포장 노면에서의 접지력을 개선합니다. '
            '충격 흡수보다 내구성과 정비 편의가 더 중요시되는 환경입니다.',
      ),
    ],
    examples: ['승용차 전륜 맥퍼슨 vs 트럭 후륜 리지드 액슬'],
    cautions: ['차축식은 편하중 시 차체 기울어짐에 주의'],
    relatedIds: ['ck-sb-017', 'ck-sb-018'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-020',
    slug: 'tire-suspension-role',
    title: '타이어와 현가장치의 협력',
    shortDescription: '타이어와 서스펜션이 함께 작동하여 접지력과 승차감을 확보하는 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    order: 20,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '타이어는 1차 충격 흡수와 접지력을, 서스펜션은 2차 충격 흡수와 자세 제어를 담당한다.',
    sections: [
      ContentSection(
        title: '타이어의 현가 기능',
        body:
            '타이어 내부의 공기가 노면 미세 진동을 1차적으로 흡수합니다. '
            '타이어의 사이드월 변형도 충격 완충 역할을 하며, 편평비가 높을수록 완충 효과가 큽니다. '
            '런플랫 타이어는 사이드월이 단단하여 승차감이 다소 딱딱해지는 경향이 있습니다.',
      ),
      ContentSection(
        title: '접지력의 원리',
        body:
            '타이어가 노면과 만나는 접지면(컨택 패치)은 엽서 한 장 크기 정도입니다. '
            '서스펜션이 바퀴를 노면에 밀착시켜야 이 접지면이 유지되고 제동·구동력이 전달됩니다. '
            '쇼크 업소버가 불량하면 바퀴가 노면에서 튀어 접지력이 순간적으로 사라질 수 있습니다.',
      ),
      ContentSection(
        title: '공기압 관리',
        body:
            '적정 공기압은 타이어 측면에 표기되어 있으며 차량 도어 스티커에도 안내됩니다. '
            '공기압이 낮으면 타이어 양쪽이 마모되고 연비가 떨어지며 조향이 무거워집니다. '
            '공기압이 높으면 중앙부만 마모되고 접지 면적이 줄어 제동 성능이 저하됩니다.',
      ),
    ],
    examples: ['TPMS(타이어공기압경보장치) 경고등 점등 시 점검'],
    cautions: ['타이어 공기압은 차가운 상태에서 측정할 것'],
    relatedIds: ['ck-sb-017', 'ck-sb-005'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-sb-q01',
    slug: 'soft-suspension-always-better',
    title: '서스펜션이 부드러우면 무조건 좋은가?',
    shortDescription: '부드러운 서스펜션의 장단점을 분석하여 상황에 맞는 세팅의 중요성을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    format: ContentFormat.whyQuestion,
    order: 21,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '부드러운 서스펜션은 승차감은 좋지만 롤 증가와 응답성 저하로 안전에 불리할 수 있다.',
    sections: [
      ContentSection(
        title: '부드러운 세팅의 장점',
        body:
            '노면 충격을 충분히 흡수하여 탑승자의 편안함이 극대화됩니다. '
            '비포장도로나 요철이 많은 구간에서 차체 흔들림이 줄어듭니다. '
            '장거리 주행 시 피로도가 낮아지는 효과가 있습니다.',
      ),
      ContentSection(
        title: '부드러운 세팅의 단점',
        body:
            '급격한 차선 변경이나 고속 코너링 시 차체 기울어짐(롤)이 커서 불안정해집니다. '
            '제동 시 노즈다이브(앞쪽 쏠림)가 심해져 하중 이동이 과도해질 수 있습니다. '
            '조향 응답이 느려져 위급 상황에서 회피 능력이 떨어집니다.',
      ),
      ContentSection(
        title: '용도에 맞는 세팅',
        body:
            '고급 세단은 편안함을 위해 부드러운 세팅을, 스포츠카는 응답성을 위해 단단한 세팅을 선택합니다. '
            '전자제어 서스펜션은 주행 상황에 따라 감쇠력을 실시간으로 조절합니다. '
            '농기계는 작업 환경에 따라 결정되며, 고속도로 이동이 잦으면 약간 단단한 세팅이 안전합니다.',
      ),
    ],
    examples: ['컴포트 모드 vs 스포츠 모드의 서스펜션 차이'],
    cautions: ['서스펜션 임의 개조 시 차량 보험 문제 발생 가능'],
    relatedIds: ['ck-sb-017', 'ck-sb-018', 'ck-sb-019'],
  ),
];
