import 'models.dart';

final List<CommonKnowledgeEntry> ckHowMachinesWorkEntries = [
  CommonKnowledgeEntry(
    id: 'ck-hmw-001',
    slug: 'force',
    title: '힘 (Force)',
    shortDescription: '물체의 운동 상태를 바꾸거나 변형시키는 원인',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '힘은 모든 기계 작동의 출발점이며, 크기와 방향을 동시에 가진다.',
    order: 1,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '힘이란 물체를 밀거나 당겨서 운동 상태를 변화시키거나 형태를 변형시키는 물리적 작용이다. 단위는 뉴턴(N)이며, 크기와 방향을 모두 가지는 벡터량이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '문을 밀어 여는 행위, 자전거 페달을 밟는 행위 모두 힘을 가하는 것이다. 장바구니를 들어 올릴 때 팔에 느끼는 무게감도 중력이라는 힘 때문이다. 연필로 글씨를 쓸 때도 손가락이 연필에 힘을 전달한다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '엔진은 연료를 폭발시켜 피스톤을 밀어내는 힘을 만든다. 브레이크 페달을 밟으면 마찰력이 바퀴의 회전을 멈추게 하는 힘으로 작용한다. 스티어링 휠을 돌리면 타이어에 횡력이 발생하여 차량의 방향이 바뀐다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '경운기가 땅을 갈 때 쟁기에는 토양의 저항력이 반대 방향으로 작용한다. 트랙터가 무거운 트레일러를 끌 때 견인력이라는 힘이 필요하다. 콤바인의 예취날은 줄기를 자르기 위해 전단력을 가한다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '설계 이상의 과도한 힘이 가해지면 부품이 파손되거나 변형된다. 볼트가 풀리는 것은 진동에 의해 체결력이 약해졌기 때문이다. 힘의 방향이 의도와 다르게 작용하면 축 휘어짐이나 베어링 편마모가 발생한다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '모든 기계는 힘을 만들고, 전달하고, 변환하는 장치이다. 힘의 크기·방향·작용점을 이해하면 기계가 왜 그렇게 움직이는지 알 수 있다. 고장의 대부분은 힘의 균형이 깨졌을 때 발생한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-002',
    slug: 'motion',
    title: '운동 (Motion)',
    shortDescription: '물체의 위치가 시간에 따라 변하는 현상',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '기계의 모든 동작은 직선·회전·왕복 운동의 조합이다.',
    order: 2,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '운동은 물체의 위치가 시간에 따라 연속적으로 변하는 현상이다. 기계에서는 직선 운동, 회전 운동, 왕복 운동이 가장 기본적인 형태이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '엘리베이터는 직선 운동, 선풍기 날개는 회전 운동, 재봉틀 바늘은 왕복 운동을 한다. 에스컬레이터는 직선과 회전이 결합된 복합 운동의 예시이다. 시계의 초침은 등속 회전 운동의 대표적인 사례이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '피스톤은 실린더 안에서 왕복 운동을 하고, 크랭크축이 이를 회전 운동으로 변환한다. 와이퍼는 부채꼴 왕복 운동을 통해 유리면의 빗물을 닦아낸다. 파워 윈도우 모터는 회전 운동을 직선 운동으로 바꿔 유리를 올리고 내린다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '이앙기의 모종 식부 장치는 복잡한 타원 궤적 운동을 하며 모를 심는다. 트랙터 바퀴의 회전 운동이 차체의 직선 이동을 만들어 낸다. 예초기의 칼날은 고속 회전 운동으로 풀을 베어낸다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '운동 경로가 틀어지면 비정상적인 소음이나 진동이 발생한다. 베어링이 손상되면 회전 운동이 매끄럽지 못하고 떨림이 생긨다. 슬라이딩 부품의 윤활이 부족하면 직선 운동 시 끌림 현상이 나타난다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '기계는 한 종류의 운동을 다른 종류로 변환하는 장치라고 볼 수 있다. 운동의 방향, 속도, 범위를 이해하면 기계 구조를 파악하기 쉬워진다. 비정상적인 운동 변화는 고장의 초기 징후이므로 주의 깊게 관찰해야 한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-003',
    slug: 'rotation',
    title: '회전 (Rotation)',
    shortDescription: '축을 중심으로 물체가 원형으로 도는 운동',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '회전은 기계에서 가장 흔한 운동 형태이며, 동력 전달의 핵심이다.',
    order: 3,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '회전은 하나의 고정된 축을 중심으로 물체가 원을 그리며 도는 운동이다. 회전 속도는 RPM(분당 회전수)으로 측정하며, 기계에서 동력을 전달하는 가장 보편적인 방식이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '세탁기 탈수통은 고속 회전으로 물기를 빼낸다. 믹서기 칼날이 회전하며 재료를 분쇄한다. 문 손잡이를 돌리는 것도 축을 중심으로 한 회전 운동이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '엔진의 크랭크축이 회전하며 이 힘이 변속기를 거쳐 바퀴까지 전달된다. 터보차저의 터빈은 분당 수만 회 이상 초고속으로 회전한다. 브레이크 디스크는 바퀴와 함께 회전하다가 패드의 마찰로 감속된다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            'PTO(동력인출장치)축이 회전하며 트랙터의 엔진 동력을 작업기에 전달한다. 로터리 경운기의 칼날은 축에 붙어 회전하면서 흙을 뒤집는다. 곡물 건조기의 드럼이 회전하며 곡물을 고르게 건조시킨다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '회전 부품의 균형(밸런스)이 무너지면 심한 진동이 발생한다. 축이 정렬되지 않으면 베어링에 과부하가 걸려 수명이 단축된다. 회전 부품에 이물질이 끼면 갑작스러운 잠김 현상이 일어날 수 있다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '회전 운동은 연속적으로 동력을 전달할 수 있어 기계의 핵심 메커니즘이다. RPM과 토크의 관계를 이해하면 기계의 성능을 파악할 수 있다. 회전 부품의 정렬과 균형 유지가 기계 수명을 좌우한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-004',
    slug: 'speed',
    title: '속도 (Speed & Velocity)',
    shortDescription: '물체가 단위 시간에 이동한 거리 또는 변위',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '기계의 속도 제어는 안전과 효율의 핵심이다.',
    order: 4,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '속도는 물체가 단위 시간당 이동한 거리이며, 방향까지 포함하면 속도 벡터(velocity)라 한다. 기계에서는 선속도(m/s)와 회전속도(RPM) 두 가지를 주로 사용한다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '자전거의 속도계는 바퀴 회전수를 이용해 이동 속도를 계산한다. 엘리베이터는 안전을 위해 일정 속도 이상으로 올라가지 않도록 제한되어 있다. 러닝머신은 벨트 속도를 조절해 운동 강도를 바꾼다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '자동차의 속도는 엔진 RPM과 변속기 기어비, 타이어 크기에 의해 결정된다. 크루즈 컨트롤은 설정된 속도를 자동으로 유지하는 전자 제어 시스템이다. 과속은 제동 거리를 급격히 늘려 사고 위험을 높인다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '트랙터의 작업 속도가 너무 빠르면 경운 깊이가 얕아지고 작업 품질이 떨어진다. 이앙기는 적절한 전진 속도를 유지해야 모를 일정 간격으로 심을 수 있다. 콤바인은 곡물 종류에 따라 탈곡 드럼 속도를 조절한다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '설계 속도를 초과하면 원심력이 커져 부품이 파손될 수 있다. 속도 센서가 고장 나면 자동 변속이 제대로 이루어지지 않는다. 감속 없이 급정지하면 관성에 의해 기어와 축에 충격 하중이 가해진다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '속도는 기계의 생산성과 안전성을 동시에 결정하는 중요한 요소이다. 적절한 속도 범위를 지키는 것이 기계 수명 연장과 사고 예방의 기본이다. 변속기, 감속기 등은 모두 속도를 제어하기 위한 장치이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-005',
    slug: 'torque',
    title: '토크 (Torque)',
    shortDescription: '축을 중심으로 회전시키려는 힘의 크기',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '토크는 기계가 실제로 일을 해내는 회전력이다.',
    order: 5,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '토크는 회전축을 중심으로 물체를 돌리려는 힘의 모멘트이다. 단위는 Nm(뉴턴미터)이며, 힘의 크기에 회전 중심까지의 거리를 곱한 값이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '병뚜껑을 열 때 손에 힘을 줘 돌리는 것이 토크를 가하는 행위이다. 긴 렌치를 사용하면 같은 힘으로도 더 큰 토크를 발생시킬 수 있다. 문을 열 때 손잡이가 경첩에서 멀수록 적은 힘으로 열린다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '디젤 엔진은 낮은 RPM에서도 높은 토크를 발생시켜 무거운 차량에 적합하다. 1단 기어는 속도는 낮지만 토크 증폭 비율이 높아 출발 시 사용된다. 전기차 모터는 정지 상태에서 최대 토크를 즉시 발휘하는 특성이 있다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '트랙터는 높은 토크가 필요하므로 저속 고토크 엔진을 사용한다. 로터리 작업 시 단단한 토양을 만나면 더 큰 토크가 요구된다. PTO축의 토크가 부족하면 작업기가 멈추거나 엔진에 과부하가 걸린다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '과도한 토크는 축이나 기어의 이빨을 파손시킬 수 있다. 볼트 체결 시 규정 토크를 초과하면 나사산이 망가진다. 토크 리미터가 없는 기계에서 과부하가 걸리면 동력 전달 계통 전체가 손상될 수 있다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '토크는 기계가 저항을 이기고 실제 작업을 수행하는 데 필요한 회전력이다. 기어비를 바꾸면 토크와 속도를 상호 변환할 수 있다. 적절한 토크 관리는 기계 보호와 작업 효율의 핵심이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-006',
    slug: 'friction',
    title: '마찰 (Friction)',
    shortDescription: '접촉면에서 운동을 방해하는 저항력',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '마찰은 때로 필수적이고 때로 해로우며, 관리가 핵심이다.',
    order: 6,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '마찰은 두 물체의 접촉면에서 상대 운동을 방해하는 방향으로 작용하는 힘이다. 정지 마찰과 운동 마찰이 있으며, 표면 상태와 누르는 힘에 따라 크기가 달라진다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '신발 밑창의 마찰력 덕분에 미끄러지지 않고 걸을 수 있다. 성냥을 그어 불을 붙이는 것은 마찰열을 이용한 것이다. 겨울철 빙판길에서 미끄러지는 것은 마찰력이 극도로 줄어들었기 때문이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '타이어와 도로 사이의 마찰력이 있어야 가속, 감속, 회전이 가능하다. 브레이크 패드는 디스크와의 마찰로 운동 에너지를 열로 바꿔 차를 멈춘다. 클러치판은 마찰력을 이용해 엔진과 변속기를 연결한다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '트랙터 타이어의 러그(돌기) 패턴은 흙 위에서 마찰력을 높이기 위한 설계이다. 벨트 전동장치는 벨트와 풀리 사이의 마찰로 동력을 전달한다. 경운 작업 시 칼날과 토양 사이의 마찰이 칼날 마모의 주요 원인이다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '윤활유가 부족하면 금속 간 직접 마찰이 일어나 급격한 마모와 과열이 발생한다. 브레이크 패드가 닳아 금속면이 노출되면 제동력이 떨어지고 디스크가 손상된다. 클러치 디스크의 마찰면이 닳으면 동력 전달이 불완전해져 미끄러짐이 생긴다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '마찰은 기계에서 꼭 필요한 곳(브레이크, 클러치)과 줄여야 할 곳(베어링, 피스톤)이 구분된다. 윤활유는 불필요한 마찰을 줄이고 마모를 방지하는 핵심 수단이다. 마찰의 적절한 관리가 기계 수명과 안전을 결정짓는다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-007',
    slug: 'inertia',
    title: '관성 (Inertia)',
    shortDescription: '물체가 현재 운동 상태를 유지하려는 성질',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '관성을 이해하면 급출발·급정지가 기계에 왜 해로운지 알 수 있다.',
    order: 7,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '관성은 물체가 외부 힘 없이는 현재의 정지 또는 운동 상태를 그대로 유지하려는 성질이다. 질량이 클수록 관성이 크며, 뉴턴 제1법칙의 핵심 개념이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '버스가 급정거하면 승객이 앞으로 쏠리는 것은 몸의 관성 때문이다. 무거운 가구는 밀기 시작할 때 힘이 많이 들지만 한번 움직이면 비교적 쉽게 밀린다. 달리기 선수가 결승선을 지나서도 한동안 멈추지 못하는 것이 관성의 예이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '무거운 트럭은 관성이 커서 정지까지 제동 거리가 매우 길다. 플라이휠은 엔진의 회전 관성을 이용해 폭발 사이의 불규칙한 회전을 부드럽게 만든다. 안전벨트는 충돌 시 탑승자의 관성으로 인한 전방 이동을 막아준다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '대형 트랙터는 질량이 커서 경사지에서 제동 시 충분한 여유 거리가 필요하다. 탈곡기의 무거운 드럼은 관성 덕분에 한번 회전하면 일정 속도를 유지하려 한다. 무거운 작업기를 달고 급회전하면 관성에 의해 전복 위험이 있다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '급출발과 급정지를 반복하면 관성력에 의해 기어와 축에 충격 하중이 누적된다. 고속 회전하는 부품을 갑자기 정지시키면 축이 비틀어지거나 커플링이 파손될 수 있다. 관성에 의한 반복 충격은 볼트 풀림과 피로 파괴의 원인이 된다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '관성은 기계의 급격한 상태 변화에 저항하는 성질이다. 무거운 기계일수록 천천히 출발하고 천천히 멈추는 것이 부품 보호의 기본이다. 플라이휠 등은 관성을 유리하게 활용한 대표적 부품이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-008',
    slug: 'work-and-power',
    title: '일과 동력 (Work & Power)',
    shortDescription: '힘을 가해 물체를 이동시킨 양과 단위 시간당 한 일의 양',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '동력(마력, kW)은 기계가 얼마나 빠르게 일할 수 있는지의 지표이다.',
    order: 8,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '일(Work)은 힘이 물체를 이동시킨 양(J, 줄)이며, 동력(Power)은 단위 시간당 한 일의 양(W, 와트)이다. 마력(HP)은 동력의 관용 단위로 1HP는 약 746W이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '계단을 오르는 것은 중력에 대항하여 일을 하는 것이다. 같은 계단을 빨리 오를수록 더 큰 동력을 내는 것이다. 전자레인지의 700W는 1초에 700J의 에너지를 음식에 전달한다는 뜻이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '엔진 출력 150마력은 엔진이 단위 시간에 할 수 있는 일의 최대량을 나타낸다. 같은 마력이라도 토크가 높으면 저속에서 강하고, RPM이 높으면 고속에서 유리하다. 오르막에서는 중력에 대항해 추가 일이 필요하므로 더 큰 동력이 요구된다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '트랙터의 엔진 마력이 클수록 더 넓은 면적의 작업기를 구동할 수 있다. 양수기의 동력은 물을 높이 올리는 속도, 즉 단위 시간당 양수량을 결정한다. PTO 동력이 작업기의 요구 동력보다 작으면 작업이 불가능하다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '엔진의 동력이 부족한 상태에서 무리하게 작업하면 과열과 과부하가 발생한다. 동력 전달 계통의 효율이 떨어지면 엔진은 열심히 일하는데 실제 작업량은 줄어든다. 출력 저하는 연료 계통, 흡배기 계통, 점화 계통 등의 문제를 의미할 수 있다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '일과 동력은 기계의 실제 작업 능력을 수치화한 개념이다. 기계 선택 시 필요한 작업량에 맞는 충분한 동력을 확보해야 한다. 동력 = 토크 × 회전속도 관계를 이해하면 기계의 성능 특성을 파악할 수 있다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-009',
    slug: 'energy',
    title: '에너지 (Energy)',
    shortDescription: '일을 할 수 있는 능력, 형태를 바꿔가며 보존된다',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '에너지는 생성되거나 소멸되지 않고 형태만 바뀌며, 기계는 에너지 변환 장치이다.',
    order: 9,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '에너지는 물체가 일을 할 수 있는 능력이며, 화학에너지·운동에너지·위치에너지·열에너지 등 다양한 형태로 존재한다. 에너지는 보존되며, 한 형태에서 다른 형태로 변환될 뿐 사라지지 않는다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '음식의 화학에너지가 체내에서 운동에너지와 열에너지로 변환된다. 높은 곳에 있는 물의 위치에너지가 수력 발전소에서 전기에너지로 바뀐다. 충전된 배터리에 저장된 화학에너지가 스마트폰을 구동하는 전기에너지가 된다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '가솔린의 화학에너지가 연소를 통해 열에너지로, 다시 피스톤의 운동에너지로 변환된다. 회생 제동은 감속 시 운동에너지를 전기에너지로 회수하여 배터리에 저장한다. 에어컨은 전기에너지를 사용해 냉매의 상태를 바꿔 열에너지를 차 밖으로 내보낸다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '경유의 화학에너지가 트랙터 엔진에서 기계적 에너지로 변환되어 작업기를 구동한다. 곡물 건조기는 열에너지를 이용해 곡물 속 수분을 증발시킨다. 태양광 전기울타리는 태양에너지를 전기에너지로 바꿔 가축을 관리한다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '에너지 변환 효율이 떨어지면 불필요한 열이 발생하여 과열 문제를 일으킨다. 연료가 불완전 연소하면 화학에너지의 일부가 낭비되고 배기가스가 나빠진다. 전기 배선 접촉 불량은 저항열로 에너지를 소모하며 화재 위험을 높인다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '모든 기계는 에너지를 원하는 형태로 변환하는 장치이다. 변환 과정에서 손실을 줄이는 것이 효율 향상의 핵심이다. 에너지 보존 법칙을 이해하면 기계의 작동 원리를 체계적으로 파악할 수 있다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-010',
    slug: 'heat',
    title: '열 (Heat)',
    shortDescription: '온도 차이에 의해 이동하는 에너지',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '기계에서 열은 에너지원이자 관리해야 할 부산물이다.',
    order: 10,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '열은 온도가 높은 곳에서 낮은 곳으로 이동하는 에너지의 형태이다. 기계에서 열은 연소의 핵심이자 마찰·전기저항 등에 의한 불가피한 부산물이기도 하다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '가스레인지의 불꽃은 연소열을 음식에 전달하여 조리한다. 노트북이 뜨거워지는 것은 CPU에서 발생한 열 때문이다. 보온병은 열의 이동을 차단하여 음료의 온도를 유지한다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '엔진은 연료 연소로 발생한 열에너지의 약 30%만 실제 동력으로 변환하고 나머지는 냉각수와 배기가스로 방출한다. 라디에이터는 냉각수의 열을 공기 중으로 방출하여 엔진 온도를 적정 범위로 유지한다. 터보 엔진의 인터쿨러는 압축된 공기의 열을 식혀 흡입 효율을 높인다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '장시간 로터리 작업 시 변속기 오일이 과열되면 윤활 성능이 저하된다. 곡물 건조기는 열풍을 이용해 곡물 수분을 제거하므로 온도 관리가 곡물 품질에 직결된다. 엔진 라디에이터에 먼지와 볏짚이 쌓이면 냉각 효율이 크게 떨어진다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '냉각 시스템 고장으로 과열되면 엔진 헤드 가스켓이 손상되거나 실린더가 변형된다. 베어링에서 비정상적인 열이 나면 윤활 부족이나 과부하의 신호이다. 배기계통의 과열은 촉매 변환장치 손상과 화재의 원인이 될 수 있다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '열은 기계 작동의 원동력인 동시에 적절히 관리해야 하는 부산물이다. 냉각 시스템의 정상 작동은 기계 수명과 직결된다. 비정상적인 발열은 기계 내부 문제를 알리는 중요한 신호이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-011',
    slug: 'pressure',
    title: '압력 (Pressure)',
    shortDescription: '단위 면적에 작용하는 힘의 크기',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '압력은 유체를 통해 힘을 전달하는 핵심 원리이다.',
    order: 11,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '압력은 단위 면적에 가해지는 힘이며, 단위는 Pa(파스칼), bar, psi 등이 사용된다. 유체(액체·기체)에서 압력은 모든 방향으로 균일하게 전달되는 파스칼의 원리가 적용된다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '주사기 피스톤을 누르면 내부 액체에 압력이 가해져 바늘 끝으로 약물이 나온다. 타이어에 공기를 넣으면 내부 공기 압력이 타이어 형태를 유지시킨다. 압력밥솥은 높은 압력으로 끓는점을 올려 음식을 빨리 익힌다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '브레이크 페달을 밟으면 마스터 실린더가 유압을 만들어 네 바퀴의 캘리퍼에 전달한다. 엔진 오일 펌프는 오일에 압력을 가해 엔진 내부 곳곳에 윤활유를 공급한다. 터보차저는 배기가스로 터빈을 돌려 흡입 공기를 압축하여 출력을 높인다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '트랙터의 유압 시스템은 오일 압력을 이용해 작업기를 들어 올리고 내린다. 방제기의 노즐은 약액에 높은 압력을 가해 미세한 안개 형태로 분사한다. 타이어 공기압이 낮으면 접지면이 넓어져 논에서 유리하지만 도로에서는 마모가 빨라진다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '유압 호스가 노후하면 높은 압력을 견디지 못하고 터져 기름이 분출될 수 있다. 엔진 오일 압력이 낮으면 윤활 부족으로 베어링과 실린더가 손상된다. 냉각 시스템의 압력캡이 불량하면 냉각수가 끓어 넘쳐 과열이 발생한다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '압력은 유체를 매개로 작은 힘을 큰 힘으로 증폭하거나 원거리에 전달하는 핵심 원리이다. 유압과 공압 시스템은 현대 기계의 필수 구성요소이다. 압력 관련 부품의 정기 점검은 안전 사고 예방의 기본이다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-012',
    slug: 'vibration',
    title: '진동 (Vibration)',
    shortDescription: '물체가 평형 위치를 중심으로 반복 운동하는 현상',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '비정상 진동은 기계 고장을 미리 알려주는 가장 중요한 신호이다.',
    order: 12,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '진동은 물체가 기준 위치를 중심으로 주기적으로 흔들리는 운동이다. 진폭(세기), 주파수(빠르기), 파형(형태)으로 특성을 나타내며, 기계 상태를 진단하는 핵심 지표이다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '스마트폰의 진동 모터가 알림을 전달하는 것은 의도적 진동의 예이다. 세탁기 탈수 시 빨래가 한쪽으로 쏠리면 심한 진동이 발생한다. 기타 줄을 튕기면 진동이 공기를 통해 소리로 전달된다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '엔진은 본질적으로 진동을 발생시키므로 엔진 마운트가 차체로의 전달을 억제한다. 바퀴 밸런스가 맞지 않으면 특정 속도에서 스티어링 휠이 떨린다. 배기 시스템의 진동을 흡수하기 위해 플렉시블 조인트가 설치되어 있다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '탈곡기의 체는 의도적 진동을 이용해 곡물과 짚을 분리한다. 트랙터 엔진의 비정상 진동은 실린더 불균형이나 마운트 파손의 신호이다. 경운기 핸들의 과도한 진동은 운전자 피로와 백납병의 원인이 될 수 있다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '갑자기 증가한 진동은 부품 파손, 불균형, 정렬 불량 등의 이상을 나타낸다. 공진 현상이 발생하면 진동이 급격히 증폭되어 구조물이 파손될 수 있다. 진동 분석은 베어링, 기어, 축 등 회전 부품의 상태를 점검하는 핵심 진단 기법이다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '진동은 기계 작동에서 불가피하지만, 비정상 진동은 고장의 징후이다. 진동의 변화를 주의 깊게 관찰하면 큰 고장을 예방할 수 있다. 방진 고무, 댐퍼 등 진동 억제 장치의 관리도 중요하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-013',
    slug: 'noise',
    title: '소음 (Noise)',
    shortDescription: '기계 작동 중 발생하는 원치 않는 소리',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '소음의 종류와 변화를 구분하면 고장을 조기에 발견할 수 있다.',
    order: 13,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '소음은 기계 작동 중 진동이 공기를 통해 전달되어 들리는 원치 않는 소리이다. 소음의 크기(dB), 주파수(높낮이), 패턴(연속·간헐)을 통해 기계 상태를 판단할 수 있다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '냉장고에서 평소와 다른 소리가 나면 압축기나 팬에 문제가 있을 수 있다. 자동차가 지나갈 때 들리는 소음은 타이어, 엔진, 배기계통 소리가 합쳐진 것이다. 층간소음은 건물 구조를 통해 진동이 전달되어 발생하는 고체 전달 소음이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '엔진에서 노킹 소리가 나면 비정상 연소가 일어나고 있다는 뜻이다. 브레이크 시 끽끽 소리는 패드 마모 인디케이터가 디스크에 닿아 교체 시기를 알리는 것이다. 머플러에 구멍이 나면 배기 소음이 갑자기 커진다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '기어박스에서 금속끼리 부딪히는 소리가 나면 기어 이빨 마모나 오일 부족을 의심해야 한다. 벨트가 늘어나면 풀리 위에서 미끄러지며 날카로운 비명 소리를 낸다. 경운기 근처에서 장시간 작업 시 청력 보호구를 착용해야 소음성 난청을 예방할 수 있다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '평소 없던 소음이 새로 발생하면 부품 마모·파손·풀림을 우선 점검해야 한다. 규칙적인 클릭음은 회전 부품의 결함을, 불규칙한 소음은 유격이나 이물질을 시사한다. 소음 크기가 점점 커지면 고장이 진행 중이므로 빨리 점검해야 한다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '소음은 기계 내부 상태를 귀로 들을 수 있는 진단 정보이다. 정상 소음과 이상 소음을 구별하는 습관이 기계 관리의 기본이다. 과도한 소음은 작업자 건강에도 해로우므로 적절한 방음·방진 대책이 필요하다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-014',
    slug: 'efficiency',
    title: '효율 (Efficiency)',
    shortDescription: '투입 에너지 대비 유용한 출력의 비율',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '효율은 기계의 경제성과 환경 성능을 결정짓는 핵심 지표이다.',
    order: 14,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '효율은 기계에 투입된 에너지 중 유용한 일로 변환된 비율을 백분율로 나타낸 것이다. 효율 100%는 이론적으로 불가능하며, 열·마찰·소음 등으로 반드시 손실이 발생한다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            'LED 전구는 백열전구보다 같은 밝기를 내는 데 전기를 훨씬 적게 사용하므로 효율이 높다. 보온병이 열을 잘 유지하는 것은 열 손실 효율이 높다는 의미이다. 인덕션 레인지는 가스레인지보다 열효율이 높아 조리가 빠르다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '가솔린 엔진의 열효율은 약 25~35%이며 나머지는 열과 마찰로 손실된다. 하이브리드 차량은 회생 제동으로 버려지는 에너지를 회수하여 전체 효율을 높인다. 전기차 모터의 효율은 90% 이상으로 내연기관 대비 매우 높다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '트랙터 타이어의 공기압이 적정하지 않으면 구동 효율이 떨어져 연료 소모가 늘어난다. 작업기의 크기가 트랙터 동력에 비해 너무 크면 엔진이 비효율적인 영역에서 작동한다. 적절한 작업 속도를 유지하는 것이 연료 효율과 작업 품질을 동시에 높이는 방법이다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '효율 저하는 에너지 손실 증가를 의미하며, 과열·연료 과소비 등의 증상으로 나타난다. 필터 막힘, 윤활유 열화, 벨트 미끄러짐 등이 효율을 떨어뜨리는 대표적 원인이다. 정기적인 유지보수는 기계 효율을 설계 수준에 가깝게 유지하는 핵심이다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '효율은 같은 연료·전기로 더 많은 일을 하기 위한 핵심 개념이다. 기계의 효율은 설계뿐 아니라 유지보수 상태에 크게 좌우된다. 효율 향상은 비용 절감과 환경 보호에 동시에 기여한다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-hmw-015',
    slug: 'wear',
    title: '마모 (Wear)',
    shortDescription: '접촉면이 서서히 닳아 없어지는 현상',
    categoryId: CommonKnowledgeCategoryId.howMachinesWork,
    format: ContentFormat.principle,
    keyTakeaway: '마모는 모든 기계 부품의 수명을 결정하며, 윤활과 점검이 최선의 대응이다.',
    order: 15,
    reviewedAt: DateTime(2026, 7, 29),
    sections: [
      ContentSection(
        title: '한문장설명',
        body:
            '마모는 두 면이 서로 접촉한 상태에서 상대 운동을 할 때 재료가 서서히 깎여 나가는 현상이다. 접착 마모, 연삭 마모, 부식 마모, 피로 마모 등 여러 유형이 있다.',
      ),
      ContentSection(
        title: '생활속사례',
        body:
            '신발 밑창이 닳는 것, 연필심이 짧아지는 것, 지우개가 작아지는 것 모두 마모의 예이다. 열쇠를 오래 사용하면 홈이 닳아 자물쇠에 잘 맞지 않게 된다. 계단 모서리가 둥글게 닳아 있으면 오랜 시간 사람들이 밟아온 마모의 흔적이다.',
      ),
      ContentSection(
        title: '자동차사례',
        body:
            '타이어 트레드가 마모되면 배수 능력이 떨어져 빗길에서 미끄러지기 쉽다. 엔진 실린더 벽이 마모되면 압축력이 줄어 출력 저하와 오일 소모 증가가 나타난다. 브레이크 패드는 사용할수록 마찰면이 얇아지며 일정 두께 이하에서 교체해야 한다.',
      ),
      ContentSection(
        title: '농기계사례',
        body:
            '경운기 쟁기날은 토양과의 마찰로 빠르게 마모되어 주기적 교체가 필요하다. 체인 링크가 마모되면 늘어나서 스프로킷과 맞물림이 나빠진다. 유압 실린더 실(seal)이 마모되면 기름이 새어 작업기 들어 올림이 느려진다.',
      ),
      ContentSection(
        title: '고장관계',
        body:
            '마모는 피할 수 없지만 윤활, 필터 관리, 적절한 운전으로 속도를 늦출 수 있다. 마모 입자가 오일에 섞이면 다른 부품의 연삭 마모를 가속시키는 악순환이 발생한다. 마모 한계를 넘긴 부품의 계속 사용은 연쇄 고장과 안전사고로 이어질 수 있다.',
      ),
      ContentSection(
        title: '핵심정리',
        body:
            '마모는 모든 기계에서 불가피하게 발생하며 부품 수명을 결정짓는 핵심 요인이다. 적절한 윤활과 정기 점검이 마모를 관리하는 최선의 방법이다. 마모 상태의 정기적 확인과 적시 교체가 기계 전체의 건강을 지킨다.',
      ),
    ],
  ),
];
