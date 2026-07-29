import 'models.dart';

final List<CommonKnowledgeEntry> ckPowerTransmissionEntries = [
  // ── Article entries (ck-pt-001 ~ 017) ──
  CommonKnowledgeEntry(
    id: 'ck-pt-001',
    slug: 'clutch',
    title: '클러치 (Clutch)',
    shortDescription: '엔진과 변속기 사이의 동력 연결을 끊고 이어주는 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '클러치는 마찰판을 밀착·분리시켜 동력의 연결과 차단을 담당한다.',
    order: 1,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '클러치는 마찰력을 이용해 엔진의 회전 동력을 변속기로 전달하거나 차단하는 장치이다. 클러치 페달을 밟으면 마찰판이 분리되어 동력이 끊기고, 페달을 놓으면 스프링 힘으로 밀착되어 동력이 연결된다. 반클러치 상태에서는 마찰판이 미끄러지면서 부드러운 출발이 가능하다.',
      ),
      ContentSection(
        title: '구조와 종류',
        body:
            '건식 단판 클러치가 승용차에 가장 많이 사용되며, 플라이휠·클러치 디스크·프레셔 플레이트로 구성된다. 대형 차량에는 마찰면을 늘린 다판 클러치가 사용된다. 습식 클러치는 오일 속에서 작동하며 오토바이와 자동변속기 내부에 쓰인다.',
      ),
      ContentSection(
        title: '고장과 관리',
        body:
            '클러치 디스크의 마찰면이 마모되면 미끄러짐이 발생하여 가속이 제대로 되지 않는다. 반클러치를 과도하게 사용하면 마모가 빨라지고 탄 냄새가 난다. 클러치 유격(자유 유간)을 정기적으로 점검해야 원활한 동력 전달이 유지된다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-002',
    slug: 'manual-transmission',
    title: '수동변속기 (MT)',
    shortDescription: '운전자가 직접 기어를 선택하여 변속하는 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '수동변속기는 구조가 단순하고 동력 전달 효율이 높다.',
    order: 2,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '크기가 다른 여러 쌍의 기어를 운전자가 시프트 레버로 선택하여 맞물림을 바꾸는 방식이다. 저단 기어일수록 토크 증폭 비율이 높아 출발과 오르막에 유리하다. 고단 기어일수록 속도는 높아지지만 토크가 줄어 평지 고속 주행에 적합하다.',
      ),
      ContentSection(
        title: '구조와 작동',
        body:
            '입력축과 출력축에 배치된 기어 쌍이 싱크로메시 장치를 통해 부드럽게 맞물린다. 싱크로메시는 서로 다른 속도로 회전하는 기어의 속도를 맞춰 충격 없이 치합시킨다. 후진 기어는 아이들 기어를 사이에 넣어 출력축의 회전 방향을 반대로 바꾼다.',
      ),
      ContentSection(
        title: '장단점과 관리',
        body:
            '구조가 단순하여 제작·정비 비용이 낮고 내구성이 높다. 동력 전달 과정에서의 에너지 손실이 적어 연비에 유리하다. 다만 운전자의 변속 숙련도가 필요하고, 도심 정체 구간에서 잦은 클러치 조작이 피로를 유발한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-003',
    slug: 'automatic-transmission',
    title: '자동변속기 (AT)',
    shortDescription: '운전 상황에 맞춰 자동으로 기어를 변속하는 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '자동변속기는 토크 컨버터와 유성기어를 조합해 자동 변속을 실현한다.',
    order: 3,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '유성기어 세트와 다판 클러치·브레이크 밴드의 조합으로 여러 기어비를 자동 전환한다. TCU(변속기 제어 유닛)가 차속, 엔진 RPM, 스로틀 개도 등을 종합 판단하여 최적 단수를 선택한다. 운전자는 가속 페달과 브레이크 페달만으로 차량을 제어할 수 있다.',
      ),
      ContentSection(
        title: '구조 특징',
        body:
            '유성기어(선기어·유성기어·링기어)가 클러치와 브레이크 조합에 따라 다양한 기어비를 만든다. 최신 자동변속기는 8단, 10단까지 다단화하여 연비와 가속 성능을 동시에 개선했다. 변속기 오일(ATF)은 동력 전달, 윤활, 냉각, 유압 제어를 동시에 수행하는 핵심 유체이다.',
      ),
      ContentSection(
        title: '관리 사항',
        body:
            'ATF의 정기 교환은 자동변속기 수명에 직결되는 가장 중요한 관리 항목이다. 변속 충격이 커지거나 변속이 늦어지면 ATF 열화나 내부 클러치 마모를 의심해야 한다. 정차 시 N단보다 D단을 유지하는 것이 변속기 내구성에 유리하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-004',
    slug: 'torque-converter',
    title: '토크 컨버터 (Torque Converter)',
    shortDescription: '유체를 이용해 엔진 토크를 변속기에 전달하고 증폭하는 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '토크 컨버터는 유체 커플링에 스테이터를 추가하여 토크를 최대 2~3배 증폭한다.',
    order: 4,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '밀폐된 하우징 안에서 ATF(오일)가 펌프 임펠러에 의해 회전하며 터빈 러너로 전달된다. 두 선풍기를 마주 보게 놓으면 한쪽 바람이 다른 쪽 날개를 돌리는 것과 유사한 원리이다. 스테이터(고정 날개)가 오일 흐름 방향을 바꿔 토크를 최대 2~3배까지 증폭한다.',
      ),
      ContentSection(
        title: '구조와 작동',
        body:
            '펌프 임펠러(엔진 측), 터빈 러너(변속기 측), 스테이터(원웨이 클러치 장착)로 구성된다. 정차 시 임펠러만 회전하고 터빈은 정지해 있어 자동 클러치 역할을 한다. 일정 속도 이상에서는 록업 클러치가 체결되어 기계적으로 직결하여 효율을 높인다.',
      ),
      ContentSection(
        title: '고장과 관리',
        body:
            '토크 컨버터 내부 ATF가 오염되면 슬립이 커지고 연비가 나빠진다. 록업 클러치가 불량하면 고속에서 RPM이 불필요하게 높아지거나 진동이 발생한다. ATF 정기 교환이 토크 컨버터 건강 유지의 핵심이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-005',
    slug: 'cvt',
    title: 'CVT (무단변속기)',
    shortDescription: '기어 단수 없이 연속적으로 변속비를 바꾸는 변속기',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: 'CVT는 엔진을 항상 최적 RPM에 유지시켜 연비를 극대화한다.',
    order: 5,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '두 개의 가변 풀리와 금속 벨트(또는 체인)를 사용하여 변속비를 연속적으로 변화시킨다. 풀리의 폭을 좁히면 벨트가 바깥으로 밀려나 큰 반경에서 회전하고, 넓히면 안쪽으로 들어간다. 이 조합으로 무한히 많은 기어비를 만들어낸다.',
      ),
      ContentSection(
        title: '특징과 장점',
        body:
            '변속 충격이 전혀 없어 매우 부드러운 주행감을 제공한다. 엔진을 연비 최적 회전수에 유지하면서 차속만 변화시킬 수 있어 연비가 우수하다. 구조가 일반 자동변속기보다 단순하고 가벼운 편이다.',
      ),
      ContentSection(
        title: '단점과 관리',
        body:
            '급가속 시 엔진 RPM이 먼저 올라가고 속도가 뒤따르는 러버밴드 현상이 발생할 수 있다. 높은 토크를 견디기 어려워 대배기량 차량에는 적용이 제한적이다. CVT 전용 오일을 반드시 사용해야 하며, 오일 교환 주기를 지키는 것이 중요하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-006',
    slug: 'dct',
    title: 'DCT (듀얼클러치 변속기)',
    shortDescription: '두 개의 클러치로 빠르고 끊김 없는 변속을 구현하는 변속기',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: 'DCT는 수동변속기의 효율과 자동변속기의 편의성을 결합한 변속기이다.',
    order: 6,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '홀수단(1·3·5·7)과 짝수단(2·4·6) 기어가 각각 별도의 클러치에 연결되어 있다. 현재 기어로 주행하는 동안 다음 기어가 미리 준비되어 있다가 클러치 전환만으로 순간 변속된다. 변속 시간이 0.2초 이하로 매우 빨라 동력 끊김이 거의 없다.',
      ),
      ContentSection(
        title: '구조와 특징',
        body:
            '두 개의 입력축이 동심원 구조로 배치되어 있으며, 각 축에 클러치가 하나씩 연결된다. 건식 DCT는 저토크 차량에, 습식 DCT는 고토크 차량에 적합하다. 수동변속기와 유사한 기어 맞물림 구조를 사용하므로 동력 전달 효율이 높다.',
      ),
      ContentSection(
        title: '단점과 관리',
        body:
            '저속 반복 주행 시 클러치가 반복적으로 미끄러져 마모가 빨라질 수 있다. 건식 DCT는 저속에서 미세한 떨림(저더)이 발생하는 경우가 있다. 소프트웨어 업데이트와 클러치 마모 상태 점검이 주요 관리 항목이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-007',
    slug: 'reduction-gear',
    title: '감속기 (Reduction Gear)',
    shortDescription: '회전 속도를 줄이고 토크를 높이는 기어 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '감속기는 모터의 빠른 회전을 느리지만 강한 힘으로 바꿔주는 장치이다.',
    order: 7,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '작은 기어(구동)가 큰 기어(피동)를 돌리면 회전수는 줄고 토크는 그만큼 증가한다. 기어비가 1:10이면 입력 속도의 1/10로 감속되지만 토크는 10배(손실 제외)가 된다. 전기차는 엔진 대신 고속 회전 모터를 사용하므로 감속기가 변속기 역할을 대신한다.',
      ),
      ContentSection(
        title: '종류',
        body:
            '평기어 감속기는 구조가 간단하고 효율이 높지만 소음이 있다. 헬리컬 기어 감속기는 경사진 기어 이빨로 소음과 진동을 줄인다. 유성기어 감속기는 같은 크기에서 높은 감속비를 얻을 수 있어 로봇·전기차에 많이 쓰인다.',
      ),
      ContentSection(
        title: '적용과 관리',
        body:
            '컨베이어, 엘리베이터, 풍력발전기, 전기차 등 감속이 필요한 거의 모든 기계에 사용된다. 감속기 오일의 정기 교환과 기어 백래시(유격) 점검이 주요 관리 항목이다. 이상 소음이나 진동 증가는 기어 마모나 베어링 불량의 초기 신호이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-008',
    slug: 'gear',
    title: '기어 (Gear)',
    shortDescription: '맞물리는 톱니로 회전 운동과 힘을 전달하는 기계 요소',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '기어는 가장 확실하고 효율적인 동력 전달 요소이며 종류가 매우 다양하다.',
    order: 8,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '두 개 이상의 톱니바퀴가 맞물려 회전하면서 회전 운동과 토크를 전달한다. 톱니 수의 비율(기어비)에 따라 속도와 토크가 반비례하여 변환된다. 미끄러짐이 없어 동력 전달 효율이 95% 이상으로 매우 높다.',
      ),
      ContentSection(
        title: '종류',
        body:
            '평기어는 평행한 축 사이에, 베벨 기어는 직각으로 만나는 축 사이에 동력을 전달한다. 웜 기어는 큰 감속비와 자체 잠금 기능이 있어 엘리베이터 등에 사용된다. 랙과 피니언은 회전 운동을 직선 운동으로 바꾸며 자동차 조향 장치에 쓰인다.',
      ),
      ContentSection(
        title: '고장과 관리',
        body:
            '기어 이빨에 피팅(작은 구멍)이나 스폴링(표면 벗겨짐)이 생기면 소음이 커지고 진동이 발생한다. 적절한 윤활과 정렬이 기어 수명을 결정짓는 핵심 요소이다. 금속 파편이 오일에 섞이면 다른 기어까지 연쇄적으로 손상시킬 수 있으므로 오일 관리가 중요하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-009',
    slug: 'chain',
    title: '체인 (Chain)',
    shortDescription: '링크를 연결한 체인으로 떨어진 축 사이에 동력을 전달하는 요소',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '체인은 높은 하중을 정확한 속도비로 전달할 수 있는 유연한 전동 요소이다.',
    order: 9,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '체인은 스프로킷(톱니가 있는 휠)에 감겨 맞물리면서 두 축 사이의 동력을 전달한다. 벨트와 달리 미끄러짐이 없어 정확한 속도비 유지가 가능하다. 롤러 체인이 가장 보편적이며, 자전거와 오토바이에서 쉽게 볼 수 있다.',
      ),
      ContentSection(
        title: '특성과 적용',
        body:
            '높은 인장 강도를 가지며 벨트 대비 큰 하중을 전달할 수 있다. 다만 소음과 진동이 벨트보다 크고, 정기적인 윤활이 필수적이다. 엔진 타이밍 체인, 오토바이 구동 체인, 농기계 전동부 등에 널리 사용된다.',
      ),
      ContentSection(
        title: '관리',
        body:
            '체인이 늘어나면 스프로킷과의 맞물림이 불량해져 소음이 커지고 이탈 위험이 생긴다. 주기적인 장력 조절과 윤활유 도포가 체인 수명의 핵심이다. 마모 한계에 도달한 체인은 스프로킷과 함께 교환하는 것이 바람직하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-010',
    slug: 'belt',
    title: '벨트 (Belt)',
    shortDescription: '유연한 띠를 풀리에 감아 회전 동력을 전달하는 요소',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '벨트는 소음이 적고 충격 흡수가 되며, 교체가 간편한 전동 요소이다.',
    order: 10,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '벨트가 두 풀리에 걸려 마찰력(또는 치합)으로 회전 동력을 전달한다. V벨트는 풀리 홈에 쐐기 효과로 밀착되어 높은 마찰력을 얻는다. 타이밍 벨트는 톱니가 있어 미끄러짐 없이 정확한 동기 전달이 가능하다.',
      ),
      ContentSection(
        title: '종류와 적용',
        body:
            '평벨트는 가장 단순하고, V벨트는 자동차 보조기기(에어컨·발전기) 구동에 사용된다. 타이밍 벨트는 엔진의 밸브 개폐 타이밍을 정확히 맞추는 데 필수적이다. 농기계에서는 콤바인의 탈곡부, 예취부 등 곳곳에 V벨트가 사용된다.',
      ),
      ContentSection(
        title: '관리',
        body:
            '벨트는 고무 재질이므로 시간이 지나면 경화·균열되어 절단될 수 있다. 타이밍 벨트가 끊어지면 피스톤과 밸브가 충돌하여 엔진에 치명적 손상이 발생한다. 제조사 권장 교환 주기(보통 8~10만km)를 반드시 지켜야 한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-011',
    slug: 'shaft',
    title: '축 (Shaft)',
    shortDescription: '회전 동력을 한 곳에서 다른 곳으로 전달하는 봉 형태의 부품',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '축은 회전 동력을 전달하는 가장 기본적인 기계 요소이다.',
    order: 11,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '축(Shaft)은 회전 운동과 토크를 한 지점에서 다른 지점으로 전달하는 원통형 부품이다. 기어, 풀리, 스프로킷 등이 축에 장착되어 함께 회전한다. 축은 비틀림 하중과 굽힘 하중을 동시에 견뎌야 하므로 재질과 굵기가 중요하다.',
      ),
      ContentSection(
        title: '종류와 적용',
        body:
            '프로펠러 샤프트(추진축)는 변속기에서 뒤 차축까지 동력을 전달한다. 드라이브 샤프트는 차동기어에서 바퀴까지 동력을 전달하며, 등속 조인트로 꺾임을 허용한다. PTO축은 트랙터 엔진의 동력을 외부 작업기에 전달하는 농기계 특유의 구동축이다.',
      ),
      ContentSection(
        title: '고장과 관리',
        body:
            '축의 정렬이 틀어지면 베어링에 과도한 하중이 걸리고 진동이 증가한다. 축 표면에 미세 균열이 진행되면 피로 파괴로 갑작스러운 절단이 발생할 수 있다. 유니버설 조인트의 십자축 베어링에 정기적으로 그리스를 주입해야 한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-012',
    slug: 'bearing',
    title: '베어링 (Bearing)',
    shortDescription: '축의 회전을 지지하고 마찰을 줄여주는 부품',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '베어링은 회전 마찰을 최소화하여 기계의 효율과 수명을 결정하는 핵심 부품이다.',
    order: 12,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '베어링은 축을 지지하면서 회전 시 발생하는 마찰을 최소화하는 부품이다. 구름 베어링은 볼이나 롤러가 내륜과 외륜 사이에서 굴러 마찰을 줄인다. 미끄럼 베어링은 오일 막 위에서 축이 떠서 회전하는 방식으로 대형 장비에 사용된다.',
      ),
      ContentSection(
        title: '종류',
        body:
            '볼 베어링은 가장 보편적이며 레이디얼과 축방향 하중을 동시에 지지한다. 테이퍼 롤러 베어링은 큰 축방향 하중을 견딜 수 있어 자동차 바퀴에 사용된다. 니들 롤러 베어링은 납작한 형태로 공간이 제한된 곳에 적합하다.',
      ),
      ContentSection(
        title: '고장과 관리',
        body:
            '베어링 고장의 가장 흔한 원인은 윤활 부족, 오염물 침입, 과부하이다. 초기 이상 징후는 미세한 소음 변화와 온도 상승으로 나타나므로 주기적 점검이 중요하다. 교체 시 적절한 끼워맞춤 공차를 지키고, 이물질 없는 환경에서 조립해야 한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-013',
    slug: 'differential',
    title: '차동기어 (Differential)',
    shortDescription: '좌우 바퀴에 서로 다른 속도로 회전을 분배하는 기어 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '차동기어는 커브 주행 시 안쪽과 바깥쪽 바퀴의 속도 차이를 허용한다.',
    order: 13,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '커브를 돌 때 바깥쪽 바퀴는 안쪽 바퀴보다 더 먼 거리를 이동하므로 더 빨리 회전해야 한다. 차동기어는 유성기어와 사이드 기어의 조합으로 좌우 바퀴에 동력을 나누면서 속도 차이를 허용한다. 직진 시에는 좌우 동일 속도로 회전하고, 커브 시에만 속도 차이가 발생한다.',
      ),
      ContentSection(
        title: '종류',
        body:
            '오픈 디퍼렌셜은 가장 기본적이며 한쪽 바퀴가 공회전하면 구동력이 빠져나간다. LSD(리미티드 슬립 디퍼렌셜)는 좌우 속도 차이를 일정 범위로 제한하여 구동력을 확보한다. 전자식 차동 잠금은 센서와 제어기를 이용해 상황에 맞게 잠금을 자동 조절한다.',
      ),
      ContentSection(
        title: '관리',
        body:
            '차동기어 오일은 극압 환경에서 기어를 보호하므로 정기 교환이 필수이다. 코너링 시 이상 소음이 발생하면 기어 백래시 불량이나 베어링 마모를 점검해야 한다. 4WD 차량은 전후 차동기어와 중앙 차동기어까지 관리 항목이 늘어난다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-014',
    slug: 'drivetrain-layout',
    title: '구동 방식 (2WD / 4WD / AWD)',
    shortDescription: '엔진 동력이 어느 바퀴에 전달되는지에 따른 분류',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '구동 방식은 차량의 주행 안정성, 효율, 적합한 지형을 결정한다.',
    order: 14,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '2WD (전륜 / 후륜)',
        body:
            '전륜구동(FF)은 앞바퀴에만 동력을 전달하며 승용차의 주류 방식이다. 구조가 단순하고 실내 공간 확보에 유리하며 연비가 좋다. 후륜구동(FR)은 뒷바퀴에 동력을 보내며 가속 시 하중이 뒤로 쏠려 구동력 확보에 유리하다.',
      ),
      ContentSection(
        title: '4WD / AWD',
        body:
            '4WD는 트랜스퍼 케이스로 전후 축에 동력을 분배하며, 보통 수동 또는 자동으로 전환한다. AWD는 항상 네 바퀴에 동력이 전달되며 전자 제어로 전후 배분을 자동 조절한다. 비포장도로, 눈길, 경사지에서 주행 안정성과 견인력이 크게 향상된다.',
      ),
      ContentSection(
        title: '농기계 적용',
        body:
            '트랙터는 대부분 4WD를 지원하며 논·밭 작업 시 바퀴 슬립을 크게 줄인다. 4WD 트랙터는 같은 엔진 출력에서 더 무거운 작업기를 안정적으로 끌 수 있다. 도로 주행 시에는 2WD로 전환하여 타이어 마모와 연료 소비를 줄일 수 있다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-015',
    slug: 'pto',
    title: 'PTO (동력인출장치)',
    shortDescription: '엔진 동력을 외부 작업기에 전달하는 트랙터의 핵심 장치',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: 'PTO는 트랙터 엔진의 회전력을 다양한 농작업기에 전달하는 범용 인터페이스이다.',
    order: 15,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            'PTO(Power Take-Off)는 트랙터 뒤쪽(또는 앞·중간)에 돌출된 회전축이다. 엔진의 회전 동력이 클러치와 기어를 통해 PTO축으로 전달된다. 작업기의 구동축을 카단(유니버설) 조인트 샤프트로 PTO에 연결하면 작업기가 구동된다.',
      ),
      ContentSection(
        title: '규격과 종류',
        body:
            '국제 표준 PTO 회전수는 540RPM과 1,000RPM 두 종류가 기본이다. 스플라인 축의 형상도 6개 또는 21개 홈으로 표준화되어 있어 호환성이 있다. 독립 PTO는 트랙터 정차 중에도 작업기를 구동할 수 있어 정지 작업에 유리하다.',
      ),
      ContentSection(
        title: '안전과 관리',
        body:
            'PTO축은 고속 회전하므로 옷자락이나 신체가 감길 위험이 매우 높다. 반드시 PTO 보호 커버(실드)를 장착하고, 작업 전 이상 유무를 확인해야 한다. PTO 미사용 시에는 보호캡을 씌워 이물질 침입과 부식을 방지한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-016',
    slug: 'hydraulic-drive',
    title: '유압 구동 (Hydraulic Drive)',
    shortDescription: '유압 펌프와 모터로 동력을 전달하는 시스템',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '유압 구동은 기계식 기어 없이 유연하게 속도와 방향을 제어할 수 있다.',
    order: 16,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '엔진이 유압 펌프를 구동하고, 펌프가 만든 고압 오일이 유압 모터를 돌려 바퀴나 작업기를 구동한다. 기계적 기어 연결 없이 호스만으로 동력을 전달하므로 배치의 자유도가 높다. HST(Hydro-Static Transmission)는 펌프 경사판 각도로 속도와 방향을 무단 제어한다.',
      ),
      ContentSection(
        title: '장점과 한계',
        body:
            '무단 변속이 가능하고 전후진 전환이 부드러우며 조작이 간편하다. 과부하 시 안전밸브가 작동하여 기계를 보호하는 내장 안전 기능이 있다. 반면 기계식 변속기보다 동력 전달 효율이 낮아 연료 소비가 다소 많고, 고온 환경에서 오일 점도 관리가 필요하다.',
      ),
      ContentSection(
        title: '적용과 관리',
        body:
            '소형 트랙터, 콤바인, 스키드 스티어 로더, 지게차 등에 널리 적용된다. 유압 오일의 청정도와 적정 유량 유지가 시스템 수명의 핵심이다. 필터 교환 주기를 지키고 호스 연결부의 누유를 수시로 점검해야 한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-017',
    slug: 'direct-drive-motor',
    title: '전기모터 직결 (Direct Drive)',
    shortDescription: '변속기 없이 전기모터를 바퀴나 작업기에 직접 연결하는 방식',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.article,
    keyTakeaway: '직결 구동은 기계적 전달 손실이 없어 효율과 내구성이 극대화된다.',
    order: 17,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            '전기모터의 출력축을 기어나 벨트 없이 곧바로 구동 대상에 연결한다. 인휠 모터는 바퀴 안에 모터를 내장하여 드라이브 샤프트까지 제거한 극단적 직결 방식이다. 모터의 속도 제어가 정밀하므로 별도 변속기 없이도 넓은 속도 범위를 커버한다.',
      ),
      ContentSection(
        title: '장점',
        body:
            '기어, 벨트, 체인 등 중간 전달 부품이 없으므로 기계적 마찰 손실이 거의 없다. 부품 수가 줄어 고장 확률이 낮아지고 유지보수가 간소화된다. 소음과 진동이 극히 낮아 실내 작업이나 주거지 인근에서 사용하기 적합하다.',
      ),
      ContentSection(
        title: '적용과 한계',
        body:
            '전기 자전거의 허브 모터, 세탁기의 DD 모터, 일부 전기차에 적용되고 있다. 높은 토크가 저속에서 필요한 경우 모터 크기가 커져야 하므로 무게와 비용이 증가한다. 전기 트랙터에서도 각 바퀴에 독립 모터를 장착하는 방식이 연구되고 있다.',
      ),
    ],
  ),

  // ── Why-question entries (ck-pt-q01 ~ q06) ──
  CommonKnowledgeEntry(
    id: 'ck-pt-q01',
    slug: 'why-transmission',
    title: '변속기는 왜 필요한가?',
    shortDescription: '엔진 특성과 주행 조건의 차이를 변속기가 해결하는 이유',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    keyTakeaway: '엔진은 제한된 RPM 범위에서만 효율적이므로 변속기가 이를 보완한다.',
    order: 18,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '핵심 질문',
        body:
            '자동차나 트랙터가 출발부터 고속까지, 평지부터 가파른 오르막까지 다양한 조건에서 달려야 하는데 엔진 하나로 어떻게 가능할까? 엔진은 특정 RPM 범위에서만 충분한 토크를 내므로 이 범위를 벗어나면 힘이 부족하거나 연비가 나빠진다.',
      ),
      ContentSection(
        title: '변속기의 역할',
        body:
            '변속기는 기어비를 바꿔 엔진의 토크를 증폭하거나 속도를 높인다. 1단은 큰 기어비로 토크를 크게 증폭해 무거운 차를 출발시키고, 고단은 작은 기어비로 속도를 높여 고속 주행에 적합하게 만든다. 자전거의 기어 변속과 원리가 동일하다.',
      ),
      ContentSection(
        title: '쉬운 비유',
        body:
            '자전거로 가파른 언덕을 오를 때 저단 기어로 바꾸면 페달이 가벼워지지만 많이 돌려야 하는 것과 같다. 평지에서 고단 기어로 바꾸면 한 번에 많이 전진하지만 페달이 무거워진다. 변속기는 이처럼 상황에 맞게 힘과 속도의 비율을 최적으로 조절해주는 장치이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-q02',
    slug: 'why-ev-single-gear',
    title: '전기차는 왜 변속 단수가 적은가?',
    shortDescription: '전기모터의 토크 특성이 다단 변속기를 불필요하게 만드는 이유',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    keyTakeaway: '전기모터는 0RPM부터 최대 토크를 내고 넓은 RPM에서 효율이 좋아 감속기만으로 충분하다.',
    order: 19,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '핵심 질문',
        body:
            '내연기관 자동차는 6~10단 변속기를 사용하는데 전기차는 왜 1단 감속기만 쓸까? 변속기가 없으면 오히려 성능이 떨어지지 않을까?',
      ),
      ContentSection(
        title: '전기모터의 특성',
        body:
            '전기모터는 정지 상태(0RPM)에서 즉시 최대 토크를 발휘하므로 출발 시 토크 증폭이 불필요하다. 유효 RPM 범위가 0~15,000RPM 이상으로 매우 넓어 하나의 기어비로 저속부터 고속까지 커버할 수 있다. 변속기를 없앰으로써 무게, 비용, 에너지 손실을 줄이는 이점이 더 크다.',
      ),
      ContentSection(
        title: '정리',
        body:
            '내연기관의 변속기는 엔진의 좁은 효율 영역을 보완하기 위한 장치였다. 전기모터는 이 약점이 없으므로 단순한 감속기 하나면 충분하다. 일부 고성능 전기차에서는 고속 효율을 더 높이기 위해 2단 변속기를 시도하기도 한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-q03',
    slug: 'why-corner-wheel-speed',
    title: '코너를 돌 때 바퀴 속도가 다른 이유는?',
    shortDescription: '커브 주행 시 안쪽·바깥쪽 바퀴의 이동 거리 차이와 차동기어의 필요성',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    keyTakeaway: '바깥쪽 바퀴가 더 긴 원호를 그리므로 더 빨리 회전해야 타이어가 끌리지 않는다.',
    order: 20,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '핵심 질문',
        body: '커브를 돌 때 좌우 바퀴가 같은 속도로 회전하면 어떻게 될까? 왜 차동기어라는 복잡한 장치가 필요한 걸까?',
      ),
      ContentSection(
        title: '물리적 원리',
        body:
            '커브 주행 시 바깥쪽 바퀴는 안쪽 바퀴보다 더 큰 반지름의 원호를 그린다. 같은 시간에 바깥쪽이 더 먼 거리를 이동해야 하므로 더 빨리 회전해야 한다. 만약 좌우 바퀴가 하나의 축에 고정되어 같은 속도로 회전하면 한쪽 타이어가 끌리며 마모되고 조향이 불안정해진다.',
      ),
      ContentSection(
        title: '차동기어의 해결',
        body:
            '차동기어는 좌우 바퀴에 동력을 나눠 주면서도 각각 다른 속도로 회전할 수 있게 해준다. 운동장 트랙에서 안쪽 레인 선수가 바깥 레인 선수보다 적게 뛰는 것과 같은 원리이다. 이 장치 덕분에 타이어 마모가 줄고 부드러운 코너링이 가능하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-q04',
    slug: 'why-pto',
    title: 'PTO는 어떤 역할을 하는가?',
    shortDescription: '트랙터의 엔진 동력을 외부 작업기에 전달하는 PTO의 필요성',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    keyTakeaway: 'PTO는 하나의 트랙터 엔진으로 수십 종의 작업기를 구동할 수 있게 하는 범용 동력 출구이다.',
    order: 21,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '핵심 질문',
        body:
            '트랙터 뒤에 달린 작업기(로터리, 예초기, 방제기 등)는 어떻게 구동될까? 각 작업기마다 별도 엔진을 달아야 하지 않을까?',
      ),
      ContentSection(
        title: 'PTO의 역할',
        body:
            'PTO(Power Take-Off)는 트랙터 엔진의 회전 동력을 외부로 끌어내는 표준화된 출구이다. 카단 샤프트로 작업기에 연결하면 로터리 경운, 풀 베기, 약 뿌리기 등 다양한 작업을 하나의 엔진으로 수행할 수 있다. 작업기마다 별도 동력원이 필요 없으므로 비용과 무게를 크게 절감한다.',
      ),
      ContentSection(
        title: '주의사항',
        body:
            'PTO축은 540~1,000RPM으로 고속 회전하므로 옷이나 신체가 감기면 대형 사고로 이어진다. 반드시 보호 커버를 장착하고, PTO 작동 중에는 절대 근처에 접근하지 말아야 한다. 사용하지 않을 때는 PTO를 끄고 보호캡을 씌우는 것이 기본 안전 수칙이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-q05',
    slug: 'why-belt-vs-chain',
    title: '벨트와 체인은 무엇이 다른가?',
    shortDescription: '벨트와 체인의 특성 차이와 적합한 용도',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    keyTakeaway: '벨트는 조용하고 충격 흡수에 강하며, 체인은 높은 하중과 정확한 전달에 강하다.',
    order: 22,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '핵심 질문',
        body:
            '동력을 전달하는 방법으로 벨트와 체인이 모두 사용되는데, 각각 언제 어떤 것을 사용할까? 서로 대체할 수는 없을까?',
      ),
      ContentSection(
        title: '비교',
        body:
            '벨트는 마찰력으로 동력을 전달하므로 약간의 미끄러짐이 있지만 소음이 적고 충격을 흡수한다. 체인은 스프로킷 톱니와 맞물려 미끄러짐 없이 정확한 속도비를 유지하며 높은 하중을 견딘다. 벨트는 과부하 시 미끄러져 장비를 보호하지만, 체인은 과부하를 그대로 전달한다.',
      ),
      ContentSection(
        title: '용도 구분',
        body:
            '엔진 보조기기(발전기, 에어컨 압축기)는 소음과 충격 흡수가 중요하므로 V벨트를 사용한다. 오토바이 구동이나 엔진 타이밍처럼 정확한 동기화가 필요하면 체인이나 타이밍 벨트를 사용한다. 농기계 콤바인에서는 부위별로 벨트와 체인을 각각의 장점에 맞게 혼용한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-pt-q06',
    slug: 'why-reduction-gear',
    title: '감속기는 왜 필요한가?',
    shortDescription: '모터의 빠른 회전을 작업에 맞는 속도와 힘으로 바꾸는 이유',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.whyQuestion,
    keyTakeaway: '감속기는 고속·저토크 모터 출력을 저속·고토크로 변환하여 실제 작업에 적합하게 만든다.',
    order: 23,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '핵심 질문',
        body:
            '전기모터나 엔진이 충분한 힘을 가지고 있다면, 왜 감속기를 별도로 달아야 할까? 모터를 직접 연결하면 안 되는 걸까?',
      ),
      ContentSection(
        title: '속도와 토크의 변환',
        body:
            '전기모터는 분당 수천~수만 회전의 고속으로 돌지만, 실제 바퀴나 컨베이어는 훨씬 느린 속도가 필요하다. 감속기가 회전수를 줄이는 만큼 토크(회전력)가 그 비율로 증가한다. 자전거의 저단 기어와 같은 원리로, 느리지만 힘은 세진다.',
      ),
      ContentSection(
        title: '실제 예시',
        body:
            '전기차 모터가 12,000RPM으로 회전할 때 감속기가 이를 약 1/10로 줄여 바퀴에 전달한다. 공장 컨베이어 모터는 1,800RPM이지만 감속기를 통해 30RPM의 적절한 이송 속도를 만든다. 감속기 없이 모터를 직결하면 속도가 너무 빠르고 토크가 부족하여 제대로 된 작업이 불가능하다.',
      ),
    ],
  ),
];
