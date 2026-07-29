import 'models.dart';

final List<CommonKnowledgeEntry> ckPowerSourcesEntries = [
  CommonKnowledgeEntry(
    id: 'ck-ps-001',
    slug: 'human-animal-power',
    title: '사람과 동물의 힘',
    shortDescription: '가장 오래된 동력원으로 근력을 이용하는 방식',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '사람과 동물의 힘은 산업혁명 이전 모든 기계의 유일한 동력원이었다.',
    order: 1,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '음식물의 화학에너지가 체내에서 대사 과정을 거쳐 근육 수축 에너지로 변환된다. 사람은 약 75W, 말은 약 746W(1마력)의 지속 출력을 낼 수 있다. 마력(HP)이라는 단위 자체가 말의 일하는 능력에서 유래했다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '근육의 수축과 이완이 반복되면서 힘을 발생시킨다. 사람은 도구(지렛대, 도르래)를 활용하여 근력의 효과를 증폭시켰다. 동물에게는 멍에, 안장, 하네스 등을 장착하여 끌기·운반 작업에 활용했다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '별도의 연료 공급 인프라가 필요 없고 어디서나 즉시 사용 가능하다는 장점이 있다. 반면 출력이 매우 제한적이고, 피로에 의해 장시간 연속 작업이 어렵다. 현대에는 전동 공구와 기계가 대부분의 육체노동을 대체했다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '개발도상국의 소규모 농업에서는 여전히 소나 물소가 경작에 이용된다. 자전거는 사람의 근력을 회전 운동으로 효율적으로 변환하는 대표적 장치이다. 비상 상황에서는 수동 펌프나 발전기 등 인력 장비가 활용된다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-002',
    slug: 'steam-engine',
    title: '증기기관 (Steam Engine)',
    shortDescription: '물을 끓여 만든 증기의 압력으로 동력을 얻는 장치',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '증기기관은 산업혁명을 이끈 최초의 실용적 열기관이다.',
    order: 2,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '석탄, 나무, 기름 등 연료를 태워 물을 끓이고 고온·고압의 수증기를 만든다. 수증기가 팽창하면서 피스톤이나 터빈을 밀어 기계적 에너지로 변환한다. 에너지원과 작동 유체(물)가 분리되어 있어 다양한 연료를 사용할 수 있다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '보일러에서 물을 가열하면 수증기가 발생하고 압력이 높아진다. 이 고압 증기가 실린더 안의 피스톤을 밀거나 터빈 날개를 돌려 회전 동력을 만든다. 일을 한 증기는 응축기에서 다시 물로 변해 보일러로 돌아간다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '연료 종류에 제한이 적고, 대출력을 안정적으로 발생시킬 수 있다. 그러나 시동까지 보일러 예열 시간이 오래 걸리고, 장치가 크고 무겁다. 열효율이 10~20%로 낮고, 보일러 폭발 위험이 있어 안전 관리가 중요하다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '18~19세기 공장, 증기기관차, 증기선 등 산업혁명의 핵심 동력원이었다. 현대에는 화력·원자력 발전소에서 증기터빈 형태로 전 세계 전력의 약 80%를 생산한다. 일부 산업용 공정에서도 증기를 열원과 동력으로 동시에 활용한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-003',
    slug: 'gasoline-engine',
    title: '가솔린 엔진 (Gasoline Engine)',
    shortDescription: '가솔린을 점화 플러그로 폭발시켜 동력을 얻는 내연기관',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '가솔린 엔진은 높은 RPM에서 부드럽고 정숙한 운전이 가능한 동력원이다.',
    order: 3,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '가솔린(휘발유)은 원유를 정제한 탄화수소 혼합물로 높은 에너지 밀도를 가진다. 옥탄가가 높을수록 비정상 연소(노킹)에 강하며 고성능 엔진에 적합하다. 상온에서 쉽게 기화하므로 공기와의 혼합이 용이하다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '흡입-압축-폭발-배기의 4행정 사이클로 작동한다. 피스톤이 혼합기를 압축한 후 점화 플러그의 전기 불꽃으로 점화하여 폭발시킨다. 폭발 압력이 피스톤을 밀어내고, 크랭크축이 이를 회전 운동으로 변환한다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '높은 RPM까지 부드럽게 회전하며 진동과 소음이 디젤 대비 적다. 출력 대비 엔진이 가볍고 제작 비용이 낮은 편이다. 반면 디젤보다 열효율이 낮고 연비가 떨어지며, 점화 계통 부품의 추가 관리가 필요하다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '승용차, 이륜차, 소형 발전기, 예초기, 체인톱 등에 널리 사용된다. 고속 주행이 잦은 승용차에 특히 적합하며, 스포츠카는 고회전 고출력 가솔린 엔진을 선호한다. 소형 농기계와 정원 장비에도 소형 가솔린 엔진이 탑재된다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-004',
    slug: 'diesel-engine',
    title: '디젤 엔진 (Diesel Engine)',
    shortDescription: '높은 압축열로 경유를 자연착화시켜 동력을 얻는 내연기관',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '디젤 엔진은 높은 토크와 연비로 상용차·농기계의 주력 동력원이다.',
    order: 4,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '경유(디젤)는 가솔린보다 에너지 밀도가 높고 인화점이 높아 취급이 비교적 안전하다. 세탄가가 높을수록 착화 지연이 짧아 엔진이 부드럽게 작동한다. 가격이 가솔린보다 낮은 경우가 많아 상용 운송에 유리하다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '공기만 흡입하여 고압으로 압축하면 온도가 500~700°C까지 올라간다. 이 뜨거운 압축 공기에 경유를 분사하면 별도 점화 장치 없이 자연착화되어 폭발한다. 높은 압축비 덕분에 열효율이 가솔린 엔진보다 우수하다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '낮은 회전수에서 큰 토크를 발생시켜 중량물 견인과 저속 작업에 강하다. 연비가 좋고 내구성이 뛰어나 수십만 킬로미터 운행이 가능하다. 다만 진동과 소음이 크고, 미세먼지·질소산화물 배출 저감을 위한 후처리 장치가 필요하다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '트럭, 버스, 트랙터, 건설장비, 선박 등 고출력·고토크가 필요한 거의 모든 분야에 사용된다. 트랙터와 콤바인 등 대부분의 농기계가 디젤 엔진을 장착하고 있다. 비상 발전기에도 안정적이고 연료 효율이 높은 디젤 엔진이 선호된다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-005',
    slug: 'lpg-engine',
    title: 'LPG 엔진',
    shortDescription: '액화석유가스를 연료로 사용하는 내연기관',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: 'LPG는 가솔린보다 배출가스가 깨끗하고 연료비가 저렴한 대안이다.',
    order: 5,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            'LPG(Liquefied Petroleum Gas)는 프로판과 부탄을 주성분으로 하는 액화 가스이다. 상온에서 가압하면 쉽게 액화되어 저장·운반이 용이하다. 가솔린 대비 에너지 밀도는 낮지만 단가가 저렴하여 운행비 절감 효과가 있다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '기본 구조는 가솔린 엔진과 유사하며, 점화 플러그로 혼합기를 점화한다. 연료 탱크의 액체 상태 LPG가 기화기(또는 인젝터)를 통해 기체로 변환되어 흡기와 혼합된다. 최신 LPG 시스템은 액상 직접 분사(LPLi) 방식으로 효율을 높이고 있다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '가솔린 대비 CO2, 미세먼지, 질소산화물 배출량이 적어 환경에 유리하다. 연료 단가가 낮아 택시 등 주행거리가 많은 차량에 경제적이다. 반면 LPG 충전소 인프라가 제한적이고, 연료 탱크가 커서 트렁크 공간이 줄어든다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '한국에서는 택시, 렌터카, 장애인 차량 등에 널리 보급되어 있다. 지게차 등 실내 작업용 산업 차량에도 배기가스가 적은 LPG가 사용된다. 최근에는 일반 승용차와 캠핑카 사용자 사이에서도 LPG 겸용 차량이 인기를 얻고 있다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-006',
    slug: 'electric-motor',
    title: '전동기 (Electric Motor)',
    shortDescription: '전기에너지를 회전 운동으로 변환하는 장치',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '전동기는 높은 효율과 정밀한 속도 제어가 가능한 핵심 동력원이다.',
    order: 6,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '전기에너지를 사용하며, 전원은 전력망(AC), 배터리(DC), 또는 발전기에서 공급받는다. 전기는 다양한 1차 에너지(화력, 수력, 원자력, 태양광 등)로부터 생산된다. 에너지 전달과 제어가 전선을 통해 간편하게 이루어진다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '전류가 흐르는 코일 주위에 자기장이 생기고, 이 자기장과 영구자석(또는 다른 코일)의 상호작용으로 회전력이 발생한다. AC 모터(유도·동기)와 DC 모터(브러시·브러시리스) 등 종류가 다양하다. 인버터를 사용하면 회전 속도와 토크를 정밀하게 제어할 수 있다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '에너지 변환 효율이 90% 이상으로 내연기관보다 훨씬 높다. 구조가 단순하여 진동·소음이 적고 유지보수 항목이 적다. 다만 에너지 저장(배터리)의 무게·비용·충전 시간이 이동형 장비에서는 단점이 된다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '공장 자동화 설비, 가전제품, 전기차, 전동 공구 등 거의 모든 산업에 활용된다. 전기 트랙터와 전기 운반차가 소규모 농업과 도시 농업에서 도입되고 있다. 로봇 관절, 드론 프로펠러 등 정밀 제어가 필요한 분야에서 필수적이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-007',
    slug: 'hybrid',
    title: '하이브리드 (Hybrid)',
    shortDescription: '내연기관과 전동기를 결합하여 효율을 높인 동력 시스템',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '하이브리드는 내연기관의 약점을 전동기로 보완하여 연비를 크게 개선한다.',
    order: 7,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '가솔린(또는 디젤) 연료와 배터리 전기에너지를 동시에 사용한다. 엔진이 효율 좋은 영역에서 작동할 때 여유 동력으로 배터리를 충전한다. 플러그인 하이브리드(PHEV)는 외부 전원으로 충전하여 전기만으로 일정 거리를 주행할 수 있다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '저속이나 출발 시 전동기가 주로 구동하고, 고속이나 고부하 시 엔진이 가세하는 방식이 일반적이다. 감속 시 전동기가 발전기로 전환되어 운동에너지를 전기에너지로 회수한다(회생 제동). 직렬, 병렬, 직병렬 혼합 등 다양한 구성이 있다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '도심 주행에서 연비가 크게 향상되며 배출가스가 줄어든다. 배터리가 완전 방전되어도 엔진으로 주행할 수 있어 전기차의 주행거리 불안이 없다. 반면 두 가지 동력계통을 갖추므로 구조가 복잡하고, 초기 구매 비용이 높으며 정비 전문성이 요구된다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '도심 통근용 승용차에서 가장 높은 연비 효과를 발휘한다. 시내버스에 디젤-전기 하이브리드가 도입되어 배출가스를 크게 줄이고 있다. 하이브리드 굴삭기 등 건설장비에서도 연료 절감과 소음 저감 목적으로 채택이 늘고 있다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-008',
    slug: 'battery-electric',
    title: '배터리 전기 (BEV)',
    shortDescription: '배터리에 저장된 전기로만 구동하는 순수 전기 동력',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '배터리 전기차는 배출가스 제로와 낮은 유지비로 빠르게 보급 중이다.',
    order: 8,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '대용량 리튬이온 배터리에 저장된 전기에너지를 사용한다. 외부 충전기를 통해 충전하며, 급속 충전 시 30분 내에 80%까지 충전 가능한 모델도 있다. 배터리 용량(kWh)이 클수록 1회 충전 주행거리가 길어진다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '배터리의 직류(DC) 전기를 인버터가 교류(AC)로 변환하여 모터를 구동한다. 감속 시 모터가 발전기로 전환되어 에너지를 회수하는 회생 제동이 기본 탑재된다. 변속기 없이 감속기만으로 바퀴에 동력을 전달하는 단순한 구조이다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '주행 중 배출가스가 전혀 없고, 소음과 진동이 극히 적다. 엔진오일, 벨트, 점화플러그 등이 없어 유지보수 비용이 낮다. 반면 배터리 가격이 높고, 충전 인프라 확충이 과제이며, 한겨울 주행거리 감소가 단점이다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '승용차 시장에서 빠르게 점유율을 높이고 있으며 다양한 차급이 출시되고 있다. 물류 배송용 전기 밴과 트럭도 도심 배송에 도입되고 있다. 소형 전기 트랙터와 전기 운반차가 과수원·축사 등에서 활용되기 시작했다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-009',
    slug: 'hydrogen-fuel-cell',
    title: '수소 연료전지 (Hydrogen Fuel Cell)',
    shortDescription: '수소와 산소의 전기화학 반응으로 전기를 생산하는 장치',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '수소 연료전지는 물만 배출하며, 장거리·대형 운송에 유망한 미래 동력원이다.',
    order: 9,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '고압(700bar)으로 압축된 수소 가스를 연료로 사용한다. 수소는 물의 전기분해, 천연가스 개질 등으로 생산하며, 재생에너지로 만든 그린수소가 궁극적 목표이다. 에너지 밀도가 높아 같은 무게의 배터리보다 훨씬 많은 에너지를 저장할 수 있다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '연료전지 스택 내부에서 수소와 산소가 전해질막을 사이에 두고 전기화학 반응을 일으킨다. 이 반응에서 전기와 열이 발생하며 부산물은 순수한 물뿐이다. 생산된 전기로 모터를 구동하고, 소형 배터리가 보조 역할을 한다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '배출물이 물뿐이라 완전 무공해이며, 충전 시간이 3~5분으로 배터리 전기차보다 훨씬 빠르다. 주행거리가 500km 이상으로 내연기관에 준하는 수준이다. 다만 수소 생산·저장·운송 인프라가 아직 부족하고, 연료전지 스택 가격이 높다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '현대자동차 넥쏘 등 수소 승용차가 양산되어 판매 중이다. 장거리 트럭, 버스, 철도 등 대형 운송수단에서 디젤을 대체할 핵심 기술로 주목받고 있다. 수소 트랙터와 농업용 연료전지도 실증 단계에 진입하고 있다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-010',
    slug: 'hydraulic-power',
    title: '유압 (Hydraulic Power)',
    shortDescription: '액체의 압력을 이용해 큰 힘을 전달하는 동력 방식',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '유압은 작은 장치로 매우 큰 힘을 정밀하게 제어할 수 있는 동력 전달 방식이다.',
    order: 10,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '엔진이나 전동기가 유압 펌프를 구동하고, 펌프가 유압 오일에 높은 압력을 가한다. 에너지는 고압 오일의 형태로 저장·전달되며, 압력은 150~350bar에 달한다. 유압 오일은 동력 전달 매체이면서 동시에 윤활과 냉각 기능도 수행한다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '파스칼의 원리에 따라 밀폐된 유체에 가한 압력은 모든 방향으로 균일하게 전달된다. 실린더의 면적 차이를 이용하면 작은 힘으로 큰 힘을 만들 수 있다(힘의 증폭). 방향 전환 밸브, 유량 제어 밸브 등으로 힘의 크기·방향·속도를 정밀하게 조절한다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '크기 대비 매우 큰 힘을 발생시킬 수 있어 중장비에 필수적이다. 직선 운동과 회전 운동 모두 가능하며 속도 제어가 용이하다. 반면 오일 누유 문제, 온도 변화에 따른 점도 변화, 정기적인 필터·오일 교환이 필요하다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '굴삭기, 크레인, 프레스 등 건설·산업 장비의 핵심 동력 전달 방식이다. 트랙터의 3점 히치, 프론트 로더, 유압 조향 등 농기계에서도 필수적이다. 항공기의 랜딩기어 작동과 자동차의 파워스티어링에도 유압이 사용된다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-011',
    slug: 'pneumatic-power',
    title: '공압 (Pneumatic Power)',
    shortDescription: '압축 공기의 힘으로 기기를 작동시키는 동력 방식',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '공압은 깨끗하고 안전하며 빠른 반응이 필요한 작업에 적합하다.',
    order: 11,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '공기 압축기(컴프레서)가 대기 중 공기를 압축하여 6~10bar의 압축 공기를 만든다. 압축 공기는 배관을 통해 사용처로 전달되며, 에어탱크에 저장했다가 필요할 때 사용한다. 작동 유체가 공기이므로 비용이 거의 없고 환경 오염이 없다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '압축 공기가 실린더에 들어가면 피스톤을 밀어 직선 운동을 발생시킨다. 사용된 공기는 대기 중으로 배출되며, 회수할 필요가 없다. 공기의 압축성 때문에 유압만큼 정밀한 위치 제어는 어렵지만 충격 흡수 효과가 있다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '누설되어도 단순히 공기가 빠지는 것이므로 유압 대비 오염 위험이 없다. 작동 속도가 빠르고, 장치가 가벼우며, 폭발 위험 환경에서도 안전하게 사용할 수 있다. 다만 압축 과정에서 에너지 효율이 낮고, 발생할 수 있는 힘이 유압에 비해 작다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '공장의 자동화 라인에서 부품 이송, 클램핑, 조립 작업에 널리 쓰인다. 에어건, 임팩트 렌치 등 자동차 정비 공구 대부분이 공압으로 작동한다. 대형 트럭과 버스의 브레이크 시스템은 공기압을 이용한 에어 브레이크를 사용한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ps-012',
    slug: 'solar-power',
    title: '태양광 에너지 (Solar Power)',
    shortDescription: '태양빛을 전기에너지로 변환하여 활용하는 기술',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.comparison,
    keyTakeaway: '태양광은 무한하고 깨끗한 에너지원이지만 날씨와 면적의 제약을 받는다.',
    order: 12,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '에너지원',
        body:
            '태양이 방출하는 빛에너지(광자)가 태양전지 패널에 도달하여 전기를 생산한다. 태양에너지는 무한하며 연료비가 전혀 들지 않는 재생에너지이다. 한국 기준 연간 일사량은 지역에 따라 1,100~1,400kWh/m² 수준이다.',
      ),
      ContentSection(
        title: '동작원리',
        body:
            '태양전지(포토볼타익 셀)의 반도체에 빛이 닿으면 광전효과에 의해 전자가 이동하며 전류가 발생한다. 여러 셀을 연결한 패널이 직류(DC) 전기를 생산하고, 인버터가 교류(AC)로 변환한다. 생산량이 변동적이므로 배터리 저장 시스템(ESS)과 함께 운영하는 것이 효과적이다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '연료비 제로, 배출가스 제로로 환경에 가장 친화적인 에너지원이다. 설치 후 유지보수가 거의 없으며 수명이 25년 이상이다. 반면 날씨와 계절에 따라 발전량이 크게 달라지고, 넓은 설치 면적이 필요하다.',
      ),
      ContentSection(
        title: '적용분야',
        body:
            '농촌 지역의 축사, 창고 지붕에 태양광 패널을 설치해 자가 전력을 생산하는 사례가 증가하고 있다. 태양광 양수 펌프는 전력선이 없는 원격지 농지에서 관개용수를 공급한다. 전기울타리, 센서, CCTV 등 농장 IoT 기기의 독립 전원으로도 활용된다.',
      ),
    ],
  ),
];
