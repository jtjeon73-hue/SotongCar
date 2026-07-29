import 'models.dart';

final List<CommonKnowledgeEntry> ckSafetyTechEntries = [
  CommonKnowledgeEntry(
    id: 'ck-st-001',
    slug: 'danger-detection-sensor',
    title: '위험감지센서',
    shortDescription: '기계 주변의 위험 요소를 자동으로 감지하여 경고하거나 작동을 멈추게 하는 센서입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '위험감지센서란',
        body:
            '위험감지센서는 기계 작동 중 사람이나 장애물의 접근을 감지하는 장치입니다. 적외선, 초음파, 레이더 등 다양한 방식이 사용됩니다. 감지 즉시 경고음을 울리거나 기계를 정지시켜 사고를 예방합니다.',
      ),
      ContentSection(
        title: '종류와 원리',
        body:
            '광전센서는 빛의 차단 여부로 물체를 감지합니다. 근접센서는 자기장이나 정전용량 변화를 이용합니다. 초음파센서는 음파의 반사 시간으로 거리를 측정하며, 라이다는 레이저를 활용해 정밀한 3D 감지가 가능합니다.',
      ),
      ContentSection(
        title: '설치 위치와 관리',
        body:
            '센서는 끼임·충돌이 발생할 수 있는 위험 구역 입구에 설치합니다. 먼지, 진동, 온도 변화로 오작동할 수 있어 정기적인 청소와 교정이 필요합니다. 센서 렌즈가 오염되면 감지 거리가 짧아져 위험합니다.',
      ),
    ],
    examples: ['프레스 기계의 라이트커튼', '지게차 후방 초음파센서'],
    cautions: ['센서 감지 범위 밖에서는 보호되지 않습니다.', '센서를 임의로 가리거나 비활성화하면 안 됩니다.'],
    relatedIds: ['ck-st-002', 'ck-st-007'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '센서가 정상 작동하는지 작업 전 반드시 확인하고, 감지 범위를 과신하지 마세요.',
    keyTakeaway: '위험감지센서는 사고 예방의 첫 번째 방어선이지만, 정기 점검 없이는 무용지물입니다.',
    order: 1,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-002',
    slug: 'warning-system',
    title: '경고시스템',
    shortDescription: '위험 상황을 시각·청각·촉각 신호로 작업자에게 알려주는 시스템입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '경고시스템의 역할',
        body:
            '경고시스템은 위험이 감지되었을 때 작업자에게 즉시 알리는 장치입니다. 경고등, 경보음, 진동 등 다양한 방식으로 작동합니다. 작업자가 위험을 인지하고 회피할 시간을 확보하는 것이 목적입니다.',
      ),
      ContentSection(
        title: '경고 방식의 종류',
        body:
            '시각 경고는 적색 점멸등이나 표시등으로 위험을 알립니다. 청각 경고는 사이렌, 버저, 음성 안내 등이 있으며, 소음이 큰 현장에서는 높은 음압이 필요합니다. 촉각 경고는 진동이나 물리적 저항으로 전달되며, 방진장갑 착용 시 감지가 어려울 수 있습니다.',
      ),
      ContentSection(
        title: '효과적인 경고 설계',
        body:
            '경고는 단계적으로 설계해야 합니다. 주의 단계에서는 황색 점멸, 위험 단계에서는 적색 점멸과 경보음이 동시에 울립니다. 너무 잦은 경고는 작업자의 경각심을 무디게 하므로 적절한 임계값 설정이 중요합니다.',
      ),
    ],
    examples: ['건설기계 후진 경보음', '크레인 과부하 경고등'],
    cautions: ['경고음을 끄거나 무시하면 중대 사고로 이어질 수 있습니다.'],
    relatedIds: ['ck-st-001', 'ck-st-003'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '경고 신호를 절대 무시하지 말고, 경고 장치의 고장 여부를 작업 전 확인하세요.',
    keyTakeaway: '경고시스템은 위험 인지 시간을 확보해주는 핵심 안전장치입니다.',
    order: 2,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-003',
    slug: 'risk-reduction-control',
    title: '위험저감제어',
    shortDescription: '위험이 감지되면 자동으로 기계의 출력을 줄이거나 동작을 제한하는 제어 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '위험저감제어란',
        body:
            '위험저감제어는 위험 수준에 따라 기계 동작을 자동으로 제한하는 기술입니다. 속도 감소, 힘 제한, 동작 범위 축소 등이 포함됩니다. 완전 정지 전에 점진적으로 위험을 낮추는 것이 목적입니다.',
      ),
      ContentSection(
        title: '적용 사례',
        body:
            '협동 로봇은 사람이 가까이 오면 속도를 줄이고 접촉 시 힘을 제한합니다. 산업용 크레인은 과부하 시 호이스트 속도를 자동으로 낮춥니다. 자동차의 ESC도 미끄러짐 감지 시 엔진 출력과 개별 바퀴 제동력을 조절하는 위험저감제어의 일종입니다.',
      ),
      ContentSection(
        title: '설계 원칙',
        body:
            '위험저감제어는 페일세이프 원칙에 따라 설계됩니다. 제어 시스템이 고장 나면 안전한 방향으로 동작해야 합니다. 이중화 설계를 통해 하나의 제어기가 고장 나도 다른 제어기가 안전 기능을 유지합니다.',
      ),
    ],
    examples: ['협동 로봇의 힘 제한 모드', '엘리베이터 과속 방지 거버너'],
    cautions: ['위험저감제어가 있다고 안전 수칙을 무시해서는 안 됩니다.'],
    relatedIds: ['ck-st-001', 'ck-st-006'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '제어 시스템의 한계를 이해하고, 수동 안전 조치를 병행하세요.',
    keyTakeaway: '위험저감제어는 사고 피해를 최소화하는 자동 안전 기술입니다.',
    order: 3,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-004',
    slug: 'protective-structure',
    title: '보호구조',
    shortDescription: '작업자를 물리적으로 보호하기 위한 기계 구조물로, 가드·울타리·덮개 등이 포함됩니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '보호구조의 목적',
        body:
            '보호구조는 위험한 기계 부품과 작업자 사이에 물리적 장벽을 설치하는 것입니다. 회전체, 고온부, 고전압부 등에 접근하지 못하도록 합니다. 가장 기본적이면서도 효과적인 안전 대책 중 하나입니다.',
      ),
      ContentSection(
        title: '종류',
        body:
            '고정식 가드는 볼트 등으로 단단히 고정되어 공구 없이는 제거할 수 없습니다. 가동식 가드는 정비 시 열 수 있으나 열리면 기계가 정지합니다. 조절식 가드는 작업물 크기에 맞게 개구부를 조절할 수 있습니다.',
      ),
      ContentSection(
        title: '관리 요점',
        body:
            '보호구조가 파손되거나 제거된 상태에서 기계를 작동하면 안 됩니다. 정비 후 반드시 가드를 원위치시켜야 합니다. 가드의 틈새 크기는 손가락이 들어가지 않도록 규격에 맞게 설계해야 합니다.',
      ),
    ],
    examples: ['선반의 척 가드', '컨베이어 벨트 풀리 덮개'],
    cautions: ['보호구조를 임의로 제거하면 중대재해 위험이 급격히 높아집니다.'],
    relatedIds: ['ck-st-008', 'ck-st-016'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '보호구조를 절대 임의 제거하지 마세요. 정비 시에도 잠금-표찰(LOTO) 절차를 따르세요.',
    keyTakeaway: '물리적 보호구조는 위험 부위 접근을 차단하는 가장 확실한 안전 대책입니다.',
    order: 4,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-005',
    slug: 'post-accident-device',
    title: '사고후장치',
    shortDescription: '사고 발생 후 피해를 최소화하거나 기록을 남기기 위한 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '사고후장치란',
        body:
            '사고후장치는 사고 발생 시 피해 확산을 막고 구조를 돕는 장치입니다. 자동 소화 장치, 비상 탈출 장치, 사고 기록 장치(블랙박스) 등이 포함됩니다. 사고 예방이 최우선이지만, 사고 후 피해 최소화도 중요합니다.',
      ),
      ContentSection(
        title: '주요 장치',
        body:
            '자동 소화 장치는 화재 감지 시 소화약제를 분사합니다. EDR(이벤트 데이터 레코더)은 충돌 직전의 차량 상태를 기록합니다. 비상 탈출 장치는 전복이나 침수 시 탈출 경로를 확보합니다.',
      ),
      ContentSection(
        title: '점검의 중요성',
        body:
            '사고후장치는 평소에는 작동하지 않아 고장을 알기 어렵습니다. 정기 점검 주기를 반드시 지켜야 합니다. 소화기의 압력 게이지 확인, 비상 해머의 위치 확인 등 간단한 점검이라도 습관화해야 합니다.',
      ),
    ],
    examples: ['차량용 EDR(블랙박스)', '건설기계 자동 소화 장치'],
    cautions: ['소화기 유효기간과 압력을 정기적으로 확인하세요.'],
    relatedIds: ['ck-st-006', 'ck-st-013'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '사고후장치의 위치와 사용법을 미리 숙지하고, 정기 점검을 철저히 하세요.',
    keyTakeaway: '사고후장치는 최후의 안전망이므로 항상 정상 상태를 유지해야 합니다.',
    order: 5,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-006',
    slug: 'emergency-stop',
    title: '비상정지',
    shortDescription: '위급 상황에서 기계를 즉시 멈추는 장치로, 빨간색 버섯형 버튼이 대표적입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '비상정지의 원리',
        body:
            '비상정지 장치는 기계의 모든 동력을 즉시 차단합니다. 빨간색 버섯형 버튼이 국제 표준이며, 한 번 누르면 래칭되어 의도적으로 해제하기 전까지 정지 상태를 유지합니다. 전기적 차단뿐 아니라 공압·유압 에너지도 안전하게 방출해야 합니다.',
      ),
      ContentSection(
        title: '설치 기준',
        body:
            '비상정지 버튼은 작업자가 쉽게 접근할 수 있는 위치에 설치해야 합니다. 대형 기계는 여러 곳에 설치하여 어디서든 즉시 정지할 수 있어야 합니다. 황색 바탕에 적색 버튼이 표준 색상 조합입니다.',
      ),
      ContentSection(
        title: '사용 후 조치',
        body:
            '비상정지 후에는 원인을 파악하고 안전을 확인한 뒤에만 재가동해야 합니다. 비상정지 버튼 해제만으로 기계가 자동 재시작되면 안 되며, 별도의 시작 조작이 필요합니다. 비상정지 회로는 정기적으로 시험해야 합니다.',
      ),
    ],
    examples: ['프레스 기계 비상정지 버튼', '컨베이어 라인 비상정지 풀코드'],
    cautions: ['비상정지 버튼을 일반 정지 용도로 사용하지 마세요.', '비상정지 경로에 장애물을 두지 마세요.'],
    relatedIds: ['ck-st-003', 'ck-st-007'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '비상정지 버튼의 위치를 반드시 사전에 파악하고, 접근 경로를 항상 확보하세요.',
    keyTakeaway: '비상정지는 위급 시 생명을 지키는 최후의 수단이므로 항상 접근 가능해야 합니다.',
    order: 6,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-007',
    slug: 'interlock',
    title: '인터록',
    shortDescription: '안전 조건이 충족되지 않으면 기계 작동을 물리적·전자적으로 차단하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '인터록의 개념',
        body:
            '인터록은 안전 조건이 만족되지 않으면 기계가 작동하지 않도록 하는 연동 장치입니다. 예를 들어 가드가 열려 있으면 모터가 돌지 않습니다. 기계적 인터록과 전기적 인터록이 있으며 함께 사용하면 더 안전합니다.',
      ),
      ContentSection(
        title: '적용 사례',
        body:
            '세탁기는 뚜껑이 열리면 드럼이 회전하지 않습니다. 전자레인지는 문이 닫히지 않으면 마이크로파가 발생하지 않습니다. 산업용 로봇 셀의 안전 울타리 문을 열면 로봇이 자동 정지하는 것도 인터록입니다.',
      ),
      ContentSection(
        title: '인터록 우회 금지',
        body:
            '인터록을 우회하거나 무력화하는 행위는 중대재해의 직접적 원인이 됩니다. 정비 시 인터록 무력화가 필요한 경우에는 반드시 LOTO 절차와 함께 별도의 안전 조치를 취해야 합니다. 인터록 센서와 스위치는 정기적으로 기능을 확인해야 합니다.',
      ),
    ],
    examples: ['안전 울타리 도어 인터록', '프레스 양수 조작 장치'],
    cautions: ['인터록을 절대 우회하지 마세요. 법적 처벌 대상이 될 수 있습니다.'],
    relatedIds: ['ck-st-004', 'ck-st-017'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '인터록 장치를 임의로 무력화하는 것은 법적으로 금지되어 있으며 중대재해의 원인입니다.',
    keyTakeaway: '인터록은 안전 조건을 강제하는 장치이므로 절대 우회해서는 안 됩니다.',
    order: 7,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-008',
    slug: 'safety-cover',
    title: '안전커버',
    shortDescription: '회전체·고온부·고전압부 등 위험 부위를 덮어 접촉을 방지하는 덮개입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '안전커버의 역할',
        body:
            '안전커버는 회전하는 축, 기어, 벨트, 체인 등에 신체가 접촉하는 것을 막습니다. 고온부에서는 화상을, 고전압부에서는 감전을 방지합니다. 파편이 비산하는 것도 차단하여 주변 작업자를 보호합니다.',
      ),
      ContentSection(
        title: '재질과 설계',
        body:
            '안전커버는 충분한 강도를 가진 금속이나 강화 플라스틱으로 제작합니다. 내부 확인이 필요한 곳에는 투명 폴리카보네이트를 사용합니다. 환기가 필요한 부위에는 손가락이 들어가지 않는 크기의 메시를 적용합니다.',
      ),
      ContentSection(
        title: '관리 수칙',
        body:
            '안전커버가 파손되거나 없는 상태에서는 기계를 작동하면 안 됩니다. 정비 후 반드시 커버를 원위치시켜야 하며, 볼트 풀림 여부를 정기적으로 확인합니다. 커버에 금이 가거나 변형이 생기면 즉시 교체해야 합니다.',
      ),
    ],
    examples: ['벨트 풀리 커버', '전기 배전반 커버'],
    cautions: ['커버를 제거한 채 운전하면 끼임·감전 사고 위험이 매우 높습니다.'],
    relatedIds: ['ck-st-004', 'ck-st-016'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '안전커버를 제거한 상태에서 절대 기계를 가동하지 마세요.',
    keyTakeaway: '안전커버는 단순하지만 접촉 사고를 막는 가장 기본적인 보호 장치입니다.',
    order: 8,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-009',
    slug: 'overcurrent-protection',
    title: '과전류보호',
    shortDescription: '전기 회로에 과도한 전류가 흐를 때 자동으로 차단하여 화재와 기기 손상을 방지합니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '과전류가 위험한 이유',
        body:
            '과전류는 전선을 과열시켜 피복이 녹고 화재로 이어질 수 있습니다. 모터에 과전류가 흐르면 코일이 소손되어 고가 장비가 폐기될 수 있습니다. 단락(합선)은 순간적으로 수천 암페어의 전류가 흘러 폭발적 열을 발생시킵니다.',
      ),
      ContentSection(
        title: '보호 장치의 종류',
        body:
            '퓨즈는 과전류 시 내부 금속선이 녹아 회로를 차단하는 일회용 장치입니다. 배선용 차단기(MCCB)는 과전류와 단락 시 자동 차단되며 재투입이 가능합니다. 누전차단기(ELCB/RCD)는 누설 전류를 감지하여 감전 사고를 방지합니다.',
      ),
      ContentSection(
        title: '올바른 사용',
        body:
            '차단기가 반복적으로 트립되면 원인을 파악해야 하며, 더 큰 용량으로 교체하면 안 됩니다. 퓨즈를 철사나 동전으로 대체하는 것은 화재의 직접 원인입니다. 차단기 정격은 전선 허용 전류 이하로 선정해야 합니다.',
      ),
    ],
    examples: ['가정용 누전차단기', '산업용 배선차단기(MCCB)'],
    cautions: ['차단기 용량을 임의로 높이면 전선 과열로 화재 위험이 있습니다.'],
    relatedIds: ['ck-st-010', 'ck-st-018'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '차단기가 반복 트립되면 원인을 반드시 확인하세요. 정격을 임의로 높이지 마세요.',
    keyTakeaway: '과전류보호 장치는 전기 화재와 감전을 막는 필수 안전장치입니다.',
    order: 9,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-010',
    slug: 'overheat-protection',
    title: '과열보호',
    shortDescription: '기계나 전기 장치가 허용 온도를 초과하면 자동으로 차단하거나 경고하는 보호 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '과열의 원인',
        body:
            '과부하 운전, 냉각 계통 고장, 윤활유 부족 등이 과열의 주요 원인입니다. 전기 모터는 연속 정격을 초과하면 코일 온도가 상승합니다. 엔진은 냉각수 부족이나 라디에이터 막힘으로 과열됩니다.',
      ),
      ContentSection(
        title: '보호 방식',
        body:
            '열동형 계전기(서멀 릴레이)는 전류에 의한 발열로 바이메탈이 휘어져 회로를 차단합니다. PTC 서미스터는 모터 코일에 매립되어 온도를 직접 감지합니다. 엔진의 수온 센서는 냉각수 온도를 모니터링하여 과열 시 경고등을 점등합니다.',
      ),
      ContentSection(
        title: '과열 시 대처',
        body:
            '과열 경고가 뜨면 즉시 부하를 줄이거나 기계를 정지시켜야 합니다. 엔진 과열 시 갑자기 냉각수 캡을 열면 고온 증기에 화상을 입을 수 있습니다. 과열 원인을 제거하지 않고 재가동하면 영구적 손상이 발생할 수 있습니다.',
      ),
    ],
    examples: ['모터 서멀 릴레이', '자동차 수온 경고등'],
    cautions: ['과열 경고를 무시하고 운전하면 화재나 엔진 파손으로 이어질 수 있습니다.'],
    relatedIds: ['ck-st-009', 'ck-st-004'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '과열 경고 시 즉시 정지하고, 냉각수 캡을 함부로 열지 마세요. 화상 위험이 있습니다.',
    keyTakeaway: '과열보호는 화재와 장비 파손을 방지하는 핵심 안전 기능입니다.',
    order: 10,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-011',
    slug: 'rops',
    title: '전복보호구조(ROPS)',
    shortDescription: '차량이 전복될 때 운전석 공간을 유지하여 운전자를 보호하는 구조물입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: 'ROPS란',
        body:
            'ROPS(Roll-Over Protective Structure)는 차량 전복 시 운전석이 찌그러지지 않도록 보호하는 강성 구조물입니다. 주로 지게차, 트랙터, 굴착기 등에 설치됩니다. 국제 규격(ISO 3471 등)에 따라 정적·동적 하중 시험을 통과해야 합니다.',
      ),
      ContentSection(
        title: '안전벨트와의 관계',
        body:
            'ROPS는 안전벨트와 함께 사용해야 효과가 있습니다. 전복 시 안전벨트를 매지 않으면 운전자가 ROPS 밖으로 튕겨 나가 오히려 구조물에 깔릴 수 있습니다. ROPS가 있어도 안전벨트 미착용 시 사망률이 크게 높아집니다.',
      ),
      ContentSection(
        title: '관리 요점',
        body:
            'ROPS에 용접이나 구멍 뚫기 등의 개조를 하면 강도가 저하됩니다. 충격을 받아 변형된 ROPS는 보호 기능을 상실하므로 교체해야 합니다. ROPS 볼트의 체결 상태를 정기적으로 확인해야 합니다.',
      ),
    ],
    examples: ['지게차 오버헤드 가드', '트랙터 안전 프레임'],
    cautions: ['ROPS를 임의로 개조하거나 제거하면 전복 시 치명적입니다.'],
    relatedIds: ['ck-st-012', 'ck-st-014'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'ROPS가 있더라도 반드시 안전벨트를 착용하세요. ROPS를 임의 개조하지 마세요.',
    keyTakeaway: 'ROPS는 전복 시 생존 공간을 확보하지만 안전벨트와 함께 써야 효과적입니다.',
    order: 11,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-012',
    slug: 'seatbelt',
    title: '안전벨트',
    shortDescription: '충돌이나 전복 시 탑승자가 좌석에서 이탈하지 않도록 구속하는 안전장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '안전벨트의 원리',
        body:
            '안전벨트는 급격한 감속 시 관성에 의해 앞으로 쏠리는 탑승자를 좌석에 고정합니다. 프리텐셔너는 충돌 순간 벨트를 순간적으로 당겨 밀착시킵니다. 포스리미터는 흉부에 과도한 하중이 가해지지 않도록 벨트 장력을 제어합니다.',
      ),
      ContentSection(
        title: '올바른 착용법',
        body:
            '어깨띠는 쇄골 중앙을 지나 가슴을 대각선으로 횡단해야 합니다. 골반띠는 복부가 아닌 골반뼈 위에 밀착시켜야 합니다. 두꺼운 외투를 입으면 벨트가 느슨해져 보호 효과가 감소하므로 가능하면 외투 안쪽에 벨트를 착용합니다.',
      ),
      ContentSection(
        title: '건설기계에서의 안전벨트',
        body:
            '지게차, 굴착기 등에서도 안전벨트 착용은 필수입니다. 전복 사고 시 안전벨트가 운전자를 ROPS 보호 공간 안에 유지시킵니다. 작업 중 반복 승하차가 불편하더라도 탑승 시 반드시 착용해야 합니다.',
      ),
    ],
    examples: ['3점식 안전벨트', '지게차 허리 벨트'],
    cautions: ['안전벨트를 클립 등으로 임의 해제하면 사고 시 보호받을 수 없습니다.'],
    relatedIds: ['ck-st-011', 'ck-st-013'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '모든 탑승 시 반드시 안전벨트를 착용하세요. 단거리 이동도 예외가 아닙니다.',
    keyTakeaway: '안전벨트는 가장 단순하지만 가장 효과적인 생명 보호 장치입니다.',
    order: 12,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-013',
    slug: 'airbag',
    title: '에어백',
    shortDescription: '충돌 시 순간적으로 팽창하여 탑승자의 머리·상체를 보호하는 보충 안전장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '에어백의 작동 원리',
        body:
            '충돌 감지 센서가 일정 이상의 충격을 감지하면 점화기가 가스 발생제를 연소시킵니다. 발생한 가스가 에어백을 약 0.03초 만에 팽창시킵니다. 에어백은 팽창 후 즉시 가스가 빠져나가면서 충격 에너지를 흡수합니다.',
      ),
      ContentSection(
        title: '종류와 위치',
        body:
            '운전석 에어백은 스티어링 휠 중앙에, 조수석 에어백은 대시보드 안에 내장되어 있습니다. 사이드 에어백은 측면 충돌 시 흉부를, 커튼 에어백은 머리를 보호합니다. 무릎 에어백, 센터 에어백 등 차량에 따라 10개 이상 장착되기도 합니다.',
      ),
      ContentSection(
        title: '주의사항',
        body:
            '에어백은 안전벨트를 보조하는 장치이므로 벨트 없이는 효과가 크게 감소합니다. 어린이를 조수석에 앉히면 에어백 전개 시 오히려 위험할 수 있습니다. 에어백 경고등이 점등되면 시스템 점검을 받아야 합니다.',
      ),
    ],
    examples: ['운전석 전면 에어백', '커튼 에어백'],
    cautions: ['에어백은 안전벨트를 대체하지 않습니다. 반드시 함께 사용하세요.'],
    relatedIds: ['ck-st-012', 'ck-st-014'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '에어백 경고등 점등 시 반드시 점검받으세요. 안전벨트 없이 에어백만으로는 보호가 불충분합니다.',
    keyTakeaway: '에어백은 안전벨트를 보완하는 2차 보호 장치이며, 벨트 착용이 전제입니다.',
    order: 13,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-014',
    slug: 'crash-absorption-structure',
    title: '충돌흡수구조',
    shortDescription: '충돌 에너지를 차체가 변형되면서 흡수하여 탑승자 공간을 보호하는 구조 설계입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '크럼플존의 원리',
        body:
            '차량 앞뒤에 의도적으로 변형되도록 설계한 구역을 크럼플존이라 합니다. 충돌 시 이 구역이 찌그러지면서 충격 에너지를 흡수합니다. 탑승자 공간(캐빈)은 고강도 강재로 만들어 변형을 최소화합니다.',
      ),
      ContentSection(
        title: '설계 원리',
        body:
            '차체 프레임은 충격 흡수 구간과 강성 유지 구간으로 나뉩니다. 충격 하중이 분산되도록 로드 패스(하중 전달 경로)를 설계합니다. 초고장력 강판(핫스탬핑)을 적용하여 가벼우면서도 강한 캐빈을 구현합니다.',
      ),
      ContentSection(
        title: '사고 후 수리',
        body:
            '크럼플존이 작동(변형)한 차량은 구조적 안전성이 저하됩니다. 단순 외판 수리만으로는 원래의 충돌 흡수 성능을 복원할 수 없습니다. 심각한 구조 변형 시에는 전문 판정을 받아 폐차 여부를 결정해야 합니다.',
      ),
    ],
    examples: ['자동차 크럼플존', '고속철도 충격흡수 구조'],
    cautions: ['사고 후 차체 구조 수리는 반드시 공인 정비소에서 진행하세요.'],
    relatedIds: ['ck-st-013', 'ck-st-012'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '심하게 변형된 차량은 충돌 흡수 성능이 저하되므로 전문가 판정을 받으세요.',
    keyTakeaway: '충돌흡수구조는 차체가 대신 찌그러져 탑승자를 지키는 수동 안전의 핵심입니다.',
    order: 14,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-015',
    slug: 'pto-guard',
    title: 'PTO 방호',
    shortDescription: '동력인출장치(PTO) 축의 고속 회전에 의한 끼임 사고를 방지하는 보호 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: 'PTO란',
        body:
            'PTO(Power Take-Off)는 트랙터 등의 엔진 동력을 외부 작업기로 전달하는 장치입니다. 보통 540rpm 또는 1000rpm으로 회전하며, 맨손으로 접촉하면 순식간에 감겨 들어갑니다. PTO 사고는 농기계 사망 사고의 주요 원인 중 하나입니다.',
      ),
      ContentSection(
        title: '방호 장치',
        body:
            'PTO 축에는 마스터 실드(고정형 덮개)를 씌워야 합니다. 구동축에는 회전하지 않는 외부 덮개(시일드)가 장착됩니다. 작업기 연결부에도 별도의 가드를 설치하여 접근을 차단해야 합니다.',
      ),
      ContentSection(
        title: '안전 수칙',
        body:
            'PTO가 회전 중일 때는 절대 가까이 가지 마세요. 헐렁한 옷, 장갑 끝, 머리카락 등이 감길 수 있습니다. PTO 축 연결·분리 작업은 반드시 엔진을 끈 상태에서 수행해야 합니다.',
      ),
    ],
    examples: ['트랙터 PTO 마스터 실드', '로터리 작업기 PTO 가드'],
    cautions: ['PTO 회전 중 접근은 절대 금지입니다. 사망 사고로 직결됩니다.'],
    relatedIds: ['ck-st-008', 'ck-st-016'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'PTO 회전 중에는 절대 접근하지 마세요. 헐렁한 옷이나 장갑 착용을 피하세요.',
    keyTakeaway: 'PTO는 고속 회전 동력 전달 장치이므로 방호 덮개 없이 사용하면 치명적입니다.',
    order: 15,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-016',
    slug: 'anti-entanglement',
    title: '끼임방지',
    shortDescription: '기계의 회전부·압착부·전단부 등에 신체가 끼이는 사고를 방지하는 안전 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '끼임 사고의 위험성',
        body:
            '끼임 사고는 산업 현장 사망 사고의 큰 비중을 차지합니다. 회전하는 롤러, 기어, 컨베이어 등에 손이나 옷이 말려들면 순식간에 중상을 입습니다. 저속 회전이라도 큰 토크를 가진 기계는 매우 위험합니다.',
      ),
      ContentSection(
        title: '방지 대책',
        body:
            '물리적 가드로 위험 부위를 차단하는 것이 가장 기본적인 대책입니다. 양수 조작 장치는 두 손을 모두 사용해야 기계가 작동하므로 손이 위험 구역에 들어가는 것을 방지합니다. 풀백 장치는 기계 작동 시 자동으로 작업자의 손을 당겨 빼줍니다.',
      ),
      ContentSection(
        title: '작업자 행동 수칙',
        body:
            '기계 가동 중 회전부에 절대 손을 넣지 마세요. 헐렁한 옷, 넥타이, 장갑 끈 등은 감김 위험이 높으므로 제거하거나 단정히 정리하세요. 장갑 착용이 금지된 기계(드릴 프레스 등)에서는 맨손으로 작업해야 합니다.',
      ),
    ],
    examples: ['프레스 양수 조작 장치', '컨베이어 닙 포인트 가드'],
    cautions: ['회전 기계 근처에서는 장갑·헐렁한 옷 착용에 각별히 주의하세요.'],
    relatedIds: ['ck-st-008', 'ck-st-015'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '회전하는 기계 부위에 절대 손을 넣지 마세요. 기계 정지 후 작업하세요.',
    keyTakeaway: '끼임 사고는 순식간에 일어나므로 물리적 방호와 작업 수칙 준수가 필수입니다.',
    order: 16,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-017',
    slug: 'loto',
    title: '잠금-표찰(LOTO)',
    shortDescription: '정비·수리 시 에너지원을 차단하고 잠금·표시하여 예기치 않은 기계 가동을 방지하는 절차입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: 'LOTO란',
        body:
            'LOTO(Lockout/Tagout)는 기계 정비 시 모든 에너지원을 차단하고, 차단 장치에 자물쇠(Lockout)와 경고 표지(Tagout)를 부착하는 안전 절차입니다. 전기뿐 아니라 유압, 공압, 중력, 열 등 모든 잠재 에너지를 대상으로 합니다. LOTO 미이행은 정비 중 사망 사고의 주요 원인입니다.',
      ),
      ContentSection(
        title: '절차',
        body:
            '먼저 기계를 정상 정지시키고 모든 에너지원을 차단합니다. 차단 장치에 개인 자물쇠를 걸고 이름이 적힌 태그를 부착합니다. 잔류 에너지(축압기, 플라이휠 등)를 방출하고, 정말 에너지가 차단되었는지 확인합니다.',
      ),
      ContentSection(
        title: '해제 원칙',
        body:
            '자물쇠는 반드시 설치한 본인만 해제할 수 있습니다. 작업이 완료되면 공구·작업자 위치를 확인한 후 역순으로 해제합니다. 다른 사람의 자물쇠를 관리자 권한으로 제거하는 것은 최후의 수단이며 엄격한 절차가 필요합니다.',
      ),
    ],
    examples: ['전기 차단기 잠금 장치', '밸브 잠금 장치'],
    cautions: ['다른 사람의 LOTO를 임의로 제거하면 절대 안 됩니다.'],
    relatedIds: ['ck-st-006', 'ck-st-007'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '정비 작업 전 반드시 LOTO 절차를 수행하세요. LOTO 없는 정비는 생명을 위협합니다.',
    keyTakeaway: 'LOTO는 정비 중 예기치 않은 기계 가동을 막는 가장 중요한 안전 절차입니다.',
    order: 17,
  ),
  CommonKnowledgeEntry(
    id: 'ck-st-018',
    slug: 'high-voltage-safety',
    title: '고전압안전',
    shortDescription: '전기차·하이브리드차 및 산업 장비의 고전압 시스템에서 감전을 방지하는 안전 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '고전압의 위험성',
        body:
            '전기차의 배터리는 400V~800V의 고전압을 사용하며, 인체에 치명적입니다. 42V 이상의 직류 전압은 감전 사망을 일으킬 수 있습니다. 고전압 회로는 주황색 케이블과 경고 라벨로 표시됩니다.',
      ),
      ContentSection(
        title: '보호 장치',
        body:
            '고전압 인터록은 커넥터 분리 시 자동으로 전압을 차단합니다. 절연 모니터링 시스템은 절연 저항이 떨어지면 경고를 발생시킵니다. 서비스 플러그를 제거하면 배터리 팩의 고전압 회로가 물리적으로 분리됩니다.',
      ),
      ContentSection(
        title: '작업 시 안전 수칙',
        body:
            '고전압 부품 작업은 반드시 자격을 갖춘 전문가만 수행해야 합니다. 절연 장갑, 절연 공구 등 전용 보호구를 착용해야 합니다. 사고 차량의 고전압 시스템은 손상되어 있을 수 있으므로 구조 시에도 감전에 주의해야 합니다.',
      ),
    ],
    examples: ['전기차 서비스 플러그', '고전압 절연 장갑'],
    cautions: ['주황색 케이블은 고전압을 의미합니다. 자격 없이 절대 만지지 마세요.'],
    relatedIds: ['ck-st-009', 'ck-st-017'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '고전압 부품은 자격을 갖춘 전문가만 취급해야 합니다. 주황색 케이블을 만지지 마세요.',
    keyTakeaway: '고전압은 눈에 보이지 않지만 치명적이므로 자격과 장비 없이 접근해서는 안 됩니다.',
    order: 18,
  ),
];
