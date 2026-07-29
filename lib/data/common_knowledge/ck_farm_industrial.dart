import 'models.dart';

final List<CommonKnowledgeEntry> ckFarmIndustrialEntries = [
  // ── 농기계 (10) ──
  CommonKnowledgeEntry(
    id: 'ck-fi-f01',
    slug: 'farm-gyeongunggi',
    title: '경운기',
    shortDescription: '경운기의 구조, 동력전달, 사용 전 확인사항과 안전 수칙을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 1,
    keyTakeaway: '경운기는 소형 디젤 엔진과 벨트·기어 구동으로 논밭 경작과 운반을 수행하는 대표적 농기계입니다.',
    safetyWarning: '경운기 전복 사고는 농업 안전사고의 큰 비중을 차지하므로 경사지에서 특히 주의하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f02', 'ck-fi-f03'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '경운기는 논밭을 갈고, 이랑을 만들며, 작물과 자재를 운반하는 다목적 농기계입니다. '
            '로터리 작업, 쟁기질, 트레일러 견인 등 다양한 작업기를 장착하여 활용합니다. '
            '한국 농촌에서 가장 보편적으로 사용되는 기계로, 소규모 영농의 핵심 장비입니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '소형 디젤 엔진(보통 8~15마력), 변속기, 차동장치, 구동바퀴로 구성됩니다. '
            '조향은 클러치 레버를 이용한 좌우 독립 조향 방식이 일반적입니다. '
            '뒤쪽에 작업기 연결부와 PTO 축이 있어 다양한 부속 작업기를 장착할 수 있습니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진 회전력이 벨트 또는 기어를 통해 변속기로 전달되고, 차동장치를 거쳐 바퀴를 구동합니다. '
            'PTO를 통해 로터리나 양수기 등 작업기에도 동력을 공급합니다. '
            '벨트 구동 방식은 장력 관리가 중요하며, 벨트 마모 시 출력이 저하됩니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '엔진 오일, 연료, 냉각수(수냉식의 경우) 수위를 반드시 확인하세요. '
            '벨트 장력과 상태(갈라짐, 늘어남)를 점검하고, 타이어 공기압도 확인합니다. '
            '브레이크 밴드 작동 여부와 조향 클러치 레버 작동을 확인한 후 시동을 거세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '엔진에서 검은 연기가 나오면 에어필터 막힘이나 연료 분사 이상을 의심하세요. '
            '벨트에서 끼익 소리가 나면 장력 부족이나 벨트 마모를 확인하세요. '
            '진동이 평소보다 심하면 엔진 마운트나 로터리 날 불균형을 점검해야 합니다.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '경사지에서 트레일러를 견인할 때 전복 위험이 높으므로 속도를 줄이고 직선으로 이동하세요. '
            'PTO 축에 옷이나 몸이 감기는 사고가 빈번하므로 반드시 PTO 방호 커버를 장착하세요. '
            '도로 주행 시 저속차량 표시와 반사판을 부착하고, 야간에는 등화장치를 켜야 합니다.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '장기 보관 전 연료를 가득 채우거나 완전히 빼서 탱크 내부 결로를 방지하세요. '
            '배터리 단자를 분리하고, 타이어 공기압을 약간 높여 보관하면 타이어 변형을 방지합니다. '
            '실내 또는 덮개를 씌워 보관하고, 다음 시즌 사용 전 반드시 전체 점검을 하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f02',
    slug: 'farm-gwanrigi',
    title: '관리기',
    shortDescription: '관리기의 용도, 구조와 안전한 사용법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 2,
    keyTakeaway: '관리기는 밭작물 재배에 특화된 소형 농기계로, 경운기보다 가볍고 좁은 이랑 작업에 적합합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f01', 'ck-fi-f06'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '관리기는 밭의 이랑 만들기, 김매기, 흙 올리기 등 밭작물 관리에 특화된 기계입니다. '
            '소형이어서 비닐하우스 안이나 좁은 밭에서도 사용할 수 있습니다. '
            '로터리, 배토기, 쟁기 등 다양한 부속 작업기를 교체하여 사용합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '소형 가솔린 또는 디젤 엔진(3~8마력)에 기어식 변속기를 갖추고 있습니다. '
            '핸들 높이와 방향을 조절할 수 있어 다양한 작업 자세를 취할 수 있습니다. '
            '바퀴와 로터리를 교체할 수 있는 구조로 되어 있어 범용성이 높습니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진에서 원심 클러치 또는 벨트를 통해 기어박스로 동력이 전달됩니다. '
            '기어박스에서 로터리축과 바퀴축에 동시에 동력을 분배합니다. '
            '전진·후진·중립 조작이 간단하여 초보자도 비교적 쉽게 사용할 수 있습니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '엔진 오일 수위와 연료량을 확인하고, 에어필터 오염 상태를 점검하세요. '
            '로터리 날 마모 정도와 고정 볼트 조임 상태를 확인하세요. '
            '클러치 레버와 변속 레버 작동이 원활한지 공회전 상태에서 먼저 테스트하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '엔진 회전이 불안정하면 점화 플러그(가솔린)나 연료 필터 막힘을 점검하세요. '
            '로터리 작업 중 갑자기 저항이 커지면 돌이나 이물질이 끼었을 수 있으니 시동을 끄고 확인하세요. '
            '변속 시 기어 빠짐이 발생하면 변속 로드나 포크 마모를 의심하세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '로터리 작업 중 돌이 튀어 부상을 입을 수 있으므로 보호 장비를 착용하세요. '
            '관리기가 갑자기 앞으로 튀어나가는 사고가 있으므로 클러치 조작에 익숙해진 후 사용하세요. '
            '경사지에서는 미끄러짐에 특히 주의하고, 비 온 직후 작업은 피하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '사용 후 로터리와 본체에 묻은 흙을 깨끗이 제거하여 부식을 방지하세요. '
            '가솔린 기종은 장기 보관 시 연료를 빼거나 연료 안정제를 넣으세요. '
            '로터리 날은 마모 시 교체하고, 보관 전 날에 방청유를 발라 두세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f03',
    slug: 'farm-tractor',
    title: '트랙터',
    shortDescription: '트랙터의 구조, 동력전달, PTO 시스템과 안전 수칙을 종합적으로 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 3,
    keyTakeaway: '트랙터는 다양한 작업기를 장착하여 경작, 운반, 방제 등을 수행하는 농업의 핵심 동력원입니다.',
    safetyWarning: '트랙터 전복은 농업 사망사고의 주요 원인이므로 ROPS(전복보호구조) 사용과 안전벨트 착용이 필수입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f01', 'ck-fi-f05'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '트랙터는 쟁기, 로터리, 파종기, 방제기 등 다양한 작업기를 장착하여 농작업 전반을 수행합니다. '
            '강한 견인력으로 트레일러 운반, 제설, 풀베기 등 비농업 분야에도 활용됩니다. '
            '현대 트랙터는 에어컨 캐빈, GPS 자동조향 등 첨단 기능을 갖추고 있습니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '디젤 엔진(20~300마력 이상), 변속기, 유압 시스템, 3점 링크, PTO 축으로 구성됩니다. '
            '4륜구동(4WD)이 일반적이며, 전륜은 조향, 후륜은 주 구동을 담당합니다. '
            '유압 3점 링크는 작업기를 들어 올리거나 내릴 때 사용합니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진 회전력은 클러치를 거쳐 변속기로 전달되고, 차동장치를 통해 바퀴를 구동합니다. '
            'PTO(Power Take-Off)는 엔진 동력을 작업기에 직접 전달하는 축입니다. '
            '유압 펌프는 엔진 구동으로 작동하여 작업기 승강과 각종 유압 장치에 압력을 공급합니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '엔진 오일, 냉각수, 유압유 수위를 반드시 확인하세요. '
            '타이어 공기압(전륜·후륜 기준이 다름)과 상태를 점검하세요. '
            '3점 링크 핀, PTO 축 커플링, 작업기 연결 상태를 확인한 후 작업을 시작하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '유압 시스템 반응이 느려지면 유압유 부족이나 펌프 마모를 확인하세요. '
            '엔진에서 흰 연기가 지속되면 냉각수 유입이나 인젝터 불량을 의심하세요. '
            '변속 충격이 커지면 클러치 디스크나 변속기 오일 상태를 점검해야 합니다.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '경사지 작업 시 전복 위험이 높으므로 ROPS와 안전벨트를 반드시 사용하세요. '
            'PTO 축에 몸이 감기는 사고를 막으려면 PTO 안전 커버를 반드시 장착하세요. '
            '도로 주행 시 작업기를 충분히 올리고, 좌우 독립 브레이크를 연결(잠금)하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '겨울철 장기 보관 전 냉각수에 부동액 농도를 확인하고, 배터리를 충전해 두세요. '
            '유압 실린더 로드에 방청유를 바르고 실린더를 최대한 수축시켜 보관하세요. '
            '다음 시즌 사용 전 각종 필터 교환과 벨트 상태 점검을 실시하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f04',
    slug: 'farm-ianggi',
    title: '이앙기',
    shortDescription: '벼 모내기에 사용되는 이앙기의 구조와 사용법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 4,
    keyTakeaway: '이앙기는 모판의 모를 자동으로 뽑아 논에 심는 기계로, 모내기 시간을 획기적으로 단축합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f03', 'ck-fi-f05'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '이앙기는 육묘 상자의 모를 자동으로 한 포기씩 뽑아 논에 일정 간격으로 심습니다. '
            '4조식, 6조식 등 한 번에 심는 줄 수에 따라 분류됩니다. '
            '수작업 모내기에 비해 작업 속도가 10배 이상 빠르고 간격이 균일합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '가솔린 또는 디젤 엔진, 주행부(바퀴 또는 크롤러), 이앙부(식부 장치)로 구성됩니다. '
            '식부 장치는 회전하는 식부 갈고리가 모를 집어 논에 꽂는 방식으로 작동합니다. '
            '모판 적재대에 육묘 상자를 올려놓으면 자동으로 모가 공급됩니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진 동력이 HST(유압 무단변속) 또는 기어식 변속기를 통해 주행부로 전달됩니다. '
            '별도의 구동 경로로 식부 장치에도 동력이 전달되어 모를 심는 동작을 수행합니다. '
            '주행 속도와 식부 속도가 연동되어 일정한 간격으로 모가 심어집니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '식부 갈고리의 상태와 깊이 조절을 확인하세요. '
            '논 수위가 적당한지(너무 깊으면 모가 떠오름) 확인한 후 작업하세요. '
            '모판이 적재대에 올바르게 장착되었는지, 모 공급이 원활한지 점검하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '모가 빠지거나 심어지지 않는 조가 있으면 해당 식부 장치를 점검하세요. '
            '주행이 불안정하면 크롤러 장력이나 바퀴 상태를 확인하세요. '
            '식부 깊이가 일정하지 않으면 플로트(부판) 높이 조절을 다시 하세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '논에 빠지는 사고가 있으므로 혼자 작업하지 말고 주변에 알리세요. '
            '식부 장치 점검 시 반드시 시동을 끄고, 회전부에 손을 넣지 마세요. '
            '논둑 진입·이탈 시 전복에 주의하고 천천히 이동하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '사용 후 모판 적재대, 식부 장치에 묻은 흙을 깨끗이 세척하세요. '
            '식부 갈고리에 방청유를 바르고, 주행부 그리스 주입점에 그리스를 보충하세요. '
            '연 1회 사용 기계이므로 보관 전 정비를 철저히 하여 다음 시즌에 바로 사용할 수 있도록 하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f05',
    slug: 'farm-combine',
    title: '콤바인',
    shortDescription: '벼 수확에 사용하는 콤바인의 구조와 작동 원리를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 5,
    keyTakeaway: '콤바인은 벼 베기, 탈곡, 선별을 한 번에 수행하는 복합 수확 기계입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f04', 'ck-fi-f03'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '콤바인은 벼를 베고, 이삭에서 낟알을 떨어내고(탈곡), 짚과 낟알을 분리하는 작업을 한 번에 수행합니다. '
            '곡물 탱크에 수확물을 저장하며, 짚은 잘게 썰어 논에 배출합니다. '
            '자주식(스스로 이동)이 대부분이며 크롤러 방식으로 논에서 안정적으로 주행합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '디젤 엔진, 크롤러 주행부, 예취부(칼날), 탈곡부(급통), 선별부(풍구)로 구성됩니다. '
            '예취부의 왕복 칼날이 벼를 베고, 체인으로 탈곡부에 공급합니다. '
            '급통의 회전으로 낟알이 떨어지고, 풍구(바람)로 쭉정이와 이물질을 분리합니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진에서 벨트와 체인을 통해 각 작동 부위(예취, 탈곡, 선별, 이송)에 동력을 분배합니다. '
            '주행은 HST 방식이 일반적이며, 작업 속도와 주행 속도를 독립적으로 조절합니다. '
            '복잡한 동력 경로를 가지고 있어 벨트와 체인 관리가 매우 중요합니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '예취 칼날 상태, 벨트 장력, 체인 장력을 반드시 점검하세요. '
            '크롤러 장력과 상태, 오일·냉각수 수위를 확인하세요. '
            '곡물 탱크 배출구, 짚 배출 커터 작동을 테스트한 후 논에 투입하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '탈곡이 불완전하면(이삭에 낟알이 남으면) 급통 간극이나 회전수를 조정하세요. '
            '체인에서 덜컹 소리가 나면 장력 부족이나 스프로킷 마모를 확인하세요. '
            '벼가 막히면 즉시 작업을 중단하고 시동을 끈 후 이물질을 제거하세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '예취부와 탈곡부에 손을 넣는 것은 절대 금물이며, 반드시 시동을 끈 상태에서 점검하세요. '
            '논둑 진입 시 전복 위험이 있으므로 천천히 직각으로 진입하세요. '
            '작업 후 각 회전부에 짚이 감기지 않았는지 확인하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '수확 후 내부에 남은 곡물과 짚을 모두 제거하여 쥐와 곰팡이를 방지하세요. '
            '크롤러에 묻은 흙을 세척하고 장력을 적절히 조정해 두세요. '
            '장기 보관 시 배터리를 분리하고 벨트 장력을 풀어 보관하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f06',
    slug: 'farm-yechogi',
    title: '예초기',
    shortDescription: '풀 베기에 사용하는 예초기의 종류, 사용법과 안전 수칙을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 6,
    keyTakeaway: '예초기는 회전하는 날이나 줄로 풀을 베는 기계로, 올바른 보호 장비 착용이 안전의 핵심입니다.',
    safetyWarning: '예초기 날에 의한 부상 사고가 매년 다수 발생하므로 보안경, 보호대, 안전화를 반드시 착용하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f02', 'ck-fi-f07'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '예초기는 밭두렁, 과수원, 논둑, 야산 등의 잡초를 베는 데 사용합니다. '
            '견착식(어깨에 메는 방식)이 가장 보편적이며, 자주식과 승용식도 있습니다. '
            '나일론 줄(나일론 커터)이나 금속 날(원형 톱날)을 교체하여 다양한 풀에 대응합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '소형 2행정 또는 4행정 가솔린 엔진, 구동축, 기어헤드, 커터로 구성됩니다. '
            '구동축은 유연축 또는 강성축으로 엔진 동력을 커터에 전달합니다. '
            '핸들(U자형, 루프형)에 스로틀 레버와 안전 스위치가 있습니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진에서 원심 클러치를 통해 구동축이 회전하고, 기어헤드를 거쳐 커터가 돌아갑니다. '
            '원심 클러치 덕분에 공회전 시에는 커터가 회전하지 않아 안전합니다. '
            '기어헤드에는 그리스를 정기적으로 보충해야 수명이 유지됩니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '날의 상태(깨짐, 마모)와 고정 볼트 조임 상태를 점검하세요. '
            '연료 혼합비(2행정의 경우)가 올바른지 확인하세요. '
            '보안경, 안면 보호대, 보호 각반, 안전화 등 보호 장비를 착용하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '엔진 시동이 잘 걸리지 않으면 점화 플러그나 기화기를 점검하세요. '
            '커터 회전 시 심한 진동이 느껴지면 날 불균형이나 기어헤드 손상을 의심하세요. '
            '공회전에서도 날이 돌아가면 클러치 스프링 불량이므로 즉시 수리하세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '날에 돌이 맞으면 파편이 고속으로 튀어 눈 부상을 입을 수 있어 보안경이 필수입니다. '
            '작업 중 주변에 사람이 있으면 반드시 15m 이상 떨어지도록 하세요. '
            '작업 후 엔진을 끄고 날이 완전히 멈춘 후 기계를 내려놓으세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '사용 후 커터와 구동축에 묻은 풀과 흙을 제거하세요. '
            '장기 보관 시 연료를 빼고 점화 플러그를 분리하여 실린더에 엔진 오일을 몇 방울 넣어두세요. '
            '날은 별도 보관하고 방청 처리를 해두세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f07',
    slug: 'farm-bangjegi',
    title: '방제기',
    shortDescription: '농약 살포에 사용하는 방제기의 종류, 사용법과 안전 수칙을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 7,
    keyTakeaway: '방제기는 농약을 균일하게 살포하는 기계로, 약제 취급 시 보호 장비 착용과 안전 수칙 준수가 필수입니다.',
    safetyWarning: '농약 중독 사고를 예방하려면 반드시 방독 마스크, 보호 장갑, 보호복을 착용하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f06', 'ck-fi-f08'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '방제기는 살충제, 살균제, 제초제 등 농약을 작물에 골고루 뿌리는 기계입니다. '
            '배부식(등짐), 동력분무기, SS기(스피드 스프레이어), 드론 방제까지 다양한 형태가 있습니다. '
            '적절한 살포를 통해 병해충 피해를 최소화하고 수확량을 보호합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '약액 탱크, 펌프(피스톤식 또는 다이어프램식), 호스, 분사 노즐로 구성됩니다. '
            '동력분무기는 소형 엔진으로 펌프를 구동하여 고압 분사를 합니다. '
            '노즐 종류에 따라 분무 입자 크기와 살포 범위가 달라집니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '배부식은 수동 레버 펌핑이고, 동력분무기는 엔진으로 펌프를 구동합니다. '
            '트랙터 탑재형은 PTO에서 동력을 받아 대용량 펌프를 작동합니다. '
            'SS기는 팬으로 바람을 일으켜 약액을 미립자로 만들어 과수에 고르게 살포합니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '노즐 막힘 여부를 깨끗한 물로 먼저 테스트하세요. '
            '호스 연결부 누수와 펌프 압력이 정상인지 확인하세요. '
            '방독 마스크 필터 상태, 보호복 손상 여부를 점검한 후 약제를 다루세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '분무 압력이 떨어지면 펌프 다이어프램 마모나 흡입 필터 막힘을 점검하세요. '
            '호스에서 약액이 새면 즉시 작업을 중단하고 호스를 교체하세요. '
            '엔진 과열이 발생하면 펌프 부하가 과도한 것이 아닌지 확인하세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '농약 취급 시 반드시 방독 마스크, 고무 장갑, 보호복을 착용하세요. '
            '바람이 부는 방향을 등지고 살포하여 약제가 얼굴에 닿지 않도록 하세요. '
            '작업 후 반드시 손과 얼굴을 깨끗이 씻고, 작업복은 분리하여 세탁하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '사용 후 깨끗한 물로 탱크, 호스, 노즐 내부를 충분히 세척하세요. '
            '세척하지 않으면 약제 잔류물이 굳어 노즐 막힘의 원인이 됩니다. '
            '펌프 다이어프램은 소모품이므로 정기적으로 교체하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f08',
    slug: 'farm-yangsugi',
    title: '양수기',
    shortDescription: '물 공급과 배수에 사용하는 양수기의 구조와 사용법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 8,
    keyTakeaway: '양수기는 엔진 구동 펌프로 물을 퍼 올려 논에 물을 대거나 배수하는 기계입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f03', 'ck-fi-i02'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '양수기는 하천이나 저수지의 물을 논에 대거나, 침수된 농경지의 물을 빼내는 데 사용합니다. '
            '관수용으로 밭작물 재배 시 물 공급에도 활용됩니다. '
            '소형은 이동식, 대형은 고정식으로 설치하여 사용합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '가솔린 또는 디젤 엔진, 원심 펌프(임펠러), 흡입호스, 토출호스로 구성됩니다. '
            '흡입구에는 여과망이 있어 이물질 유입을 방지합니다. '
            '펌프 케이싱은 주물 또는 알루미늄으로 제작되어 내구성을 확보합니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '엔진 축과 펌프 축이 직접 연결(직결식)되거나 벨트로 연결되어 있습니다. '
            '엔진 회전에 따라 임펠러가 돌아가며 원심력으로 물을 흡입하여 토출합니다. '
            '양수 높이와 양수량은 엔진 출력과 펌프 사양에 의해 결정됩니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '펌프 내부에 물을 채워(마중물) 공기를 빼야 흡입이 시작됩니다. '
            '흡입호스 연결부 기밀이 확보되었는지 확인하세요(공기가 새면 양수 불가). '
            '여과망이 깨끗한지 확인하고, 엔진 오일과 연료를 점검하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '양수량이 줄거나 물이 올라오지 않으면 흡입호스 기밀 불량이나 임펠러 마모를 확인하세요. '
            '펌프에서 이상 소리가 나면 베어링 손상이나 이물질 유입을 의심하세요. '
            '엔진이 과부하로 꺼지면 토출 측 밸브를 일부 닫아 부하를 줄여보세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '하천변 작업 시 미끄러짐 사고에 주의하고, 혼자 작업하지 마세요. '
            '회전하는 벨트나 축 근처에 손이나 옷이 끼지 않도록 주의하세요. '
            '감전 방지를 위해 전기식 양수기는 반드시 누전차단기를 설치하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '사용 후 펌프 내부의 물을 완전히 빼서 동파를 방지하세요. '
            '흡입호스와 토출호스를 분리하여 내부를 건조시킨 후 보관하세요. '
            '임펠러와 메카니컬 씰은 마모품이므로 정기적으로 상태를 확인하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f09',
    slug: 'farm-geonjogi',
    title: '건조기',
    shortDescription: '수확한 곡물을 말리는 건조기의 구조와 사용법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 9,
    keyTakeaway: '건조기는 수확한 벼나 곡물의 수분을 적정 수준으로 낮춰 보관성과 품질을 확보하는 장비입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f05', 'ck-fi-f10'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '수확 직후 벼의 수분 함량은 20~25%이며, 건조기로 14~15%까지 낮춥니다. '
            '적정 수분으로 건조해야 저장 중 곰팡이 발생과 품질 저하를 방지할 수 있습니다. '
            '순환식 건조기가 가장 보편적이며, 연속식 건조기도 대규모 농가에서 사용합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '곡물 저장 탱크, 열풍 발생 장치(버너), 송풍기, 곡물 이송 장치(엘리베이터)로 구성됩니다. '
            '순환식은 곡물이 탱크를 순환하며 열풍에 노출되어 건조됩니다. '
            '온도 센서와 수분 센서가 장착되어 자동으로 건조를 제어합니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '전기모터로 송풍기와 곡물 이송 엘리베이터를 구동합니다. '
            '버너는 등유 또는 경유를 연료로 사용하여 열풍을 만듭니다. '
            '제어반에서 온도, 건조 시간, 송풍량을 설정하여 운전합니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '곡물 이송 경로에 이물질이나 잔여 곡물이 없는지 확인하세요. '
            '버너 연료(등유·경유) 잔량과 점화 상태를 점검하세요. '
            '전기 배선과 모터 작동을 테스트한 후 곡물을 투입하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '건조 속도가 느리면 버너 출력 부족이나 송풍기 이상을 점검하세요. '
            '곡물에서 탄 냄새가 나면 즉시 버너를 끄고 온도 설정을 확인하세요. '
            '엘리베이터에서 이상 소리가 나면 버킷 벨트 장력이나 손상을 확인하세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '건조기 내부 점검 시 반드시 전원을 차단하고 잠금 장치를 걸어두세요. '
            '버너 주변에 인화물을 두지 말고, 소화기를 가까이 비치하세요. '
            '밀폐된 건조 시설에서는 환기를 확보하여 일산화탄소 중독을 예방하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '시즌 종료 후 내부에 남은 곡물을 완전히 제거하여 해충 발생을 방지하세요. '
            '버너 노즐 청소와 필터 교체를 실시하세요. '
            '전기 배선 상태와 모터 절연 저항을 점검하여 안전을 확보하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-f10',
    slug: 'farm-paswaegi',
    title: '파쇄기',
    shortDescription: '농업 잔재물을 분쇄하는 파쇄기의 종류와 안전 사용법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 10,
    keyTakeaway: '파쇄기는 나뭇가지, 줄기 등 농업 잔재물을 분쇄하여 퇴비화하거나 처리를 용이하게 합니다.',
    safetyWarning: '파쇄기 투입구에 절대 손을 넣지 마세요. 끌려 들어가는 사고가 매우 위험합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-f06', 'ck-fi-f03'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '파쇄기는 전정 가지, 옥수수대, 볏짚 등 농업 잔재물을 잘게 분쇄합니다. '
            '분쇄된 재료는 퇴비, 멀칭재, 바이오매스 연료 등으로 활용됩니다. '
            '트랙터 부착형과 독립형(자체 엔진)이 있습니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '투입 호퍼, 파쇄 날(해머, 디스크, 또는 드럼형), 배출구로 구성됩니다. '
            '해머형은 고속 회전하는 해머가 재료를 타격하여 분쇄합니다. '
            '스크린(체)을 통해 원하는 크기로 분쇄된 재료만 배출됩니다.',
      ),
      ContentSection(
        title: '동력 전달',
        body:
            '트랙터 부착형은 PTO에서 동력을 받아 파쇄 날을 구동합니다. '
            '독립형은 가솔린 또는 디젤 엔진으로 직접 구동합니다. '
            '파쇄 날의 회전 관성이 크므로 시동 시 부하가 높아 엔진 출력 여유가 필요합니다.',
      ),
      ContentSection(
        title: '사용 전 확인',
        body:
            '파쇄 날의 상태(마모, 균열)와 고정 볼트를 점검하세요. '
            '투입구와 배출구에 이물질이 없는지 확인하세요. '
            '안전 커버와 비상 정지 장치가 정상 작동하는지 반드시 확인하세요.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '분쇄 중 큰 충격음이 나면 즉시 정지하고 돌이나 금속 이물질 유입을 확인하세요. '
            '배출물 크기가 불균일하면 스크린 손상이나 날 마모를 점검하세요. '
            '엔진이나 PTO에 과부하가 걸리면 투입량을 줄이세요.',
      ),
      ContentSection(
        title: '안전 사고',
        body:
            '투입구에 손이나 몸을 넣으면 끌려 들어가는 극히 위험한 사고가 발생합니다. '
            '반드시 전용 밀대를 사용하여 재료를 투입하세요. '
            '파쇄 중 발생하는 분진과 소음에 대비하여 마스크와 귀마개를 착용하세요.',
      ),
      ContentSection(
        title: '보관 관리',
        body:
            '사용 후 내부에 남은 잔재물을 제거하고 날에 방청유를 바르세요. '
            '벨트 구동형은 벨트 상태를 점검하고, 마모된 날은 교체하거나 연마하세요. '
            '트랙터 부착형은 PTO축 유니버설 조인트에 그리스를 주입하세요.',
      ),
    ],
  ),

  // ── 산업기계 (13) ──
  CommonKnowledgeEntry(
    id: 'ck-fi-i01',
    slug: 'industrial-motor',
    title: '모터(전동기)',
    shortDescription: '산업 현장에서 가장 기본이 되는 전동기의 원리, 구조, 이상 징후를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 11,
    keyTakeaway:
        '모터는 전기 에너지를 회전 운동으로 변환하는 산업기계의 핵심 동력원이며, 과열과 진동 관리가 수명에 큰 영향을 미칩니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i02', 'ck-fi-i04'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '모터는 전기 에너지를 회전 기계 에너지로 변환하여 펌프, 팬, 컨베이어 등을 구동합니다. '
            '산업 현장에서 가장 많이 사용되는 동력 장치이며, 전력 소비의 큰 비중을 차지합니다. '
            '소형 서보모터부터 수천 마력의 대형 모터까지 용도에 따라 다양합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '고정자(스테이터) 코일, 회전자(로터), 베어링, 프레임, 냉각팬으로 구성됩니다. '
            '유도 전동기(인덕션 모터)가 산업용으로 가장 보편적이며 구조가 단순하고 튼튼합니다. '
            '모터 명판에는 정격 전압, 전류, 출력, 회전수 등 중요 사양이 기재되어 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '고정자 코일에 교류 전류를 흘리면 회전 자기장이 형성되고, 이 자기장이 회전자를 돌립니다. '
            '인버터를 사용하면 주파수를 변환하여 모터 속도를 자유롭게 조절할 수 있습니다. '
            '자동차의 전기모터도 같은 원리이며, 하이브리드와 전기차의 구동 모터로 사용됩니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차의 워터펌프, 파워 윈도우, 와이퍼 등에도 소형 모터가 사용됩니다. '
            '전기차의 구동 모터는 산업용 모터와 같은 원리이나 고밀도·고효율로 설계됩니다. '
            '농기계에서도 전동식 양수기, 건조기 송풍팬 등에 모터가 핵심 부품입니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '모터가 비정상적으로 뜨거우면 과부하, 전압 불균형, 환기 불량을 의심하세요. '
            '진동이 커지면 베어링 마모, 회전자 불균형, 축 정렬 불량을 점검하세요. '
            '이상한 냄새(권선 탄 냄새)가 나면 절연 파괴 위험이 있으므로 즉시 전원을 차단하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i02',
    slug: 'industrial-pump',
    title: '펌프',
    shortDescription: '유체를 이송하는 펌프의 종류, 원리와 이상 징후를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 12,
    keyTakeaway: '펌프는 유체에 압력을 가해 이송하는 기계로, 자동차 냉각·윤활부터 농업 양수까지 널리 사용됩니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i01', 'ck-fi-i07'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '펌프는 물, 기름, 냉각수 등 유체를 한 곳에서 다른 곳으로 이송하거나 압력을 높여 분사합니다. '
            '원심 펌프, 기어 펌프, 피스톤 펌프, 다이어프램 펌프 등 다양한 종류가 있습니다. '
            '산업 현장, 자동차, 농기계 어디에서나 필수적인 기계 요소입니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '임펠러(또는 기어, 피스톤), 케이싱, 축, 씰(밀봉장치), 흡입·토출구로 구성됩니다. '
            '메카니컬 씰은 축과 케이싱 사이의 유체 누출을 방지하는 핵심 부품입니다. '
            '용도에 따라 재질(주철, 스테인리스, 플라스틱)이 달라집니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '원심 펌프는 임펠러 회전으로 생기는 원심력으로 유체를 밀어냅니다. '
            '기어 펌프는 맞물리는 기어 사이에 유체를 가두어 이송하며, 고압 유압 시스템에 사용됩니다. '
            '피스톤 펌프는 왕복 운동으로 유체를 흡입·압출하여 정밀한 유량 제어가 가능합니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차의 워터펌프, 오일펌프, 연료펌프 모두 펌프의 응용입니다. '
            '트랙터의 유압 펌프는 기어 펌프 방식이 대부분이며 작업기 유압을 공급합니다. '
            '농업용 양수기의 원심 펌프와 자동차 워터펌프는 같은 원리로 작동합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '유량이 줄거나 압력이 떨어지면 임펠러 마모, 씰 누출, 흡입 막힘을 확인하세요. '
            '펌프에서 캐비테이션 소리(딱딱거림)가 나면 흡입 측 압력 부족입니다. '
            '축 씰에서 누유가 보이면 메카니컬 씰 교체 시기가 된 것입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i03',
    slug: 'industrial-fan',
    title: '팬(송풍기)',
    shortDescription: '공기 이동과 환기에 사용하는 팬의 원리와 관리 요점을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 13,
    keyTakeaway: '팬은 공기를 이동시켜 환기, 냉각, 건조 등을 수행하며, 불균형과 베어링 관리가 핵심입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i01', 'ck-fi-i04'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '팬은 날개(임펠러)를 회전시켜 공기를 이동시키는 기계입니다. '
            '환기, 냉각, 분진 배출, 건조 등 다양한 목적으로 산업 현장에서 사용됩니다. '
            '축류팬(프로펠러형)과 원심팬(시로코, 터보형)으로 크게 나뉩니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '임펠러(날개), 케이싱, 축, 베어링, 구동 모터로 구성됩니다. '
            '축류팬은 공기가 축 방향으로 직진하며, 원심팬은 측면으로 배출됩니다. '
            '덕트와 댐퍼를 통해 풍량과 풍향을 조절합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '임펠러가 회전하면 날개의 형상에 의해 공기에 운동에너지가 전달됩니다. '
            '원심팬은 임펠러 내부로 들어온 공기를 원심력으로 외곽으로 밀어 높은 압력을 만듭니다. '
            '자동차 냉각팬, 에어컨 블로워 모터, 건조기 송풍기 모두 같은 원리입니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차 라디에이터 냉각팬과 실내 공조 블로워가 대표적인 팬 응용입니다. '
            '트랙터의 라디에이터 냉각팬과 곡물 건조기의 송풍팬도 같은 원리로 작동합니다. '
            '터보차저의 컴프레서 휠도 원심팬의 일종으로 공기를 압축합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '진동이 커지면 임펠러 날개 파손이나 먼지 불균형 축적을 점검하세요. '
            '풍량이 줄면 덕트 막힘, 필터 오염, 벨트 슬립을 확인하세요. '
            '베어링에서 소음이 나면 그리스 보충이나 베어링 교체가 필요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i04',
    slug: 'industrial-compressor',
    title: '압축기(컴프레서)',
    shortDescription: '공기나 가스를 압축하는 컴프레서의 원리와 관리 요점을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 14,
    keyTakeaway: '압축기는 공기나 냉매를 압축하여 공압 도구, 에어컨, 페인트 도장 등에 에너지를 공급합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i03', 'ck-fi-i08'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '압축기는 공기나 가스의 압력을 높여 에너지원으로 활용하는 기계입니다. '
            '공장의 공압 도구, 에어컨 냉매 순환, 도장 스프레이 등에 사용됩니다. '
            '왕복식(피스톤), 스크류식, 스크롤식 등 다양한 형식이 있습니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '압축 요소(피스톤·스크류·스크롤), 모터, 탱크(리시버), 냉각기, 드레인으로 구성됩니다. '
            '압축 과정에서 수분이 발생하므로 에어 드라이어와 오토 드레인이 필수입니다. '
            '안전밸브와 압력 스위치가 과압을 방지합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '왕복식은 피스톤의 왕복 운동으로 공기를 흡입·압축·토출합니다. '
            '스크류식은 두 개의 나선형 로터가 맞물리며 공기를 연속적으로 압축합니다. '
            '자동차 에어컨 컴프레서는 스크롤식이나 사판식이 많이 사용됩니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차 에어컨의 핵심 부품이 컴프레서이며, 냉매를 고온 고압으로 압축합니다. '
            '터보차저도 배기가스 에너지로 공기를 압축하는 일종의 컴프레서입니다. '
            '농기계 정비에 사용하는 에어 공구(임팩 렌치 등)는 공압 컴프레서로 구동됩니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '압력 상승이 느리면 밸브 불량, 피스톤 링 마모, 공기 누출을 점검하세요. '
            '비정상적인 소음이 나면 베어링이나 밸브 플레이트 손상을 의심하세요. '
            '오일 혼입량이 많아지면(오일 캐리오버) 분리기 필터 교체가 필요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i05',
    slug: 'industrial-reducer',
    title: '감속기',
    shortDescription: '회전 속도를 줄이고 토크를 높이는 감속기의 원리와 관리를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 15,
    keyTakeaway: '감속기는 모터의 고속 회전을 저속·고토크로 변환하여 기계에 적합한 동력을 전달합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i01', 'ck-fi-i06'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '감속기는 모터의 빠른 회전을 느리게 바꾸면서 토크(회전력)를 높이는 동력 전달 장치입니다. '
            '컨베이어, 호이스트, 교반기 등 높은 토크가 필요한 기계에 필수적으로 사용됩니다. '
            '감속비에 따라 속도와 토크의 변환 비율이 결정됩니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '기어(평기어, 헬리컬, 웜, 유성기어), 축, 베어링, 하우징으로 구성됩니다. '
            '웜 감속기는 큰 감속비를 얻을 수 있고, 유성 감속기는 컴팩트하면서 높은 토크를 전달합니다. '
            '하우징 내부에 기어 오일이 채워져 윤활과 냉각 역할을 합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '작은 기어(피니언)가 큰 기어를 구동하면 회전수는 줄고 토크는 증가합니다. '
            '여러 단의 기어를 조합하면 높은 감속비를 얻을 수 있습니다. '
            '자동차 변속기의 기어 변속도 같은 원리로 속도와 토크를 교환합니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차의 최종 감속기(디퍼렌셜)가 바로 감속기의 응용입니다. '
            '트랙터의 변속기와 최종 감속 기어도 동일한 원리로 토크를 증대합니다. '
            '경운기의 기어박스도 소형 감속기로 엔진 회전을 작업 속도로 변환합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '기어 소음이 커지면 기어 이 마모나 오일 부족을 점검하세요. '
            '오일에 금속 파편이 섞여 있으면 내부 기어 손상이 진행되고 있는 것입니다. '
            '출력축 씰에서 오일이 새면 씰 교체가 필요하며, 방치하면 오일 부족으로 이어집니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i06',
    slug: 'industrial-conveyor',
    title: '컨베이어',
    shortDescription: '물자 이송에 사용하는 컨베이어의 종류와 관리 요점을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 16,
    keyTakeaway: '컨베이어는 벨트, 체인, 롤러 등으로 물자를 연속 이송하는 기계로 벨트 정렬과 장력 관리가 핵심입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i05', 'ck-fi-i01'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '컨베이어는 원료, 제품, 부품 등을 한 곳에서 다른 곳으로 연속적으로 이송합니다. '
            '벨트 컨베이어, 체인 컨베이어, 롤러 컨베이어, 스크류 컨베이어 등이 있습니다. '
            '제조업, 물류, 광업, 농산물 가공 등 거의 모든 산업에서 사용됩니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '구동 롤러(헤드 풀리), 종동 롤러(테일 풀리), 벨트(또는 체인), 프레임, 지지 롤러로 구성됩니다. '
            '구동 모터와 감속기가 헤드 풀리를 돌려 벨트를 움직입니다. '
            '텐션 장치로 벨트 장력을 유지하여 슬립을 방지합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '모터 회전력이 감속기를 거쳐 구동 풀리를 돌리면 마찰력으로 벨트가 이동합니다. '
            '벨트 위에 올려진 물체는 벨트와 함께 이동하여 목적지까지 운반됩니다. '
            '경사 이송 시에는 벨트 표면에 클리트(돌기)를 부착하여 미끄러짐을 방지합니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차 조립 라인의 컨베이어가 대량생산의 핵심 설비입니다. '
            '곡물 건조기의 버킷 엘리베이터, 콤바인의 곡물 이송 체인도 컨베이어의 일종입니다. '
            '농산물 선별기에도 벨트 컨베이어가 사용되어 크기와 품질별로 분류합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '벨트가 한쪽으로 치우치면(사행) 풀리 정렬 불량이나 적재 편하중을 확인하세요. '
            '벨트 슬립이 발생하면 장력 부족이나 풀리 마모를 점검하세요. '
            '체인에서 늘어남이 감지되면 장력 조정이나 체인 교체가 필요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i07',
    slug: 'industrial-hydraulic-cylinder',
    title: '유압 실린더',
    shortDescription: '유압 에너지를 직선 운동으로 변환하는 유압 실린더의 원리와 관리를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 17,
    keyTakeaway: '유압 실린더는 유압유 압력으로 피스톤을 밀어 강력한 직선 힘을 만드는 핵심 유압 구동 장치입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i02', 'ck-fi-i09'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '유압 실린더는 유압유의 압력을 이용하여 무거운 물체를 들어 올리거나 밀어내는 직선 운동을 합니다. '
            '굴삭기 붐·암, 지게차 마스트, 프레스 등 큰 힘이 필요한 곳에 사용됩니다. '
            '작은 체적으로 매우 큰 힘을 발생시킬 수 있어 중장비에 필수적입니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '실린더 튜브, 피스톤, 피스톤 로드, 씰(패킹), 포트(유압유 출입구)로 구성됩니다. '
            '씰은 유압유 누출을 방지하는 핵심 소모품이며, 여러 겹으로 장착됩니다. '
            '단동식(한 방향만 유압), 복동식(양 방향 유압) 두 가지 형식이 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '파스칼의 원리에 따라 밀폐된 유체에 가한 압력은 모든 방향으로 균일하게 전달됩니다. '
            '피스톤 면적에 유압을 곱한 값이 실린더가 발생하는 힘이 됩니다. '
            '면적이 클수록 같은 압력에서 더 큰 힘을 낼 수 있습니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차 브레이크의 마스터 실린더와 캘리퍼가 소형 유압 실린더의 응용입니다. '
            '트랙터의 3점 링크 승강, 로더 버킷 작동 모두 유압 실린더로 구동됩니다. '
            '경운기의 덤프 트레일러도 유압 실린더로 적재함을 기울입니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '실린더 로드 부위에서 유압유가 새면 로드 씰 교체가 필요합니다. '
            '작동 속도가 느려지거나 유지력이 떨어지면 내부 씰(피스톤 패킹) 마모를 의심하세요. '
            '로드 표면에 흠집이 있으면 씰 손상을 유발하므로 로드를 교체하거나 재크롬 처리해야 합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i08',
    slug: 'industrial-pneumatic-cylinder',
    title: '공압 실린더',
    shortDescription: '압축 공기로 작동하는 공압 실린더의 원리와 특징을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 18,
    keyTakeaway: '공압 실린더는 압축 공기로 직선 운동을 하며, 유압보다 빠르고 깨끗하지만 힘은 작습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i07', 'ck-fi-i04'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '공압 실린더는 압축 공기의 팽창력으로 피스톤을 밀어 직선 운동을 만듭니다. '
            '조립 라인의 부품 밀기, 클램핑, 포장기의 밀봉 등 빠르고 반복적인 작업에 적합합니다. '
            '유압에 비해 힘은 작지만 속도가 빠르고 공기를 사용하므로 깨끗합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '실린더 튜브, 피스톤, 로드, 쿠션(충격 완화), 포트(공기 출입구)로 구성됩니다. '
            '솔레노이드 밸브로 공기 흐름 방향을 제어하여 전진·후퇴를 전환합니다. '
            '스피드 컨트롤러(속도 조절 밸브)로 작동 속도를 조절합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '컴프레서에서 만든 압축 공기가 실린더에 공급되면 피스톤을 밀어 직선 운동을 합니다. '
            '공기는 압축성이 있어 유압보다 정밀한 위치 제어는 어렵지만 속도가 빠릅니다. '
            '배출 공기는 소음기를 통해 배출하여 소음을 줄입니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '대형 트럭과 버스의 에어 브레이크가 공압 실린더의 대표적 응용입니다. '
            '에어 서스펜션도 공기 스프링(공압 쿠션)을 사용하여 승차감을 높입니다. '
            '농산물 선별기에도 공압 실린더가 부적합 제품을 걸러내는 데 사용됩니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '작동 속도가 느려지면 공기 공급 압력 저하나 배관 누출을 확인하세요. '
            '실린더 포트 주변에서 쉬쉬 소리가 나면 씰 마모에 의한 공기 누출입니다. '
            '쿠션 조정이 안 되면 행정 끝에서 충격이 발생하여 기계에 무리가 갑니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i09',
    slug: 'industrial-valve',
    title: '밸브',
    shortDescription: '유체 흐름을 제어하는 밸브의 종류와 원리를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 19,
    keyTakeaway: '밸브는 유체의 방향, 압력, 유량을 제어하는 장치로 자동차 엔진부터 공장 배관까지 핵심 역할을 합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i07', 'ck-fi-i02'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '밸브는 유체(액체, 기체)의 흐름을 열거나 닫거나, 유량과 압력을 조절하는 제어 장치입니다. '
            '게이트밸브, 글로브밸브, 볼밸브, 체크밸브, 솔레노이드밸브 등 다양한 종류가 있습니다. '
            '수동 조작부터 전기·공압·유압 자동 구동까지 다양한 작동 방식이 있습니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '밸브 바디, 디스크(또는 볼, 버터플라이), 스템(축), 패킹, 핸들(또는 액추에이터)로 구성됩니다. '
            '체크밸브는 한 방향으로만 유체가 흐르도록 하는 역류 방지 밸브입니다. '
            '릴리프밸브(안전밸브)는 설정 압력 초과 시 자동으로 유체를 방출하여 과압을 방지합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '디스크나 볼을 회전·상승시켜 유로를 열거나 닫습니다. '
            '비례제어밸브는 개도를 연속적으로 조절하여 유량을 정밀하게 제어합니다. '
            '솔레노이드밸브는 전자석으로 밸브를 개폐하여 PLC 등 자동 제어에 활용됩니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '엔진의 흡기·배기 밸브, 서모스탯, EGR밸브 등이 자동차 내 밸브의 예입니다. '
            '트랙터 유압 분배기의 스풀밸브가 작업기 유압을 제어합니다. '
            '방제기 노즐의 체크밸브가 약액 역류를 방지합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '밸브에서 누유가 발생하면 패킹(그랜드 패킹) 마모를 점검하세요. '
            '밸브가 완전히 닫혀도 유체가 통과하면 디스크나 시트 면 손상입니다. '
            '솔레노이드밸브가 작동하지 않으면 코일 단선이나 제어 신호를 확인하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i10',
    slug: 'industrial-sensor',
    title: '센서',
    shortDescription: '물리량을 전기 신호로 변환하는 산업용 센서의 종류와 역할을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 20,
    keyTakeaway:
        '센서는 온도, 압력, 위치, 속도 등 물리량을 전기 신호로 변환하여 기계 제어와 모니터링의 눈 역할을 합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i13', 'ck-fi-i11'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '센서는 온도, 압력, 유량, 위치, 속도, 진동 등 물리적 변화를 감지하여 전기 신호로 변환합니다. '
            '이 신호를 PLC, ECU 등 제어기에 전달하여 자동 제어의 입력 데이터를 제공합니다. '
            '현대 기계는 수십에서 수백 개의 센서가 장착되어 상태를 실시간 모니터링합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '감지 소자(서미스터, 스트레인게이지, 홀소자 등), 신호 처리 회로, 커넥터로 구성됩니다. '
            '근접 센서, 광전 센서, 온도 센서, 압력 센서 등 측정 대상에 따라 종류가 다양합니다. '
            '출력 형태도 아날로그(전압·전류)와 디지털(ON/OFF) 두 가지가 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '물리적 변화가 감지 소자의 전기적 특성(저항, 전압, 전류)을 변화시키는 원리를 이용합니다. '
            '온도 센서(NTC 서미스터)는 온도가 올라가면 저항이 줄어드는 특성을 이용합니다. '
            '홀 센서는 자기장 변화를 감지하여 회전 속도나 위치를 측정합니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차에는 크랭크 위치 센서, 산소 센서, 수온 센서 등 수십 개의 센서가 있습니다. '
            'ADAS(첨단 운전자 보조 시스템)의 카메라, 레이더, 라이다도 센서입니다. '
            '스마트 농업에서는 토양 수분 센서, GPS, 드론 카메라가 핵심 데이터를 수집합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '센서 값이 비정상적으로 변동하면 센서 자체 불량이나 배선 접촉 불량을 확인하세요. '
            '고정 값만 출력하면 센서 단선이나 신호선 단락을 의심하세요. '
            '센서 고장은 제어 시스템 전체에 영향을 미치므로 교체 시 정확한 사양의 제품을 사용하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i11',
    slug: 'industrial-robot',
    title: '산업용 로봇',
    shortDescription: '제조 현장의 산업용 로봇 종류, 원리와 안전 수칙을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 21,
    keyTakeaway: '산업용 로봇은 프로그래밍에 따라 반복 작업을 정밀하게 수행하며, 안전 펜스와 비상 정지가 필수입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i12', 'ck-fi-i10'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            '산업용 로봇은 용접, 도장, 조립, 적재, 검사 등 제조 공정의 반복 작업을 자동으로 수행합니다. '
            '6축 다관절 로봇이 가장 보편적이며, 사람 팔과 비슷한 운동 범위를 가집니다. '
            '24시간 균일한 품질로 작업할 수 있어 생산성과 품질 향상에 크게 기여합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '로봇 본체(매니퓰레이터), 제어기(컨트롤러), 티치펜던트(교시기), 엔드이펙터(공구)로 구성됩니다. '
            '각 관절에 서보모터와 감속기가 내장되어 정밀한 위치 제어를 합니다. '
            '엔드이펙터는 작업에 따라 그리퍼, 용접건, 도장건 등을 교체합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '제어기가 각 축의 서보모터에 위치·속도 명령을 보내 동기화된 다축 운동을 실현합니다. '
            '역기구학 계산으로 목표 위치에 도달하기 위한 각 관절 각도를 산출합니다. '
            '티치펜던트로 작업 경로를 직접 교시하거나 오프라인 프로그래밍으로 경로를 설정합니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차 공장에서 차체 용접의 대부분을 산업용 로봇이 수행합니다. '
            '무인 농기계와 로봇 팔의 제어 원리(서보 제어, 센서 피드백)는 동일합니다. '
            '협동로봇은 안전 기능이 내장되어 사람과 같은 공간에서 작업할 수 있습니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '위치 정밀도가 떨어지면 감속기 백래시 증가나 엔코더 이상을 점검하세요. '
            '이상 진동이 발생하면 볼트 풀림이나 감속기 내부 손상을 의심하세요. '
            '제어기 에러 코드가 발생하면 매뉴얼을 참조하여 원인을 확인하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i12',
    slug: 'industrial-cnc',
    title: 'CNC 공작기계',
    shortDescription: '컴퓨터 수치 제어로 정밀 가공하는 CNC 기계의 원리와 특징을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 22,
    keyTakeaway: 'CNC 공작기계는 G코드 프로그램에 따라 금속을 자동으로 정밀 가공하는 핵심 제조 장비입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i11', 'ck-fi-i13'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            'CNC(Computer Numerical Control) 기계는 프로그래밍된 좌표에 따라 공구를 이동시켜 금속을 절삭합니다. '
            'CNC 선반, CNC 밀링, 머시닝 센터, CNC 연삭기 등 다양한 종류가 있습니다. '
            '엔진 부품, 기어, 금형 등 정밀한 가공이 필요한 부품 제조에 필수적입니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            '주축(스핀들), 이송축(X, Y, Z축), 서보모터, 제어장치(CNC 컨트롤러), 공구 매거진으로 구성됩니다. '
            '볼스크류와 리니어 가이드가 정밀한 직선 이동을 보장합니다. '
            '자동 공구 교환 장치(ATC)가 있어 여러 가공을 한 번에 수행합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            'CAD로 설계한 도면을 CAM 소프트웨어로 G코드(가공 경로 프로그램)로 변환합니다. '
            'CNC 컨트롤러가 G코드를 해석하여 각 축의 서보모터에 이동 명령을 보냅니다. '
            '실시간 위치 피드백(엔코더)으로 마이크로미터 단위의 정밀도를 유지합니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차 엔진 블록, 크랭크샤프트, 변속기 케이스 등이 CNC로 가공됩니다. '
            '농기계 부품(기어, 축, 하우징)도 CNC 공작기계로 정밀 가공합니다. '
            '금형 가공에 사용되는 CNC는 자동차 외판 프레스 금형을 제작합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            '가공 치수가 공차를 벗어나면 공구 마모나 축 백래시를 확인하세요. '
            '주축에서 비정상 진동이나 소음이 발생하면 베어링 손상을 의심하세요. '
            '절삭유 공급이 불충분하면 공구 수명이 급감하고 가공 품질이 저하됩니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-fi-i13',
    slug: 'industrial-plc',
    title: 'PLC 설비',
    shortDescription: '공장 자동화의 핵심인 PLC의 원리, 구성과 역할을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.machineGuide,
    audience: AudienceLevel.beginner,
    order: 23,
    keyTakeaway:
        'PLC는 프로그래밍 가능한 논리 제어기로, 센서 신호를 받아 모터·밸브 등을 자동 제어하는 공장 자동화의 두뇌입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-fi-i10', 'ck-fi-i11'],
    sections: [
      ContentSection(
        title: '하는 일',
        body:
            'PLC(Programmable Logic Controller)는 센서 입력을 받아 프로그램에 따라 출력 장치를 제어합니다. '
            '컨베이어 운전, 로봇 연동, 온도 제어, 공정 시퀀스 관리 등 공장 자동화 전반을 담당합니다. '
            '릴레이 회로를 소프트웨어로 대체하여 유연하고 빠른 제어 변경이 가능합니다.',
      ),
      ContentSection(
        title: '주요 구조',
        body:
            'CPU 모듈, 입력 모듈(DI/AI), 출력 모듈(DO/AO), 통신 모듈, 전원 모듈로 구성됩니다. '
            '입력 모듈은 센서·스위치 신호를 받고, 출력 모듈은 모터·밸브·램프를 제어합니다. '
            'HMI(터치 패널)와 연결하여 운전자가 상태를 모니터링하고 설정값을 변경합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            'PLC는 스캔 사이클(입력 읽기 → 프로그램 실행 → 출력 쓰기)을 수 밀리초 단위로 반복합니다. '
            '래더 다이어그램이나 ST(구조화 텍스트) 등의 언어로 프로그래밍합니다. '
            '릴레이 회로의 전자적 구현으로, 전기 기술자가 비교적 쉽게 이해할 수 있습니다.',
      ),
      ContentSection(
        title: '자동차·농기계 공통점',
        body:
            '자동차의 ECU(전자 제어 장치)는 PLC와 비슷한 역할을 하는 임베디드 컨트롤러입니다. '
            '자동차 조립 라인의 모든 장비(로봇, 컨베이어, 검사기)가 PLC로 연동됩니다. '
            '스마트팜의 온실 환경 제어에도 PLC가 사용되어 온도, 습도, 환기를 자동 관리합니다.',
      ),
      ContentSection(
        title: '이상 징후',
        body:
            'CPU 에러 LED가 점등되면 프로그램 오류나 하드웨어 불량을 점검하세요. '
            '입출력 모듈의 LED가 비정상이면 센서나 배선 불량을 확인하세요. '
            '통신 에러가 빈번하면 노이즈 환경, 케이블 손상, 통신 설정을 점검하세요.',
      ),
    ],
  ),
];
