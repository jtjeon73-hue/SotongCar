import 'models.dart';

const _adasNote = 'ADAS는 운전 보조 기능이며 완전 자율주행이 아닙니다. 제조사마다 명칭과 작동 범위가 다를 수 있습니다.';

final List<CommonKnowledgeEntry> ckAdvancedVehicleTechEntries = [
  CommonKnowledgeEntry(
    id: 'ck-avt-001',
    slug: 'abs',
    title: 'ABS (잠김 방지 제동 장치)',
    shortDescription: '급제동 시 바퀴가 잠기지 않도록 제동력을 자동 조절하여 조향 능력을 유지하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'ABS는 Anti-lock Braking System의 약자로, 한글로는 잠김 방지 제동 장치라 합니다. 독일어 Antiblockiersystem에서 유래했습니다. 현재 대부분의 승용차와 상용차에 기본 장착됩니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '급제동 시 바퀴가 잠기려 하면 ABS가 초당 수십 회 제동력을 조절합니다. 브레이크 페달에 진동(펄스)이 느껴지면 ABS가 작동 중인 것입니다. 이 진동은 정상이며 발을 떼지 말고 꾸준히 밟아야 합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'ABS는 급제동 중에도 핸들 조작이 가능하게 하여 장애물을 피할 수 있게 합니다. 바퀴 잠김으로 인한 타이어 편마모도 방지합니다. 다만 제동 거리 자체를 줄여주지는 않으며, 노면 상태에 따라 달라집니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'ABS 경고등은 시동 시 점등 후 꺼지는 것이 정상입니다. 주행 중 점등되면 ABS 시스템에 이상이 있다는 의미입니다. ABS 고장 시에도 일반 브레이크는 작동하지만 바퀴 잠김 방지 기능은 비활성화됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '극저속(약 5km/h 이하)에서는 ABS가 작동하지 않을 수 있습니다. 타이어 공기압이 불균일하면 센서가 오작동할 수 있습니다. ABS 경고등이 켜진 상태에서는 ABS가 비활성화되어 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'ABS가 있으면 제동 거리가 줄어든다고 생각하기 쉽지만, 주 목적은 조향 능력 유지입니다. 비포장도로나 눈길에서는 오히려 제동 거리가 길어질 수 있습니다. ABS 작동 시 페달 진동을 고장으로 오해하고 발을 떼는 경우가 있는데, 계속 밟아야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body:
            '$_adasNote ABS가 있더라도 충분한 안전거리를 유지해야 합니다. 빗길·빙판에서는 제동 성능이 크게 저하되므로 감속 운전이 필수입니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'ABS는 ESC(전자 안정성 제어), TCS(구동력 제어)의 기반 기술입니다. ABS의 유압 모듈레이터와 바퀴 속도 센서를 공유하며, ESC와 TCS가 추가 제어 로직을 더한 것입니다.',
      ),
    ],
    examples: ['빗길 급제동 시 조향 유지', '눈길 제동 시 바퀴 잠김 방지'],
    cautions: ['ABS 작동 시 페달 진동은 정상입니다. 발을 떼지 마세요.'],
    relatedIds: ['ck-avt-002', 'ck-avt-003'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'ABS는 제동 거리를 줄여주지 않습니다. 충분한 안전거리를 유지하세요.',
    keyTakeaway: 'ABS는 급제동 시 바퀴 잠김을 방지하여 조향 능력을 유지하는 안전 기술입니다.',
    order: 1,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-002',
    slug: 'esc',
    title: 'ESC (전자 안정성 제어)',
    shortDescription: '급격한 방향 전환이나 미끄러운 노면에서 차량 자세를 안정시키는 제어 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'ESC는 Electronic Stability Control의 약자이며, 전자 안정성 제어 장치입니다. 제조사에 따라 ESP, VSA, VSC, DSC 등 다양한 이름으로 불립니다. 기능은 본질적으로 동일합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '급격한 차선 변경이나 커브에서 차량이 미끄러지려 할 때 작동합니다. 요 레이트 센서와 조향각 센서로 운전자 의도와 실제 차량 움직임을 비교합니다. 차이가 발생하면 개별 바퀴에 선택적으로 제동을 걸고 엔진 출력을 조절합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'ESC는 오버스티어(뒷바퀴 미끄러짐)와 언더스티어(앞바퀴 미끄러짐)를 모두 보정합니다. 갑작스러운 장애물 회피 시 차량 전복을 방지합니다. 빗길이나 눈길에서 주행 안정성을 크게 높여줍니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'ESC가 작동 중이면 차량 미끄러짐 모양 경고등이 깜빡입니다. ESC OFF 표시등이 점등되면 시스템이 꺼져 있다는 의미입니다. ESC 경고등이 계속 켜져 있으면 시스템 점검이 필요합니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            'ESC를 수동으로 끈 경우에는 작동하지 않습니다. 타이어 규격이 다르거나 스페어 타이어 사용 시 오작동할 수 있습니다. 물리적 한계를 초과하는 극단적 상황에서는 ESC로도 제어할 수 없습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'ESC가 있으면 미끄러지지 않는다고 생각하기 쉽지만, 물리적 접지력의 한계를 넘을 수는 없습니다. 겨울철 ESC를 끄고 운전하는 것은 매우 위험합니다. ESC는 속도를 줄여주므로 불필요하게 끄지 않아야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote ESC를 끄면 미끄러짐 위험이 급격히 증가합니다. 특별한 이유 없이 ESC를 끄지 마세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'ESC는 ABS와 TCS를 기반으로 하며, 요 레이트 센서와 횡가속도 센서가 추가됩니다. 최신 차량에서는 ESC 데이터를 ADAS 시스템이 활용하기도 합니다.',
      ),
    ],
    examples: ['빗길 커브 주행 시 자세 제어', '급차선 변경 시 전복 방지'],
    cautions: ['ESC를 불필요하게 끄지 마세요.'],
    relatedIds: ['ck-avt-001', 'ck-avt-003'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'ESC는 물리 법칙의 한계를 넘을 수 없습니다. 과속과 급조작을 피하세요.',
    keyTakeaway: 'ESC는 차량 미끄러짐을 감지하고 자동 보정하여 주행 안정성을 높이는 핵심 안전 기술입니다.',
    order: 2,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-003',
    slug: 'tcs',
    title: 'TCS (구동력 제어 장치)',
    shortDescription: '출발이나 가속 시 구동 바퀴의 공회전을 방지하여 접지력을 확보하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'TCS는 Traction Control System의 약자이며, 구동력 제어 장치라 합니다. 제조사에 따라 TRC, ASR 등으로 불리기도 합니다. ABS와 함께 차량 안정성의 기본 구성 요소입니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '미끄러운 노면에서 출발하거나 급가속할 때 구동 바퀴가 헛도는 것을 감지합니다. 엔진 출력을 줄이거나 헛도는 바퀴에 제동을 걸어 접지력을 회복합니다. 눈길, 빗길, 비포장도로에서 특히 유용합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'TCS는 출발 시 바퀴 공회전으로 인한 차량 쏠림을 방지합니다. 가속 중 미끄러짐을 줄여 안정적인 주행을 돕습니다. 타이어 마모도 균일하게 유지하는 데 기여합니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'TCS 작동 시 미끄러짐 표시등이 깜빡이거나 TCS 아이콘이 점멸합니다. TCS OFF 표시등이 켜지면 시스템이 비활성화된 상태입니다. 지속적으로 경고등이 켜지면 정비가 필요합니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '수동으로 TCS를 끈 경우 작동하지 않습니다. 깊은 눈이나 진흙에 빠졌을 때는 TCS가 오히려 탈출을 방해할 수 있어 끄는 것이 나을 수 있습니다. 타이어 규격이 다르면 오작동할 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '모든 미끄러운 상황에서 TCS를 켜 두는 것이 최선은 아닙니다. 깊은 눈이나 모래에서는 의도적 휠스핀이 탈출에 도움이 되므로 TCS를 잠시 끄는 것이 유리합니다. 단, 일반 도로에서는 항상 켜두세요.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote TCS는 접지력 한계를 넘을 수 없으므로 빙판에서의 과신은 금물입니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'TCS는 ABS의 바퀴 속도 센서와 유압 모듈레이터를 공유합니다. ESC와 통합되어 차량 안정성 제어의 일부로 작동합니다.',
      ),
    ],
    examples: ['눈길 출발 시 바퀴 공회전 방지', '빗길 가속 시 미끄러짐 제어'],
    cautions: ['일반 도로에서는 TCS를 끄지 마세요.'],
    relatedIds: ['ck-avt-001', 'ck-avt-002'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'TCS는 접지력 한계를 넘을 수 없습니다. 미끄러운 노면에서는 감속 운전하세요.',
    keyTakeaway: 'TCS는 구동 바퀴의 공회전을 방지하여 출발과 가속 안정성을 확보합니다.',
    order: 3,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-004',
    slug: 'tpms',
    title: 'TPMS (타이어 공기압 경보)',
    shortDescription: '타이어 공기압이 부족하면 경고하여 타이어 이탈·파열 사고를 예방하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'TPMS는 Tire Pressure Monitoring System의 약자이며, 타이어 공기압 경보 장치입니다. 직접식은 각 타이어에 센서를 장착하고, 간접식은 ABS 센서를 활용합니다. 국내에서는 직접식이 의무화되어 있습니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '타이어 공기압이 규정 대비 약 25% 이상 낮아지면 경고등이 점등됩니다. 주행 중 펑크나 서서히 빠지는 공기압 저하를 조기에 감지합니다. 계절 변화로 공기압이 자연 변동할 때도 알려줍니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'TPMS는 공기압 부족으로 인한 타이어 파열, 편마모, 연비 악화를 예방합니다. 적정 공기압 유지는 제동 성능과 조향 안정성에도 직접적으로 영향을 미칩니다. 직접식은 개별 타이어의 실시간 공기압을 표시해줍니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'TPMS 경고등은 타이어 단면에 느낌표(!) 형태입니다. 점등되면 가능한 빨리 공기압을 확인해야 합니다. 경고등이 깜빡이면 TPMS 센서 자체의 고장일 수 있습니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '센서 배터리가 소진되면 해당 타이어의 공기압을 감지하지 못합니다. 간접식은 4개 타이어가 동시에 빠지면 감지하지 못할 수 있습니다. 타이어 교체나 로테이션 후 센서 재등록이 필요한 경우가 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'TPMS가 경고하지 않으면 공기압이 정상이라고 단정하면 안 됩니다. 간접식은 느린 공기압 저하를 늦게 감지할 수 있습니다. 정기적인 육안 확인과 게이지 측정을 병행해야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote TPMS 경고 시 즉시 안전한 곳에 정차하여 타이어 상태를 확인하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'TPMS 데이터는 ESC, ABS 등과 연동되어 차량 안정성 제어에 활용됩니다. 런플랫 타이어 장착 차량에서는 TPMS가 특히 중요합니다.',
      ),
    ],
    examples: ['고속도로 주행 중 펑크 조기 경고', '겨울철 공기압 저하 알림'],
    cautions: ['TPMS 경고를 무시하고 주행하면 타이어 파열 위험이 있습니다.'],
    relatedIds: ['ck-avt-001', 'ck-avt-002'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning:
        'TPMS 경고 시 즉시 공기압을 확인하세요. 공기압 부족 상태로 고속 주행하면 타이어가 파열될 수 있습니다.',
    keyTakeaway: 'TPMS는 공기압 이상을 조기에 알려 타이어 사고를 예방하는 안전 장치입니다.',
    order: 4,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-005',
    slug: 'aeb',
    title: 'AEB (자동 긴급 제동)',
    shortDescription: '전방 충돌 위험 시 운전자가 대응하지 못하면 자동으로 브레이크를 작동시키는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'AEB는 Autonomous Emergency Braking의 약자이며, 자동 긴급 제동 장치입니다. 제조사에 따라 긴급 제동 보조, 전방 충돌방지 보조 등으로 불립니다. 카메라, 레이더, 또는 양쪽 모두를 사용하여 전방을 감시합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '전방 차량이나 보행자와 충돌이 임박했는데 운전자가 제동하지 않으면 자동으로 브레이크를 겁니다. 먼저 경고음과 시각 경고를 보내고, 반응이 없으면 부분 제동, 이어 완전 제동을 수행합니다. 저속에서는 충돌을 완전히 회피할 수도 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'AEB는 운전자의 부주의나 반응 지연을 보완하여 충돌 피해를 줄입니다. 완전히 멈추지 못하더라도 속도를 크게 낮춰 피해를 경감합니다. 보행자, 자전거, 교차 차량 등을 감지하는 기능도 확대되고 있습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '전방 충돌 경고 시 빨간색 차량 충돌 아이콘과 경고음이 동시에 발생합니다. AEB가 개입하여 제동하면 강한 경고음과 함께 브레이크가 작동합니다. AEB 비활성화 시 관련 표시등이 켜집니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '악천후(폭우, 짙은 안개, 강한 역광)에서는 카메라·레이더 성능이 저하됩니다. 센서가 오염(눈, 진흙)되면 작동하지 않을 수 있습니다. 옆에서 급히 끼어드는 차량이나 매우 빠른 속도 차이에서는 대응이 제한됩니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'AEB가 모든 충돌을 막아준다고 과신해서는 안 됩니다. 시스템 작동 조건 밖의 상황에서는 개입하지 못합니다. AEB는 운전자의 제동을 대체하는 것이 아니라 보조하는 장치입니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote AEB를 과신하지 말고 항상 전방을 주시하며 안전거리를 유지하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'AEB는 FCW(전방 충돌 경고)를 기반으로 하며, SCC(스마트 크루즈 컨트롤)와 센서를 공유합니다. ABS, ESC와 연동하여 최적의 제동력을 발휘합니다.',
      ),
    ],
    examples: ['전방 차량 급정거 시 자동 제동', '보행자 횡단 감지 긴급 제동'],
    cautions: ['AEB는 보조 장치입니다. 운전자가 직접 제동하는 것이 항상 우선입니다.'],
    relatedIds: ['ck-avt-006', 'ck-avt-010'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'AEB는 모든 상황에서 작동하지 않습니다. 전방 주시와 안전거리 유지가 필수입니다.',
    keyTakeaway: 'AEB는 충돌 직전 자동 제동으로 피해를 줄이는 보조 안전 장치입니다.',
    order: 5,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-006',
    slug: 'fcw',
    title: 'FCW (전방 충돌 경고)',
    shortDescription: '전방 차량이나 장애물과 충돌 위험을 감지하여 운전자에게 경고하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'FCW는 Forward Collision Warning의 약자이며, 전방 충돌 경고 장치입니다. AEB와 달리 경고만 하고 자동 제동은 하지 않습니다. 대부분의 현대 차량에서 AEB와 함께 제공됩니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '전방 차량과의 거리가 급격히 줄어들 때 경고를 발합니다. 카메라와 레이더로 상대 속도와 거리를 계산합니다. 충돌까지 남은 시간(TTC)이 임계값 이하로 떨어지면 경고가 시작됩니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'FCW는 운전자에게 제동 또는 회피 조작을 할 시간적 여유를 줍니다. 졸음이나 부주의로 전방 상황을 놓쳤을 때 중요한 안전망 역할을 합니다. 경고 민감도를 근거리·원거리로 조절할 수 있는 차종도 있습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '전방 충돌 위험 시 빨간색 경고 아이콘이 HUD나 계기판에 표시됩니다. 동시에 경고음이 발생하며, 일부 차종은 안전벨트 진동으로 촉각 경고도 합니다. 시스템 비활성화 시 FCW OFF 표시가 나타납니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '센서(카메라·레이더) 시야가 가려지면 작동하지 않습니다. 급커브 구간에서는 가드레일 등을 잘못 감지할 수 있습니다. 매우 작은 물체나 저높이 장애물은 감지하지 못할 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'FCW는 경고만 하므로 운전자가 직접 브레이크를 밟아야 합니다. 경고가 자주 울린다고 끄면 실제 위험 상황에서 보호받지 못합니다. FCW 경고가 없다고 안전한 것은 아닙니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote FCW 경고를 무시하지 말고 즉시 전방 상황을 확인하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'FCW는 AEB의 전 단계로, AEB가 없는 차량에서도 독립적으로 제공될 수 있습니다. SCC(스마트 크루즈 컨트롤)와 센서를 공유합니다.',
      ),
    ],
    examples: ['고속도로 주행 중 전방 차량 급감속 경고', '정체 구간 접근 경고'],
    cautions: ['FCW 경고를 끄거나 무시하지 마세요.'],
    relatedIds: ['ck-avt-005', 'ck-avt-010'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'FCW는 경고만 제공합니다. 경고 시 즉시 브레이크를 밟으세요.',
    keyTakeaway: 'FCW는 전방 충돌 위험을 미리 경고하여 운전자의 대응 시간을 확보합니다.',
    order: 6,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-007',
    slug: 'ldw',
    title: 'LDW (차선 이탈 경고)',
    shortDescription: '차량이 차선을 벗어나려 할 때 운전자에게 경고하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'LDW는 Lane Departure Warning의 약자이며, 차선 이탈 경고 장치입니다. 카메라로 차선을 인식하고 방향지시등 없이 차선을 벗어나면 경고합니다. 경고 방식은 경고음, 진동, 시각 표시 등입니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '일정 속도(보통 60km/h) 이상에서 방향지시등 조작 없이 차선을 넘을 때 작동합니다. 졸음운전이나 부주의로 차선을 이탈하려 할 때 유용합니다. 방향지시등을 켜고 차선을 변경하면 경고하지 않습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'LDW는 졸음이나 부주의로 인한 차선 이탈을 조기에 알려줍니다. 고속도로처럼 차선 이탈이 큰 사고로 이어지는 환경에서 특히 중요합니다. 단, 스티어링을 직접 조작하지는 않습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '차선 이탈 시 차선 모양 아이콘이 깜빡이며 경고음이 발생합니다. 정상 주행 시에는 녹색, 이탈 시에는 적색 또는 황색으로 표시됩니다. 시스템 비활성화 시 LDW OFF가 표시됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '차선이 지워지거나 눈으로 덮이면 인식하지 못합니다. 비·눈·안개로 카메라 시야가 제한되면 작동하지 않습니다. 저속이나 급커브 구간에서는 비활성화됩니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'LDW는 경고만 하며 차선 유지 조향(LKA)과는 다릅니다. 공사 구간의 임시 차선이나 복잡한 도로에서는 오경고가 발생할 수 있습니다. 모든 도로 조건에서 완벽하게 작동하는 것은 아닙니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote LDW 경고가 반복되면 피로 상태일 수 있으므로 휴식을 취하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'LDW는 LKA(차선 유지 보조), LFA(차로 중앙 유지)의 기반 기술입니다. 카메라 기반 차선 인식 기술을 FCW, AEB 등과 공유합니다.',
      ),
    ],
    examples: ['고속도로에서 졸음으로 차선 이탈 시 경고', '차선 변경 깜빡이 미사용 시 경고'],
    cautions: ['LDW가 반복 경고하면 졸음의 신호일 수 있습니다. 휴식하세요.'],
    relatedIds: ['ck-avt-008', 'ck-avt-009'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'LDW는 경고만 합니다. 직접 조향을 해야 하며, 차선 변경 시 반드시 방향지시등을 사용하세요.',
    keyTakeaway: 'LDW는 부주의로 인한 차선 이탈을 경고하여 측면 충돌 사고를 예방합니다.',
    order: 7,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-008',
    slug: 'lka',
    title: 'LKA (차선 유지 보조)',
    shortDescription: '차선을 이탈하려 할 때 스티어링을 자동으로 조작하여 차선 안으로 되돌리는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'LKA는 Lane Keeping Assist의 약자이며, 차선 유지 보조 장치입니다. LDW가 경고만 하는 것과 달리 LKA는 실제 조향에 개입합니다. 단, 운전자의 조향을 보조하는 것이지 대체하는 것은 아닙니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '방향지시등 없이 차선 경계를 넘으려 할 때 스티어링을 부드럽게 돌려 차선 안으로 복귀시킵니다. 일정 속도 이상에서 작동하며, 운전자가 스티어링을 잡고 있어야 합니다. 조향 토크가 가볍게 느껴지며, 강한 힘으로 스티어링을 돌리면 보조가 해제됩니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'LKA는 졸음이나 일시적 부주의 시 차선 이탈을 물리적으로 방지합니다. 고속도로 장거리 운전 시 피로를 줄이는 데 도움이 됩니다. 그러나 운전자의 주의력을 대체하지는 않습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'LKA 작동 시 핸들 모양 아이콘이 녹색으로 표시됩니다. 조향 개입 시 아이콘이 변하고 경고음이 날 수 있습니다. 운전자가 핸들을 잡지 않으면 단계적 경고 후 시스템이 해제됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '차선이 불명확하거나 지워진 곳에서는 작동하지 않습니다. 급커브, 비포장도로, 공사 구간에서는 비활성화됩니다. 운전자가 핸들에서 손을 뗀 상태가 지속되면 시스템이 해제됩니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'LKA가 있으면 핸들에서 손을 떼도 된다고 생각하면 절대 안 됩니다. LKA는 보조 기능이며 자율주행이 아닙니다. 시스템 한계 상황에서는 즉시 운전자가 개입해야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote LKA에 의존하여 핸들에서 손을 떼거나 주의를 소홀히 하지 마세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'LKA는 LDW의 발전형이며, LFA(차로 중앙 유지)와 SCC를 결합하면 고속도로 주행 보조가 됩니다. 카메라 기반 차선 인식을 활용합니다.',
      ),
    ],
    examples: ['고속도로에서 차선 이탈 시 자동 복귀 조향', '졸음 시 차선 이탈 방지'],
    cautions: ['LKA가 작동 중이라도 반드시 핸들을 잡고 있어야 합니다.'],
    relatedIds: ['ck-avt-007', 'ck-avt-009'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'LKA는 보조 기능입니다. 항상 핸들을 잡고 전방을 주시하세요.',
    keyTakeaway: 'LKA는 차선 이탈 시 조향을 보조하지만, 자율주행이 아니므로 운전자 주의가 필수입니다.',
    order: 8,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-009',
    slug: 'lfa',
    title: 'LFA (차로 중앙 유지)',
    shortDescription: '차선 중앙을 따라 주행하도록 스티어링을 지속적으로 보조하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'LFA는 Lane Following Assist의 약자이며, 차로 중앙 유지 보조 장치입니다. LKA가 이탈 시에만 개입하는 반면, LFA는 평상시에도 차선 중앙을 유지하도록 지속적으로 조향합니다. 제조사마다 차로 유지, 차선 추종 등 다양한 이름을 사용합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '고속도로나 자동차 전용도로에서 SCC와 함께 활성화하면 차선 중앙을 유지하며 주행합니다. 완만한 커브에서도 스티어링을 자동으로 조절합니다. 차선이 사라지면 앞 차량을 추종하는 방식으로 보완하기도 합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'LFA는 장거리 고속도로 주행 시 운전 피로를 크게 줄여줍니다. 지속적인 미세 조향이 필요한 상황에서 편의성을 높입니다. 다만 운전자의 감시와 즉각적인 개입 준비가 항상 필요합니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '차선 인식 상태에 따라 차선 아이콘이 녹색(활성), 회색(비활성)으로 표시됩니다. LFA 작동 중 핸들 아이콘이 녹색으로 나타납니다. 핸들에서 손을 떼면 단계적 경고가 발생합니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '차선이 보이지 않고 앞 차량도 없는 상황에서는 해제됩니다. 급커브, 분기점, 톨게이트 구간에서는 비활성화됩니다. 운전자 핸들 잡기를 감지하지 못하면 시스템이 경고 후 해제됩니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'LFA는 자율주행이 아닙니다. 끊임없이 전방을 주시해야 하며, 핸들에서 손을 떼면 안 됩니다. 도심 복잡한 도로, 비보호 좌회전 등의 상황에서는 사용하지 않아야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote LFA 사용 중에도 운전자는 항상 주행 상황을 감시하고 즉시 개입할 준비를 해야 합니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'LFA는 LKA의 발전형이며, SCC와 결합하면 고속도로 주행 보조(HDA) 기능이 됩니다. 카메라와 전방 레이더 데이터를 통합합니다.',
      ),
    ],
    examples: ['고속도로 장거리 주행 시 차선 중앙 유지', 'SCC + LFA 결합 주행'],
    cautions: ['LFA는 자율주행이 아닙니다. 반드시 핸들을 잡고 전방을 주시하세요.'],
    relatedIds: ['ck-avt-008', 'ck-avt-010'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'LFA는 운전 보조 기능이며 자율주행이 아닙니다. 항상 전방을 주시하세요.',
    keyTakeaway: 'LFA는 차선 중앙 유지를 보조하지만 자율주행이 아니므로 운전자 감시가 필수입니다.',
    order: 9,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-010',
    slug: 'scc',
    title: 'SCC (스마트 크루즈 컨트롤)',
    shortDescription: '설정 속도를 유지하면서 앞 차와의 거리를 자동으로 조절하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'SCC는 Smart Cruise Control의 약자이며, 어댑티브 크루즈 컨트롤(ACC)이라고도 합니다. 레이더와 카메라로 앞 차와의 거리를 측정하고 속도를 자동 조절합니다. 일반 크루즈 컨트롤에 선행 차량 추종 기능이 추가된 것입니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '고속도로에서 설정 속도와 앞 차 거리를 지정하면 자동으로 속도를 조절합니다. 앞 차가 감속하면 따라 감속하고, 앞 차가 사라지면 설정 속도까지 가속합니다. 정차까지 가능한 Stop & Go 기능이 포함된 차종도 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'SCC는 장거리 운전 시 가감속 피로를 줄여줍니다. 정체 구간에서 Stop & Go 기능은 반복적인 브레이크 조작을 줄여줍니다. 연비 향상에도 도움이 되는 경우가 많습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '설정 속도와 거리 단계가 계기판에 표시됩니다. 앞 차 추종 중에는 차량 아이콘이 나타납니다. SCC 비활성화 시 관련 아이콘이 소등됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '급커브, 가파른 내리막에서는 속도 제어가 부정확할 수 있습니다. 끼어드는 차량에 대한 반응이 느릴 수 있습니다. 레이더나 카메라가 오염되면 시스템이 해제될 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'SCC가 앞 차를 항상 감지한다고 과신해서는 안 됩니다. 정지된 차량은 감지하지 못하는 경우가 있습니다. SCC는 자율주행이 아니며 운전자의 감시가 필수입니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote SCC 사용 중에도 브레이크에 발을 가까이 두고 즉시 개입할 준비를 하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'SCC는 AEB, FCW와 레이더·카메라를 공유합니다. LFA와 결합하면 고속도로 주행 보조(HDA) 기능을 구현합니다.',
      ),
    ],
    examples: ['고속도로 정속 주행 및 앞 차 추종', '정체 구간 Stop & Go'],
    cautions: ['SCC는 정지 차량을 감지하지 못할 수 있습니다. 항상 전방을 주시하세요.'],
    relatedIds: ['ck-avt-005', 'ck-avt-009'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'SCC는 자율주행이 아닙니다. 정지 차량 미감지 등 한계가 있으므로 항상 전방을 주시하세요.',
    keyTakeaway: 'SCC는 앞 차와의 거리를 자동 유지하지만, 운전자의 주의력을 대체하지 않습니다.',
    order: 10,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-011',
    slug: 'bca',
    title: 'BCA (후측방 충돌방지 보조)',
    shortDescription: '차선 변경 시 후측방 차량과의 충돌을 방지하기 위해 경고하고 제동을 보조하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'BCA는 Blind-spot Collision-avoidance Assist의 약자이며, 후측방 충돌방지 보조 장치입니다. BSA, BSM 등 제조사마다 명칭이 다릅니다. 사이드미러 사각지대의 차량을 감지합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '후측방 감지 센서(레이더)가 옆 차선의 차량을 감지하면 사이드미러에 경고등이 점등됩니다. 이 상태에서 방향지시등을 켜거나 차선을 변경하려 하면 경고음이 울립니다. 일부 차종은 제동까지 개입하여 충돌을 회피합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'BCA는 사이드미러의 사각지대에 있는 차량을 알려줘 차선 변경 사고를 줄입니다. 특히 대형 차량의 사각지대가 넓은 경우 매우 유용합니다. 그러나 직접 고개를 돌려 확인하는 습관을 대체해서는 안 됩니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '후측방에 차량이 감지되면 해당 쪽 사이드미러에 주황색 또는 적색 경고등이 점등됩니다. 위험도에 따라 경고등 점멸과 경고음이 추가됩니다. 시스템 비활성화 시 BCA OFF가 표시됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '후방 센서가 오염(눈, 진흙)되면 감지 성능이 저하됩니다. 자전거, 오토바이 등 작은 물체는 감지하지 못할 수 있습니다. 저속(약 30km/h 이하)에서는 비활성화되는 차종이 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'BCA가 모든 사각지대 물체를 감지한다고 과신하면 안 됩니다. 빠르게 접근하는 차량은 감지가 늦을 수 있습니다. 차선 변경 전 직접 눈으로 확인하는 것은 여전히 필수입니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote BCA를 과신하지 말고 차선 변경 시 반드시 고개를 돌려 직접 확인하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'BCA는 후측방 레이더를 사용하며, RCTA(후방 교차 교통 경고)와 센서를 공유합니다. BVM(서라운드 뷰)과 함께 사각지대 안전을 보완합니다.',
      ),
    ],
    examples: ['고속도로 차선 변경 시 사각지대 차량 경고', '추월 시 후측방 접근 차량 감지'],
    cautions: ['BCA 경고등이 없다고 사각지대가 안전한 것은 아닙니다.'],
    relatedIds: ['ck-avt-012', 'ck-avt-013'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'BCA는 보조 장치입니다. 차선 변경 전 반드시 직접 눈으로 확인하세요.',
    keyTakeaway: 'BCA는 사각지대 차량을 알려주지만, 직접 확인을 대체하지 않습니다.',
    order: 11,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-012',
    slug: 'bvm',
    title: 'BVM (후측방 모니터)',
    shortDescription: '방향지시등 작동 시 해당 쪽 후측방 영상을 계기판에 표시하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'BVM은 Blind-spot View Monitor의 약자이며, 후측방 모니터 또는 사각지대 모니터라 합니다. 후측방에 설치된 카메라 영상을 디지털 계기판에 표시합니다. BCA와 함께 사각지대 안전을 보완합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '방향지시등을 켜면 해당 방향의 후측방 카메라 영상이 계기판에 자동으로 표시됩니다. 차선 변경 중 실시간으로 사각지대 상황을 확인할 수 있습니다. 일부 차종은 차선 변경 완료 후 영상이 자동으로 꺼집니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'BVM은 사이드미러로 보이지 않는 영역을 화면으로 직접 보여줍니다. 야간이나 악천후에서도 카메라 영상이 도움이 됩니다. 다만 화면만 보고 차선을 변경하면 전방 주시를 소홀히 할 수 있습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '디지털 계기판의 속도계 영역에 후측방 영상이 오버레이됩니다. 영상 위에 접근 차량이 있으면 경고 표시가 추가되는 차종도 있습니다. 카메라 오류 시 관련 경고 메시지가 표시됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '카메라 렌즈가 물방울, 먼지, 눈으로 가려지면 영상이 불명확합니다. 극심한 역광에서는 영상 품질이 떨어질 수 있습니다. 일부 차종은 저속에서 작동하지 않습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'BVM 영상만으로 차선 변경 판단을 하면 안 됩니다. 카메라 화각에도 한계가 있어 빠르게 접근하는 차량을 놓칠 수 있습니다. 사이드미러와 직접 확인을 반드시 병행하세요.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote BVM은 보조 수단입니다. 사이드미러와 직접 확인을 대체하지 않습니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'BVM은 BCA(후측방 충돌방지 보조)와 함께 사각지대 안전을 강화합니다. 서라운드 뷰 모니터의 카메라를 활용하는 차종도 있습니다.',
      ),
    ],
    examples: ['좌회전 시 좌측 후방 영상 표시', '고속도로 차선 변경 시 사각지대 영상 확인'],
    cautions: ['BVM 영상만 보면 전방 주시를 놓칠 수 있으니 주의하세요.'],
    relatedIds: ['ck-avt-011', 'ck-avt-016'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'BVM은 보조 장치입니다. 화면만 보지 말고 사이드미러와 직접 확인을 병행하세요.',
    keyTakeaway: 'BVM은 후측방 영상을 계기판에 보여주지만, 직접 확인을 대체하지는 않습니다.',
    order: 12,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-013',
    slug: 'rear-cross-traffic-warning',
    title: '후측방경고 (RCTA)',
    shortDescription: '후진 시 좌우에서 접근하는 차량이나 보행자를 감지하여 경고하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'RCTA는 Rear Cross-Traffic Alert의 약자이며, 후방 교차 교통 경고 장치입니다. 주차장에서 후진할 때 양쪽에서 다가오는 차량이나 보행자를 감지합니다. 제조사에 따라 RCCW, RCCA 등으로 불립니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '주차 공간에서 후진하여 빠져나올 때 양쪽에서 접근하는 교차 교통을 감지합니다. 후방 레이더가 좌우 접근 물체를 감지하면 경고음과 시각 경고를 발합니다. 일부 차종은 자동 제동까지 수행합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'RCTA는 시야가 제한되는 주차장에서 후진 시 양측 교통을 알려줍니다. 양옆에 큰 차량이 주차되어 시야가 막힌 경우 특히 유용합니다. 어린이나 보행자 감지에도 도움이 됩니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '후진 기어 선택 시 후방 카메라 화면에 RCTA 경고가 오버레이됩니다. 좌측 또는 우측에 접근 물체가 있으면 해당 방향 화살표와 경고음이 발생합니다. 센서 오류 시 RCTA 경고 메시지가 표시됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '전진 주행 중에는 작동하지 않습니다. 후방 센서가 오염되면 감지 성능이 저하됩니다. 매우 빠르게 접근하는 물체는 경고가 늦을 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'RCTA가 모든 방향의 물체를 감지한다고 생각하면 안 됩니다. 직후방에서 접근하는 물체는 후방 초음파 센서가, 측면은 RCTA 레이더가 담당합니다. 저속으로 접근하는 보행자는 감지가 늦을 수 있습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote RCTA를 과신하지 말고 후진 시 반드시 좌우를 직접 확인하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'RCTA는 BCA(후측방 충돌방지 보조)와 후방 레이더를 공유합니다. 후방 카메라, 주차 보조 센서와 함께 주차 안전을 강화합니다.',
      ),
    ],
    examples: ['주차장에서 후진 시 옆 차량 접근 경고', '마트 주차장 보행자 접근 감지'],
    cautions: ['RCTA가 있어도 후진 시 반드시 좌우를 직접 확인하세요.'],
    relatedIds: ['ck-avt-011', 'ck-avt-015'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'RCTA는 보조 장치입니다. 후진 시 좌우 직접 확인은 필수입니다.',
    keyTakeaway: 'RCTA는 후진 시 양측 접근 차량을 경고하여 주차장 사고를 예방합니다.',
    order: 13,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-014',
    slug: 'driver-attention-warning',
    title: '운전자주의경고 (DAW)',
    shortDescription: '운전자의 부주의나 졸음을 감지하여 휴식을 권고하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'DAW는 Driver Attention Warning의 약자이며, 운전자 주의 경고 장치입니다. 조향 패턴 분석이나 카메라 기반 얼굴·시선 추적으로 운전자의 주의 수준을 판단합니다. 졸음 감지, 피로 경고 등으로도 불립니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '장시간 운전 후 조향 패턴이 불규칙해지면 졸음으로 판단하여 경고합니다. 카메라가 운전자의 눈 감김, 하품, 고개 숙임 등을 감지합니다. 주의 분산(스마트폰 사용 등)도 감지하는 차종이 늘고 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'DAW는 운전자 자신이 인지하지 못하는 피로와 졸음을 감지하여 경고합니다. 휴식을 취하도록 커피잔 아이콘과 메시지를 표시합니다. 졸음운전은 음주운전만큼 위험하므로 이 경고를 심각하게 받아들여야 합니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '주의 수준이 낮아지면 커피잔 아이콘과 함께 "휴식을 취하세요" 메시지가 표시됩니다. 경고음이 함께 울리며, 일부 차종은 주의 수준을 단계별로 표시합니다. ADAS 보조 기능(LFA 등) 사용 중 주의 분산이 감지되면 단계적 경고가 강화됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '카메라 기반 시스템은 선글라스, 마스크 착용 시 얼굴 인식이 어려울 수 있습니다. 조향 패턴 기반 시스템은 도심 주행에서는 정확도가 떨어집니다. 매우 짧은 졸음(마이크로슬립)은 감지가 늦을 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'DAW가 경고하지 않았다고 피로하지 않은 것은 아닙니다. 시스템 감지에는 한계가 있으므로 자신의 피로 상태를 스스로 판단하는 것이 중요합니다. 경고가 귀찮다고 시스템을 끄면 안전을 포기하는 것과 같습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote DAW 경고가 발생하면 반드시 쉬세요. 졸음운전은 매우 위험합니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'DAW는 LDW, LKA 등과 연동하여 차선 이탈 빈도로 졸음을 추가 판단합니다. 운전자 모니터링 카메라는 자율주행 레벨 3 이상에서 필수 요소입니다.',
      ),
    ],
    examples: ['2시간 연속 주행 후 피로 경고', '졸음으로 조향 불규칙 시 경고음'],
    cautions: ['DAW 경고 시 즉시 안전한 곳에 정차하고 휴식하세요.'],
    relatedIds: ['ck-avt-007', 'ck-avt-008'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'DAW 경고는 심각하게 받아들이세요. 졸음운전은 음주운전만큼 위험합니다.',
    keyTakeaway: '운전자주의경고는 졸음과 부주의를 감지하여 사고를 예방하는 안전 장치입니다.',
    order: 14,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-015',
    slug: 'auto-parking',
    title: '자동주차 (RSPA)',
    shortDescription: '주차 공간을 감지하고 스티어링·가감속을 자동 제어하여 주차를 보조하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'RSPA는 Remote Smart Parking Assist의 약자이며, 자동주차 보조 또는 원격 스마트 주차 보조라 합니다. 초음파 센서와 카메라로 주차 공간을 탐색하고 자동으로 주차합니다. 제조사마다 이름과 기능 범위가 다릅니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '주차 가능 공간을 감지하면 안내 메시지가 표시됩니다. 운전자가 승인하면 스티어링, 가속, 제동을 자동으로 수행합니다. 평행주차, 직각주차 모두 지원하는 차종이 많으며, 원격 조작이 가능한 차종도 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            '자동주차는 좁은 공간에서의 주차 스트레스를 줄여줍니다. 초보 운전자에게 특히 유용하며, 차체 스크래치 위험을 줄입니다. 다만 주변 상황 확인은 운전자의 몫입니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '주차 공간 탐색 시 화면에 가용 공간이 표시됩니다. 자동주차 진행 중 스티어링 방향과 기어 변속이 화면에 안내됩니다. 장애물 접근 시 경고음과 시각 경고가 발생합니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '주차 공간이 차량보다 충분히 크지 않으면 인식하지 못합니다. 경사면이나 비포장에서는 작동이 제한됩니다. 센서가 오염되거나 주변에 장애물이 불규칙하면 오작동할 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '자동주차가 모든 주차 상황을 처리한다고 과신하면 안 됩니다. 보행자, 자전거 등 이동 장애물은 감지가 어려울 수 있습니다. 자동주차 중에도 운전자는 주변을 감시하고 위험 시 즉시 브레이크를 밟아야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 자동주차 중에도 주변 안전을 반드시 확인하세요. 보행자 접근 시 즉시 정지하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            '자동주차는 초음파 센서, 서라운드 뷰 카메라, 주차 보조 시스템이 통합된 기능입니다. 원격 주차 기능은 스마트키나 앱을 통해 차 밖에서 조작합니다.',
      ),
    ],
    examples: ['평행주차 자동 보조', '원격 스마트키 주차'],
    cautions: ['자동주차 중에도 주변 상황을 반드시 확인하세요.'],
    relatedIds: ['ck-avt-016', 'ck-avt-013'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '자동주차 중에도 운전자는 주변을 감시해야 합니다. 보행자 접근 시 즉시 정지하세요.',
    keyTakeaway: '자동주차는 편리하지만 운전자의 주변 감시 의무를 면제하지 않습니다.',
    order: 15,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-016',
    slug: 'surround-view',
    title: '서라운드뷰 모니터 (SVM)',
    shortDescription: '차량 주변 360도를 위에서 내려다보는 영상으로 합성하여 보여주는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'SVM은 Surround View Monitor의 약자이며, 서라운드 뷰 모니터 또는 어라운드 뷰 모니터(AVM)라 합니다. 전후좌우 4개 카메라 영상을 합성하여 탑뷰(조감도) 영상을 만듭니다. 주차 시 차량 주변 상황을 한눈에 파악할 수 있습니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '저속 주행이나 후진 시 자동으로 활성화됩니다. 주차 시 차량 주변의 장애물, 주차선, 보행자를 탑뷰로 확인할 수 있습니다. 전방, 후방, 측면 뷰를 개별 선택하여 볼 수도 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'SVM은 주차 시 차량 주변 상황을 직관적으로 보여줍니다. 좁은 골목이나 주차장에서 차체와 장애물 사이 간격을 판단하는 데 유용합니다. 4개 카메라 영상을 합성하므로 사각지대가 크게 줄어듭니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '내비게이션 화면이나 디스플레이에 탑뷰 영상이 표시됩니다. 장애물 접근 시 해당 방향이 색상으로 강조됩니다. 3D 뷰를 지원하는 차종은 다양한 각도에서 차량 주변을 확인할 수 있습니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '카메라 렌즈에 물방울, 먼지, 눈이 묻으면 영상이 불명확합니다. 야간에는 조명이 부족하면 영상 품질이 떨어집니다. 합성 영상의 이음새 부분에서 물체가 왜곡되어 보일 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'SVM 영상은 합성이므로 실제와 약간의 왜곡이 있을 수 있습니다. 높이가 있는 물체(기둥, 벽 등)는 탑뷰에서 정확한 위치 파악이 어렵습니다. SVM은 보조 장치이므로 직접 눈으로 확인하는 것을 대체하지 않습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote SVM 영상만 보지 말고 직접 주변을 확인하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'SVM 카메라는 자동주차, BVM(후측방 모니터) 등과 공유됩니다. 3D SVM은 차량 주변을 입체적으로 보여주는 발전형입니다.',
      ),
    ],
    examples: ['좁은 주차장에서 탑뷰로 주차', '골목 진입 시 전후좌우 확인'],
    cautions: ['SVM 영상은 합성이므로 왜곡이 있을 수 있습니다.'],
    relatedIds: ['ck-avt-015', 'ck-avt-012'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'SVM은 보조 장치입니다. 화면만 보지 말고 직접 주변을 확인하세요.',
    keyTakeaway: '서라운드뷰는 차량 주변을 한눈에 보여주지만, 합성 영상의 한계가 있습니다.',
    order: 16,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-017',
    slug: 'auto-hold',
    title: '오토홀드',
    shortDescription: '정차 시 브레이크 페달에서 발을 떼도 자동으로 제동 상태를 유지하는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            '오토홀드(Auto Hold)는 차량 정차 시 브레이크 유압을 자동으로 유지하는 기능입니다. AVH(Auto Vehicle Hold)라 표기하는 제조사도 있습니다. 전자식 주차 브레이크(EPB)와 연동되어 작동합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '신호 대기, 정체 구간 등에서 정차 후 브레이크 페달에서 발을 떼면 제동 상태를 유지합니다. 액셀 페달을 밟으면 자동으로 해제되며 출발합니다. 언덕에서도 밀림 없이 정지 상태를 유지합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            '오토홀드는 정차 시 브레이크를 계속 밟고 있는 피로를 줄여줍니다. 언덕 출발 시 밀림을 방지하여 초보 운전자에게 유용합니다. 정체 구간에서 반복 정차-출발의 편의성을 높입니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '오토홀드 활성화 시 "A" 또는 "AUTO HOLD" 아이콘이 점등됩니다. 제동 유지 중에는 아이콘 색상이 변합니다(보통 녹색). 비활성화 시 아이콘이 소등됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '안전벨트를 착용하지 않으면 작동하지 않는 차종이 있습니다. 운전석 문이 열리면 해제되는 경우가 있으므로 주의가 필요합니다. EPB가 고장 나면 오토홀드도 작동하지 않습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '오토홀드는 주차 브레이크를 대체하지 않습니다. 차에서 내릴 때는 반드시 주차 브레이크(P단 + EPB)를 사용해야 합니다. 오토홀드 상태에서 오래 정차하면 EPB가 자동 작동하는 차종도 있습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 오토홀드는 일시 정차용입니다. 하차 시 반드시 P단과 주차 브레이크를 사용하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body: '오토홀드는 EPB(전자식 주차 브레이크)와 통합되어 작동합니다. SCC의 Stop & Go 기능과도 연동됩니다.',
      ),
    ],
    examples: ['신호 대기 시 브레이크 페달 해방', '오르막 출발 시 밀림 방지'],
    cautions: ['오토홀드는 주차 시 대체 수단이 아닙니다. P단과 EPB를 사용하세요.'],
    relatedIds: ['ck-avt-018', 'ck-avt-010'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '오토홀드는 일시 정차용입니다. 하차 시 반드시 P단과 주차 브레이크를 걸으세요.',
    keyTakeaway: '오토홀드는 정차 시 브레이크 유지를 자동화하지만 주차 브레이크를 대체하지 않습니다.',
    order: 17,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-018',
    slug: 'epb',
    title: '전자식 주차 브레이크 (EPB)',
    shortDescription: '버튼이나 스위치로 주차 브레이크를 작동시키는 전자식 제동 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'EPB는 Electronic Parking Brake의 약자이며, 전자식 주차 브레이크입니다. 기존 수동식 핸드 브레이크나 풋 브레이크를 대체합니다. 버튼 하나로 주차 브레이크를 걸거나 해제할 수 있습니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '주차 시 EPB 버튼을 당기면 후륜에 제동력이 가해집니다. 출발 시 액셀을 밟으면 자동으로 해제됩니다. 비상 시 주행 중 EPB를 작동시키면 점진적으로 제동하는 긴급 제동 기능도 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'EPB는 버튼 조작으로 편리하며, 체결력이 일정합니다. 오토홀드 기능과 연동되어 정차 시 자동 제동을 제공합니다. 수동 핸드브레이크에 비해 실내 공간 활용도가 높습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'EPB 체결 시 "P" 또는 주차 브레이크 아이콘이 점등됩니다. 이상이 있으면 경고등이 점멸하거나 경고 메시지가 표시됩니다. 주행 중 EPB가 체결되어 있으면 경고음이 울립니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '배터리가 방전되면 EPB 해제가 어려울 수 있습니다(수동 해제 방법이 매뉴얼에 안내됨). 시스템 오류 시 EPB가 작동하지 않을 수 있으므로 경고등에 주의해야 합니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '배터리 방전 시 EPB를 해제하지 못할 것을 걱정하는 경우가 있으나, 대부분 수동 해제 방법이 있습니다. EPB가 있어도 경사면에서는 P단과 함께 사용해야 안전합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 주차 시 P단과 EPB를 반드시 함께 사용하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'EPB는 오토홀드, 언덕 출발 보조(HAC)와 연동됩니다. ABS/ESC 유압 시스템과는 독립적인 전동 캘리퍼 방식이 많습니다.',
      ),
    ],
    examples: ['주차 시 버튼으로 주차 브레이크 체결', '출발 시 자동 해제'],
    cautions: ['주차 시 P단과 EPB를 반드시 함께 사용하세요.'],
    relatedIds: ['ck-avt-017', 'ck-avt-001'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '배터리 방전 시 EPB 수동 해제 방법을 미리 확인해두세요.',
    keyTakeaway: 'EPB는 버튼 하나로 주차 브레이크를 편리하게 조작하지만 P단과 함께 사용해야 안전합니다.',
    order: 18,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-019',
    slug: 'smart-key',
    title: '스마트키',
    shortDescription: '키를 꺼내지 않고 차량 잠금 해제, 시동, 트렁크 열림을 가능하게 하는 무선 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            '스마트키는 차량과 무선 통신하여 키를 꺼내지 않고도 잠금 해제와 시동을 걸 수 있는 장치입니다. 패시브 엔트리(Passive Entry), 디지털 키 등으로도 불립니다. 주머니나 가방에 넣어둔 상태로 사용 가능합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '스마트키를 소지한 채 차량에 접근하면 자동으로 잠금이 해제됩니다. 실내에서 시동 버튼을 누르면 키를 꽂지 않아도 시동이 걸립니다. 일정 거리 이상 멀어지면 자동 잠금되는 기능도 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            '스마트키는 양손에 짐이 있을 때 편리합니다. 디지털 키를 이용하면 스마트폰으로 차량을 제어할 수 있습니다. 발레 모드 등 제한된 기능만 허용하는 설정도 가능합니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '스마트키가 차내에 없으면 경고 메시지가 표시됩니다. 키 배터리가 부족하면 별도 경고가 나타납니다. 키 미감지 시 시동이 걸리지 않습니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '키 배터리가 소진되면 무선 통신이 불가능합니다(비상 시동 방법은 매뉴얼 참고). 강한 전파 간섭이 있는 곳에서는 감지가 안 될 수 있습니다. 키를 금속 케이스에 넣으면 통신이 차단됩니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '스마트키의 무선 신호를 중계하는 릴레이 공격으로 도난당할 수 있습니다. 키를 현관문 가까이 두면 도난 위험이 높아집니다. 신호 차단 파우치에 보관하면 릴레이 공격을 방지할 수 있습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 스마트키를 현관문 가까이 두지 마세요. 릴레이 공격 도난 위험이 있습니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            '스마트키는 NFC 기반 디지털 키, 스마트폰 앱 연동으로 발전하고 있습니다. 커넥티드카 서비스와 결합하여 원격 시동, 원격 공조 등이 가능합니다.',
      ),
    ],
    examples: ['양손에 짐 들고 차문 열기', '스마트폰 디지털 키로 차량 공유'],
    cautions: ['스마트키 배터리 소진 시 비상 시동 방법을 미리 확인하세요.'],
    relatedIds: ['ck-avt-021', 'ck-avt-015'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '스마트키를 현관문 근처에 두지 마세요. 신호 중계 도난 위험이 있습니다.',
    keyTakeaway: '스마트키는 무선으로 차량을 제어하지만 릴레이 공격에 주의가 필요합니다.',
    order: 19,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-020',
    slug: 'hud',
    title: 'HUD (헤드업 디스플레이)',
    shortDescription: '속도, 내비게이션 등 주행 정보를 전면 유리에 투영하여 시선 이동을 줄이는 장치입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'HUD는 Head-Up Display의 약자이며, 헤드업 디스플레이라 합니다. 원래 전투기 조종석에서 시작된 기술입니다. 차량에서는 전면 유리에 속도, 내비게이션, ADAS 정보를 투영합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '시동을 걸면 자동으로 전면 유리 하단에 주행 정보가 투영됩니다. 내비게이션 안내, 속도, 제한 속도, ADAS 작동 상태 등이 표시됩니다. 밝기는 주변광에 따라 자동 조절됩니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'HUD는 운전자의 시선을 도로에서 떼지 않게 하여 안전성을 높입니다. 계기판이나 내비게이션 화면을 내려다보는 시간을 줄여줍니다. AR(증강현실) HUD는 도로 위에 직접 안내 화살표를 표시하는 차종도 있습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'HUD 자체가 계기판의 확장 역할을 합니다. 표시 항목과 위치를 운전자 설정으로 조절할 수 있습니다. HUD에 표시되는 정보는 계기판에도 동시에 나타납니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '편광 선글라스를 쓰면 HUD 영상이 보이지 않을 수 있습니다. 전면 유리 교체 시 HUD 호환 유리를 사용해야 합니다. 직사광선이 강한 환경에서는 가독성이 떨어질 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'HUD가 있으면 계기판을 전혀 안 봐도 된다고 생각할 수 있으나, 모든 정보가 HUD에 표시되지는 않습니다. HUD에 너무 많은 정보가 표시되면 오히려 주의를 분산시킬 수 있습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote HUD는 시선 이동을 줄이지만 도로 상황 주시를 대체하지 않습니다.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'HUD는 ADAS 정보(FCW, LDW 등)를 표시하는 인터페이스 역할을 합니다. AR HUD는 카메라와 연동하여 실제 도로 위에 안내 정보를 오버레이합니다.',
      ),
    ],
    examples: ['전면 유리에 현재 속도 표시', 'AR 내비게이션 길안내'],
    cautions: ['편광 선글라스로 HUD가 안 보일 수 있으니 확인하세요.'],
    relatedIds: ['ck-avt-005', 'ck-avt-007'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'HUD에 집중하느라 실제 도로 상황을 놓치지 않도록 주의하세요.',
    keyTakeaway: 'HUD는 시선 이동을 줄여 안전하게 주행 정보를 확인하게 해주는 편의 장치입니다.',
    order: 20,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-021',
    slug: 'connected-car',
    title: '커넥티드카',
    shortDescription: '인터넷에 연결되어 실시간 정보 교환, 원격 제어, 소프트웨어 업데이트가 가능한 차량입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            '커넥티드카(Connected Car)는 이동통신망을 통해 외부와 데이터를 주고받는 차량입니다. 텔레매틱스 서비스의 발전형으로, 실시간 교통 정보, 원격 진단, OTA 업데이트 등을 제공합니다. 국내에서는 블루링크, 커넥트 등의 이름으로 서비스됩니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '차량에 내장된 통신 모듈(eSIM)이 이동통신망에 연결되어 항상 온라인 상태를 유지합니다. 실시간 교통 정보, 날씨, 주차장 정보 등을 수신합니다. 스마트폰 앱을 통해 차량 상태 확인, 원격 시동, 공조 제어가 가능합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            '커넥티드카는 실시간 교통 정보로 최적 경로를 안내합니다. 차량 진단 데이터를 원격으로 확인하여 정비 시기를 알 수 있습니다. 사고 시 자동으로 긴급 구조를 요청하는 eCall 기능도 포함됩니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '통신 연결 상태가 아이콘으로 표시됩니다. OTA 업데이트 가능 시 알림이 나타납니다. 원격 진단 결과가 앱과 계기판 모두에 표시됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '이동통신 음영 지역에서는 온라인 기능이 제한됩니다. 통신 요금제 만료 시 서비스가 중단될 수 있습니다. 서버 점검 중에는 일부 기능이 일시 중단됩니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '커넥티드카의 원격 기능이 해킹되면 차량이 외부에서 조작될 수 있다는 우려가 있습니다. 제조사는 다층 보안을 적용하지만, 소프트웨어 업데이트를 최신으로 유지하는 것이 중요합니다. 앱 비밀번호와 계정 관리에도 주의해야 합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 커넥티드카 앱 계정의 보안을 철저히 관리하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            '커넥티드카는 OTA 업데이트, V2X(차량-사물 통신), SDV(소프트웨어 정의 자동차)의 기반입니다. 텔레매틱스, eCall, 원격 진단 등이 핵심 서비스입니다.',
      ),
    ],
    examples: ['스마트폰으로 원격 시동', '실시간 교통 정보 기반 경로 안내'],
    cautions: ['커넥티드카 앱 계정 보안에 주의하세요.'],
    relatedIds: ['ck-avt-022', 'ck-avt-026'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '커넥티드카 앱 비밀번호를 정기적으로 변경하고, 의심스러운 접근을 모니터링하세요.',
    keyTakeaway: '커넥티드카는 인터넷 연결로 편의성과 안전성을 높이지만 보안 관리가 중요합니다.',
    order: 21,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-022',
    slug: 'ota',
    title: 'OTA (무선 소프트웨어 업데이트)',
    shortDescription: '서비스센터 방문 없이 무선으로 차량 소프트웨어를 업데이트하는 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'OTA는 Over-The-Air의 약자이며, 무선 소프트웨어 업데이트를 의미합니다. 스마트폰처럼 차량 소프트웨어를 무선으로 최신 상태로 유지할 수 있습니다. 내비게이션, 인포테인먼트, ADAS, 심지어 구동계까지 업데이트 범위가 넓어지고 있습니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '업데이트가 있으면 차량이나 앱을 통해 알림을 받습니다. 주차 중(시동 OFF) 일정 시간 동안 업데이트가 진행됩니다. 중요 업데이트는 즉시 설치를, 일반 업데이트는 예약 설치를 선택할 수 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'OTA는 서비스센터 방문 없이 최신 기능과 버그 수정을 받을 수 있게 합니다. 안전 관련 소프트웨어 결함도 빠르게 수정될 수 있습니다. 새 기능 추가로 차량이 시간이 지남에 따라 개선되는 효과가 있습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '업데이트 가능 시 소프트웨어 업데이트 아이콘이 표시됩니다. 업데이트 진행률이 퍼센트로 나타납니다. 업데이트 완료 후 변경 사항이 요약 표시됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '배터리 충전량이 부족하면 업데이트가 시작되지 않습니다. 이동통신 음영 지역에서는 다운로드가 불가합니다. 업데이트 중 시동을 걸면 업데이트가 중단될 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'OTA 업데이트 중에는 차량을 사용하지 않는 것이 좋습니다. 업데이트를 무한정 미루면 보안 취약점이 방치될 수 있습니다. 모든 차량 부품이 OTA로 업데이트되는 것은 아니며, 하드웨어 변경은 여전히 서비스센터가 필요합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 안전 관련 OTA 업데이트는 가능한 빨리 설치하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'OTA는 커넥티드카 인프라를 기반으로 하며, SDV(소프트웨어 정의 자동차)의 핵심 기술입니다. FOTA(Firmware OTA)와 SOTA(Software OTA)로 구분됩니다.',
      ),
    ],
    examples: ['ADAS 성능 개선 업데이트', '내비게이션 지도 무선 업데이트'],
    cautions: ['업데이트 중 시동을 걸지 마세요. 시스템 오류가 발생할 수 있습니다.'],
    relatedIds: ['ck-avt-021', 'ck-avt-026'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '안전 관련 OTA 업데이트를 미루지 마세요. 보안과 안전 기능이 개선됩니다.',
    keyTakeaway: 'OTA는 무선으로 차량 소프트웨어를 최신 상태로 유지하는 기술입니다.',
    order: 22,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-023',
    slug: 'regenerative-braking',
    title: '회생제동',
    shortDescription: '제동 시 운동 에너지를 전기 에너지로 변환하여 배터리를 충전하는 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            '회생제동(Regenerative Braking)은 전기차와 하이브리드차에서 감속 시 모터를 발전기로 활용하는 기술입니다. 버려지는 운동 에너지를 전기로 변환하여 배터리를 충전합니다. 에너지 효율을 높여 주행 거리를 연장합니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '액셀 페달에서 발을 떼거나 브레이크를 밟으면 모터가 발전기로 전환됩니다. 발전기의 저항이 제동력을 발생시키며, 생성된 전기는 배터리에 저장됩니다. 회생제동 단계(레벨)를 조절할 수 있는 차종이 많습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            '회생제동은 브레이크 패드 마모를 줄여 유지비를 절감합니다. 원 페달 드라이빙이 가능한 차종은 액셀 페달만으로 가감속을 제어할 수 있습니다. 내리막길에서 배터리를 충전하면서 안전하게 감속할 수 있습니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '회생제동 중에는 에너지 회수 표시(화살표나 차징 아이콘)가 나타납니다. 회생 에너지양이 실시간으로 표시되는 차종도 있습니다. 회생제동 레벨은 패들 시프트나 버튼으로 조절됩니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '배터리가 완전 충전(100%)되면 더 이상 회생제동이 작동하지 않습니다. 이 경우 유압 브레이크만 작동하며, 제동 느낌이 달라질 수 있습니다. 극저온에서는 배터리 보호를 위해 회생제동이 제한될 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '회생제동만으로 충분한 제동력이 나온다고 생각하면 안 됩니다. 긴급 제동 시에는 유압 브레이크가 반드시 필요합니다. 원 페달 드라이빙에 익숙해져도 유압 브레이크 사용을 게을리하면 안 됩니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 배터리 만충전 시 회생제동이 약해지므로 유압 브레이크에 의존하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            '회생제동은 BMS(배터리 관리 시스템)와 연동되어 충전량을 최적화합니다. ABS/ESC와 협조하여 미끄러짐 없이 안정적으로 감속합니다.',
      ),
    ],
    examples: ['내리막길 회생제동으로 배터리 충전', '원 페달 드라이빙'],
    cautions: ['배터리 만충전 시 회생제동이 약해질 수 있습니다.'],
    relatedIds: ['ck-avt-024', 'ck-avt-001'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '회생제동만으로는 긴급 정지가 불가합니다. 유압 브레이크 사용을 항상 준비하세요.',
    keyTakeaway: '회생제동은 감속 에너지를 전기로 변환하여 효율을 높이지만 유압 브레이크를 대체하지 않습니다.',
    order: 23,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-024',
    slug: 'bms',
    title: 'BMS (배터리 관리 시스템)',
    shortDescription: '전기차 배터리의 충방전, 온도, 셀 밸런싱을 관리하여 안전과 수명을 최적화하는 시스템입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'BMS는 Battery Management System의 약자이며, 배터리 관리 시스템입니다. 수백 개의 배터리 셀을 모니터링하고 제어합니다. 배터리의 안전, 성능, 수명을 좌우하는 핵심 전자 시스템입니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            'BMS는 항상 작동하며 각 셀의 전압, 전류, 온도를 실시간 모니터링합니다. 충전 시 과충전을 방지하고, 방전 시 과방전을 방지합니다. 셀 간 전압 편차를 줄이는 밸런싱 기능도 수행합니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'BMS 덕분에 운전자는 배터리 상태를 별도로 관리할 필요가 적습니다. 남은 주행 가능 거리(GOM)를 계산하여 표시합니다. 배터리 이상 시 경고를 발생시켜 사전 조치를 가능하게 합니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            '배터리 잔량(SOC)이 퍼센트와 게이지로 표시됩니다. 배터리 온도, 충전 상태, 예상 충전 시간 등이 표시됩니다. 배터리 이상 시 경고등과 메시지가 나타납니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            'BMS는 정상 상태에서 항상 작동하므로 비작동 조건은 거의 없습니다. BMS 자체가 고장 나면 충방전이 제한되거나 차량이 안전 모드로 전환됩니다. BMS 고장은 심각한 문제이므로 즉시 정비가 필요합니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            '100% 충전 표시가 배터리 전체 용량을 사용한다는 의미는 아닙니다. BMS는 배터리 수명 보호를 위해 상한과 하한에 버퍼를 둡니다. 급속 충전을 반복하면 BMS가 열 관리에 부담을 받아 배터리 수명이 단축될 수 있습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote 배터리 경고등이 점등되면 즉시 정비를 받으세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'BMS는 회생제동, V2L, 급속충전 등 전기차 핵심 기능과 연동됩니다. 배터리 열관리 시스템(BTMS)과 함께 배터리 온도를 관리합니다.',
      ),
    ],
    examples: ['겨울철 배터리 예열 관리', '장기 주차 시 배터리 잔량 보호'],
    cautions: ['배터리 경고등 점등 시 즉시 정비를 받으세요.'],
    relatedIds: ['ck-avt-023', 'ck-avt-025'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: '배터리 이상 경고를 무시하지 마세요. 화재 등 심각한 위험으로 이어질 수 있습니다.',
    keyTakeaway: 'BMS는 전기차 배터리의 안전과 수명을 책임지는 핵심 관리 시스템입니다.',
    order: 24,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-025',
    slug: 'v2l',
    title: 'V2L (차량-부하 전력 공급)',
    shortDescription: '전기차 배터리의 전력을 외부 전자 기기에 공급할 수 있는 기능입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'V2L은 Vehicle-to-Load의 약자이며, 차량에서 외부 기기로 전력을 공급하는 기능입니다. 전기차를 대용량 이동식 배터리처럼 사용할 수 있습니다. 최대 3.6kW(220V) 출력을 제공하는 차종이 대부분입니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            '전용 어댑터를 충전 포트에 연결하거나 실내 콘센트를 사용하여 외부 기기에 전력을 공급합니다. 캠핑, 야외 행사, 정전 시 비상 전원으로 활용됩니다. 배터리 잔량이 일정 수준 이하로 떨어지면 자동으로 공급이 중단됩니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'V2L은 야외에서 전자기기, 조리기기 등을 사용할 수 있게 합니다. 정전 시 가정에 비상 전원을 공급할 수도 있습니다. 전동 공구 등 산업 현장에서도 활용 가능합니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'V2L 사용 중에는 전력 출력 상태가 화면에 표시됩니다. 배터리 잔량 하한선에 도달하면 경고가 나타납니다. 사용 전력량과 남은 사용 가능 시간이 표시되는 차종도 있습니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '배터리 잔량이 설정한 하한선 이하이면 V2L이 시작되지 않습니다. 연결된 기기의 소비 전력이 V2L 최대 출력을 초과하면 과부하 보호로 차단됩니다. 극저온에서는 배터리 보호를 위해 출력이 제한될 수 있습니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'V2L로 전력을 많이 사용하면 주행 가능 거리가 줄어듭니다. 귀가에 필요한 배터리 잔량을 반드시 확보해두세요. 고출력 기기(에어컨, 전기히터)는 배터리를 빠르게 소모합니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote V2L 사용 시 방수와 감전에 주의하고, 최대 출력을 초과하지 마세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'V2L은 BMS(배터리 관리 시스템)와 연동되어 배터리를 보호합니다. V2H(Vehicle-to-Home), V2G(Vehicle-to-Grid)로 확장되고 있습니다.',
      ),
    ],
    examples: ['캠핑 시 전기 그릴 사용', '정전 시 가정 비상 전원'],
    cautions: ['V2L 사용 후 귀가에 필요한 배터리 잔량을 확보하세요.'],
    relatedIds: ['ck-avt-024', 'ck-avt-023'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'V2L 사용 시 젖은 손으로 어댑터를 만지지 마세요. 감전 위험이 있습니다.',
    keyTakeaway: 'V2L은 전기차를 이동식 전원으로 활용하는 기능이지만 배터리 잔량 관리가 중요합니다.',
    order: 25,
  ),
  CommonKnowledgeEntry(
    id: 'ck-avt-026',
    slug: 'sdv',
    title: 'SDV (소프트웨어 정의 자동차)',
    shortDescription: '차량의 기능과 성능이 소프트웨어로 정의되고 업데이트되는 차세대 자동차 개념입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.article,
    audience: AudienceLevel.beginner,
    sections: [
      ContentSection(
        title: '한글 이름과 약어',
        body:
            'SDV는 Software Defined Vehicle의 약자이며, 소프트웨어 정의 자동차라 합니다. 기존 차량이 하드웨어 중심이었다면, SDV는 소프트웨어가 차량의 기능과 성능을 결정합니다. 스마트폰이 앱으로 기능이 확장되는 것과 유사한 개념입니다.',
      ),
      ContentSection(
        title: '작동 상황',
        body:
            'SDV는 중앙 컴퓨터가 차량 전체를 통합 제어합니다. OTA 업데이트로 새로운 기능이 추가되거나 기존 기능이 개선됩니다. 구독 서비스로 필요한 기능을 활성화하는 비즈니스 모델도 등장하고 있습니다.',
      ),
      ContentSection(
        title: '운전자 도움',
        body:
            'SDV는 차량 출고 후에도 지속적으로 기능이 개선됩니다. 운전자 맞춤형 설정과 경험을 소프트웨어로 제공합니다. 차량 고장 진단과 예방 정비도 소프트웨어 기반으로 정밀해집니다.',
      ),
      ContentSection(
        title: '계기판 표시',
        body:
            'SDV는 디지털 계기판과 대형 디스플레이를 중심으로 정보를 제공합니다. UI/UX가 소프트웨어 업데이트로 변경될 수 있습니다. 앱스토어처럼 기능을 추가하는 인터페이스가 제공될 수 있습니다.',
      ),
      ContentSection(
        title: '미작동 조건',
        body:
            '소프트웨어 오류(버그) 시 특정 기능이 일시 중단될 수 있습니다. 중앙 컴퓨터 고장 시 차량 전체에 영향을 줄 수 있어 이중화 설계가 중요합니다. 사이버 보안 공격에 대한 방어가 필수적입니다.',
      ),
      ContentSection(
        title: '오해하기 쉬운 부분',
        body:
            'SDV라고 해서 모든 것이 소프트웨어만으로 해결되는 것은 아닙니다. 하드웨어 성능의 한계는 소프트웨어로 초과할 수 없습니다. 구독 서비스로 기본 안전 기능이 잠기는 것에 대한 우려도 있습니다.',
      ),
      ContentSection(
        title: '안전 주의',
        body: '$_adasNote SDV의 소프트웨어 업데이트와 보안 패치를 최신으로 유지하세요.',
      ),
      ContentSection(
        title: '관련 기술',
        body:
            'SDV는 OTA, 커넥티드카, AI, 클라우드 컴퓨팅이 통합된 차세대 플랫폼입니다. 자율주행, V2X 통신의 기반이 됩니다.',
      ),
    ],
    examples: ['OTA로 주행 성능 업데이트', '구독 기반 기능 활성화'],
    cautions: ['소프트웨어 업데이트와 보안 패치를 최신으로 유지하세요.'],
    relatedIds: ['ck-avt-022', 'ck-avt-021'],
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning: 'SDV의 보안 취약점은 차량 안전과 직결됩니다. 보안 업데이트를 미루지 마세요.',
    keyTakeaway: 'SDV는 소프트웨어가 차량의 기능을 정의하는 차세대 자동차 패러다임입니다.',
    order: 26,
  ),
];
