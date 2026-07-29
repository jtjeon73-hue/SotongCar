import 'models.dart';

final List<CommonKnowledgeEntry> ckWhyQuestionEntries = [
  CommonKnowledgeEntry(
    id: 'ck-wq-001',
    slug: 'why-cold-start-rpm',
    title: '왜 냉간 시동 시 RPM이 올라갈까?',
    shortDescription: '추운 날 시동을 걸면 RPM이 높아졌다가 내려오는 이유를 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 1,
    keyTakeaway: '냉간 시동 시 엔진이 안정 온도에 도달하기 전까지 ECU가 공회전 RPM을 높여 워밍업을 돕습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-015', 'ck-wq-009'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '아침에 차 시동을 걸면 RPM이 1500 이상으로 올라갔다가 서서히 내려옵니다. '
            '고장이 아닌지 걱정하는 분들이 많지만 이것은 정상적인 현상입니다. '
            '왜 이런 일이 일어나는지 원리를 알아봅시다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '차가운 엔진의 오일은 점도가 높아(뻑뻑해서) 저항이 큽니다. '
            'ECU가 RPM을 올려 오일 순환을 빠르게 하고 엔진 내부를 빨리 데우려는 것입니다. '
            '엔진이 적정 온도에 도달하면 RPM이 자동으로 정상 공회전으로 내려옵니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '냉간 시 연료의 기화 효율이 낮아 더 많은 연료를 분사해야 안정적인 연소가 됩니다. '
            'ISC(Idle Speed Control) 밸브나 전자식 스로틀이 공기 유입량을 늘려 RPM을 높입니다. '
            '촉매 변환기도 빠르게 활성화 온도에 도달해야 배기가스 정화가 시작됩니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '현대적인 가솔린 차량은 보통 냉간 시 1200~1500RPM으로 시동이 걸립니다. '
            '약 30초~2분 후 수온이 올라가면서 700~800RPM 정상 공회전으로 돌아옵니다. '
            '디젤 차량은 글로 플러그 예열 후 비슷한 패턴을 보입니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '디젤 경운기나 트랙터도 냉간 시 공회전 RPM이 높은 것은 같은 원리입니다. '
            '구형 기계는 수동 초크(쵸크)로 혼합기를 진하게 만들어 시동을 걸었습니다. '
            '산업용 디젤 발전기도 냉간 시 RPM을 높여 빠르게 안정 운전에 진입합니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '냉간 시 RPM 상승은 ECU가 엔진을 보호하고 배기가스를 줄이기 위한 정상 제어입니다. '
            '다만 RPM이 비정상적으로 높거나 오래 내려오지 않으면 센서 불량을 점검하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-002',
    slug: 'why-winter-battery',
    title: '왜 겨울에 배터리가 잘 방전될까?',
    shortDescription: '추운 겨울철 자동차 배터리가 약해지는 화학적 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 2,
    keyTakeaway: '저온에서는 배터리 내부 화학 반응이 느려져 출력 전류가 감소하고 시동 능력이 떨어집니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-001', 'ck-wq-010'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '겨울 아침에 시동이 잘 안 걸리거나 배터리가 갑자기 방전되는 경험을 많이 합니다. '
            '여름에는 괜찮던 배터리가 왜 겨울에 힘을 못 쓰는 걸까요? '
            '그 이유는 배터리의 화학 반응과 온도의 관계에 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '배터리 안의 화학물질은 추워지면 움직임이 느려져 전기를 만드는 속도가 떨어집니다. '
            '반면 추운 엔진은 시동에 더 많은 전류를 요구합니다. '
            '공급은 줄고 수요는 늘어나 결국 방전되기 쉬운 것입니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '납산 배터리의 전해액(묽은 황산)은 온도가 내려가면 이온 이동 속도가 감소합니다. '
            '0°C에서 배터리 용량은 상온 대비 약 80%, -20°C에서는 약 50%까지 떨어집니다. '
            '동시에 엔진 오일 점도가 높아져 크랭킹에 필요한 전류(CCA)가 증가합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '승용차 배터리는 보통 3~5년 수명인데, 겨울이 오기 전 전압과 CCA를 점검하면 예방이 됩니다. '
            '하이브리드·전기차의 고전압 배터리도 저온에서 성능이 저하되어 주행거리가 줄어듭니다. '
            '겨울철에는 단거리 운행만 반복하면 충전이 부족해 방전 위험이 커집니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '농기계는 겨울에 장기 보관하는 경우가 많아 배터리 자연 방전에 주의해야 합니다. '
            '보관 전 배터리를 완충하고 단자를 분리해 두면 방전을 방지할 수 있습니다. '
            '산업 현장의 비상 발전기도 겨울철 배터리 관리가 시동 성공의 핵심입니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '겨울철 배터리 관리의 핵심은 사전 점검과 완충 유지입니다. '
            '3년 이상 된 배터리는 겨울 전에 전문점에서 CCA 테스트를 받아보세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-003',
    slug: 'why-brake-pull',
    title: '왜 브레이크를 밟으면 앞으로 쏠릴까?',
    shortDescription: '급제동 시 차가 앞으로 기우는 노즈다이브 현상의 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 3,
    keyTakeaway: '제동 시 관성에 의해 하중이 앞쪽으로 이동하는 노즈다이브 현상은 물리 법칙에 따른 정상적인 반응입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-014', 'ck-wq-007'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '브레이크를 세게 밟으면 차 앞부분이 내려가고 뒷부분이 올라가는 느낌이 듭니다. '
            '이 현상은 왜 발생하며, 위험하지는 않을까요? '
            '물리학의 관성 법칙으로 쉽게 이해할 수 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '달리던 차가 갑자기 멈추려 하면 차 안의 모든 것이 앞으로 쏠리려 합니다. '
            '차체의 무게 중심도 앞으로 이동하면서 앞 서스펜션이 눌리고 뒷바퀴는 가벼워집니다. '
            '이것을 "노즈다이브"라고 부릅니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '뉴턴의 제1법칙(관성의 법칙)에 따라 운동 중인 물체는 계속 운동하려 합니다. '
            '브레이크는 바퀴에 힘을 가해 정지시키지만 차체 질량은 관성으로 앞으로 쏠립니다. '
            '안티다이브 서스펜션 지오메트리로 이 현상을 줄이도록 설계합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '스포츠카는 안티다이브 설계가 강화되어 급제동 시에도 차체가 비교적 수평을 유지합니다. '
            'SUV처럼 무게중심이 높은 차는 노즈다이브가 더 크게 느껴집니다. '
            'ABS가 작동하면 제동력을 조절하여 급격한 쏠림을 완화합니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '지게차는 짐을 앞에 싣고 있어 급제동 시 앞쪽 하중이 더욱 커져 위험합니다. '
            '트랙터가 트레일러를 견인할 때 급제동하면 트레일러의 관성으로 잭나이프 현상이 발생할 수 있습니다. '
            '무거운 적재물을 운반하는 기계일수록 제동 거리를 충분히 확보해야 합니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '노즈다이브는 물리 법칙에 의한 자연스러운 현상이며 서스펜션이 이를 제어합니다. '
            '급제동을 피하고 충분한 차간 거리를 유지하는 것이 안전 운전의 기본입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-004',
    slug: 'why-ev-quiet',
    title: '왜 전기차는 조용할까?',
    shortDescription: '전기차가 내연기관차보다 조용한 이유를 동력원의 차이로 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 4,
    keyTakeaway: '전기모터는 폭발 연소 과정이 없고 회전이 부드러워 내연기관 대비 소음과 진동이 현저히 적습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-006', 'ck-wq-013'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '전기차를 처음 타보면 엔진 소리가 없어서 깜짝 놀라는 분이 많습니다. '
            '시동이 걸린 건지 모를 정도로 조용한데, 왜 이렇게 차이가 날까요? '
            '답은 동력원의 근본적인 작동 방식 차이에 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '가솔린·디젤 엔진은 연료를 폭발시켜 힘을 얻기 때문에 폭발음과 진동이 생깁니다. '
            '전기모터는 자석의 힘으로 부드럽게 회전하므로 폭발이 없어 조용합니다. '
            '변속기도 단순하거나 없어서 기어 소음도 거의 없습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '내연기관은 흡입-압축-폭발-배기 4행정을 수천 번 반복하며 각 폭발이 소음원입니다. '
            '전기모터는 전자기력으로 로터가 연속 회전하여 맥동이 없습니다. '
            '다만 전기차도 고속에서는 풍절음과 타이어 소음이 발생합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '전기차는 저속에서 너무 조용해 보행자 안전을 위해 가상 엔진음(VESS)을 발생시킵니다. '
            '하이브리드차는 저속에서 모터로, 고속에서 엔진으로 전환하여 소음이 변합니다. '
            '고급 내연기관차도 방음재를 많이 사용하지만 전기차의 정숙성에는 미치지 못합니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '전동식 지게차는 LPG 지게차보다 훨씬 조용해 실내 창고에서 선호됩니다. '
            '전기모터로 구동하는 산업기계도 소음이 적어 작업 환경이 개선됩니다. '
            '전기 농기계(전기 트랙터)가 등장하면 농촌 소음 문제도 줄어들 것입니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '전기차의 정숙성은 모터의 연속 회전 방식에서 비롯되며, 이는 전기모터의 본질적 장점입니다. '
            '보행자 안전을 위한 저속 경고음 시스템이 법적으로 의무화되어 있습니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-005',
    slug: 'why-tractor-rear-wheel-big',
    title: '왜 트랙터 뒷바퀴가 클까?',
    shortDescription: '트랙터의 뒷바퀴가 앞바퀴보다 훨씬 큰 이유를 물리적으로 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 5,
    keyTakeaway: '트랙터 뒷바퀴가 큰 이유는 접지 면적을 넓혀 견인력을 극대화하고 침하를 방지하기 위해서입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-007', 'ck-wq-006'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '트랙터를 보면 앞바퀴는 작고 뒷바퀴는 사람 키만큼 큽니다. '
            '왜 앞뒤 바퀴 크기가 이렇게 다를까요? '
            '단순히 디자인이 아니라 물리적인 이유가 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '트랙터는 무거운 작업기를 끌어야 하므로 뒷바퀴가 땅을 많이 잡아야 합니다. '
            '큰 바퀴는 땅에 닿는 면적이 넓어 미끄러지지 않고 힘을 전달합니다. '
            '또한 큰 바퀴는 부드러운 흙에서 빠지지 않고 지나갈 수 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '견인력 = 접지압 × 마찰계수 × 접지면적이므로 접지면적이 클수록 견인력이 커집니다. '
            '큰 바퀴는 지면 압력을 분산시켜 토양 압밀(다짐)을 줄이고 침하를 방지합니다. '
            '앞바퀴는 조향 역할이므로 작고 가벼워야 핸들 조작이 쉽습니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '일반 자동차는 포장도로를 달리므로 앞뒤 바퀴 크기가 같아도 충분합니다. '
            '오프로드 차량은 접지력을 위해 폭이 넓은 타이어를 사용하는데 이는 같은 원리입니다. '
            'SUV나 트럭은 적재 시 뒷바퀴 하중이 커져 뒷타이어가 더 튼튼하게 설계됩니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '경운기도 구동 바퀴(뒷바퀴)가 조향 바퀴(앞바퀴)보다 큽니다. '
            '크롤러(무한궤도) 방식의 트랙터는 접지면적을 최대화하여 습지에서도 작업합니다. '
            '지게차는 뒷바퀴가 조향을 담당하고 앞바퀴가 구동하여 트랙터와 반대 배치입니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '트랙터 뒷바퀴 크기는 연약한 토양에서 최대 견인력을 확보하기 위한 공학적 설계입니다. '
            '작업 조건에 따라 바퀴 폭, 공기압, 바이어스/래디얼 타이어를 선택합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-006',
    slug: 'why-diesel-strong',
    title: '왜 디젤 엔진이 힘이 셀까?',
    shortDescription: '디젤 엔진이 가솔린보다 토크가 높은 이유를 열역학 관점에서 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 6,
    keyTakeaway: '디젤 엔진은 높은 압축비와 고압 분사로 낮은 RPM에서 큰 토크를 발생시켜 견인 작업에 유리합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-013', 'ck-wq-004'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '트럭, 트랙터, 버스 등 무거운 짐을 끌어야 하는 기계는 대부분 디젤 엔진을 씁니다. '
            '왜 디젤이 가솔린보다 힘이 세다고 하는 걸까요? '
            '답은 연소 방식과 압축비의 차이에 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '디젤 엔진은 공기를 매우 강하게 압축해서 연료를 스스로 폭발시킵니다. '
            '강한 압축은 더 큰 힘(토크)을 만들어 무거운 짐을 끄는 데 유리합니다. '
            '다만 높은 RPM은 어렵기 때문에 최고 속도보다는 견인력에 강합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '디젤 엔진의 압축비는 15~22:1로 가솔린(10~13:1)보다 훨씬 높습니다. '
            '열역학적으로 압축비가 높을수록 열효율이 높아 같은 연료에서 더 많은 일을 합니다. '
            '디젤 연료는 에너지 밀도가 높아(리터당 약 10% 더 많은 열량) 출력에 유리합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '디젤 승용차는 같은 배기량의 가솔린 차보다 최대 토크가 20~40% 높습니다. '
            '대형 트럭은 디젤 엔진의 높은 토크로 수십 톤의 화물을 운반합니다. '
            '최근에는 배기가스 규제로 디젤 승용차 비중이 줄고 있습니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '트랙터, 콤바인, 경운기 등 거의 모든 농기계가 디젤 엔진을 사용합니다. '
            '저RPM 고토크 특성이 쟁기질, 로터리 등 고부하 작업에 최적입니다. '
            '산업용 발전기, 양수기, 굴삭기에서도 디젤의 높은 토크가 필수입니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '디젤의 힘은 높은 압축비와 연료 에너지 밀도에서 나오며, 저속 고토크 작업에 최적화되어 있습니다. '
            '그러나 배기가스(미세먼지, NOx) 문제로 전기화·수소화 전환이 진행 중입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-007',
    slug: 'why-hydraulic-amplify',
    title: '왜 유압은 힘을 증폭할까?',
    shortDescription: '파스칼의 원리로 유압 시스템이 힘을 키우는 방법을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 7,
    keyTakeaway: '유압은 파스칼의 원리로 작은 피스톤의 힘을 큰 피스톤으로 전달하여 힘을 증폭합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-003', 'ck-wq-005'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '브레이크 페달을 가볍게 밟는 것만으로 1톤이 넘는 차가 멈추고, 트랙터가 무거운 작업기를 들어 올립니다. '
            '사람의 힘으로 불가능한 이런 일이 어떻게 가능할까요? '
            '비밀은 유압 시스템의 힘 증폭 원리에 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '좁은 주사기를 누르면 넓은 주사기 피스톤이 올라가는 것을 떠올려 보세요. '
            '유압도 같은 원리로, 작은 면적에 가한 힘이 큰 면적에서 증폭되어 나타납니다. '
            '면적이 10배면 힘도 10배가 되는 것입니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '파스칼의 원리: 밀폐된 유체에 가한 압력은 모든 방향으로 동일하게 전달됩니다. '
            '압력(P) = 힘(F) / 면적(A)이므로 면적이 큰 쪽에서는 같은 압력으로 더 큰 힘이 됩니다. '
            '대신 이동 거리는 반비례하여 줄어듭니다(에너지 보존 법칙).',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '브레이크 마스터 실린더의 작은 피스톤이 캘리퍼의 큰 피스톤에 증폭된 힘을 전달합니다. '
            '파워스티어링 유압 펌프가 핸들 조작력을 증폭하여 가볍게 돌릴 수 있게 합니다. '
            '자동변속기 내부에서도 유압으로 클러치 팩을 작동시킵니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '트랙터 3점 링크의 유압 실린더가 수백 킬로그램의 작업기를 들어 올립니다. '
            '굴삭기 버킷은 여러 개의 유압 실린더가 수 톤의 힘을 발생시킵니다. '
            '유압 프레스는 수천 톤의 힘으로 금속을 성형합니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '유압 시스템은 파스칼의 원리로 작은 힘을 큰 힘으로 증폭하되, 이동 거리는 줄어듭니다. '
            '이 원리 덕분에 사람의 손·발 힘만으로 수 톤 차량의 제동과 조향이 가능합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-008',
    slug: 'why-vibration-not-always-failure',
    title: '왜 진동이 반드시 고장은 아닐까?',
    shortDescription: '기계에서 느껴지는 진동이 항상 고장을 의미하지 않는 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 8,
    keyTakeaway: '모든 회전 기계는 본질적으로 진동을 발생시키며, 진동의 변화 패턴이 고장 판단의 핵심입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-001', 'ck-wq-015'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '엔진이 돌아가면 진동이 느껴지고, 트랙터 로터리 작업 중에도 진동이 있습니다. '
            '이 진동이 고장 신호인지 정상인지 어떻게 구분할 수 있을까요? '
            '핵심은 "평소와 다른 진동"이 고장의 단서라는 점입니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '피스톤이 오르내리고 기어가 맞물리는 과정에서 진동은 자연스럽게 발생합니다. '
            '문제가 되는 것은 평소에 없던 진동이 새로 생기거나 진동이 갑자기 커지는 경우입니다. '
            '증상만으로 고장을 확정하지 말고 변화의 패턴을 관찰하세요.',
      ),
      ContentSection(
        title: '원리',
        body:
            '왕복 운동(피스톤)과 회전 운동(크랭크축)의 변환 과정에서 불균형력이 발생합니다. '
            '엔진은 밸런스 샤프트, 플라이휠, 마운트 등으로 진동을 억제합니다. '
            '고유 진동수와 가진 주파수가 일치하면 공진이 발생하여 특정 RPM에서 진동이 커질 수 있습니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '4기통 엔진은 구조적으로 6기통보다 진동이 크지만 이는 설계상 특성입니다. '
            '고속도로 특정 속도에서 미세한 핸들 떨림은 휠 밸런스 문제일 수 있지만 정상 범위도 있습니다. '
            '디젤 엔진은 가솔린보다 진동이 크며 이것 자체가 고장은 아닙니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '경운기 로터리 작업 시 흙을 파는 충격으로 진동이 발생하는 것은 정상입니다. '
            '산업용 모터의 진동을 주기적으로 측정하여 베어링 교체 시점을 예측합니다. '
            '진동 분석(FFT)은 주파수별 진동 성분을 분석하여 어떤 부품에 문제가 있는지 파악하는 전문 기술입니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '진동 자체는 기계의 본질적 특성이며, "변화"가 고장의 신호입니다. '
            '평소 진동 수준을 기억해 두고 변화가 감지되면 전문가에게 점검을 의뢰하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-009',
    slug: 'why-ac-fuel',
    title: '왜 에어컨을 켜면 연비가 나빠질까?',
    shortDescription: '에어컨 작동이 연비에 미치는 영향과 그 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 9,
    keyTakeaway: '에어컨 컴프레서가 엔진 동력을 사용하여 냉매를 압축하기 때문에 추가 연료가 소모됩니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-001', 'ck-wq-012'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '여름에 에어컨을 켜고 달리면 연비가 떨어지는 것을 체감합니다. '
            '에어컨이 연료를 직접 쓰는 건 아닌데 왜 연비가 나빠질까요? '
            '답은 에어컨 컴프레서의 동력원에 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '에어컨의 심장인 컴프레서는 벨트로 엔진에 연결되어 엔진 힘으로 돌아갑니다. '
            '컴프레서가 엔진 출력의 일부를 가져가므로 그만큼 연료가 더 필요합니다. '
            '대략 연비가 5~15% 정도 나빠질 수 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '에어컨 컴프레서는 냉매를 고압으로 압축하는 데 약 2~5마력의 동력을 소비합니다. '
            '엔진은 이 부하를 보상하기 위해 더 많은 연료를 분사합니다. '
            '전기차는 전기 컴프레서를 사용하므로 엔진 부하 대신 배터리 전력을 소비합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '소형차(1.0~1.6L)에서는 에어컨 부하가 상대적으로 크게 느껴집니다. '
            '대형 엔진 차량에서는 컴프레서 부하 비율이 작아 연비 변화가 덜 합니다. '
            '전기차에서는 에어컨이 배터리를 소모하여 주행거리가 줄어듭니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '에어컨이 장착된 트랙터 캐빈에서도 같은 원리로 엔진 부하가 증가합니다. '
            '트랙터는 고부하 작업 중 에어컨까지 사용하면 출력 여유가 줄어들 수 있습니다. '
            '산업 현장의 대형 냉동기도 컴프레서 동력이 에너지 비용의 큰 부분을 차지합니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '에어컨에 의한 연비 저하는 컴프레서가 엔진 동력을 사용하기 때문입니다. '
            '적정 온도 설정과 내외기 순환 모드 활용으로 에어컨 부하를 줄일 수 있습니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-010',
    slug: 'why-oil-color-change',
    title: '왜 엔진 오일 색이 변할까?',
    shortDescription: '새 엔진 오일이 사용하면서 검게 변하는 이유를 화학적으로 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 10,
    keyTakeaway: '엔진 오일은 열, 연소 부산물, 금속 미세 입자에 의해 산화되고 오염되어 색이 변합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-002', 'ck-wq-009'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '새 엔진 오일은 맑은 호박색인데 얼마 지나지 않아 검게 변합니다. '
            '오일이 검게 변하면 바로 교환해야 할까요? '
            '오일 색 변화의 원인과 교환 시점에 대해 알아봅시다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '엔진 오일은 엔진 내부의 열, 그을음, 미세한 금속 가루 등을 흡수하며 색이 변합니다. '
            '이는 오일이 청소 역할을 제대로 하고 있다는 뜻이기도 합니다. '
            '색이 변했다고 즉시 교환이 필요한 것은 아니며, 교환 주기를 따르는 것이 중요합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '고온에서 오일 분자가 산화되면서 색이 어두워집니다. '
            '연소실에서 생긴 카본(그을음)이 오일에 녹아들어 검게 만듭니다. '
            '오일 내 청정 분산제(detergent-dispersant)가 이물질을 부유시켜 엔진 내벽에 침착되지 않게 합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '디젤 차량은 그을음이 많아 오일이 가솔린 차보다 빠르게 검게 변합니다. '
            '주행 거리와 운전 조건(시내 주행, 고속 주행)에 따라 오일 열화 속도가 다릅니다. '
            '최근 차량은 오일 수명 모니터링 시스템이 교환 시점을 알려줍니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '트랙터 엔진 오일도 고부하 작업 시 더 빨리 색이 변합니다. '
            '산업기계 유압유의 색 변화는 오염도를 나타내며 입자 계수기로 관리합니다. '
            '오일 분석(유분석) 서비스를 이용하면 성분 분석으로 기계 내부 상태까지 추정할 수 있습니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '오일 색 변화는 정상적인 노화 과정이며, 제조사 권장 교환 주기를 준수하는 것이 가장 중요합니다. '
            '오일의 상태를 정확히 판단하려면 전문 유분석 서비스를 활용하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-011',
    slug: 'why-warning-light-colors',
    title: '왜 경고등 색이 빨강·노랑·초록일까?',
    shortDescription: '계기판 경고등에 빨강, 노랑, 초록이 사용되는 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 11,
    keyTakeaway: '경고등 색은 교통 신호등과 같은 직관적 체계로 위험도를 즉시 전달하기 위해 국제 표준으로 통일되어 있습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-008', 'ck-wq-010'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '자동차 계기판에는 빨강, 노랑(주황), 초록(파랑) 다양한 색의 경고등이 있습니다. '
            '왜 하필 이 색들을 사용하고, 각 색은 무엇을 의미할까요? '
            '교통 신호등에서 힌트를 얻을 수 있습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '빨강은 "즉시 멈춰라", 노랑은 "주의하라", 초록은 "정상"을 의미합니다. '
            '교통 신호등과 같은 색 체계를 사용하여 운전자가 직관적으로 위험도를 판단합니다. '
            '이 색 체계는 ISO 국제 표준으로 전 세계 자동차에 공통 적용됩니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '빨간색은 파장이 길어 눈에 가장 잘 띄며 경각심을 유발하는 색입니다. '
            '노란색은 주의를 환기시키지만 공포감은 주지 않아 경고 단계에 적합합니다. '
            '인간의 색 인지 심리와 가시성에 기반한 과학적 설계입니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '빨간 오일 경고등이 켜지면 엔진 손상 위험으로 즉시 정차해야 합니다. '
            '노란 엔진 체크 등은 이상이 감지되었으나 당장 위험하지 않아 빠른 점검을 권장합니다. '
            '초록 방향지시등은 해당 기능이 정상 작동 중임을 알려줍니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '트랙터 계기판도 같은 색 체계를 따르며, PTO 작동등(초록)이나 유압유 온도 경고(빨강)가 있습니다. '
            '산업기계의 타워 램프(적·황·녹)도 동일한 원리로 기계 상태를 한눈에 보여줍니다. '
            'PLC 제어반의 상태 표시등도 국제 표준 색 체계를 따릅니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '경고등 색은 인간 심리와 가시성에 기반한 국제 표준이며, 빨강은 즉시 조치, 노랑은 빠른 점검을 의미합니다. '
            '경고등이 꺼졌다고 문제가 해결된 것이 아니므로 반드시 점검을 받으세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-012',
    slug: 'why-tire-pressure',
    title: '왜 타이어 공기압이 중요할까?',
    shortDescription: '타이어 공기압이 안전, 연비, 수명에 미치는 영향을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 12,
    keyTakeaway: '적정 공기압은 접지면을 최적화하여 연비, 제동력, 타이어 수명 모두에 영향을 주는 핵심 관리 항목입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-009', 'ck-wq-003'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '타이어 공기압은 왜 그렇게 자주 확인하라고 할까요? '
            '공기압이 조금 낮거나 높으면 어떤 문제가 생길까요? '
            '타이어 공기압은 안전과 경제성 모두에 큰 영향을 미칩니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '공기압이 낮으면 타이어가 많이 눌려 접지면이 넓어지고 마찰이 커져 연료를 더 씁니다. '
            '공기압이 높으면 접지면이 좁아져 미끄러지기 쉽고 타이어 중앙만 마모됩니다. '
            '적정 공기압일 때 연비, 안전, 타이어 수명이 모두 최적화됩니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '타이어는 공기압으로 차체 무게를 지탱하며, 공기압에 따라 접지 형상이 변합니다. '
            '저압 시 접지면이 넓어져 구름 저항이 증가하고 발열이 커집니다. '
            '과도한 발열은 타이어 내부 구조를 약화시켜 고속에서 파열(버스트) 위험을 높입니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            'TPMS(타이어 공기압 모니터링 시스템)가 대부분의 차량에 의무 장착되어 있습니다. '
            '적정 공기압은 운전석 문 안쪽이나 연료 주입구 뚜껑에 표시되어 있습니다. '
            '공기압이 25% 부족하면 연비가 약 3~5% 나빠지고 제동 거리도 늘어납니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '트랙터 타이어는 작업 종류에 따라 공기압을 조절합니다(포장도로 vs 논밭). '
            '저공기압은 접지면을 넓혀 토양 다짐을 줄이는 장점이 있어 농작업에 활용됩니다. '
            '지게차 솔리드 타이어는 공기압 관리가 필요 없지만 승차감이 떨어집니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '타이어 공기압은 월 1회 이상 확인하고 제조사 권장값을 유지하세요. '
            '기온 변화가 큰 계절(봄·가을)에는 특히 공기압 변화에 주의하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-013',
    slug: 'why-four-stroke',
    title: '왜 엔진은 4행정일까?',
    shortDescription: '내연기관이 4행정(흡입·압축·폭발·배기)으로 작동하는 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 13,
    keyTakeaway: '4행정 사이클은 효율, 배기가스, 내구성의 균형이 가장 좋아 대부분의 엔진에 채택됩니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-006', 'ck-wq-004'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '자동차나 트랙터 엔진은 대부분 4행정입니다. '
            '2행정 엔진도 있는데 왜 4행정이 더 많이 쓰일까요? '
            '각 행정이 하는 역할을 알면 이해가 쉽습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '4행정은 흡입→압축→폭발→배기 네 단계를 나누어 각각을 완벽하게 수행합니다. '
            '2행정은 두 단계로 단축해 힘은 세지만 연료가 낭비되고 배기가스가 많습니다. '
            '환경과 효율 면에서 4행정이 우수하여 표준이 되었습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '흡입 행정에서 혼합기를 충분히 받아들이고, 압축 행정에서 높이 압축하면 연소 효율이 올라갑니다. '
            '배기 행정에서 연소 가스를 완전히 배출하여 다음 사이클의 흡입 효율을 높입니다. '
            '4행정은 크랭크축 2회전에 1번 폭발하며 2행정은 1회전에 1번 폭발합니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '승용차, 트럭 등 거의 모든 자동차 엔진이 4행정입니다. '
            '밀러 사이클이나 앳킨슨 사이클도 4행정의 변형으로 효율을 더 높인 것입니다. '
            '과거 2행정 경차(스즈키 짐니 등)가 있었지만 배기 규제로 사라졌습니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '예초기, 체인톱 등 소형 기계는 가벼운 2행정 엔진을 아직 사용합니다. '
            '대형 선박용 디젤 엔진은 2행정이지만 독특한 소기 방식으로 효율을 확보합니다. '
            '트랙터와 콤바인은 모두 4행정 디젤 엔진을 사용합니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '4행정 사이클은 연소 효율과 배기 청정성의 균형이 가장 좋아 엔진의 표준이 되었습니다. '
            '2행정은 소형·경량이 필요한 특수 용도에 한정적으로 사용됩니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-014',
    slug: 'why-abs-noise',
    title: '왜 ABS 작동 시 소리가 날까?',
    shortDescription: 'ABS 작동 시 느껴지는 진동과 소리의 원인을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 14,
    keyTakeaway: 'ABS 작동 시 드드득 소리와 페달 진동은 유압을 초당 수십 회 제어하는 정상적인 현상입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-003', 'ck-wq-007'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '빙판에서 급제동할 때 브레이크 페달이 떨리고 드드득 소리가 납니다. '
            '처음 경험하면 고장인 줄 알고 놀라는 분들이 많습니다. '
            '이것은 ABS가 정상적으로 작동하는 소리입니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            'ABS는 바퀴가 잠기지 않도록 브레이크 압력을 아주 빠르게 잡았다 놨다 합니다. '
            '이 반복이 초당 수십 번 일어나면서 진동과 소리가 발생하는 것입니다. '
            '페달에서 느껴지는 떨림은 ABS가 작동하고 있다는 증거이므로 페달을 계속 밟고 있으세요.',
      ),
      ContentSection(
        title: '원리',
        body:
            'ABS 모듈 내부의 솔레노이드 밸브가 유압을 가압-감압-유지하는 사이클을 반복합니다. '
            '휠 스피드 센서가 각 바퀴의 회전 속도를 감시하여 잠김 직전에 압력을 조절합니다. '
            '바퀴가 완전히 잠기지 않으므로 조향 제어가 유지되어 장애물을 피할 수 있습니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '시동을 걸 때 가끔 ABS 자기 점검으로 모터 소리가 나는 것도 정상입니다. '
            'ESC(전자식 차체 자세 제어)가 작동할 때도 비슷한 소리가 납니다. '
            'ABS 경고등이 점등되면 시스템에 이상이 있으므로 점검을 받으세요.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '대형 트럭은 에어 브레이크와 ABS가 결합되어 공압 제어 소리가 추가됩니다. '
            '일부 트랙터에도 ABS가 장착되어 도로 주행 시 안전성을 높입니다. '
            '산업 차량의 안티스키드 시스템도 같은 원리로 작동합니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            'ABS 작동 시 소리와 진동은 정상이며, 오히려 시스템이 제대로 작동하고 있다는 신호입니다. '
            'ABS가 작동하면 페달에서 발을 떼지 말고 원하는 방향으로 핸들을 조작하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-wq-015',
    slug: 'why-warm-up',
    title: '왜 워밍업이 필요할까?',
    shortDescription: '엔진 워밍업의 필요성과 현대 차량에서의 권장 방법을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.whyQuestion,
    audience: AudienceLevel.beginner,
    order: 15,
    keyTakeaway:
        '워밍업은 오일 순환과 열팽창 안정을 위해 필요하지만, 현대 차량은 오래 공회전할 필요 없이 부드러운 출발이면 충분합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-wq-001', 'ck-wq-010'],
    sections: [
      ContentSection(
        title: '질문',
        body:
            '추운 날 차 시동 걸고 바로 출발해도 될까요? '
            '옛날에는 워밍업을 오래 해야 한다고 했는데, 요즘도 그런가요? '
            '엔진 기술 발전에 따라 워밍업 방법도 변했습니다.',
      ),
      ContentSection(
        title: '쉬운 답',
        body:
            '냉간 상태에서 엔진 내부 부품들은 수축되어 있고 오일은 뻑뻑합니다. '
            '잠시 기다리면 오일이 전체에 퍼지고 부품이 팽창하여 정상 간극이 됩니다. '
            '현대 차량은 30초~1분 후 부드럽게 출발하면 충분합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '금속 부품은 온도에 따라 팽창·수축하며, 엔진은 적정 온도에서 최적 간극이 되도록 설계됩니다. '
            '냉간 시 오일이 윤활면에 도달하기 전에 고부하를 주면 마모가 가속됩니다. '
            '그러나 현대 멀티그레이드 오일(예: 5W-30)은 저온에서도 빠르게 유동하여 워밍업 시간이 단축되었습니다.',
      ),
      ContentSection(
        title: '자동차 사례',
        body:
            '현대 가솔린·디젤 차량은 시동 후 30초 내에 오일이 전체 순환합니다. '
            '장시간 공회전 워밍업은 연료 낭비이며 촉매 변환기 활성화도 주행 중이 더 빠릅니다. '
            '터보 엔진은 시동 직후 급가속만 피하면 됩니다.',
      ),
      ContentSection(
        title: '기계 사례',
        body:
            '디젤 트랙터는 겨울철 글로 플러그 예열 후 1~2분 공회전으로 오일을 순환시키는 것이 좋습니다. '
            '유압 시스템도 냉간 시 유압유 점도가 높아 무리한 조작을 피해야 합니다. '
            '산업용 대형 모터도 냉간 기동 시 무부하 운전으로 베어링을 안정시킵니다.',
      ),
      ContentSection(
        title: '핵심',
        body:
            '워밍업의 핵심은 "오일 순환과 열팽창 안정"이며, 현대 차량은 30초~1분 후 부드러운 출발이면 충분합니다. '
            '장시간 공회전은 연료 낭비와 환경 오염을 유발하므로 피하세요.',
      ),
    ],
  ),
];
