import 'models.dart';

const _maintenanceSourceNote = '모델별 정확한 교환 주기·토크·오일 규격은 제조사 사용설명서를 반드시 확인하세요.';

final List<CommonKnowledgeEntry> ckMaintenancePrinciplesEntries = [
  CommonKnowledgeEntry(
    id: 'ck-mp-001',
    slug: 'cleaning',
    title: '청소',
    shortDescription: '기계 표면과 내부의 이물질을 제거하여 성능 저하와 고장을 예방하는 가장 기본적인 정비 활동입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '먼지, 기름때, 금속 칩 등이 쌓이면 냉각 효율이 떨어지고 부품 마모가 가속됩니다. 깨끗한 기계는 이상 징후(누유, 균열 등)를 발견하기 쉽습니다. 청소는 모든 점검의 출발점입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '이물질이 축적되면 과열, 배수구 막힘, 전기 접촉 불량 등이 발생합니다. 부식이 진행되어 구조 강도가 약해질 수 있습니다. 사소한 청소 부주의가 고비용 수리로 이어지는 경우가 많습니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '작업 전후에 기계를 청소하는 습관을 들이세요. 물 사용이 적합하지 않은 전자 부품이나 베어링 부위는 에어건이나 마른 천을 사용합니다. 고압 세척 시 씰 부위에 직접 분사하면 내부에 물이 침투할 수 있습니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '청소 중 외관에 균열, 누유, 녹, 볼트 풀림 등 이상을 발견할 수 있습니다. 배수구나 환기구가 막혀 있지 않은지 확인합니다. 필터류의 오염 정도를 육안으로 판단할 수 있습니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '외부 세차, 엔진룸 먼지 제거, 실내 청소는 일반 사용자도 할 수 있습니다. 에어필터, 에어컨 필터 정도는 직접 교체 가능합니다. 고압 세척기 사용 시 전장 부품과 흡기구에 직접 분사하지 마세요.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '엔진 내부 카본 세척, 인젝터 클리닝, DPF 재생 등은 전문 장비가 필요합니다. 에어컨 증발기 세척은 대시보드 분해가 필요한 경우가 많습니다. 전자 부품 세척은 전문 지식 없이 하면 손상될 수 있습니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '엔진룸을 고압 세척기로 마음껏 씻어도 된다고 생각하기 쉽지만, 전자 부품과 커넥터에 물이 침투하면 고장 원인이 됩니다. 세차만 하면 정비가 된다고 생각하는 것도 오해입니다.',
      ),
    ],
    examples: ['작업 후 기계 외관 청소', '에어필터 먼지 제거'],
    cautions: ['전장 부품에 물을 직접 분사하지 마세요.'],
    relatedIds: ['ck-mp-007', 'ck-mp-020'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '청소는 가장 기본적인 정비 활동이며 이상 징후를 발견하는 첫 단계입니다.',
    order: 1,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-002',
    slug: 'lubrication',
    title: '윤활',
    shortDescription: '마찰 부위에 윤활제를 공급하여 마모, 과열, 소음을 줄이는 정비 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '금속과 금속이 직접 접촉하면 마찰열과 마모가 급격히 증가합니다. 윤활유는 두 표면 사이에 유막을 형성하여 마찰을 줄입니다. 윤활은 냉각, 방청, 밀봉, 이물질 운반 등 다중 역할을 합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '윤활유가 부족하면 부품 온도가 급상승하고 소착이 발생합니다. 베어링이 고착되면 축이 돌지 않아 기계 전체가 멈춥니다. 윤활 부족에 의한 고장은 수리 비용이 매우 높습니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '윤활 포인트, 주기, 윤활제 종류는 제조사 매뉴얼을 따릅니다. 과도한 윤활도 문제가 되며, 그리스 과다 주입은 씰 손상이나 베어링 과열을 초래합니다. 서로 다른 종류의 윤활유를 혼합하면 성능이 저하됩니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '오일 레벨 게이지로 양을 확인하고, 색상과 점도 변화를 관찰합니다. 검게 변하거나 금속 가루가 섞인 오일은 교환이 필요합니다. 그리스 니플에서 오래된 그리스가 밀려 나오는지 확인합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '엔진 오일 레벨 확인, 도어 힌지 윤활 등은 누구나 할 수 있습니다. 체인이나 와이어의 윤활도 비교적 간단합니다. 그리스 건 사용법을 익히면 그리스 주입도 직접 가능합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '변속기, 디퍼렌셜, 트랜스퍼 케이스 오일 교환은 전문 장비가 필요합니다. 자동 윤활 시스템의 설정과 수리는 전문가에게 맡기세요. 유압 시스템의 오일 교환은 오염 관리가 까다롭습니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '윤활유를 많이 넣을수록 좋다고 생각하기 쉽지만, 엔진 오일 과다 주입은 크랭크 축이 오일을 때려 거품이 발생하고 윤활 성능이 떨어집니다. 모든 부위에 같은 윤활유를 쓸 수 있다는 것도 오해입니다.',
      ),
    ],
    examples: ['엔진 오일 레벨 확인', '도어 힌지 윤활'],
    cautions: ['윤활유 종류와 양은 제조사 지정을 따르세요.'],
    relatedIds: ['ck-mp-008', 'ck-mp-012'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '윤활은 마찰을 줄이고 부품 수명을 연장하는 핵심 정비 원리입니다.',
    order: 2,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-003',
    slug: 'cooling',
    title: '냉각',
    shortDescription: '엔진·모터·배터리 등에서 발생하는 열을 적정 수준으로 유지하여 성능과 수명을 보호합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '기계는 작동 중 열을 발생시키며, 적정 온도를 초과하면 부품이 팽창·변형·소손됩니다. 냉각 계통은 이 열을 외부로 방출합니다. 엔진뿐 아니라 변속기, 전기차 배터리, 인버터 등도 냉각이 필요합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '냉각수 부족이나 라디에이터 막힘은 엔진 과열과 헤드 가스켓 손상을 초래합니다. 전기차 배터리가 과열되면 성능 저하와 수명 단축, 심하면 열폭주 위험이 있습니다. 냉각팬 고장은 정체 구간에서 급격한 온도 상승을 일으킵니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '냉각수 양과 농도를 정기적으로 확인하세요. 라디에이터와 콘덴서에 이물질이 끼지 않도록 관리합니다. 냉각 계통의 호스, 클램프, 워터 펌프 상태를 주기적으로 점검합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '보조 탱크의 냉각수 수위를 MIN-MAX 사이에서 확인합니다. 냉각수 색이 탁하거나 녹물이 섞여 있으면 교환이 필요합니다. 라디에이터 앞면에 벌레, 나뭇잎 등이 끼어 있지 않은지 봅니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '냉각수 보충(엔진 냉간 시)은 누구나 할 수 있습니다. 라디에이터 외부 청소도 가능합니다. 그러나 냉각수 캡은 엔진이 뜨거울 때 절대 열지 마세요. 화상 위험이 매우 높습니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '냉각 계통 전체 세척, 서모스탯 교체, 워터 펌프 교체는 전문가에게 맡기세요. 전기차 배터리 냉각 시스템은 고전압이 관련되므로 자격자만 작업합니다. 에어컨 냉매 충전도 전문 장비가 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '냉각수 대신 수돗물만 넣어도 된다고 생각하기 쉽지만, 부동액 성분이 없으면 겨울에 동결되고 방청 효과도 없습니다. 수온이 정상이면 냉각 계통에 문제가 없다고 단정하는 것도 오해입니다.',
      ),
    ],
    examples: ['냉각수 보충', '라디에이터 외부 이물질 제거'],
    cautions: ['뜨거운 상태에서 냉각수 캡을 열면 화상 위험이 있습니다.'],
    relatedIds: ['ck-mp-009', 'ck-mp-001'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '냉각은 기계의 적정 온도를 유지하여 성능과 수명을 보호하는 핵심 원리입니다.',
    order: 3,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-004',
    slug: 'fastening',
    title: '체결',
    shortDescription: '볼트·너트의 적정 조임 상태를 유지하여 기계의 구조적 안전을 확보하는 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '진동과 열 변화에 의해 볼트·너트는 시간이 지나면 풀릴 수 있습니다. 체결이 느슨해지면 부품 이탈, 누유, 누수 등 심각한 결과를 초래합니다. 바퀴 볼트가 풀리면 주행 중 바퀴 이탈 사고로 이어집니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '볼트 풀림은 초기에는 소음과 진동으로 나타나지만, 방치하면 부품 이탈과 파손으로 진행됩니다. 엔진 마운트 볼트가 풀리면 엔진 진동이 차체에 직접 전달됩니다. 배기 매니폴드 볼트가 풀리면 배기가스 누출이 발생합니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '볼트는 규정 토크로 조여야 합니다. 과도한 조임은 볼트 파단이나 나사산 손상을 일으킵니다. 대각선 순서로 균일하게 조이는 것이 기본이며, 토크 렌치 사용이 권장됩니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '볼트 머리의 페인트 마크가 어긋나면 풀림이 의심됩니다. 볼트 주위에 녹물이나 기름이 새고 있으면 체결 불량 가능성이 있습니다. 진동이 비정상적으로 증가하면 체결 상태를 점검하세요.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '바퀴 볼트 조임 확인은 토크 렌치가 있으면 직접 할 수 있습니다. 번호판, 와이퍼 등 외장 부품의 볼트 조임도 간단합니다. 엔진룸 내 커버류의 볼트 확인도 가능합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '엔진 헤드 볼트, 크랭크축 볼트 등은 정밀한 토크와 각도 관리가 필요합니다. 서스펜션, 조향 계통 볼트는 안전에 직결되므로 전문가가 작업해야 합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '볼트를 있는 힘껏 조이면 더 안전하다고 생각하기 쉽지만, 과조임은 볼트 파단의 원인입니다. 한 번 조인 볼트는 영원히 안전하다는 것도 오해이며, 정기적 재조임이 필요합니다.',
      ),
    ],
    examples: ['타이어 교체 후 바퀴 볼트 토크 확인', '오일 드레인 플러그 적정 조임'],
    cautions: ['바퀴 볼트는 타이어 교체 후 100km 주행 후 재조임을 권장합니다.'],
    relatedIds: ['ck-mp-005', 'ck-mp-006'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '적정 토크로 체결하고 정기적으로 풀림을 확인하는 것이 구조 안전의 기본입니다.',
    order: 4,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-005',
    slug: 'alignment',
    title: '정렬',
    shortDescription: '회전체·축·바퀴의 기하학적 위치를 정확하게 맞추어 진동과 편마모를 방지하는 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '축이나 바퀴가 정렬되지 않으면 비정상적인 진동과 소음이 발생합니다. 타이어 정렬 불량은 편마모와 연비 악화를 초래합니다. 모터와 펌프의 축 정렬 불량은 베어링 수명을 크게 단축시킵니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '정렬 불량은 진동, 베어링 손상, 축 파손으로 연쇄 악화됩니다. 차량의 휠 얼라인먼트가 틀어지면 직진 시 핸들이 한쪽으로 쏠립니다. 에너지 손실이 증가하여 연료 소비가 높아집니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '정렬은 기준면을 정하고 정밀 측정 도구로 수행합니다. 차량 휠 얼라인먼트는 캠버, 캐스터, 토우를 조정합니다. 산업 기계의 축 정렬은 레이저 얼라인먼트 장비로 정밀하게 수행합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '타이어 편마모 패턴으로 정렬 불량을 의심할 수 있습니다. 주행 중 핸들 쏠림이나 비정상 진동도 정렬 이상의 신호입니다. 벨트의 한쪽 마모도 풀리 정렬 불량의 징후입니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '타이어 편마모 확인과 공기압 조정은 직접 할 수 있습니다. 얼라인먼트 자체는 전문 장비가 필요하지만, 이상 징후를 인지하는 것은 운전자의 역할입니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '휠 얼라인먼트 조정은 전문 정비소의 장비가 필요합니다. 사고 후 차체 프레임 정렬도 전문 교정 장비로 수행합니다. 산업용 축 정렬은 숙련된 기술자가 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '타이어 교체만 하면 정렬도 맞다고 생각하기 쉽지만, 별도로 얼라인먼트를 점검해야 합니다. 한 번 맞춘 정렬이 영구적이라는 것도 오해이며, 충격이나 마모에 의해 틀어집니다.',
      ),
    ],
    examples: ['타이어 교체 후 휠 얼라인먼트 점검', '핸들 쏠림 시 정렬 확인'],
    cautions: ['큰 충격 후에는 얼라인먼트를 점검하세요.'],
    relatedIds: ['ck-mp-014', 'ck-mp-004'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '정렬은 진동과 편마모를 방지하고 기계 효율을 유지하는 정밀 정비 원리입니다.',
    order: 5,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-006',
    slug: 'tension',
    title: '장력',
    shortDescription: '벨트·체인의 당김 정도를 적정하게 유지하여 동력 전달 효율과 부품 수명을 확보합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '벨트나 체인의 장력이 부족하면 슬립이 발생하여 동력 전달 효율이 떨어집니다. 과도한 장력은 베어링과 축에 무리를 주어 수명을 단축시킵니다. 적정 장력 유지가 동력 전달 관리의 핵심입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '벨트 장력 부족은 슬립 소음과 과열을 일으킵니다. 체인이 느슨하면 스프로킷에서 이탈하여 동력 상실이 발생합니다. 타이밍 벨트 장력 불량은 엔진 밸브 타이밍을 어긋나게 하여 엔진 손상을 초래합니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '장력은 제조사 지정 범위 내에서 유지해야 합니다. 처짐량을 측정하거나 전용 장력계를 사용합니다. 새 벨트나 체인은 초기 늘어남이 있으므로 일정 시간 후 재조정이 필요합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '벨트의 갈라짐, 마모, 광택을 육안으로 확인합니다. 체인의 늘어남은 텐셔너 조정 범위로 판단합니다. 엔진 시동 시 찍찍 소리가 나면 벨트 장력 부족을 의심합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '보조 벨트의 상태 확인은 직접 할 수 있습니다. 자전거나 소형 기계의 체인 장력 조절은 비교적 간단합니다. 그러나 엔진 내부 벨트는 함부로 만지지 마세요.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '타이밍 벨트·체인 교환과 장력 조절은 반드시 전문가에게 맡기세요. 자동 텐셔너 교체도 전문 지식이 필요합니다. 대형 기계의 벨트·체인 장력 조절은 안전 교육이 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '벨트를 빡빡하게 당길수록 좋다고 생각하기 쉽지만, 과도한 장력은 베어링 파손의 원인입니다. 벨트 소리를 스프레이로 잠시 없앨 수 있지만 근본 해결은 장력 조정이나 벨트 교체입니다.',
      ),
    ],
    examples: ['보조 벨트 처짐 확인', '자전거 체인 장력 조절'],
    cautions: ['엔진이 가동 중일 때 벨트에 절대 손을 대지 마세요.'],
    relatedIds: ['ck-mp-015', 'ck-mp-016'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '적정 장력은 동력 전달 효율과 부품 수명을 좌우하는 중요한 관리 요소입니다.',
    order: 6,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-007',
    slug: 'filter',
    title: '필터',
    shortDescription: '공기·오일·연료에서 이물질을 걸러내어 기계 내부를 보호하는 소모품 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '필터는 기계 내부로 들어가는 공기, 오일, 연료에서 이물질을 제거합니다. 이물질이 엔진 내부에 들어가면 피스톤, 실린더 등에 마모를 일으킵니다. 깨끗한 유체 관리는 기계 수명의 핵심입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '막힌 에어필터는 흡기 저항을 높여 출력 저하와 연비 악화를 초래합니다. 오일 필터가 막히면 여과되지 않은 오일이 순환합니다. 연료 필터 막힘은 시동 불량과 출력 저하의 원인이 됩니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '필터는 교환 주기를 반드시 지키세요. 먼지가 많은 환경에서는 주기를 단축해야 합니다. 비순정 필터 사용 시 여과 성능과 호환성을 확인하세요.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '에어필터는 꺼내서 빛에 비춰보면 막힘 정도를 확인할 수 있습니다. 에어컨 필터의 변색과 냄새로 교환 시기를 판단합니다. 오일 필터는 외관으로 판단이 어려우므로 교환 주기를 따릅니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '에어필터, 에어컨 필터 교체는 대부분의 차량에서 직접 가능합니다. 간단한 공구만으로 교체할 수 있는 경우가 많습니다. 교체 방법은 사용설명서에 안내되어 있습니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '오일 필터, 연료 필터 교체는 오일·연료 취급이 필요하므로 정비소 작업을 권장합니다. DPF는 재생 절차와 교체가 복잡합니다. 유압 필터 교체는 오염 관리가 까다롭습니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '에어필터를 에어건으로 불어서 재사용하면 된다고 생각하기 쉽지만, 미세 이물질은 제거되지 않습니다. 필터 교환을 미루는 경우가 있으나, 기계 고장 수리 비용이 훨씬 큽니다.',
      ),
    ],
    examples: ['에어필터 교체', '에어컨 필터 교체'],
    cautions: ['필터 교환 시 주변 이물질이 내부로 들어가지 않도록 주의하세요.'],
    relatedIds: ['ck-mp-001', 'ck-mp-008'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '필터는 기계 내부를 보호하는 핵심 소모품이며, 교환 주기를 반드시 지켜야 합니다.',
    order: 7,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-008',
    slug: 'oil',
    title: '오일',
    shortDescription: '엔진·변속기 등에서 윤활·냉각·세척·밀봉 역할을 하는 유체의 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '오일은 마찰면에 유막을 형성하여 마모를 줄이는 윤활이 주 기능입니다. 동시에 열을 흡수하여 냉각하고, 이물질을 필터로 운반합니다. 피스톤과 실린더 사이의 기밀 유지(밀봉) 역할도 합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '오일이 열화되면 점도가 변하고 윤활 성능이 저하됩니다. 교환을 미루면 슬러지가 쌓여 오일 통로가 막힙니다. 최악의 경우 엔진이 소착되어 전면 교체가 필요합니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '제조사가 지정한 오일 규격(점도, 등급)을 사용해야 합니다. 교환 주기는 주행 거리와 기간 중 먼저 도래하는 것을 따릅니다. 오일량은 너무 적어도, 너무 많아도 문제가 됩니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '레벨 게이지로 양을 확인하고, 딥스틱에 묻은 오일의 색상과 질감을 봅니다. 맑은 호박색이 정상이며, 검게 변하면 교환 시기입니다. 우유색이면 냉각수 혼입이 의심됩니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '엔진 오일 레벨 확인과 보충은 누구나 할 수 있습니다. 규격에 맞는 오일을 사용해야 합니다. 오일 교환은 도구가 있으면 가능하지만 폐유 처리가 필요합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '변속기 오일, 디퍼렌셜 오일, 파워스티어링 오일 교환은 전문 장비가 필요합니다. 오일 분석을 통한 기계 상태 진단은 전문 영역입니다. 터보차저 오일 관리도 전문가에게 맡기세요.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '비싼 오일을 쓰면 교환 주기를 늘려도 된다는 것은 오해이며, 오일은 열화되므로 주기를 지켜야 합니다. 합성유가 모든 차량에 좋다고 단정할 수 없으며, 제조사 권장 규격을 따르세요.',
      ),
    ],
    examples: ['엔진 오일 레벨 확인', '정기 오일 교환'],
    cautions: ['오일 규격과 교환 주기는 제조사 지정을 따르세요.'],
    relatedIds: ['ck-mp-002', 'ck-mp-007'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '오일은 기계의 혈액과 같으며, 적정 규격과 교환 주기 준수가 핵심입니다.',
    order: 8,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-009',
    slug: 'coolant',
    title: '냉각수',
    shortDescription: '엔진과 배터리의 온도를 조절하고 동결·부식을 방지하는 냉각 유체의 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '냉각수는 엔진이나 배터리에서 발생하는 열을 라디에이터로 운반합니다. 부동액 성분이 겨울철 동결을 방지합니다. 방청 첨가제가 냉각 계통 내부의 부식을 억제합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '냉각수 부족은 엔진 과열과 헤드 가스켓 손상으로 이어집니다. 부동액 농도가 낮으면 겨울에 냉각수가 얼어 라디에이터와 엔진 블록이 파열됩니다. 방청제가 열화되면 내부에 녹이 쌓여 순환이 나빠집니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '제조사 권장 부동액을 정제수와 적정 비율(보통 50:50)로 혼합합니다. 색상이 다른 냉각수를 혼합하면 슬러지가 생길 수 있습니다. 교환 주기는 보통 2~4년 또는 4~8만km입니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '보조 탱크의 수위를 MIN-MAX 표시 사이에서 확인합니다. 냉각수 색이 원래와 다르거나 탁하면 교환이 필요합니다. 호스 연결부에 백색 결정이 보이면 누수의 흔적입니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '보조 탱크 수위 확인과 보충(엔진 냉간 시)은 직접 할 수 있습니다. 제조사 권장 부동액을 사용하세요. 뜨거울 때 라디에이터 캡을 열면 고온 증기에 화상을 입습니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '냉각 계통 전체 세척과 냉각수 교환은 전문가에게 맡기세요. 서모스탯, 워터 펌프, 라디에이터 교체는 전문 정비가 필요합니다. 전기차 배터리 냉각 시스템은 고전압 관련이므로 자격자만 작업합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '수돗물만 넣어도 된다고 생각하기 쉽지만, 부동액 없이는 동결 방지와 방청 기능이 없습니다. 냉각수는 줄어들지 않는다는 것도 오해이며, 미세 증발과 누수로 서서히 감소합니다.',
      ),
    ],
    examples: ['보조 탱크 냉각수 수위 확인', '동절기 부동액 농도 점검'],
    cautions: ['뜨거운 엔진의 라디에이터 캡을 열면 화상을 입습니다.'],
    relatedIds: ['ck-mp-003', 'ck-mp-018'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '냉각수는 온도 조절, 동결 방지, 방청을 담당하며 적정 수위와 농도 유지가 중요합니다.',
    order: 9,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-010',
    slug: 'brake-fluid',
    title: '브레이크액',
    shortDescription: '브레이크 페달의 힘을 유압으로 제동 장치에 전달하는 유체의 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '브레이크액은 비압축성 유체로, 페달 힘을 캘리퍼에 정확히 전달합니다. 높은 비등점을 가져 제동 열에 의한 기화를 방지합니다. 브레이크 시스템의 안전한 작동을 위해 핵심적인 유체입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '브레이크액은 수분을 흡수하여 비등점이 낮아집니다. 비등점이 낮아진 브레이크액은 강한 제동 시 기포(베이퍼 록)가 발생하여 브레이크가 먹히지 않습니다. 수분은 내부 부식도 촉진합니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '브레이크액은 보통 2년마다 교환을 권장합니다. DOT 등급을 제조사 지정에 맞춰 사용합니다. 다른 등급을 혼합하면 성능이 저하될 수 있습니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '마스터 실린더 리저버의 수위를 확인합니다. 수위가 MIN 이하이면 패드 마모 또는 누출이 의심됩니다. 색상이 맑은 노란색에서 짙은 갈색으로 변하면 교환 시기입니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '리저버 수위 확인은 직접 할 수 있습니다. 보충은 가능하지만, 지속적으로 줄어들면 누출 점검이 필요합니다. 브레이크액은 도장면을 손상시키므로 흘리지 않도록 주의합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '브레이크액 교환(에어 빼기 포함)은 전문 장비와 절차가 필요합니다. 브레이크 라인 누출 수리, 캘리퍼 오버홀은 전문 정비 영역입니다. ABS 유닛의 브레이크액 교환은 전용 스캔 도구가 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '브레이크액은 교환할 필요 없다고 생각하는 운전자가 많지만, 흡습 열화는 눈에 보이지 않게 진행됩니다. 페달이 정상이면 브레이크액도 괜찮다는 것은 오해이며, 정기 교환이 필수입니다.',
      ),
    ],
    examples: ['브레이크액 수위 확인', '2년 주기 브레이크액 교환'],
    cautions: ['브레이크액이 피부나 도장면에 닿지 않도록 주의하세요.'],
    relatedIds: ['ck-mp-011', 'ck-mp-008'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '브레이크액은 제동 안전의 핵심이며, 흡습 열화를 막기 위해 정기 교환이 필수입니다.',
    order: 10,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-011',
    slug: 'hydraulic-fluid',
    title: '유압유',
    shortDescription: '유압 시스템에서 동력을 전달하고 부품을 윤활·냉각하는 유체의 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '유압유는 유압 펌프의 압력을 실린더나 모터에 전달하여 큰 힘을 발생시킵니다. 동시에 유압 부품을 윤활하고 열을 방출합니다. 건설기계, 산업 장비, 차량의 파워스티어링 등에 광범위하게 사용됩니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '유압유가 오염되면 밸브와 펌프 내부에 마모가 가속됩니다. 수분이 혼입되면 부식과 캐비테이션이 발생합니다. 유압유 부족은 펌프 손상과 시스템 과열로 이어집니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '유압유의 청정도 관리가 가장 중요합니다. 제조사가 지정한 유압유 규격을 사용해야 합니다. 유압 호스 연결부를 깨끗이 닦은 후 작업하여 오염을 방지합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '유압유 탱크의 사이트 게이지로 유량을 확인합니다. 유압유 색이 탁하거나 거품이 있으면 오염이나 공기 혼입이 의심됩니다. 호스 연결부와 실린더 로드에서 누유가 없는지 확인합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '유압유 레벨 확인과 외부 누유 점검은 직접 할 수 있습니다. 그러나 유압 시스템은 높은 압력(수백 bar)으로 작동하므로 호스나 피팅을 함부로 만지면 안 됩니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '유압유 교환, 유압 필터 교체, 호스 교체는 전문가에게 맡기세요. 유압 시스템의 압력 측정과 조정은 전문 장비가 필요합니다. 고압 유압 라인 작업은 부상 위험이 매우 높습니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '유압유는 단순히 기름이므로 아무 오일이나 넣어도 된다는 것은 위험한 오해입니다. 고압 유압 누유는 눈에 보이지 않는 미세 분출로 피부를 관통할 수 있어 매우 위험합니다.',
      ),
    ],
    examples: ['유압유 레벨 확인', '유압 호스 누유 점검'],
    cautions: ['고압 유압 누유는 피부를 관통할 수 있습니다. 맨손으로 확인하지 마세요.'],
    relatedIds: ['ck-mp-008', 'ck-mp-018'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '유압유는 청정도 관리가 핵심이며, 고압 시스템이므로 안전에 각별히 주의해야 합니다.',
    order: 11,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-012',
    slug: 'grease',
    title: '그리스',
    shortDescription: '반고체 윤활제로, 오일이 흘러내리는 부위나 밀폐된 베어링에 사용하는 윤활 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '그리스는 반고체 상태이므로 오일처럼 흘러내리지 않아 수직·회전 부위에 적합합니다. 베어링, 조인트, 슬라이딩 면 등에 장시간 윤활 효과를 유지합니다. 방수와 방진 효과도 있어 외부 환경에 노출되는 부위에 유용합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '그리스가 부족하면 베어링이 마모되고 과열되어 고착됩니다. 건조한 조인트는 삐걱 소리와 함께 마모가 가속됩니다. 방진 효과가 사라져 이물질 침입이 빨라집니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '그리스는 종류(리튬, 몰리브덴, 실리콘 등)에 따라 용도가 다릅니다. 서로 다른 기유의 그리스를 혼합하면 경화되거나 연화될 수 있습니다. 그리스 니플이 있는 곳에 그리스 건으로 주입합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '그리스 색상이 검게 변하거나 금속 입자가 보이면 교환이 필요합니다. 베어링 부위에서 이상 소음이 나면 그리스 부족을 의심합니다. 그리스 니플에서 오래된 그리스가 밀려 나오면 교환이 잘 되고 있는 것입니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '도어 힌지, 잠금장치, 자전거 체인 등의 그리스 도포는 직접 할 수 있습니다. 그리스 건 사용법을 익히면 건설기계의 그리스 주입도 가능합니다. 그리스 종류를 혼합하지 않도록 주의하세요.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '휠 베어링, 등속 조인트(CV 조인트) 그리스 교환은 분해가 필요하므로 전문가에게 맡기세요. 자동 그리스 급유 시스템의 설정과 수리도 전문 영역입니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '그리스를 많이 넣을수록 좋다고 생각하기 쉽지만, 과다 주입은 씰을 밀어내고 베어링을 과열시킵니다. 모든 그리스가 같다는 것도 오해이며, 용도에 맞는 종류를 선택해야 합니다.',
      ),
    ],
    examples: ['그리스 니플에 그리스 건으로 주입', '도어 힌지 그리스 도포'],
    cautions: ['서로 다른 기유의 그리스를 혼합하지 마세요.'],
    relatedIds: ['ck-mp-002', 'ck-mp-017'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '그리스는 용도에 맞는 종류를 적정량 사용하는 것이 핵심입니다.',
    order: 12,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-013',
    slug: 'battery-care',
    title: '배터리 관리',
    shortDescription: '시동 배터리와 전기차 배터리의 상태를 유지하여 전원 공급과 수명을 확보하는 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '배터리는 시동, 전자 장비, 전기 모터 등에 전원을 공급합니다. 방전되면 시동이 걸리지 않거나 주행이 불가능합니다. 적정 충전 상태와 온도 관리가 배터리 수명을 좌우합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '장기간 미사용 시 자연 방전으로 배터리가 열화됩니다. 완전 방전 상태가 반복되면 배터리 수명이 급격히 단축됩니다. 단자 부식은 접촉 불량과 시동 불능을 유발합니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '배터리 단자를 깨끗이 유지하고 부식 방지제를 바릅니다. 장기 미사용 시 세류 충전기(트리클 차저)를 연결하세요. 전기차 배터리는 20~80% 충전 범위를 유지하는 것이 수명에 유리합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '단자에 흰색이나 푸른색 부식물이 있는지 확인합니다. 배터리 케이스가 부풀어 있으면 과충전이나 내부 이상입니다. 시동 배터리의 인디케이터 색상으로 충전 상태를 확인할 수 있습니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '단자 청소, 케이블 연결 상태 확인은 직접 할 수 있습니다. 점프 스타트도 올바른 순서를 지키면 가능합니다. 전기차 12V 보조 배터리 교체도 비교적 간단합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '전기차 고전압 배터리 관련 작업은 자격자만 해야 합니다. 배터리 건강 상태(SOH) 진단은 전문 장비가 필요합니다. 배터리 교체 시 전자 장비 초기화가 필요한 경우가 있습니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '배터리는 관리할 필요 없다고 생각하기 쉽지만, 특히 겨울철에 성능이 크게 떨어집니다. 전기차 배터리를 항상 100%로 충전하는 것이 좋다는 것도 오해이며, 오히려 수명을 단축시킵니다.',
      ),
    ],
    examples: ['배터리 단자 부식 제거', '전기차 배터리 20~80% 관리'],
    cautions: ['배터리 취급 시 화기를 멀리하세요. 수소 가스가 발생할 수 있습니다.'],
    relatedIds: ['ck-mp-019', 'ck-mp-021'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '배터리는 적정 충전 상태와 단자 청결 유지가 수명과 안정성의 핵심입니다.',
    order: 13,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-014',
    slug: 'tire-care',
    title: '타이어 관리',
    shortDescription: '공기압, 마모, 손상 상태를 관리하여 접지력과 주행 안전을 확보하는 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '타이어는 차량과 노면의 유일한 접점이며, 접지력이 제동·조향·가속 성능을 좌우합니다. 공기압 부족은 연비 악화, 편마모, 파열 위험을 높입니다. 적정 트레드 깊이 유지가 빗길 안전의 핵심입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '마모된 타이어는 빗길에서 수막 현상(하이드로플레이닝)이 발생합니다. 공기압 부족 상태로 고속 주행하면 타이어가 파열할 수 있습니다. 편마모는 조향 불안정과 소음의 원인이 됩니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '공기압은 차량 도어 안쪽이나 연료 주입구 뚜껑에 표시된 규정값을 따릅니다. 트레드 깊이가 1.6mm(마모 한계 표시) 이하이면 교체해야 합니다. 정기적인 타이어 로테이션으로 균일한 마모를 유도합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '타이어 측면의 균열, 부풀음, 이물질 박힘을 확인합니다. 마모 인디케이터(트레드 사이의 돌출부)가 노출되면 교체 시기입니다. 편마모 패턴으로 공기압이나 얼라인먼트 이상을 판단합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '공기압 확인·보충, 육안 점검, 타이어 로테이션은 직접 할 수 있습니다. 스페어 타이어 상태도 정기적으로 확인하세요. 타이어 연식(DOT 코드)을 확인하여 제조 후 5~6년이 지나면 교체를 고려합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '타이어 교체, 휠 밸런싱, 얼라인먼트 조정은 전문 장비가 필요합니다. 런플랫 타이어나 대형 차량 타이어 작업은 전문 정비소에서 해야 합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '타이어 트레드가 남아 있으면 안전하다고 생각하기 쉽지만, 노화된 고무는 접지력이 크게 떨어집니다. 4계절 타이어가 겨울용 타이어를 완전히 대체할 수 있다는 것도 오해입니다.',
      ),
    ],
    examples: ['월 1회 공기압 확인', '1만km마다 타이어 로테이션'],
    cautions: ['타이어 측면 부풀음(블리스터)이 있으면 즉시 교체하세요. 파열 위험이 있습니다.'],
    relatedIds: ['ck-mp-005', 'ck-mp-022'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '타이어는 유일한 노면 접점이므로 공기압과 마모 상태 관리가 주행 안전의 기본입니다.',
    order: 14,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-015',
    slug: 'belt-care',
    title: '벨트 관리',
    shortDescription: '엔진 보조 기기를 구동하는 벨트의 상태와 장력을 관리하는 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '벨트는 엔진의 회전력을 발전기, 에어컨 컴프레서, 워터 펌프 등에 전달합니다. 벨트가 끊어지면 발전, 냉각, 에어컨 등이 동시에 멈춥니다. 타이밍 벨트 파단은 엔진 내부 부품 충돌로 이어질 수 있습니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '벨트 표면의 균열이 심해지면 주행 중 갑자기 끊어집니다. 보조 벨트가 끊어지면 배터리 방전과 엔진 과열이 동시에 발생합니다. 타이밍 벨트 파단은 밸브와 피스톤 충돌로 엔진 전손을 초래합니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '벨트 표면의 균열, 마모, 광택을 정기적으로 확인합니다. 교환 주기는 제조사 매뉴얼을 따르되, 상태에 따라 조기 교환이 필요합니다. 타이밍 벨트는 보통 8~10만km 또는 5~7년 주기로 교환합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '벨트 표면에 갈라짐, 조각남, 닳음이 있는지 확인합니다. 벨트 뒷면이 매끄럽게 광택이 나면 슬립이 발생하고 있는 것입니다. 벨트 가장자리가 닳아 있으면 정렬 불량을 의심합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '보조 벨트의 육안 점검은 직접 할 수 있습니다. 장력 확인(손가락으로 눌러보기)도 가능합니다. 그러나 벨트 교체는 텐셔너 구조에 따라 난이도가 다릅니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '타이밍 벨트·체인 교환은 반드시 전문가에게 맡기세요. 워터 펌프, 텐셔너, 아이들러 풀리도 함께 교환하는 것이 일반적입니다. 멀티리브 벨트 교환도 장력 조절이 까다로운 경우 전문 작업이 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '벨트 소리가 나면 벨트 드레싱을 뿌리면 된다고 생각하기 쉽지만, 일시적 해결일 뿐 근본 원인을 찾아야 합니다. 타이밍 체인은 교환이 필요 없다는 것도 완전한 사실은 아닙니다.',
      ),
    ],
    examples: ['보조 벨트 균열 확인', '타이밍 벨트 주기적 교환'],
    cautions: ['엔진 가동 중 벨트에 절대 손을 대지 마세요. 끼임 사고 위험이 있습니다.'],
    relatedIds: ['ck-mp-006', 'ck-mp-016'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '벨트는 갑작스런 파단 시 큰 피해를 초래하므로 상태 점검과 주기적 교환이 중요합니다.',
    order: 15,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-016',
    slug: 'chain-care',
    title: '체인 관리',
    shortDescription: '동력 전달 체인의 윤활, 장력, 마모 상태를 관리하여 안전한 동력 전달을 유지합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '체인은 스프로킷 사이에서 정확한 동력을 전달하는 핵심 부품입니다. 적절한 윤활과 장력이 없으면 마모가 빨라지고 소음이 증가합니다. 체인이 끊어지면 동력이 즉시 상실되어 사고 위험이 있습니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '윤활 부족은 체인 핀과 부시의 마모를 가속시킵니다. 늘어난 체인은 스프로킷 치형을 손상시켜 함께 교체해야 합니다. 이물질이 쌓인 체인은 마모와 부식이 동시에 진행됩니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '체인 윤활은 정기적으로 수행하되, 과도한 윤활유는 먼지를 끌어들입니다. 장력은 규정 처짐량으로 유지합니다. 체인과 스프로킷은 마모 상태에 따라 함께 교환하는 것이 좋습니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '체인의 늘어남은 정해진 핀 수 사이의 길이를 측정하여 판단합니다. 스프로킷 이빨이 날카롭게 뾰족해지면 마모된 것입니다. 체인에 녹이나 건조한 부분이 보이면 윤활이 필요합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '자전거 체인의 청소와 윤활은 직접 할 수 있습니다. 소형 기계의 체인 장력 조절도 비교적 간단합니다. 체인 윤활제는 용도에 맞는 전용 제품을 사용하세요.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '엔진 타이밍 체인 교체는 엔진 분해가 필요하므로 전문가 영역입니다. 대형 산업 기계의 체인 교체는 안전 장비와 전문 지식이 필요합니다. 체인 텐셔너와 가이드 교체도 전문 작업입니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '체인은 영구적이라고 생각하기 쉽지만, 마모에 의해 늘어나며 교환이 필요합니다. 체인만 교환하면 된다고 생각하지만, 마모된 스프로킷과 함께 교환해야 새 체인의 수명이 보장됩니다.',
      ),
    ],
    examples: ['자전거 체인 세척과 윤활', '체인 늘어남 측정'],
    cautions: ['가동 중인 체인에 손을 대면 끼임 사고 위험이 매우 높습니다.'],
    relatedIds: ['ck-mp-006', 'ck-mp-015'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '체인은 윤활, 장력, 마모를 함께 관리해야 하며 스프로킷과 동시 교환이 원칙입니다.',
    order: 16,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-017',
    slug: 'bearing-care',
    title: '베어링 관리',
    shortDescription: '회전축의 마찰을 줄이는 베어링의 윤활과 상태를 관리하여 기계 수명을 연장합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '베어링은 회전축을 지지하면서 마찰을 줄이는 핵심 부품입니다. 모든 회전 기계에 사용되며, 베어링 고장은 기계 전체의 정지를 의미합니다. 적절한 윤활과 하중 관리가 베어링 수명을 좌우합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '윤활 부족은 베어링 과열과 소착(고착)을 일으킵니다. 이물질 침입은 볼이나 롤러 표면을 손상시켜 진동과 소음을 유발합니다. 손상된 베어링은 축과 하우징까지 손상시켜 수리 범위가 커집니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '베어링 윤활은 적정량을 지켜야 합니다. 과다 윤활은 내부 마찰열을 높여 오히려 해롭습니다. 이상 소음(우르르, 끼끽)이 발생하면 즉시 점검해야 합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '베어링 부위의 이상 발열, 진동, 소음이 주요 징후입니다. 그리스 누출이나 변색도 이상 신호입니다. 축을 손으로 돌려 걸림이나 덜컹거림이 느껴지면 베어링 손상입니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '이상 소음과 진동 감지는 운전자나 작업자가 할 수 있습니다. 외부에서 접근 가능한 그리스 니플에 그리스를 주입하는 것은 직접 가능합니다. 그러나 베어링 교체는 전문 작업입니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '베어링 교체는 프레스, 히터 등 전용 공구가 필요합니다. 휠 베어링, 변속기 베어링 교체는 분해 범위가 크므로 전문 정비소에서 해야 합니다. 베어링 진동 분석을 통한 예방 정비는 전문 영역입니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '밀폐형 베어링은 영구적이라 관리가 필요 없다고 생각하기 쉽지만, 밀폐형도 수명이 있습니다. 소음이 나야 교체한다고 생각하면 이미 주변 부품까지 손상된 상태일 수 있습니다.',
      ),
    ],
    examples: ['휠 베어링 이상 소음 감지', '그리스 니플에 그리스 주입'],
    cautions: ['베어링 이상 소음을 무시하면 축 파손까지 이어질 수 있습니다.'],
    relatedIds: ['ck-mp-012', 'ck-mp-002'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '베어링은 모든 회전 기계의 핵심이며, 이상 징후 조기 발견이 고장을 예방합니다.',
    order: 17,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-018',
    slug: 'hose-care',
    title: '호스 관리',
    shortDescription: '유체를 이송하는 고무·금속 호스의 노화와 누출을 관리하여 시스템 안전을 유지합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '호스는 냉각수, 오일, 연료, 브레이크액, 유압유 등을 이송하는 유연한 배관입니다. 고무 호스는 시간이 지나면 경화·균열되어 누출이 발생합니다. 호스 파열은 유체 손실과 화재, 제동 불량 등 심각한 문제를 초래합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '냉각수 호스가 터지면 엔진이 과열되어 주행 중 멈출 수 있습니다. 브레이크 호스 누출은 제동력 상실로 이어집니다. 연료 호스 누출은 화재의 직접적 원인이 됩니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '호스의 외관(균열, 부풀음, 경화)을 정기적으로 점검합니다. 클램프 조임 상태도 함께 확인합니다. 호스의 수명은 보통 5~10년이며, 상태에 따라 조기 교환이 필요합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '호스 표면의 균열, 부풀음, 유체 얼룩을 확인합니다. 호스를 손으로 눌러 딱딱하게 경화되었거나 물렁물렁하면 교환 시기입니다. 클램프 주변에 유체 자국이 있으면 누출이 의심됩니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '호스 외관 점검과 클램프 조임 확인은 직접 할 수 있습니다. 냉각수 호스 보조 클램프 조이기 정도는 가능합니다. 그러나 호스 교체 시 유체 취급과 에어 빼기가 필요할 수 있습니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '브레이크 호스, 파워스티어링 호스, 유압 호스 교체는 전문 정비가 필요합니다. 연료 호스 교체는 화재 위험이 있으므로 전문가에게 맡기세요. 고압 유압 호스는 규격품을 사용해야 합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '호스는 고무라서 유연하니까 안전하다고 생각하기 쉽지만, 노화된 고무는 갑자기 파열됩니다. 테이프나 접착제로 임시 수리한 호스를 장기간 사용하는 것은 매우 위험합니다.',
      ),
    ],
    examples: ['냉각수 호스 외관 점검', '클램프 조임 상태 확인'],
    cautions: ['호스가 부풀거나 균열이 보이면 즉시 교체하세요.'],
    relatedIds: ['ck-mp-009', 'ck-mp-011'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '호스는 노화에 의해 갑자기 파열될 수 있으므로 정기적인 외관 점검이 중요합니다.',
    order: 18,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-019',
    slug: 'wiring-care',
    title: '배선 관리',
    shortDescription: '전기 배선의 피복 상태와 연결부를 관리하여 합선, 단선, 화재를 예방합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '전기 배선은 차량과 기계의 모든 전자 장비에 전력과 신호를 전달합니다. 피복 손상은 합선(단락)으로 이어져 화재 원인이 됩니다. 커넥터 접촉 불량은 간헐적 오작동의 주요 원인입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '피복이 벗겨진 배선은 합선되어 퓨즈가 끊어지거나 화재가 발생합니다. 커넥터 부식은 전자 장비의 오작동을 유발합니다. 쥐 등 설치류가 배선 피복을 갉아먹어 단선되는 경우도 있습니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '배선이 고온부나 움직이는 부품에 접촉하지 않도록 고정합니다. 커넥터는 먼지와 수분이 들어가지 않도록 관리합니다. 전기 작업 시 반드시 배터리를 분리한 후 진행합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '배선 피복의 갈라짐, 녹음, 마모를 확인합니다. 커넥터의 부식(녹색 산화물)과 느슨함을 점검합니다. 배선이 날카로운 모서리에 닿아 마모되는 곳이 없는지 확인합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '배선 외관 점검과 커넥터 청소는 직접 할 수 있습니다. 퓨즈 교체도 규격에 맞는 퓨즈를 사용하면 간단합니다. 그러나 배선 수리나 추가 배선 작업은 전문 지식이 필요합니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '배선 수리, 하네스 교체, 전장 진단은 전문 장비와 배선도가 필요합니다. 에어백, ABS 등 안전 관련 배선 작업은 반드시 전문가가 해야 합니다. 전기차 고전압 배선은 자격자만 취급합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '전기 테이프로 감으면 충분하다고 생각하기 쉽지만, 열과 진동에 의해 풀릴 수 있습니다. 퓨즈가 반복적으로 끊어질 때 더 큰 용량으로 교체하면 화재 위험이 급증합니다.',
      ),
    ],
    examples: ['배선 피복 상태 점검', '퓨즈 교체'],
    cautions: ['퓨즈 용량을 임의로 높이면 화재 위험이 있습니다.'],
    relatedIds: ['ck-mp-013', 'ck-mp-020'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '배선 관리는 합선에 의한 화재를 예방하는 중요한 안전 관리 영역입니다.',
    order: 19,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-020',
    slug: 'corrosion-prevention',
    title: '부식 방지',
    shortDescription: '금속 부품의 산화와 부식을 방지하여 구조 강도와 기능을 유지하는 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '금속은 수분, 산소, 염분에 노출되면 산화(녹)가 진행됩니다. 부식은 금속의 강도를 떨어뜨려 구조적 안전성을 위협합니다. 해안가, 제설제가 뿌려진 도로 등은 부식이 가속되는 환경입니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '차체 하부 부식은 프레임 강도를 약화시켜 충돌 시 보호 능력이 떨어집니다. 브레이크 라인 부식은 누출과 제동 불능으로 이어집니다. 배터리 단자 부식은 시동 불량의 흔한 원인입니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '세차와 하부 세척으로 염분과 이물질을 제거합니다. 도장 벗겨진 부분은 즉시 터치업 페인트로 보수합니다. 방청 코팅(언더코팅)으로 하부를 보호하는 것이 효과적입니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '차체 하부, 휠 아치, 도어 하단에 녹이 없는지 확인합니다. 배기관의 부식 정도를 봅니다. 볼트 머리에 녹이 피면 체결력이 약해질 수 있습니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '정기 세차, 하부 세척, 터치업 페인트 보수는 직접 할 수 있습니다. 배터리 단자 부식 제거도 간단합니다. 방청 스프레이를 볼트류에 뿌려 보호할 수 있습니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '차체 하부 방청 코팅은 전문 시공이 권장됩니다. 심한 부식 부위의 판금 수리와 재도장은 전문 정비소에서 해야 합니다. 구조 부재의 부식은 안전 검사가 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '스테인리스나 알루미늄은 녹슬지 않는다고 생각하기 쉽지만, 조건에 따라 부식됩니다. 새 차는 부식 걱정이 없다는 것도 오해이며, 초기부터 관리해야 오래 유지됩니다.',
      ),
    ],
    examples: ['겨울철 하부 세척', '도장 벗겨진 곳 터치업'],
    cautions: ['해안가나 제설제 도로 주행 후에는 반드시 하부 세척하세요.'],
    relatedIds: ['ck-mp-001', 'ck-mp-022'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '부식은 눈에 보이지 않게 진행되므로 예방적 관리가 구조 안전의 핵심입니다.',
    order: 20,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-021',
    slug: 'long-term-storage',
    title: '장기 보관',
    shortDescription: '차량이나 기계를 오래 사용하지 않을 때 상태를 유지하기 위한 보관 관리 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '장기간 사용하지 않는 기계도 자연 열화가 진행됩니다. 배터리 방전, 타이어 변형, 오일 열화, 고무 부품 경화 등이 발생합니다. 적절한 보관 조치 없이 방치하면 재가동 시 고장 위험이 높아집니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '배터리가 완전 방전되어 교체가 필요해집니다. 타이어가 한 곳에 하중을 받아 평탄점(플랫 스폿)이 생깁니다. 연료가 산화되어 연료 계통에 찌꺼기가 쌓입니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '배터리는 세류 충전기를 연결하거나 단자를 분리합니다. 타이어 공기압을 규정보다 약간 높게 유지하거나, 잭으로 들어 하중을 제거합니다. 연료 탱크를 가득 채워 내부 결로를 방지하고, 연료 안정제를 첨가합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '보관 중 주기적으로 누유, 타이어 공기압, 배터리 상태를 확인합니다. 차량 커버가 벗겨지거나 습기가 차 있지 않은지 봅니다. 설치류 침입 흔적(배설물, 갉은 자국)이 없는지 확인합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '배터리 관리, 타이어 공기압 확인, 세차 후 커버 씌우기 등은 직접 할 수 있습니다. 월 1회 정도 시동을 걸어 유체를 순환시키는 것도 도움이 됩니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '장기 보관 후 재가동 시 오일, 냉각수, 브레이크액 상태 점검은 전문가에게 맡기는 것이 안전합니다. 연료 계통 세척이 필요할 수도 있습니다. 고전압 배터리 장기 보관은 전문 관리가 필요합니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '차고에 넣어두면 안전하다고 생각하기 쉽지만, 밀폐된 환경은 습기 축적과 곰팡이의 원인이 됩니다. 엔진을 안 쓰면 수명이 늘어난다는 것도 오해이며, 장기 미사용은 오히려 해롭습니다.',
      ),
    ],
    examples: ['겨울 동안 오토바이 보관', '해외 출장 중 차량 보관'],
    cautions: ['장기 보관 후 재가동 시 바로 고속 주행하지 말고 충분히 예열하세요.'],
    relatedIds: ['ck-mp-013', 'ck-mp-022'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '장기 보관 시 배터리, 타이어, 연료, 습기 관리가 재가동 성공의 핵심입니다.',
    order: 21,
  ),
  CommonKnowledgeEntry(
    id: 'ck-mp-022',
    slug: 'seasonal-care',
    title: '계절 관리',
    shortDescription: '여름 고온과 겨울 저온 등 계절 변화에 따라 차량과 기계를 관리하는 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.principle,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '왜 필요한가',
        body:
            '기온 변화는 배터리 성능, 유체 점도, 타이어 공기압, 고무 부품 상태에 직접 영향을 줍니다. 여름 고온은 과열과 에어컨 부하를 높이고, 겨울 저온은 시동성과 접지력을 떨어뜨립니다. 계절 전환기에 선제적 점검이 사고와 고장을 예방합니다.',
      ),
      ContentSection(
        title: '방치하면',
        body:
            '겨울에 부동액 농도가 낮으면 냉각수가 얼어 엔진 블록이 파열됩니다. 여름에 에어컨 가스가 부족하면 컴프레서가 과부하로 손상됩니다. 겨울용 타이어를 장착하지 않으면 빙판에서 제동 거리가 크게 늘어납니다.',
      ),
      ContentSection(
        title: '공통 원칙',
        body:
            '계절 전환기(봄, 가을)에 냉각수, 오일, 타이어, 배터리, 와이퍼를 종합 점검합니다. 겨울에는 부동액 농도, 배터리 충전 상태, 겨울용 타이어를 확인합니다. 여름에는 에어컨 성능, 냉각 계통, 타이어 공기압을 확인합니다.',
      ),
      ContentSection(
        title: '눈으로 확인',
        body:
            '와이퍼 블레이드의 갈라짐을 확인합니다. 타이어 트레드 깊이와 공기압을 계절 변화에 맞춰 점검합니다. 에어컨 필터 상태와 냉각수 보조 탱크 수위를 확인합니다.',
      ),
      ContentSection(
        title: '안전 범위',
        body:
            '와이퍼 교체, 워셔액 보충, 공기압 조정, 에어컨 필터 교체는 직접 할 수 있습니다. 겨울용/여름용 타이어 교체도 장비가 있으면 가능합니다. 부동액 농도는 비중계로 간단히 확인할 수 있습니다.',
      ),
      ContentSection(
        title: '전문가 영역',
        body:
            '에어컨 냉매 충전, 냉각 계통 정비, 히터 코어 점검은 전문 정비가 필요합니다. 겨울용 타이어 교체 시 휠 밸런싱과 얼라인먼트도 함께 점검하는 것이 좋습니다.',
      ),
      ContentSection(
        title: '흔한 오해',
        body:
            '4계절 타이어면 겨울에도 충분하다고 생각하기 쉽지만, 영하 7도 이하에서는 겨울용 타이어의 접지력이 훨씬 우수합니다. 여름에 에어컨을 켜면 연비가 크게 나빠진다고 꺼두는 것은 운전 집중력 저하로 더 위험합니다.',
      ),
    ],
    examples: ['환절기 종합 점검', '겨울용 타이어 교체'],
    cautions: ['겨울철 워셔액은 반드시 동절기용(-25도 이하)을 사용하세요.'],
    relatedIds: ['ck-mp-014', 'ck-mp-009'],
    sourceNote: _maintenanceSourceNote,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '계절 변화에 맞는 선제적 점검과 관리가 사고와 고장을 예방합니다.',
    order: 22,
  ),
];
