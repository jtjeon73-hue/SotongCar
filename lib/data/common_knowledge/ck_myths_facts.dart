import 'models.dart';

final List<CommonKnowledgeEntry> ckMythsFactsEntries = [
  CommonKnowledgeEntry(
    id: 'ck-mf-001',
    slug: 'myth-oil-frequent-change',
    title: '오일은 자주 갈수록 좋다?',
    shortDescription: '엔진 오일을 자주 교환해야 한다는 오해와 올바른 교환 주기를 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 1,
    keyTakeaway: '과도하게 자주 교환하면 환경과 비용 낭비이며, 제조사 권장 주기와 유분석 결과를 따르는 것이 합리적입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-004', 'ck-mf-010'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '엔진 오일은 3,000km마다 갈아야 엔진이 오래간다는 말이 널리 퍼져 있습니다. '
            '일부 정비소에서는 빠른 교환을 권유하여 이 오해가 강화됩니다. '
            '오일을 자주 갈수록 좋다는 생각은 현대 엔진과 오일 기술에 맞지 않습니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '현대 합성유는 10,000~15,000km 또는 1년까지 성능을 유지하도록 설계되었습니다. '
            '제조사는 엔진 설계에 맞는 최적 교환 주기를 연구하여 매뉴얼에 명시합니다. '
            '유분석 결과 교환 주기를 넘겨도 오일 상태가 양호한 경우가 많습니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '과거 광유 시절에는 3,000km 교환이 적절했으나 오일 기술이 크게 발전했습니다. '
            '정비소의 수익 구조가 오일 교환에 의존하는 경우가 있어 빈번한 교환을 권유합니다. '
            '엔진 보호에 대한 걱정이 "많이 할수록 좋다"는 심리로 이어집니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '차량 매뉴얼에 명시된 교환 주기와 오일 규격을 따르는 것이 가장 합리적입니다. '
            '가혹 조건(잦은 단거리, 극한 온도, 견인)에서는 주기를 단축할 수 있습니다. '
            '불안하다면 유분석 서비스로 오일 상태를 객관적으로 확인하세요.',
      ),
      ContentSection(
        title: '핵심',
        body: '제조사 권장 주기를 지키되, 가혹 조건이면 단축하고 유분석으로 객관적 판단을 하는 것이 최선입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-002',
    slug: 'myth-big-car-safe',
    title: '큰 차가 무조건 안전하다?',
    shortDescription: '차가 클수록 안전하다는 오해의 진실과 안전의 핵심 요소를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.safetyTech,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 2,
    keyTakeaway: '차량 크기보다 안전 구조, 에어백, 능동 안전 시스템의 성능이 안전을 결정하는 핵심 요소입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-003', 'ck-mf-007'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '큰 SUV나 대형 세단이 소형차보다 무조건 안전하다는 인식이 널리 퍼져 있습니다. '
            '무거운 차가 충돌 시 유리하다는 물리적 직관이 이 오해를 강화합니다. '
            '차가 클수록 안전하다는 이유로 필요 이상의 대형차를 선택하는 경우가 있습니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '최신 소형차는 고장력 강판, 다중 에어백, ADAS 등으로 높은 안전 등급을 받습니다. '
            'IIHS, Euro NCAP 테스트에서 소형차가 대형차보다 높은 점수를 받는 사례가 있습니다. '
            '무거운 차는 제동 거리가 길고 전복 위험이 높을 수 있습니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '동일 기술 수준에서 질량이 큰 차가 충돌 에너지를 더 잘 흡수하는 것은 물리적 사실입니다. '
            '그러나 이는 차대차 충돌에서만 유리하며 단독 사고에서는 다릅니다. '
            '안전 기술의 발전이 크기 차이를 상쇄한다는 점이 간과됩니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '차량 안전은 크기보다 충돌 구조 설계, 에어백 수와 배치, AEB 등 능동 안전 기능에 좌우됩니다. '
            '차종을 선택할 때 안전 등급(KNCAP, Euro NCAP)을 확인하는 것이 중요합니다. '
            '사고를 예방하는 ADAS 기술이 결정적인 안전 요소로 부상하고 있습니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '안전한 차는 크기가 아니라 설계와 기술로 결정됩니다. 안전 등급을 꼭 확인하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-003',
    slug: 'myth-4wd-no-slip',
    title: '4WD면 미끄러지지 않는다?',
    shortDescription: '사륜구동이면 빙판에서도 안전하다는 오해를 바로잡습니다.',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 3,
    keyTakeaway: '4WD는 출발과 가속에서 유리하지만 제동과 코너링의 물리적 한계는 2WD와 동일합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-002', 'ck-mf-011'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '사륜구동(4WD/AWD) 차량이면 빙판이나 눈길에서 미끄러지지 않는다고 생각하는 분이 많습니다. '
            '4WD SUV를 사면 겨울 운전이 완전히 안전해진다는 과신이 있습니다. '
            '실제로는 4WD 차량의 빙판 사고가 적지 않습니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '4WD는 네 바퀴 모두에 구동력을 분배하여 출발과 등판에서 유리합니다. '
            '그러나 제동 시에는 네 바퀴 모두 타이어 접지력에 의존하므로 2WD와 제동 거리가 같습니다. '
            '코너링에서도 타이어 그립의 물리적 한계는 구동 방식과 무관합니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '4WD의 우수한 출발 성능이 전체적인 안전으로 과대 해석됩니다. '
            '눈길에서 잘 출발하니 멈추기도 잘 할 것이라고 착각합니다. '
            '자동차 광고에서 4WD의 동적 능력을 강조하여 과신을 유발하기도 합니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '4WD는 출발 구동력에서만 유리하며, 안전의 핵심은 겨울용 타이어와 감속 운전입니다. '
            '빙판에서의 제동 성능은 타이어 종류(겨울용, 사계절용)가 구동 방식보다 훨씬 큰 영향을 미칩니다. '
            '과신에 의한 과속이 4WD 차량 사고의 주요 원인입니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '4WD는 만능이 아닙니다. 겨울철 안전은 겨울용 타이어와 감속 운전이 핵심입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-004',
    slug: 'myth-ev-no-maintenance',
    title: '전기차는 정비가 필요 없다?',
    shortDescription: '전기차도 정기 점검이 필요한 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.maintenancePrinciples,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 4,
    keyTakeaway: '전기차는 엔진 오일 교환은 없지만 브레이크, 타이어, 냉각수, 배터리 등의 정기 점검이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-001', 'ck-mf-009'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '전기차는 엔진이 없으니 정비할 것이 없다고 생각하는 경우가 있습니다. '
            '오일 교환, 필터 교환이 없어 "무정비 차량"이라는 인식이 퍼져 있습니다. '
            '실제로는 다양한 정기 점검 항목이 존재합니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '타이어는 전기차의 무거운 무게와 높은 토크로 마모가 더 빠를 수 있습니다. '
            '브레이크 오일은 흡습으로 열화되므로 2~3년마다 교환이 필요합니다. '
            '배터리 냉각 시스템의 냉각수, 에어컨 필터, 와이퍼 등도 교환 항목입니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '내연기관의 복잡한 정비(오일, 점화플러그, 벨트 등)가 없어 "정비 불필요"로 단순화됩니다. '
            '전기차 제조사가 "낮은 유지비"를 마케팅하면서 "무정비"로 오해됩니다. '
            '회생 제동으로 브레이크 마모가 적다는 점이 "점검 불필요"로 확대 해석됩니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '전기차도 제조사 정비 매뉴얼에 정기 점검 일정이 명시되어 있습니다. '
            '고전압 배터리 상태 모니터링은 안전과 직결되므로 정기 점검을 받으세요. '
            '정비 항목이 줄었을 뿐 "없어진" 것이 아닙니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '전기차는 정비가 "적은" 것이지 "없는" 것이 아닙니다. 제조사 권장 점검 일정을 따르세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-005',
    slug: 'myth-warning-off-ok',
    title: '경고등이 꺼지면 괜찮다?',
    shortDescription: '경고등이 저절로 꺼져도 문제가 해결된 것은 아닌 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.symptomUnderstanding,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 5,
    keyTakeaway:
        '경고등이 꺼져도 고장 코드(DTC)는 ECU에 저장되어 있으며, 간헐적 문제가 재발할 수 있으므로 점검이 필요합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-001', 'ck-mf-004'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '경고등이 켜졌다가 꺼지면 일시적인 오작동이었다고 안심하는 경우가 많습니다. '
            '특히 엔진 체크 경고등이 켜졌다 꺼지면 무시하는 운전자가 적지 않습니다. '
            '경고등이 꺼졌으니 문제가 사라졌다고 판단하는 것은 위험합니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            'ECU는 이상을 감지하면 고장 코드(DTC)를 내부 메모리에 저장합니다. '
            '경고등이 꺼져도 저장된 코드는 남아 있어 진단기로 확인할 수 있습니다. '
            '간헐적 이상은 조건이 맞으면 다시 발생하며, 방치하면 악화될 수 있습니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '눈에 보이는 증상(경고등)이 사라지면 직관적으로 문제 해결로 판단합니다. '
            '간헐적 고장의 개념이 일반 운전자에게 익숙하지 않습니다. '
            '정비 비용에 대한 부담으로 무의식적으로 무시하려는 심리가 작용합니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '경고등이 한 번이라도 켜졌다면 가까운 시일 내에 진단기로 코드를 확인하세요. '
            '간헐적 고장은 센서 접촉 불량, 배선 열화 등 초기 단계의 문제인 경우가 많습니다. '
            '조기 발견하면 적은 비용으로 해결할 수 있지만 방치하면 큰 수리로 이어질 수 있습니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '경고등이 꺼졌다고 안심하지 마세요. 고장 코드를 확인하여 원인을 파악하는 것이 중요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-006',
    slug: 'myth-farm-road-ok',
    title: '농기계는 도로에서 마음대로 운행할 수 있다?',
    shortDescription: '농기계의 도로 운행 규정과 안전 수칙을 바로잡습니다.',
    categoryId: CommonKnowledgeCategoryId.farmIndustrial,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 6,
    keyTakeaway: '농기계도 도로교통법의 적용을 받으며 저속차량 표시, 등화장치, 도로 운행 규정을 준수해야 합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-002', 'ck-mf-003'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '농기계는 농사용이니 도로에서 자유롭게 운행할 수 있다고 생각하는 경우가 있습니다. '
            '번호판이 없거나 면허가 없어도 된다고 잘못 알고 있는 경우도 있습니다. '
            '실제로 농기계 도로 사고는 매년 발생하고 있습니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '도로를 주행하는 농기계도 도로교통법상 "차"에 해당하여 교통법규를 준수해야 합니다. '
            '저속차량 표시(삼각형 반사판), 방향지시등, 야간 등화장치 부착이 의무입니다. '
            '농기계 운전에도 해당 면허(소형·대형 특수면허 또는 농기계 조종 면허)가 필요합니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '농촌에서 관행적으로 무면허·무등록 운행이 이루어져 온 역사가 있습니다. '
            '단속이 도시에 비해 드물어 규정을 인식하지 못하는 경우가 많습니다. '
            '경운기 등 소형 기계는 "차가 아니다"라고 오해하기 쉽습니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '농기계도 도로에서는 교통법규(속도, 신호, 음주운전 금지 등)를 따라야 합니다. '
            '야간 도로 주행 시 등화장치와 반사판은 후방 추돌 예방에 필수적입니다. '
            '농기계 안전 교육을 이수하면 사고 예방에 큰 도움이 됩니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '농기계도 도로에서는 "차"입니다. 면허, 등화장치, 교통법규 준수가 생명을 지킵니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-007',
    slug: 'myth-ai-drives',
    title: 'AI가 운전을 대신한다?',
    shortDescription: '현재 자율주행 AI의 수준과 운전자 책임에 대한 오해를 바로잡습니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 7,
    keyTakeaway:
        '현재 자율주행은 대부분 운전 보조 수준이며, 운전자가 항상 주의를 기울이고 개입할 준비가 되어 있어야 합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-002', 'ck-mf-003'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '자율주행 기능이 있으면 운전자가 핸들에서 손을 떼고 딴 일을 해도 된다고 생각합니다. '
            '"자율주행"이라는 용어가 완전 무인 운전을 연상시켜 과신을 유발합니다. '
            '실제 자율주행 관련 사고 중 상당수가 운전자 과신에 의한 것입니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '현재 시판 차량의 자율주행은 대부분 레벨 2(운전자 보조)이며 운전자가 항상 제어 주체입니다. '
            '레벨 3도 특정 조건에서만 허용되며, 시스템이 요청하면 즉시 운전을 인수해야 합니다. '
            '완전 자율주행(레벨 5)은 아직 실현되지 않았습니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '마케팅에서 "자율주행", "오토파일럿" 등의 용어가 능력을 과장하여 전달합니다. '
            '부분 자율주행이 잘 작동하면 운전자가 경계심을 잃기 쉽습니다. '
            '미디어에서 미래 기술을 현재 기술인 것처럼 보도하는 경우가 있습니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '현재 기술은 "운전 보조"이지 "자율 운전"이 아닙니다. '
            '시스템의 한계를 이해하고 항상 도로 상황에 주의를 기울여야 합니다. '
            '자율주행 기술은 점진적으로 발전하고 있으며, 완전 자율주행까지는 시간이 필요합니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '현재 자율주행은 보조 수준입니다. 운전자의 주의와 개입 준비가 항상 필요합니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-008',
    slug: 'myth-premium-fuel',
    title: '프리미엄 연료가 무조건 좋다?',
    shortDescription: '고급 휘발유가 모든 차에 좋다는 오해를 바로잡습니다.',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 8,
    keyTakeaway: '고급 휘발유(고옥탄)는 고압축비 엔진에 필요한 것이며, 일반 차에는 불필요한 비용입니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-001', 'ck-mf-010'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '비싼 프리미엄 연료를 넣으면 엔진이 깨끗해지고 출력이 올라간다는 믿음이 있습니다. '
            '좋은 연료를 쓰면 차가 오래간다고 생각하여 일반차에도 고급 휘발유를 넣는 경우가 있습니다. '
            '실제로는 엔진 사양에 맞지 않으면 효과가 거의 없습니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '고급 휘발유의 높은 옥탄가는 높은 압축비 엔진에서 노킹(이상 연소)을 방지합니다. '
            '일반 압축비 엔진에 고옥탄 연료를 넣어도 출력이나 연비 향상은 없습니다. '
            '엔진에 명시된 최소 옥탄가만 충족하면 됩니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '"프리미엄"이라는 이름이 "더 좋은 품질"이라는 인상을 줍니다. '
            '가격이 비싸면 성능도 좋을 것이라는 소비 심리가 작용합니다. '
            '일부 첨가제 광고가 세정 효과를 과장하여 전달합니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '차량 매뉴얼에 명시된 연료 등급(옥탄가)을 사용하는 것이 가장 합리적입니다. '
            '고성능·터보·고압축비 엔진은 고옥탄 연료가 필요하며 이 경우에만 프리미엄이 의미 있습니다. '
            '일반 엔진에 고급 휘발유를 넣는 것은 비용 낭비일 뿐입니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '연료 선택은 엔진 사양에 맞추는 것이 핵심이며, 비싼 것이 항상 좋은 것은 아닙니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-009',
    slug: 'myth-battery-full-charge',
    title: '배터리는 항상 완충해야 한다?',
    shortDescription: '리튬이온 배터리를 항상 100% 충전해야 좋다는 오해를 바로잡습니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 9,
    keyTakeaway: '리튬이온 배터리는 20~80% 사이를 유지하는 것이 수명에 가장 유리합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-004', 'ck-mf-001'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '스마트폰이든 전기차든 배터리를 항상 100%로 채워야 좋다고 생각합니다. '
            '방전이 되면 안 된다는 걱정에 수시로 완충하는 습관이 있습니다. '
            '실제로는 상시 완충이 배터리 수명을 단축합니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '리튬이온 배터리는 100% 충전 상태를 오래 유지하면 양극의 화학적 스트레스가 증가합니다. '
            '0%까지 완전 방전도 배터리 셀에 손상을 줄 수 있습니다. '
            '대부분의 전기차 제조사는 일상적으로 80%까지 충전을 권장합니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '과거 니켈카드뮴 배터리의 메모리 효과 때문에 완전 방전→완충 습관이 남아 있습니다. '
            '리튬이온 배터리는 메모리 효과가 없지만 이전 습관이 이어지고 있습니다. '
            '불안감으로 항상 완충 상태를 유지하려는 심리가 작용합니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '일상 사용에서는 20~80% 범위를 유지하는 것이 배터리 수명에 가장 좋습니다. '
            '장거리 주행 전에만 100%로 충전하고, 도착 후에는 빨리 사용하세요. '
            '전기차 BMS가 과충전·과방전을 방지하지만 사용자의 습관도 수명에 영향을 줍니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '리튬이온 배터리의 최적 관리는 20~80% 유지이며, 필요할 때만 완충하세요.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-010',
    slug: 'myth-ac-fuel-waste',
    title: '에어컨보다 창문 열기가 연비에 좋다?',
    shortDescription: '에어컨 사용 vs 창문 열기의 연비 영향을 속도별로 비교합니다.',
    categoryId: CommonKnowledgeCategoryId.powerSources,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 10,
    keyTakeaway: '저속에서는 창문 열기가, 고속(80km/h 이상)에서는 에어컨 사용이 연비에 유리합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-001', 'ck-mf-008'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '에어컨이 연료를 많이 쓰니 항상 창문을 열고 다니는 것이 경제적이라고 생각합니다. '
            '반대로 에어컨을 항상 켜는 것이 낫다고 주장하는 분도 있습니다. '
            '실제로는 속도에 따라 더 효율적인 방법이 다릅니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '저속(시내 주행, 40~60km/h)에서는 창문을 열어도 공기 저항 증가가 크지 않아 에어컨보다 효율적입니다. '
            '고속(80km/h 이상)에서는 열린 창문의 공기 저항이 에어컨 컴프레서 부하보다 연비에 더 나쁩니다. '
            '약 70~80km/h가 전환점으로 알려져 있습니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '에어컨의 연료 소비만 생각하고 공기 저항에 의한 연료 소비를 간과합니다. '
            '속도별 차이를 모르고 한 가지 방법만 고수합니다. '
            '차종, 창문 크기, 속도에 따라 결과가 달라진다는 점이 알려지지 않았습니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '시내 저속 주행: 에어컨을 끄고 창문을 여는 것이 연비에 유리합니다. '
            '고속도로 주행: 창문을 닫고 에어컨을 적정 온도로 사용하는 것이 효율적입니다. '
            '에어컨을 사용할 때는 내기 순환 모드를 활용하면 냉방 부하를 줄일 수 있습니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '속도에 따라 최적의 방법이 다르며, 약 80km/h를 기준으로 전환하면 합리적입니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-011',
    slug: 'myth-manual-efficient',
    title: '수동 변속기가 항상 효율적이다?',
    shortDescription: '수동 변속기가 자동보다 무조건 연비가 좋다는 오해를 바로잡습니다.',
    categoryId: CommonKnowledgeCategoryId.powerTransmission,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 11,
    keyTakeaway: '현대 자동변속기(DCT, CVT 등)는 수동 변속기와 동등하거나 더 나은 연비를 제공합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-003', 'ck-mf-008'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '수동 변속기(MT)가 자동(AT)보다 항상 연비가 좋다는 인식이 남아 있습니다. '
            '운전을 잘하면 수동이 무조건 효율적이라고 믿는 운전자가 많습니다. '
            '과거에는 사실이었지만 현대에는 달라졌습니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            '최신 DCT(듀얼 클러치 변속기)는 변속 속도가 빨라 동력 손실이 매우 적습니다. '
            'CVT(무단변속기)는 엔진을 항상 최적 RPM에서 작동시켜 높은 연비를 달성합니다. '
            '8단 이상 다단 자동변속기도 수동 변속기와 동등한 효율을 보여줍니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '과거 3~4단 토크 컨버터 AT는 실제로 수동보다 연비가 나빴습니다. '
            '기술이 크게 발전했지만 과거의 인식이 그대로 남아 있습니다. '
            '수동 변속의 직접적인 제어 느낌이 "효율"과 혼동됩니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '현대 자동변속기는 컴퓨터 제어로 최적 변속 시점을 정확히 잡아 연비를 극대화합니다. '
            '수동 변속기는 운전자의 실력에 따라 연비 편차가 크지만 AT는 일관됩니다. '
            '변속기 선택은 연비보다 운전 편의성과 취향으로 결정하는 것이 합리적입니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '현대 자동변속기 기술은 수동과 동등하거나 더 나은 효율을 달성했습니다.',
      ),
    ],
  ),
  CommonKnowledgeEntry(
    id: 'ck-mf-012',
    slug: 'myth-hard-brake-better',
    title: '브레이크를 세게 밟아야 잘 멈춘다?',
    shortDescription: '급제동 시 브레이크를 무조건 세게 밟는 것이 최선이 아닌 이유를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.steeringBraking,
    format: ContentFormat.mythFact,
    audience: AudienceLevel.beginner,
    order: 12,
    keyTakeaway: '긴급 시 강하게 밟되, 일상 제동에서는 점진적 제동이 안전하고 브레이크 수명도 연장합니다.',
    reviewedAt: DateTime(2026, 7, 29),
    relatedIds: ['ck-mf-003', 'ck-mf-002'],
    sections: [
      ContentSection(
        title: '오해',
        body:
            '브레이크를 세게 밟을수록 빨리 멈춘다고 생각하여 습관적으로 급제동하는 운전자가 있습니다. '
            'ABS가 있으니 항상 풀 브레이킹이 최선이라고 오해하기도 합니다. '
            '급제동 습관은 후방 추돌과 브레이크 과열의 원인이 됩니다.',
      ),
      ContentSection(
        title: '사실',
        body:
            'ABS가 장착된 차에서 긴급 상황 시 강하게 밟는 것은 올바른 대처입니다. '
            '그러나 일상 주행에서 매번 급제동하면 브레이크 패드 마모, 디스크 과열, 후방 추돌 위험이 커집니다. '
            '점진적 제동이 승차감, 안전, 브레이크 수명 모두에 유리합니다.',
      ),
      ContentSection(
        title: '왜 오해하는가',
        body:
            '세게 밟으면 빨리 멈추는 것이 직관적으로 맞아 보입니다. '
            'ABS의 역할을 "아무리 세게 밟아도 안전하다"로 과대 해석합니다. '
            '적절한 제동력 조절 기술을 배울 기회가 부족합니다.',
      ),
      ContentSection(
        title: '올바른 이해',
        body:
            '긴급 상황: ABS를 믿고 강하게 밟되, 핸들로 장애물을 피하세요. '
            '일상 주행: 앞차와 충분한 거리를 두고 서서히 감속하세요. '
            '엔진 브레이크(기어 다운)를 활용하면 브레이크 부담을 줄일 수 있습니다.',
      ),
      ContentSection(
        title: '핵심',
        body: '긴급 시 강한 제동은 맞지만, 평소에는 점진적 제동이 안전과 효율 모두에 좋습니다.',
      ),
    ],
  ),
];
