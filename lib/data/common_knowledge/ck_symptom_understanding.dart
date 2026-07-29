import 'models.dart';

final List<CommonKnowledgeEntry> ckSymptomUnderstandingEntries = [
  // ── 소리 (7) ──
  CommonKnowledgeEntry(
    id: 'ck-su-s01',
    slug: 'symptom-sound-squeal',
    title: '끼익 소리',
    shortDescription: '브레이크나 벨트 부근에서 나는 날카로운 끼익 소리의 가능 원인과 대처 방법을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 1,
    keyTakeaway:
        '끼익 소리는 브레이크 패드 마모, 벨트 슬립 등 다양한 원인이 있으므로 증상만으로 고장을 확정하지 말고 전문가 점검을 받으세요.',
    safetyWarning: '제동 중 끼익 소리가 지속되면 즉시 감속 후 안전한 곳에 정차하여 점검하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-s06', 'ck-su-m06'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '브레이크 패드가 마모 한계에 도달하면 마모 인디케이터가 디스크와 접촉하여 끼익 소리가 납니다. '
            '보조기기 구동 벨트(V벨트, 리브드벨트)가 느슨하거나 경화되면 시동 직후 끼익 소리가 발생할 수 있습니다. '
            '습기가 많은 날 아침에 일시적으로 소리가 나고 사라지는 경우도 있어, 반드시 지속 여부를 확인해야 합니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '끼익 소리와 함께 브레이크 경고등이 점등되면 즉시 정차해야 합니다. '
            '소리가 금속 긁히는 듯한 거친 소리로 바뀌면 패드가 완전히 마모된 상태일 수 있으므로 운행을 중단하세요. '
            '제동 시 핸들이 한쪽으로 쏠리면서 소리가 나면 캘리퍼 고착 등 심각한 문제일 수 있습니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '소리가 나는 시점(시동 직후, 제동 시, 가속 시)을 기록하면 원인 파악에 도움이 됩니다. '
            '외기 온도와 습도에 따라 소리가 변하는지도 관찰하세요. '
            '소리 발생 위치(앞바퀴, 뒷바퀴, 엔진룸)를 구분할 수 있다면 정비사에게 전달해 주세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '브레이크 패드 잔량 측정은 육안 확인만으로 정확하지 않아 전문 장비가 필요합니다. '
            '벨트 장력 조정이나 교체는 풀리 정렬 확인이 필요하므로 정비소에서 작업하는 것이 안전합니다. '
            '증상만으로 특정 부품 고장을 단정하지 말고 종합적인 점검을 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '자동차에서는 주로 브레이크와 벨트에서 끼익 소리가 나지만, 농기계에서는 PTO 클러치나 유압펌프 벨트에서도 발생합니다. '
            '산업기계의 컨베이어 벨트 슬립이나 베어링 초기 마모에서도 유사한 소리가 납니다. '
            '기계 종류에 따라 같은 소리라도 원인이 다를 수 있으므로 해당 기계 전문 정비사에게 점검을 의뢰하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-s02',
    slug: 'symptom-sound-rattle',
    title: '덜컹 소리',
    shortDescription: '주행 중 덜컹거리는 소리의 가능 원인과 주의사항을 정리합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 2,
    keyTakeaway:
        '덜컹 소리는 서스펜션, 배기관 행거, 차체 볼트 풀림 등 다양한 원인이 있으며 증상만으로 고장을 확정할 수 없습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m01', 'ck-su-s01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '서스펜션 부싱이나 볼조인트가 마모되면 노면 충격 시 덜컹 소리가 발생할 수 있습니다. '
            '배기관 마운트 고무가 열화되어 배기관이 차체에 닿으면 불규칙적인 소리가 납니다. '
            '하체 커버나 방열판 볼트가 풀려 진동 시 흔들리는 경우도 흔한 원인입니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '갑자기 큰 덜컹 소리와 함께 핸들이 떨리면 서스펜션 부품 파손 가능성이 있으므로 즉시 정차하세요. '
            '소리와 동시에 차체가 한쪽으로 기울어지는 느낌이 들면 스프링 파손을 의심할 수 있습니다. '
            '고속 주행 중 갑작스러운 덜컹 소리는 타이어 문제일 수 있으므로 감속 후 안전한 곳에 정차하세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '소리가 특정 속도에서만 나는지, 모든 노면에서 나는지 구분하세요. '
            '좌회전·우회전 시 소리 변화가 있는지 확인하면 좌우 부품 마모 차이를 파악할 수 있습니다. '
            '적재 상태에 따라 소리가 달라지는지도 관찰해 보세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '서스펜션 부품 점검은 리프트에 차량을 올려 하부를 직접 확인해야 정확합니다. '
            '볼조인트 유격 측정은 전용 공구가 필요하며 육안으로는 판단이 어렵습니다. '
            '소리의 원인을 스스로 판단하여 부품을 교체하기보다 정비사의 진단을 먼저 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터에서는 3점 링크 연결부나 작업기 연결 핀 마모 시 덜컹 소리가 흔합니다. '
            '산업기계에서는 체인 드라이브 장력 부족이나 커플링 마모에서 유사한 소리가 발생합니다. '
            '농기계의 경우 비포장 노면 주행이 많아 정상 소리와 이상 소리를 구분하는 경험이 중요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-s03',
    slug: 'symptom-sound-hum',
    title: '웅웅 소리',
    shortDescription: '저주파 웅웅거리는 소리의 가능 원인과 확인 방법을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 3,
    keyTakeaway:
        '웅웅 소리는 허브 베어링, 타이어 편마모, 변속기 등에서 발생할 수 있으며 정확한 원인은 전문 점검이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m01', 'ck-su-s04'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '휠 허브 베어링이 마모되면 속도에 비례하여 웅웅 소리가 커지는 특징이 있습니다. '
            '타이어가 편마모되면 특정 패턴으로 소음이 발생하며 타이어 종류에 따라 소리가 다릅니다. '
            '변속기 내부 베어링 마모도 비슷한 소리를 낼 수 있어 위치 특정이 중요합니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '웅웅 소리가 갑자기 커지면서 핸들에 진동이 전해지면 허브 베어링 파손 직전일 수 있으므로 즉시 정차하세요. '
            '소리와 함께 이상한 냄새(과열)가 나면 베어링 고착 가능성이 있습니다. '
            '소리가 갑자기 사라졌다 다시 나타나는 패턴도 위험 신호일 수 있습니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '차선 변경이나 커브 시 소리가 변하면 좌우 베어링 중 어느 쪽에 문제가 있는지 추정할 수 있습니다. '
            '속도가 올라갈수록 소리가 커지는지, 특정 속도에서만 나는지 확인하세요. '
            '타이어 위치 교환 후 소리 변화가 있는지도 유용한 판단 근거입니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '허브 베어링 유격 점검은 차량을 들어 올린 상태에서 바퀴를 흔들어 확인해야 합니다. '
            '전자식 청진기를 사용하면 소리 발생 위치를 더 정확하게 특정할 수 있습니다. '
            '증상만으로 베어링 교체를 결정하면 불필요한 비용이 발생할 수 있으니 반드시 진단을 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터나 콤바인에서는 PTO축 베어링이나 미션 베어링에서 웅웅 소리가 발생할 수 있습니다. '
            '산업기계의 감속기 내부 베어링 마모 시에도 유사한 저주파 소음이 나타납니다. '
            '대형 기계일수록 정상 운전 소음이 크므로, 평소 소리를 기억해 두는 것이 이상 감지에 중요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-s04',
    slug: 'symptom-sound-vibrating-buzz',
    title: '달달 소리',
    shortDescription: '엔진이나 구동계에서 발생하는 달달거리는 떨림 소리의 원인과 대처를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 4,
    keyTakeaway: '달달 소리는 엔진 마운트, 배기관, 차체 패널 공진 등 여러 원인이 있으므로 전문가 진단이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m01', 'ck-su-s03'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '엔진 마운트 고무가 경화되면 엔진 진동이 차체로 전달되어 달달 소리가 납니다. '
            '배기관 방열판이 느슨해지면 특정 RPM에서 공진하여 달달거리는 소리가 발생합니다. '
            '디젤 엔진의 경우 인젝터 노킹이나 글로 플러그 불량에서도 유사한 소리가 날 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '달달 소리와 함께 엔진 체크 경고등이 들어오면 즉시 점검이 필요합니다. '
            '출력이 급격히 떨어지면서 소리가 심해지면 엔진 내부 문제일 수 있으므로 운행을 중단하세요. '
            '오일 경고등과 동시에 달달 소리가 나면 윤활 부족에 의한 손상 가능성이 있어 즉시 정차하세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '공회전 시와 주행 시 소리 차이를 비교하면 원인을 좁히는 데 도움이 됩니다. '
            '에어컨 작동 여부에 따라 소리가 변하는지도 확인해 보세요. '
            '냉간 시에만 나고 엔진이 따뜻해지면 사라지는 소리인지 기록해 두세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '엔진 마운트 상태 점검은 리프트에서 엔진을 들어 올리며 확인하는 작업이 필요합니다. '
            '인젝터 밸런스 테스트는 전용 진단기가 필요한 전문 작업입니다. '
            '소리 원인을 임의로 판단하여 비싼 부품을 교체하는 실수를 피하려면 전문가 진단이 필수입니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '경운기나 관리기에서 달달 소리가 나면 엔진 노킹이나 연료 품질 문제를 먼저 의심합니다. '
            '산업기계에서는 모터 베어링 초기 손상이나 팬 불균형에서 유사한 소리가 발생합니다. '
            '농기계는 연료 필터 막힘으로 연료 공급이 불균일해져 달달 소리가 나는 경우가 많습니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-s05',
    slug: 'symptom-sound-clicking',
    title: '딱딱 소리',
    shortDescription: '회전 부위나 관절에서 나는 딱딱거리는 소리의 가능 원인을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 5,
    keyTakeaway: '딱딱 소리는 CV조인트, 릴레이 작동, 밸브 간극 등 다양한 원인이 있어 전문가 점검이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-s01', 'ck-su-m07'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '전륜구동 차량에서 회전 시 딱딱 소리가 나면 등속조인트(CV조인트) 부트 파손으로 그리스가 유출된 경우가 많습니다. '
            '시동 시 딱딱 소리만 나고 시동이 걸리지 않으면 배터리 방전으로 스타터 릴레이만 작동하는 것일 수 있습니다. '
            '엔진에서 규칙적인 딱딱 소리는 밸브 간극(태핏) 조정이 필요한 신호일 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '주행 중 딱딱 소리가 갑자기 심해지면서 구동력이 떨어지면 드라이브샤프트 관련 문제이므로 정차하세요. '
            '엔진에서 금속성 딱딱 소리가 빠르게 나면 심각한 내부 손상의 전조일 수 있습니다. '
            '조향 시 딱딱 소리와 함께 핸들 무게감이 변하면 조향 계통 점검이 시급합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '소리가 핸들을 꺾을 때만 나는지, 직진에서도 나는지 구분하세요. '
            '엔진 RPM에 비례하여 빨라지는지, 차속에 비례하는지 확인하면 원인을 좁힐 수 있습니다. '
            '좌회전과 우회전에서 소리 차이가 있는지도 중요한 정보입니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            'CV조인트 부트 점검은 리프트에서 바퀴를 들고 육안으로 확인할 수 있지만, 내부 마모 정도는 분해해 봐야 합니다. '
            '밸브 간극 조정은 엔진 종류에 따라 방법이 다르므로 해당 차종 경험이 있는 정비사가 해야 합니다. '
            '증상만으로 CV조인트 전체 교체를 결정하면 과잉 정비가 될 수 있으니 정확한 진단을 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터에서는 유니버설 조인트(U조인트) 마모 시 PTO 작동 중 딱딱 소리가 발생합니다. '
            '산업용 로봇이나 CNC에서 딱딱 소리가 나면 리니어 가이드나 볼스크류 문제를 의심합니다. '
            '농기계 엔진은 밸브 간극 수동 조정이 필요한 기종이 많아 정기 점검이 중요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-s06',
    slug: 'symptom-sound-metallic',
    title: '쇳소리',
    shortDescription: '금속 마찰이나 충돌로 발생하는 쇳소리의 가능 원인과 위험성을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 6,
    keyTakeaway: '쇳소리는 금속 부품 간 직접 접촉을 의미하는 경우가 많아 빠른 점검이 필요합니다.',
    safetyWarning: '날카로운 쇳소리와 함께 불꽃이나 연기가 보이면 즉시 정차하고 차에서 내리세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-s01', 'ck-su-n01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '브레이크 패드가 완전히 마모되어 금속 백플레이트가 디스크와 직접 접촉하면 거친 쇳소리가 납니다. '
            '배기관이 부식되어 차체와 닿거나 방열판이 느슨해져 접촉하는 경우에도 발생합니다. '
            '엔진 내부 타이밍 체인이 늘어나면 체인 가이드와의 접촉으로 쇳소리가 날 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '급격한 쇳소리와 함께 제동력이 감소하면 브레이크 디스크 손상이므로 즉시 정차하세요. '
            '엔진에서 큰 쇳소리가 한 번 나고 이후 이상 진동이 생기면 내부 파손 가능성이 높습니다. '
            '주행 중 하체에서 무언가 끌리는 쇳소리가 나면 부품 탈락 위험이 있으니 안전한 곳에 멈추세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '소리가 특정 페달 조작(브레이크, 클러치) 시에만 나는지 확인하세요. '
            '차량 하부에서 나는지, 엔진룸에서 나는지 위치를 구분하면 정비사에게 큰 도움이 됩니다. '
            '주차 후 바닥에 금속 가루나 부스러기가 있는지도 확인해 보세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '타이밍 체인 상태 점검은 엔진 커버를 분리해야 하는 전문 작업입니다. '
            '브레이크 디스크 두께 측정은 마이크로미터가 필요하며 기준값 이하이면 교체해야 합니다. '
            '쇳소리의 정확한 원인을 찾으려면 정비사가 직접 소리를 확인하는 것이 가장 효과적입니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '콤바인이나 예초기에서 쇳소리가 나면 절단 날이나 체인에 이물질이 끼었을 수 있습니다. '
            '산업기계의 기어박스에서 쇳소리가 나면 기어 이 마모나 윤활유 부족을 의심합니다. '
            '농기계는 흙과 돌 등 이물질 유입이 잦으므로 작업 후 청소와 점검이 중요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-s07',
    slug: 'symptom-sound-hissing',
    title: '바람 빠지는 소리',
    shortDescription: '쉬쉬 하는 바람 빠지는 듯한 소리의 가능 원인과 점검 방법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 7,
    keyTakeaway: '바람 빠지는 소리는 진공 호스 누설, 냉각수 누출, 타이어 펑크 등의 신호이며 정확한 진단이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m05', 'ck-su-n01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '엔진 진공 호스에 균열이 생기면 공기가 새면서 쉬쉬 소리가 발생합니다. '
            '냉각수가 뜨거운 엔진 부품 위로 누출되면 증발하면서 쉬쉬 소리를 냅니다. '
            '에어컨 냉매 배관 연결부에서 미세 누출이 있을 때도 유사한 소리가 들릴 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '라디에이터 캡 근처에서 강한 쉬쉬 소리와 함께 증기가 나오면 과열 상태이므로 즉시 정차하세요. '
            '브레이크 부스터 호스 누출 시 제동력이 감소할 수 있어 위험합니다. '
            '터보차저 배관에서 쉬쉬 소리가 나면 부스트 누출로 출력이 저하되므로 점검이 필요합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '시동을 끈 직후에도 소리가 나는지 확인하세요(냉각수 증발은 시동 후에도 잠시 계속됩니다). '
            '보닛을 열고 소리 발생 위치를 대략적으로 파악해 보세요. '
            '바닥에 액체 흔적이 있는지 확인하면 누출 여부를 판단하는 데 도움이 됩니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '진공 호스 누설 탐지는 스모크 테스터를 사용하면 정확하게 찾을 수 있습니다. '
            '냉각수 누출 점검은 압력 테스터로 냉각 계통에 압력을 가해 누출 지점을 확인합니다. '
            '에어컨 냉매 누출은 전용 누출 탐지기나 UV 형광 검사가 필요합니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터의 유압 호스 연결부에서 쉬쉬 소리가 나면 고압 유압유 누출 가능성이 있어 손으로 만져서는 안 됩니다. '
            '공압 시스템을 사용하는 산업기계에서는 공압 배관 피팅 부위 누출이 흔한 원인입니다. '
            '유압유 누출은 고압으로 분사되어 피부를 관통할 수 있으므로 절대 손으로 확인하지 마세요.',
      ),
    ],
  ),

  // ── 냄새 (5) ──
  CommonKnowledgeEntry(
    id: 'ck-su-n01',
    slug: 'symptom-smell-burning',
    title: '타는 냄새',
    shortDescription: '차량이나 기계에서 나는 타는 냄새의 가능 원인과 즉시 대처 방법을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 8,
    keyTakeaway:
        '타는 냄새는 클러치 과열, 브레이크 끌림, 전선 피복 용해 등 긴급 상황의 신호일 수 있으므로 즉시 확인이 필요합니다.',
    safetyWarning: '타는 냄새와 함께 연기가 보이면 즉시 정차하고 시동을 끈 뒤 차량에서 벗어나세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n04', 'ck-su-m05'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '클러치를 반클러치 상태로 오래 사용하면 클러치 디스크 마찰재가 과열되어 타는 냄새가 납니다. '
            '주차 브레이크를 해제하지 않고 주행하면 브레이크 패드가 과열되어 냄새가 발생합니다. '
            '전기 배선 피복이 단락(쇼트)으로 녹으면 플라스틱 타는 듯한 특유의 냄새가 납니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '실내에서 전선 타는 냄새가 나면 화재 위험이 있으므로 즉시 정차하고 시동을 끄세요. '
            '보닛에서 연기와 함께 타는 냄새가 나면 차량에서 내려 안전 거리를 확보하세요. '
            '브레이크에서 타는 냄새가 나면 제동력이 급격히 저하될 수 있어 즉시 정차가 필요합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '냄새의 종류(고무, 플라스틱, 기름, 마찰재)를 구분하면 원인 추정에 도움이 됩니다. '
            '특정 조작(클러치, 브레이크, 에어컨) 후에 냄새가 나는지 확인하세요. '
            '주차 후 차량 아래에 기름 흔적이나 연기 잔여물이 있는지도 살펴보세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '전기 배선 문제는 단락 지점을 찾기 어려워 전문 전기 진단이 필요합니다. '
            '클러치 상태 점검은 변속기를 분리해야 하는 대규모 작업입니다. '
            '화재 위험이 있는 증상이므로 자가 수리보다 전문 정비를 강력히 권장합니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '경운기에서 타는 냄새가 나면 벨트 슬립이나 클러치 과열이 주요 원인입니다. '
            '산업기계에서는 모터 과부하로 인한 권선 과열이 타는 냄새의 흔한 원인입니다. '
            '모터 과열 시 즉시 전원을 차단하고 열 방출 후 원인을 파악해야 합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-n02',
    slug: 'symptom-smell-fuel',
    title: '연료 냄새',
    shortDescription: '가솔린이나 디젤 연료 냄새가 나는 경우의 원인과 위험성을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 9,
    keyTakeaway: '연료 냄새는 누유, 인젝터 불량, 연료 라인 손상 등을 의미하며 화재 위험이 있어 즉각 점검이 필요합니다.',
    safetyWarning: '연료 냄새가 강하게 나면 화기를 멀리하고 환기가 잘 되는 곳으로 이동하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n01', 'ck-su-n05'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '연료 호스나 연결부 열화로 연료가 미세하게 누출되면 냄새가 납니다. '
            '인젝터 오링이 경화되면 엔진룸에서 연료 냄새가 발생할 수 있습니다. '
            '연료탱크 캡이 제대로 닫히지 않아도 연료 증기가 새어 나와 냄새를 유발합니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '실내에서 강한 연료 냄새가 나면 창문을 열고 즉시 안전한 곳에 정차하세요. '
            '차량 아래에 연료가 떨어지고 있으면 화재 위험이 매우 높으므로 시동을 끄고 견인을 요청하세요. '
            '연료 냄새와 함께 엔진 부조가 발생하면 연료 계통 누출 가능성이 큽니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '냄새가 시동 직후에 나는지, 주행 중에 나는지 시점을 파악하세요. '
            '주차 후 바닥에 연료 흔적(색상, 냄새)이 있는지 확인하세요. '
            '연료 게이지가 평소보다 빨리 내려가는지도 누유의 간접 증거가 됩니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '연료 라인 누출 점검은 압력 시험과 육안 검사를 병행해야 합니다. '
            '인젝터 오링 교체는 연료 라인 탈거가 필요한 전문 작업입니다. '
            '연료 시스템은 화재 위험이 크므로 자가 정비는 절대 삼가세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '경운기나 관리기는 연료 라인이 외부에 노출된 경우가 많아 호스 열화가 빠릅니다. '
            '산업 현장의 디젤 발전기나 양수기도 진동으로 연료 피팅이 풀릴 수 있습니다. '
            '농기계는 사용 시즌 전 연료 호스와 클램프를 반드시 점검하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-n03',
    slug: 'symptom-smell-sweet',
    title: '달콤한 냄새',
    shortDescription: '냉각수 누출 시 나는 달콤한 냄새의 원인과 위험성을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 10,
    keyTakeaway: '달콤한 냄새는 부동액(에틸렌글리콜) 누출 신호이며 엔진 과열로 이어질 수 있으니 즉시 냉각수량을 확인하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m05', 'ck-su-n01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '라디에이터 호스 연결부에서 냉각수가 소량 누출되면 뜨거운 엔진에 닿아 달콤한 냄새가 납니다. '
            '히터 코어에서 내부 누출이 발생하면 실내에서 달콤한 냄새가 나고 앞유리가 뿌옇게 됩니다. '
            '냉각수 리저버 탱크 균열이나 라디에이터 캡 불량에서도 누출이 발생할 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '수온 게이지가 급격히 상승하면서 달콤한 냄새가 나면 과열 직전이므로 즉시 정차하세요. '
            '보닛 틈새로 증기가 나오면 라디에이터 캡을 절대 열지 말고 엔진이 식을 때까지 기다리세요. '
            '냉각수가 바닥에 녹색이나 분홍색으로 고여 있으면 누출량이 많은 것이므로 운행하지 마세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '냉각수 리저버의 수위가 며칠 사이에 낮아지는지 정기적으로 확인하세요. '
            '주차 후 바닥의 액체 색상(녹색, 분홍, 주황)을 확인하면 냉각수 종류를 구분할 수 있습니다. '
            '실내 습도가 비정상적으로 높아지면 히터 코어 누출을 의심해 보세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '냉각 계통 압력 테스트로 미세 누출 지점을 정확히 찾을 수 있습니다. '
            '히터 코어 교체는 대시보드 분해가 필요한 복잡한 작업입니다. '
            '냉각수 누출을 방치하면 엔진 과열로 큰 수리비가 발생하므로 조기 점검이 중요합니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '수냉식 엔진을 사용하는 트랙터나 콤바인에서도 동일한 증상이 발생합니다. '
            '공랭식 엔진을 사용하는 소형 농기계에는 냉각수가 없으므로 이 냄새가 나지 않습니다. '
            '산업용 냉각 시스템에서는 열교환기 누출이 주요 원인입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-n04',
    slug: 'symptom-smell-rubber',
    title: '고무 냄새',
    shortDescription: '고무 타는 냄새가 나는 경우의 원인과 주의사항을 정리합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 11,
    keyTakeaway:
        '고무 냄새는 벨트 슬립, 호스 접촉, 타이어 마찰 등에서 발생하며 원인 확인 전 고장을 확정해서는 안 됩니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n01', 'ck-su-s01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '보조기기 벨트가 슬립하면 마찰열로 고무 타는 냄새가 납니다. '
            '라디에이터 호스나 히터 호스가 고온 부품에 닿으면 고무가 녹으면서 냄새가 발생합니다. '
            '급제동이나 급출발 시 타이어 마찰로 고무 냄새가 날 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '보닛에서 연기와 함께 강한 고무 냄새가 나면 즉시 정차하세요. '
            '에어컨 컴프레서 클러치 고착으로 벨트가 한곳에서 마찰되면 화재 위험이 있습니다. '
            '구동 벨트가 끊어지면 발전기와 워터펌프가 정지하므로 즉시 조치가 필요합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '시동 직후 잠깐 나고 사라지는 냄새인지, 지속적인 냄새인지 구분하세요. '
            '에어컨 작동 시에만 냄새가 나면 컴프레서 벨트 문제를 의심할 수 있습니다. '
            '보닛을 열어 벨트 상태(갈라짐, 광택)를 육안으로 확인해 보세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '벨트 장력 측정과 풀리 정렬 확인은 전용 공구가 필요합니다. '
            '호스 교체 시 순정품 사양에 맞는 내열 호스를 사용해야 합니다. '
            '냄새의 원인이 불분명할 때는 추측으로 부품을 교체하지 말고 정비사에게 확인을 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '경운기나 관리기는 V벨트 구동이 많아 벨트 마모에 의한 고무 냄새가 흔합니다. '
            '산업기계의 컨베이어 벨트가 편하중으로 한쪽으로 쏠리면 프레임과 마찰하여 냄새가 납니다. '
            '농기계 벨트는 사용 시즌 전후로 반드시 점검하고 갈라진 벨트는 미리 교체하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-n05',
    slug: 'symptom-smell-exhaust',
    title: '배기가스 냄새',
    shortDescription: '실내에서 배기가스 냄새가 나는 경우의 위험성과 즉시 조치 사항을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 12,
    keyTakeaway: '실내 배기가스 냄새는 일산화탄소 중독 위험이 있으므로 창문을 열고 즉시 환기한 뒤 정비소를 방문하세요.',
    safetyWarning: '밀폐 공간에서 엔진을 가동하면 일산화탄소 중독으로 사망에 이를 수 있습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n02', 'ck-su-c01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '배기관 연결부 가스켓이 손상되면 배기가스가 차체 하부로 누출되어 실내에 유입됩니다. '
            '트렁크나 해치백 실링이 불량하면 후방 배기가스가 실내로 들어올 수 있습니다. '
            '촉매 변환기 열화로 배기가스 정화가 제대로 안 되면 냄새가 심해집니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '실내에서 배기가스 냄새가 나면 즉시 창문을 모두 열어 환기하세요. '
            '두통이나 어지러움을 느끼면 일산화탄소 유입 가능성이 있으므로 즉시 정차하고 차에서 내리세요. '
            '밀폐된 차고에서는 절대 엔진을 가동 상태로 두지 마세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '정차 시와 주행 시 냄새 강도가 다른지 확인하세요. '
            '에어컨을 외기 순환으로 설정했을 때만 냄새가 나는지, 내기 순환에서도 나는지 구분하세요. '
            '배기관 아래쪽에 그을음이 묻어 있으면 누출 지점일 수 있습니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '배기 계통 누출 점검은 리프트에서 차량 하부를 직접 확인하거나 스모크 테스트로 합니다. '
            '촉매 변환기 상태는 배기가스 분석기로 측정해야 정확합니다. '
            '배기 계통은 안전과 직결되므로 반드시 전문 정비를 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '밀폐된 비닐하우스에서 경운기나 관리기를 가동하면 일산화탄소 중독 위험이 매우 높습니다. '
            '실내 설치된 산업용 디젤 발전기도 반드시 배기 덕트를 외부로 연결해야 합니다. '
            '농기계 사용 시 환기가 되지 않는 공간에서의 엔진 가동은 생명을 위협할 수 있습니다.',
      ),
    ],
  ),

  // ── 색 (3) ──
  CommonKnowledgeEntry(
    id: 'ck-su-c01',
    slug: 'symptom-color-smoke',
    title: '연기 색으로 보는 이상 신호',
    shortDescription: '배기관에서 나오는 연기 색(흰색, 검은색, 청색)별 의미와 가능 원인을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 13,
    keyTakeaway: '연기 색에 따라 냉각수 유입, 연료 과다, 오일 연소 등 다른 원인이 있으며 전문가 진단이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n05', 'ck-su-m05'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '흰 연기가 지속되면 헤드 가스켓 손상으로 냉각수가 연소실에 유입되고 있을 수 있습니다. '
            '검은 연기는 연료가 과다하게 분사되어 불완전 연소가 일어나는 것을 의미합니다. '
            '청색(푸른) 연기는 엔진 오일이 연소실에서 함께 연소되고 있다는 신호입니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '다량의 흰 연기와 함께 수온이 상승하면 엔진 과열 위험이 있으므로 즉시 정차하세요. '
            '검은 연기가 갑자기 심해지면서 출력이 떨어지면 연료 계통 이상이므로 점검이 필요합니다. '
            '청색 연기가 다량으로 나오면 오일 소모가 심해 엔진 내부 손상이 진행되고 있을 수 있습니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '냉간 시동 직후 잠깐 나오는 흰 연기는 수증기로 정상인 경우가 많습니다. '
            '연기 색, 양, 발생 시점(가속 시, 공회전 시)을 기록해 정비사에게 알려주세요. '
            '엔진 오일 양이 줄어드는 속도도 함께 확인하면 원인 파악에 도움이 됩니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '헤드 가스켓 손상 여부는 압축 누출 테스트나 냉각수 가스 테스트로 확인합니다. '
            '인젝터 분사량 테스트는 전용 장비가 필요한 전문 작업입니다. '
            '오일 소모의 원인(밸브 스템 시일, 피스톤 링)은 엔진 분해 없이는 정확히 알기 어렵습니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '디젤 트랙터는 부하 시 약간의 검은 연기가 정상일 수 있지만, 과도하면 점검이 필요합니다. '
            '경운기나 관리기에서 청색 연기가 나면 오일 과다 주입이나 피스톤 링 마모를 의심합니다. '
            '산업용 디젤 엔진은 배기가스 규제가 다르므로 해당 기종 기준을 확인하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-c02',
    slug: 'symptom-color-leak',
    title: '누유 색으로 보는 이상 신호',
    shortDescription: '차량 아래 누출된 액체의 색상별 의미와 확인 방법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 14,
    keyTakeaway: '누유의 색상(빨강, 갈색, 녹색 등)으로 어떤 유체인지 추정할 수 있지만 최종 판단은 전문가에게 맡기세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n02', 'ck-su-n03'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '붉은색 액체는 ATF(자동변속기 오일)나 파워스티어링 오일 누출일 수 있습니다. '
            '갈색~검정색 액체는 엔진 오일이 오래되어 산화된 것이 누출되는 경우가 많습니다. '
            '녹색, 분홍, 주황색 액체는 냉각수(부동액) 누출이며 색상은 부동액 종류에 따라 다릅니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '누유량이 주차 시 웅덩이를 만들 정도로 많으면 해당 유체 부족으로 운행이 위험합니다. '
            '브레이크 오일(투명~연노란색) 누출이 의심되면 제동력 상실 위험이 있어 절대 운행하지 마세요. '
            '엔진 오일 경고등이 점등된 상태에서 누유가 확인되면 시동을 끄고 견인을 요청하세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '누출 위치(앞, 중간, 뒤)를 기억하면 어떤 시스템 누출인지 추정할 수 있습니다. '
            '흰 종이나 천을 바닥에 깔아 두면 액체 색상을 정확히 확인할 수 있습니다. '
            '점도(묽은 물 같은지, 끈적한지)도 유체 종류를 구분하는 중요한 단서입니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '누유 지점을 정확히 찾으려면 엔진룸과 하부를 세척한 뒤 UV 형광제를 넣어 확인합니다. '
            '가스켓 교체 등 누유 수리는 해당 부위에 대한 전문 지식이 필요합니다. '
            '누유가 미량이라도 방치하면 점차 악화되므로 조기 점검이 비용을 줄입니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터나 굴삭기에서 투명~노란색 유압유 누출은 유압 호스나 실린더 씰 손상입니다. '
            '농기계는 야외 보관이 많아 호스 열화가 빠르게 진행되므로 주기적 점검이 필수입니다. '
            '산업기계의 감속기 오일 누출은 하부에 기름때가 쌓이는 것으로 초기 발견이 가능합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-c03',
    slug: 'symptom-color-warning-light',
    title: '경고등 색의 의미',
    shortDescription: '계기판 경고등의 색상(빨강, 노랑, 초록)별 의미와 대응 방법을 정리합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 15,
    keyTakeaway:
        '빨간 경고등은 즉시 정차, 노란 경고등은 빠른 점검, 초록은 정상 작동을 의미하지만 세부 내용은 차종별로 다릅니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m05', 'ck-su-m03'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '빨간 경고등(오일, 수온, 배터리)은 즉각적인 위험 상황을 알리며, 무시하면 큰 손상으로 이어집니다. '
            '노란(주황) 경고등(엔진 체크, ABS)은 이상이 감지되었으나 당장 위험하지 않을 때 점등됩니다. '
            '초록이나 파란 경고등(방향지시등, 상향등)은 해당 기능이 정상 작동 중임을 표시합니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '빨간 오일 경고등이 점등되면 즉시 정차하고 오일 레벨을 확인하세요. '
            '빨간 수온 경고등이 켜지면 과열 상태이므로 안전한 곳에 정차 후 엔진을 식히세요. '
            '빨간 브레이크 경고등이 켜지면 브레이크액 부족이나 시스템 이상이므로 감속하여 정차하세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '경고등이 점멸하는지 계속 켜져 있는지에 따라 심각도가 다를 수 있습니다. '
            '시동 시 모든 경고등이 잠시 켜졌다 꺼지는 것은 자기 진단(셀프 체크)으로 정상입니다. '
            '여러 경고등이 동시에 점등되면 전기 시스템(배터리, 발전기) 문제일 수 있습니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '엔진 체크 경고등은 OBD 진단기로 고장 코드를 읽어야 정확한 원인을 알 수 있습니다. '
            '경고등이 꺼졌다고 문제가 사라진 것이 아니므로 반드시 점검을 받으세요. '
            '차종별 경고등 의미가 다르므로 사용설명서를 참고하거나 정비사에게 문의하세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터에는 PTO 경고등, 유압유 온도 경고등 등 자동차에 없는 전용 경고등이 있습니다. '
            '산업기계는 HMI 패널에 문자로 경고 메시지를 표시하는 경우가 많습니다. '
            '농기계 경고등의 의미는 제조사별로 크게 다르므로 해당 기종 매뉴얼을 반드시 확인하세요.',
      ),
    ],
  ),

  // ── 움직임 (8) ──
  CommonKnowledgeEntry(
    id: 'ck-su-m01',
    slug: 'symptom-movement-vibration',
    title: '진동',
    shortDescription: '비정상적인 진동의 가능 원인과 위험 수준 판단 방법을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 16,
    keyTakeaway: '진동은 휠 밸런스, 엔진 마운트, 드라이브샤프트 등 다양한 부위에서 발생하며 전문 진단이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-s03', 'ck-su-s04'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '휠 밸런스가 맞지 않으면 특정 속도(보통 80~120km/h)에서 핸들이 떨립니다. '
            '엔진 마운트가 열화되면 공회전 시에도 차체에 진동이 전달됩니다. '
            '드라이브샤프트 유니버설 조인트가 마모되면 가속 시 바닥에서 진동이 올라옵니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '갑작스러운 강한 진동과 함께 핸들 조작이 불안정해지면 즉시 감속하고 정차하세요. '
            '진동과 함께 타이어에서 이상한 소리가 나면 타이어 분리 위험이 있습니다. '
            '제동 시 진동이 심하면 브레이크 디스크 변형 가능성이 있어 정비가 필요합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '진동이 느껴지는 부위(핸들, 시트, 바닥)와 속도 범위를 기록하세요. '
            '가속, 감속, 정속 중 어느 상태에서 진동이 심해지는지 확인하세요. '
            '최근 타이어 교체나 정비 이력이 있다면 작업 불량 가능성도 고려해야 합니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '휠 밸런스 조정은 전용 밸런서 장비가 있는 정비소에서 해야 합니다. '
            '드라이브샤프트 점검은 리프트에서 회전시키며 유격을 확인하는 작업입니다. '
            '진동의 원인은 복합적일 수 있어 하나의 원인을 단정하지 말고 종합적으로 점검받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터는 저속 운행이 대부분이므로 엔진 불균형이나 바퀴 변형에 의한 진동이 주요 원인입니다. '
            '산업기계의 회전체(모터, 펌프, 팬) 불균형은 진동 분석기로 측정하여 정밀 교정합니다. '
            '농기계는 작업기 장착 상태에 따라 진동 특성이 달라지므로 작업기별로 확인이 필요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m02',
    slug: 'symptom-movement-pulling',
    title: '쏠림',
    shortDescription: '주행 중 차량이 한쪽으로 쏠리는 현상의 원인과 위험성을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 17,
    keyTakeaway: '쏠림은 타이어 공기압 편차, 휠 얼라인먼트, 브레이크 편제동 등 여러 원인이 있어 정확한 진단이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m06', 'ck-su-m08'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '좌우 타이어 공기압이 다르면 공기압이 낮은 쪽으로 차량이 쏠립니다. '
            '휠 얼라인먼트가 틀어지면 직진 시에도 핸들이 한쪽으로 쏠리는 느낌이 듭니다. '
            '한쪽 브레이크 캘리퍼가 고착되면 제동 시 한 방향으로 쏠리는 편제동이 발생합니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '급제동 시 차량이 심하게 한쪽으로 쏠리면 사고 위험이 크므로 감속하여 정차하세요. '
            '핸들에서 손을 놓으면 차가 급격히 한 방향으로 돌아간다면 조향 계통 이상이 의심됩니다. '
            '고속 주행 중 갑자기 쏠림이 발생하면 타이어 펑크 가능성이 있으니 천천히 갓길로 이동하세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '평탄한 직선 도로에서 핸들을 가볍게 잡고 쏠림 방향과 강도를 확인하세요. '
            '타이어 4개의 공기압과 마모 상태를 먼저 점검하면 간단한 원인을 배제할 수 있습니다. '
            '도로 자체의 경사(배수를 위한 편경사)를 정상적인 쏠림과 혼동하지 않도록 주의하세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '휠 얼라인먼트 측정과 조정은 전문 장비가 필요한 작업입니다. '
            '브레이크 편제동 원인 점검은 좌우 캘리퍼 작동 상태를 비교해야 합니다. '
            '서스펜션 부싱 마모 여부도 쏠림의 원인이 될 수 있어 종합적인 점검이 필요합니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터는 좌우 작업기 하중 차이로 쏠림이 발생할 수 있으며, 이는 기계 특성상 정상일 수 있습니다. '
            '농기계는 비포장 도로 주행이 많아 쏠림 원인이 노면인지 차량인지 구분이 필요합니다. '
            '지게차 등 산업차량은 적재 하중에 따라 쏠림 특성이 달라집니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m03',
    slug: 'symptom-movement-power-loss',
    title: '출력 저하',
    shortDescription: '엔진 출력이 떨어지는 느낌이 들 때 가능한 원인과 대처를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 18,
    keyTakeaway: '출력 저하는 연료 공급, 흡기, 점화, 배기 등 여러 계통의 문제일 수 있으므로 종합적인 진단이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m04', 'ck-su-c01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '에어필터가 막히면 흡기량이 줄어 출력이 저하됩니다. '
            '연료 필터가 오염되면 연료 공급이 원활하지 않아 가속 시 힘이 부족해집니다. '
            '점화 플러그 열화, 터보차저 부스트 누출, DPF 막힘 등도 출력 저하의 원인입니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '출력이 급격히 떨어지면서 엔진 경고등이 켜지면 안전한 곳에 정차하세요. '
            '가속 페달을 밟아도 반응이 없고 엔진이 꺼질 듯하면 즉시 갓길로 이동하세요. '
            '과열 경고와 동시에 출력이 떨어지면 엔진 보호 모드(리프 모드)에 진입한 것일 수 있습니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '출력 저하가 점진적인지 갑작스러운지에 따라 원인 추정이 달라집니다. '
            '특정 RPM 이상에서만 출력이 떨어지는지, 전 영역에서 느껴지는지 확인하세요. '
            '최근 연료 주유처 변경이나 정비 이력이 있으면 관련성을 의심해 볼 수 있습니다.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            'OBD 진단기로 연료 분사량, 흡기압, 부스트 압력 등 데이터를 확인해야 합니다. '
            'DPF 재생 상태나 촉매 효율은 전용 장비로 측정합니다. '
            '출력 저하의 원인은 복합적인 경우가 많아 한 가지 부품 교체로 해결되지 않을 수 있습니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '디젤 트랙터는 에어필터와 연료 필터 관리가 출력 유지에 특히 중요합니다. '
            '산업용 모터의 출력 저하는 전압 강하나 인버터 설정 이상이 원인인 경우도 있습니다. '
            '농기계는 먼지가 많은 환경에서 사용하므로 에어필터 점검 주기를 짧게 해야 합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m04',
    slug: 'symptom-movement-starting-failure',
    title: '시동 불량',
    shortDescription: '시동이 걸리지 않거나 어려운 경우의 가능 원인과 초기 대처를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 19,
    keyTakeaway:
        '시동 불량은 배터리, 스타터, 연료 공급, 점화 계통 등 여러 원인이 있으며 증상 패턴에 따라 원인이 다릅니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-s05', 'ck-su-m03'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '키를 돌렸을 때(또는 버튼을 눌렀을 때) 아무 반응이 없으면 배터리 방전이 가장 흔한 원인입니다. '
            '크랭킹은 되지만 시동이 걸리지 않으면 연료 펌프, 점화 코일, 크랭크 센서 등의 문제를 의심합니다. '
            '디젤 엔진은 겨울철 글로 플러그 불량이나 연료 필터 수분 혼입이 시동 불량의 원인이 됩니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '시동 불량 자체는 즉시 정지 상황은 아니지만, 반복 시도 시 스타터 과열 위험이 있으므로 10초 이상 크랭킹하지 마세요. '
            '연료 냄새가 강하게 나면서 시동이 안 걸리면 연료 과다 공급(플러딩)이므로 잠시 기다린 후 재시도하세요. '
            '시동키를 돌리면 연기나 냄새가 나면 전기 계통 문제이므로 즉시 중단하세요.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '키를 돌릴 때 계기판 경고등이 정상적으로 켜지는지 확인하세요(안 켜지면 배터리 완전 방전). '
            '크랭킹 소리의 속도가 평소보다 느린지 확인하면 배터리 상태를 추정할 수 있습니다. '
            '냉간(추운 아침)에만 안 걸리는지, 열간(주행 후 재시동)에서도 안 걸리는지 구분하세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '배터리 상태는 CCA(냉간 크랭킹 전류) 테스터로 정확하게 측정할 수 있습니다. '
            '연료 압력 테스트, 점화 신호 확인 등은 전용 진단 장비가 필요합니다. '
            '간헐적 시동 불량은 원인 특정이 어려우므로 증상 발생 패턴을 상세히 기록하여 전달하세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '경운기나 관리기는 감압 레버 조작이 필요한 기종이 있어 절차를 확인하세요. '
            '디젤 농기계는 장기 보관 후 연료 라인에 공기가 유입되어 에어 빼기 작업이 필요할 수 있습니다. '
            '산업기계는 비상 정지 버튼이 눌려 있으면 시동이 걸리지 않으므로 먼저 확인하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m05',
    slug: 'symptom-movement-overheating',
    title: '과열',
    shortDescription: '엔진이나 기계 장치의 과열 증상과 가능 원인, 응급 대처를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 20,
    keyTakeaway: '과열은 냉각수 부족, 서모스탯 고장, 냉각팬 불량 등에서 발생하며 방치하면 엔진 손상으로 이어집니다.',
    safetyWarning: '과열 상태에서 라디에이터 캡을 열면 뜨거운 냉각수가 분출하여 화상 위험이 있습니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-n03', 'ck-su-c01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '냉각수 부족이 가장 흔한 원인이며, 누출이나 증발로 수위가 내려갈 수 있습니다. '
            '서모스탯이 닫힌 상태로 고착되면 냉각수 순환이 안 되어 과열됩니다. '
            '냉각팬 모터 고장이나 팬 릴레이 불량으로 팬이 작동하지 않으면 정차 시 과열이 발생합니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '수온 게이지가 빨간 영역에 도달하면 즉시 안전한 곳에 정차하세요. '
            '보닛에서 증기가 나오면 절대 캡을 열지 말고 엔진이 충분히 식을 때까지 기다리세요. '
            '과열 상태에서 계속 주행하면 헤드 가스켓 손상이나 엔진 소착이 발생할 수 있습니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '히터를 최대로 켜면 엔진 열을 일부 방출하여 과열 진행을 늦출 수 있습니다. '
            '냉각수 리저버 탱크의 수위를 확인하면 부족 여부를 알 수 있습니다. '
            '과열 발생 상황(정체 구간, 오르막, 에어컨 사용)을 기록해 정비사에게 알려주세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '냉각 계통 압력 테스트와 서모스탯 작동 확인은 전문 장비가 필요합니다. '
            '워터펌프 내부 임펠러 마모는 외관상 확인이 어려워 분해 점검이 필요할 수 있습니다. '
            '반복적인 과열은 헤드 가스켓 손상 가능성이 있으므로 배기가스 냉각수 유입 테스트를 받으세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터는 저속 고부하 작업이 많아 라디에이터에 흙과 짚이 끼여 과열되는 경우가 흔합니다. '
            '공랭식 엔진 농기계는 냉각핀에 먼지가 쌓이면 방열이 안 되어 과열됩니다. '
            '산업용 모터 과열은 과부하, 환기 부족, 주변 온도 상승 등이 원인이며 열보호 릴레이가 작동합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m06',
    slug: 'symptom-movement-brake-abnormal',
    title: '제동 이상',
    shortDescription: '브레이크 성능 저하나 이상 느낌이 있을 때의 가능 원인과 대처를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 21,
    keyTakeaway:
        '제동 이상은 브레이크 패드 마모, 오일 부족, 캘리퍼 고착 등 다양한 원인이 있으며 안전과 직결되므로 즉시 점검이 필요합니다.',
    safetyWarning: '브레이크 이상이 느껴지면 절대 고속 주행하지 말고 가까운 정비소로 이동하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-s01', 'ck-su-m02'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '브레이크 패드가 한계 이상 마모되면 제동 거리가 길어지고 소리가 납니다. '
            '브레이크 오일에 수분이 흡수되면 고온에서 기포가 발생하여 페달이 스펀지처럼 느껴집니다(베이퍼 록). '
            '캘리퍼 슬라이드 핀 고착이나 피스톤 고착으로 좌우 제동력 차이가 발생할 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '브레이크 페달이 바닥까지 밟히면 오일 누출 가능성이 있으므로 즉시 정차하세요. '
            '제동 시 강한 진동이나 심한 소음이 발생하면 디스크나 패드 문제이므로 점검이 시급합니다. '
            '브레이크 경고등이 점등된 상태로 운행하면 안 됩니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '페달 밟는 느낌이 평소와 다른지(딱딱, 푹신, 밀림) 확인하세요. '
            '제동 시 소리, 진동, 쏠림 유무를 함께 관찰하세요. '
            '주차 후 브레이크 오일 리저버의 유면이 정상 범위인지 확인해 보세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '브레이크 시스템은 생명과 직결되므로 자가 정비보다 전문 정비를 강력히 권장합니다. '
            '디스크 두께, 패드 잔량, 오일 수분 함량 측정 모두 전문 장비가 필요합니다. '
            '브레이크 호스 내부 열화는 외관으로 확인이 어려워 정비사의 경험이 중요합니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터는 좌우 독립 브레이크가 있어 한쪽만 작동하면 급선회 위험이 있습니다. '
            '경운기는 브레이크 밴드 마모로 제동력이 약해지는 경우가 많습니다. '
            '산업기계의 비상 정지 브레이크는 정기적으로 작동 시험을 해야 합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m07',
    slug: 'symptom-movement-shift-shock',
    title: '변속 충격',
    shortDescription: '변속 시 발생하는 충격이나 지연의 가능 원인과 점검 방법을 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 22,
    keyTakeaway:
        '변속 충격은 ATF 열화, 솔레노이드 밸브 불량, 클러치 마모 등에서 발생하며 조기 점검이 수리비를 줄입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m03', 'ck-su-s05'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '자동변속기 오일(ATF)이 열화되면 유압 제어가 불안정해져 변속 충격이 발생합니다. '
            '변속기 내부 솔레노이드 밸브가 고착되면 변속 타이밍이 어긋나 충격이 느껴집니다. '
            '수동변속기에서는 클러치 디스크 마모나 싱크로나이저 마모가 원인일 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '변속 불능 상태가 되면 안전한 곳에 정차하고 견인을 요청하세요. '
            '변속기에서 타는 냄새가 나면 내부 과열로 추가 손상이 발생할 수 있어 즉시 정차하세요. '
            '변속기 경고등이 점멸하면 응급 모드로 전환된 것이므로 빠른 점검이 필요합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '어떤 단수에서 충격이 나는지(1→2단, 2→3단 등) 기록하세요. '
            '냉간 시에만 나고 열간에서 사라지는 증상인지 확인하세요. '
            'ATF 색상과 냄새를 확인하면 상태를 대략 추정할 수 있습니다(정상: 빨간색, 열화: 갈색/탄 냄새).',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '변속기 내부 점검은 전문 장비와 경험이 필수적인 고난이도 작업입니다. '
            'ATF 교환 시 적합한 규격의 오일을 사용해야 하므로 전문 정비소에서 작업하세요. '
            '변속기 오버홀 여부 결정은 정밀 진단 후 전문가와 상의하세요.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터 유압식 변속기(HST)는 오일 열화나 펌프 마모로 변속 반응이 느려질 수 있습니다. '
            '경운기 벨트 구동 변속은 벨트 장력 조정으로 해결되는 경우가 많습니다. '
            '산업기계의 감속기는 기어 소음 증가가 내부 마모의 초기 신호입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-su-m08',
    slug: 'symptom-movement-steering-abnormal',
    title: '조향 이상',
    shortDescription: '핸들 조작이 무겁거나 유격이 생기는 등 조향 이상의 원인과 대처를 안내합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    audience: AudienceLevel.beginner,
    order: 23,
    keyTakeaway:
        '조향 이상은 파워스티어링 오일 부족, 랙 부싱 마모, 타이로드 유격 등에서 발생하며 안전 운행을 위해 즉시 점검이 필요합니다.',
    safetyWarning: '조향이 갑자기 무거워지거나 유격이 심해지면 즉시 감속하고 정비소로 이동하세요.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-su-m02', 'ck-su-m01'],
    sections: [
      ContentSection(
        title: '가능 원인',
        body:
            '유압식 파워스티어링 오일이 부족하면 핸들이 무거워지고 펌프에서 소리가 납니다. '
            '타이로드 엔드 볼조인트가 마모되면 핸들에 유격(놀이)이 생깁니다. '
            '전동식 파워스티어링(MDPS) 모터나 센서 불량으로 조향 보조력이 불안정해질 수 있습니다.',
      ),
      ContentSection(
        title: '즉시 정지 신호',
        body:
            '주행 중 핸들이 갑자기 무거워지면 파워스티어링 벨트 절단이나 펌프 고장 가능성이 있습니다. '
            '핸들을 돌려도 바퀴가 반응하지 않는 느낌이면 조향 계통 심각한 이상이므로 즉시 정차하세요. '
            '조향 경고등이 점등되면 전동식 조향 시스템에 이상이 있으므로 점검이 필요합니다.',
      ),
      ContentSection(
        title: '관찰 사항',
        body:
            '핸들 유격이 어느 정도인지(직진 상태에서 핸들을 좌우로 돌려 바퀴가 움직이기 시작하는 양) 확인하세요. '
            '저속에서만 무거운지, 고속에서도 무거운지에 따라 원인이 다릅니다. '
            '파워스티어링 오일 리저버의 유면과 오일 색상을 확인하세요.',
      ),
      ContentSection(
        title: '전문가 필요',
        body:
            '조향 기어박스(랙앤피니언) 내부 마모는 분해 없이는 확인이 어렵습니다. '
            '타이로드 유격 측정과 교체는 얼라인먼트 조정과 함께 해야 합니다. '
            '전동식 조향 시스템은 전용 진단기로 에러 코드를 확인해야 원인을 알 수 있습니다.',
      ),
      ContentSection(
        title: '기계별 차이',
        body:
            '트랙터 유압 조향은 오일 부족이나 실린더 씰 마모로 핸들이 무거워지는 경우가 많습니다. '
            '경운기는 기계식 조향이므로 타이로드 마모가 주요 원인입니다. '
            '지게차는 뒷바퀴 조향 방식이어서 일반 차량과 조향 감각이 크게 다릅니다.',
      ),
    ],
  ),
];
