import 'models.dart';

final List<CommonKnowledgeEntry> ckElectricElectronicsEntries = [
  CommonKnowledgeEntry(
    id: 'ck-ee-001',
    slug: 'voltage-current-resistance',
    title: '전압·전류·저항',
    shortDescription: '전기의 3대 기본 요소인 전압, 전류, 저항의 관계를 옴의 법칙으로 이해합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 1,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '전압(V) = 전류(I) × 저항(R)이라는 옴의 법칙이 모든 전기 회로의 기초이다.',
    sections: [
      ContentSection(
        title: '전압',
        body:
            '전압은 전기적 위치 에너지 차이로, 전류를 흐르게 하는 원동력입니다. '
            '자동차는 12V(승용)·24V(상용) 시스템을 사용하며, 전기차는 400~800V 고전압 시스템을 사용합니다. '
            '물에 비유하면 수압에 해당하며, 높은 전압은 더 많은 전류를 밀어냅니다.',
      ),
      ContentSection(
        title: '전류',
        body:
            '전류는 도체를 통해 흐르는 전자의 흐름으로 단위는 암페어(A)입니다. '
            '시동 모터는 순간적으로 100A 이상의 대전류가 필요합니다. '
            '과전류가 흐르면 배선이 과열되어 화재 위험이 있으므로 퓨즈로 보호합니다.',
      ),
      ContentSection(
        title: '저항과 옴의 법칙',
        body:
            '저항은 전류 흐름을 방해하는 정도이며, 배선 길이·굵기·재질에 따라 달라집니다. '
            '옴의 법칙(V=IR)으로 회로의 전압, 전류, 저항 관계를 계산할 수 있습니다. '
            '접촉 불량이나 부식은 비정상적 저항을 만들어 전압 강하와 발열을 유발합니다.',
      ),
    ],
    examples: ['12V 배터리에 6Ω 저항: 2A 전류 흐름'],
    cautions: ['멀티미터 사용 시 전류 측정은 직렬, 전압 측정은 병렬로 연결'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-002',
    slug: 'battery',
    title: '배터리',
    shortDescription: '자동차 배터리의 구조, 역할, 관리 방법을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 2,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '배터리는 화학에너지를 전기에너지로 변환하여 시동과 전장품에 전력을 공급한다.',
    sections: [
      ContentSection(
        title: '구조와 원리',
        body:
            '납산 배터리는 납 양극판, 이산화납 음극판, 황산 전해액으로 구성됩니다. '
            '화학 반응으로 약 2.1V의 기전력이 셀당 발생하며, 6개 셀을 직렬로 연결해 12.6V를 만듭니다. '
            'AGM 배터리는 전해액을 유리섬유에 흡수시켜 누액 위험이 없고 내진동성이 우수합니다.',
      ),
      ContentSection(
        title: '용량과 성능 지표',
        body:
            'CCA(Cold Cranking Ampere)는 저온에서 시동 시 공급 가능한 전류를 나타냅니다. '
            'Ah(암페어시)는 총 저장 용량으로, 60Ah 배터리는 1A로 60시간 사용 가능합니다. '
            '겨울철에는 배터리 성능이 30% 이상 저하되므로 미리 점검이 필요합니다.',
      ),
      ContentSection(
        title: '관리와 교체',
        body:
            '단자 부식은 접촉 저항을 높여 시동 불량의 주요 원인이 됩니다. '
            '평균 수명은 3~5년이며, 시동이 느려지거나 전조등이 어두워지면 교체 시기입니다. '
            '장기간 미사용 시 자연 방전되므로 트리클 충전기 연결을 권장합니다.',
      ),
    ],
    examples: ['겨울 아침 시동 지연 현상'],
    cautions: ['배터리 교체 시 음극(-) 먼저 분리, 양극(+) 먼저 연결'],
    relatedIds: ['ck-ee-001'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-003',
    slug: 'alternator',
    title: '발전기(알터네이터)',
    shortDescription: '엔진 회전력을 이용하여 전기를 생산하고 배터리를 충전하는 발전기입니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 3,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '알터네이터는 엔진 구동으로 3상 교류를 발생시키고 정류하여 차량 전장에 공급한다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '엔진 벨트로 구동되는 로터가 회전하면서 고정된 스테이터에 교류 전압을 유도합니다. '
            '다이오드 정류기가 교류를 직류로 변환하여 배터리와 전장품에 공급합니다. '
            '레귤레이터가 출력 전압을 13.5~14.5V로 일정하게 유지합니다.',
      ),
      ContentSection(
        title: '고장 증상',
        body:
            '충전 경고등이 점등되면 발전기 또는 벨트 문제를 의심해야 합니다. '
            '배터리가 계속 방전되거나 전조등 밝기가 변하면 발전기 출력을 점검합니다. '
            '베어링 마모 시 엔진룸에서 윙윙거리는 소음이 발생합니다.',
      ),
      ContentSection(
        title: '농기계 적용',
        body:
            '트랙터도 동일한 원리의 알터네이터를 사용하지만 진동과 먼지 환경에 더 강한 사양이 적용됩니다. '
            '야간 작업등, GPS 장비 등 전기 부하가 늘어 대용량 발전기 수요가 증가하고 있습니다. '
            '벨트 장력과 풀리 상태를 정기적으로 점검해야 안정적인 충전이 유지됩니다.',
      ),
    ],
    examples: ['엔진 RPM에 따른 발전량 변화'],
    cautions: ['발전기 고장 시 배터리만으로 주행 가능 시간은 30분~1시간 내외'],
    relatedIds: ['ck-ee-002'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-004',
    slug: 'starter-motor',
    title: '시동 모터(스타터)',
    shortDescription: '엔진 크랭킹을 위한 시동 모터의 구조와 작동 방식을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 4,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '시동 모터는 배터리 전력으로 엔진 플라이휠을 회전시켜 최초 시동을 건다.',
    sections: [
      ContentSection(
        title: '구조',
        body:
            'DC 모터, 솔레노이드 스위치, 피니언 기어로 구성됩니다. '
            '키를 돌리면 솔레노이드가 작동하여 피니언 기어를 플라이휠 링 기어에 맞물립니다. '
            '모터가 회전하면서 엔진 크랭크샤프트를 돌려 시동을 겁니다.',
      ),
      ContentSection(
        title: '작동 과정',
        body:
            '시동 키 ON 시 솔레노이드 코일에 전류가 흘러 플런저가 이동합니다. '
            '플런저는 피니언을 전진시키는 동시에 메인 접점을 닫아 모터에 대전류를 공급합니다. '
            '엔진 시동 후 키를 놓으면 스프링이 피니언을 원위치시켜 기어 손상을 방지합니다.',
      ),
      ContentSection(
        title: '고장과 점검',
        body:
            '딸깍 소리만 나고 시동이 걸리지 않으면 배터리 방전 또는 솔레노이드 접점 마모를 의심합니다. '
            '긁히는 소리가 나면 피니언 기어나 링 기어의 마모를 확인해야 합니다. '
            '모터 브러시 마모는 간헐적 시동 불량의 원인이 될 수 있습니다.',
      ),
    ],
    examples: ['겨울철 시동 시 배터리 전압 강하로 크랭킹 속도 저하'],
    cautions: ['시동이 안 걸릴 때 10초 이상 연속 크랭킹 금지'],
    relatedIds: ['ck-ee-002'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-005',
    slug: 'fuse',
    title: '퓨즈',
    shortDescription: '과전류로부터 전기 회로와 전장품을 보호하는 퓨즈의 역할을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 5,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '퓨즈는 과전류 시 자체적으로 끊어져 배선과 전장품을 화재로부터 보호한다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '퓨즈 내부의 얇은 금속 소자가 정격 이상의 전류가 흐르면 발열로 녹아 회로를 차단합니다. '
            '한번 끊어진 퓨즈는 재사용이 불가능하며 반드시 동일 규격으로 교체해야 합니다. '
            '퓨즈 없이 과전류가 흐르면 배선 피복이 녹아 화재가 발생할 수 있습니다.',
      ),
      ContentSection(
        title: '종류와 규격',
        body:
            '블레이드 퓨즈(미니, 표준, 맥시)가 자동차에 가장 많이 사용됩니다. '
            '색상으로 용량을 구분하며, 예를 들어 빨간색은 10A, 파란색은 15A입니다. '
            '퓨저블 링크는 메인 전원선에 사용되는 대용량 보호 소자입니다.',
      ),
      ContentSection(
        title: '점검과 교체',
        body:
            '특정 전장품이 작동하지 않으면 해당 퓨즈부터 확인하는 것이 기본입니다. '
            '퓨즈 박스 위치는 보통 운전석 하단과 엔진룸에 있으며 커버에 배치도가 표시되어 있습니다. '
            '같은 퓨즈가 반복적으로 끊어지면 회로의 단락(합선) 원인을 찾아야 합니다.',
      ),
    ],
    examples: ['시거잭에 과부하 장치 연결로 퓨즈 단선'],
    cautions: ['절대로 정격보다 높은 퓨즈로 교체하지 말 것'],
    relatedIds: ['ck-ee-001'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-006',
    slug: 'relay',
    title: '릴레이',
    shortDescription: '소전류 신호로 대전류 회로를 제어하는 릴레이의 원리와 자동차 적용을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 6,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '릴레이는 전자석을 이용하여 작은 전류로 큰 전류 회로를 안전하게 스위칭한다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '코일에 소전류가 흐르면 전자석이 되어 접점을 물리적으로 닫거나 엽니다. '
            '이를 통해 ECU의 약한 출력 신호로 헤드라이트나 시동 모터 같은 대전류 부하를 제어합니다. '
            '스위치를 통과하는 전류를 줄여 스위치 수명과 안전성을 높입니다.',
      ),
      ContentSection(
        title: '자동차 내 적용',
        body:
            '헤드라이트, 와이퍼, 경적, 연료 펌프, 에어컨 압축기 등에 릴레이가 사용됩니다. '
            '릴레이 박스는 보통 엔진룸 퓨즈 박스와 함께 위치합니다. '
            '솔리드 스테이트 릴레이(SSR)는 반도체로 스위칭하여 기계적 마모가 없습니다.',
      ),
      ContentSection(
        title: '고장 진단',
        body:
            '릴레이가 작동할 때 딸깍 소리가 나면 코일은 정상이며 접점 문제를 의심합니다. '
            '소리가 전혀 없으면 코일 단선이나 제어 신호 문제입니다. '
            '같은 규격 릴레이를 교환하여 테스트하면 간단히 고장 여부를 확인할 수 있습니다.',
      ),
    ],
    examples: ['헤드라이트 릴레이 고장으로 전조등 불량'],
    cautions: ['릴레이 교체 시 동일 규격(핀 배치, 전압, 전류) 확인 필수'],
    relatedIds: ['ck-ee-005'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-007',
    slug: 'ground',
    title: '접지(그라운드)',
    shortDescription: '자동차 전기 시스템에서 접지의 역할과 불량 시 발생하는 문제를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 7,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '접지는 전기 회로의 귀환 경로이며, 접지 불량은 다양한 전기 문제의 주범이다.',
    sections: [
      ContentSection(
        title: '접지의 역할',
        body:
            '자동차는 차체 금속을 접지(음극)로 사용하여 배선량을 절반으로 줄입니다. '
            '모든 전장품의 전류는 배터리 양극에서 출발하여 차체를 통해 음극으로 돌아갑니다. '
            '접지 포인트는 볼트로 차체에 고정된 접지선 연결부입니다.',
      ),
      ContentSection(
        title: '접지 불량 증상',
        body:
            '계기판 오작동, 헤드라이트 깜빡임, 시동 불량 등 다양한 증상이 나타납니다. '
            '한 장치를 켤 때 다른 장치가 영향받는 크로스토크 현상이 발생하기도 합니다. '
            '증상이 간헐적이고 재현이 어려워 진단에 시간이 걸릴 수 있습니다.',
      ),
      ContentSection(
        title: '점검과 예방',
        body:
            '접지 볼트의 녹이나 도장 위에 체결된 접지선을 확인합니다. '
            '사포로 접촉면의 도장과 녹을 제거하고 다시 체결하면 대부분 해결됩니다. '
            '특히 농기계는 진동과 습기가 많아 접지 불량이 빈번하므로 정기 점검이 중요합니다.',
      ),
    ],
    examples: ['엔진룸 접지선 부식으로 간헐적 시동 불량'],
    cautions: ['접지 작업 시 배터리 음극 단자 먼저 분리'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-008',
    slug: 'wiring',
    title: '배선(와이어링 하네스)',
    shortDescription: '자동차 전기 신호와 전력을 전달하는 배선 시스템의 구조를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 8,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '와이어링 하네스는 수백 개의 전선을 묶어 전장품을 연결하는 차량의 신경망이다.',
    sections: [
      ContentSection(
        title: '구조',
        body:
            '와이어링 하네스는 전선, 커넥터, 보호 튜브, 클램프, 테이프로 구성됩니다. '
            '현대 차량에는 총 1~2km 이상의 전선이 사용되며 무게만 수십 kg에 달합니다. '
            '전선 색상과 굵기로 회로를 구분하며 회로도에 상세히 기록되어 있습니다.',
      ),
      ContentSection(
        title: '손상 원인',
        body:
            '진동에 의한 피복 마모, 설치류의 전선 갉아먹음이 대표적 손상 원인입니다. '
            '엔진룸의 고온과 하부의 염수 노출도 절연 열화를 촉진합니다. '
            '커넥터의 수분 침입은 접촉 저항 증가와 부식의 원인이 됩니다.',
      ),
      ContentSection(
        title: '정비 시 주의',
        body:
            '배선 수리 시에는 반드시 동일 규격(AWG)의 전선과 방수 커넥터를 사용해야 합니다. '
            '전기 테이프만으로 임시 수리하면 수분 침입과 단락 위험이 있습니다. '
            'CAN 통신선은 특히 꼬임(트위스트) 구조가 중요하므로 임의 수리를 지양합니다.',
      ),
    ],
    examples: ['설치류 피해로 엔진룸 배선 손상'],
    cautions: ['배선 작업 전 반드시 배터리 분리'],
    relatedIds: ['ck-ee-007'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-009',
    slug: 'ecu',
    title: 'ECU(전자제어유닛)',
    shortDescription: '자동차의 두뇌 역할을 하는 ECU의 기능과 구조를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 9,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'ECU는 센서 입력을 받아 연산하고 액추에이터를 제어하는 자동차의 전자 두뇌이다.',
    sections: [
      ContentSection(
        title: '역할',
        body:
            'ECU는 엔진, 변속기, 제동, 에어백 등 거의 모든 차량 시스템을 전자적으로 제어합니다. '
            '센서로부터 받은 데이터를 내장 프로그램(맵)에 따라 처리하여 최적의 제어값을 출력합니다. '
            '현대 차량에는 70~100개 이상의 ECU가 탑재되어 있습니다.',
      ),
      ContentSection(
        title: '내부 구조',
        body:
            '마이크로프로세서, ROM(프로그램 저장), RAM(실시간 데이터), 입출력 인터페이스로 구성됩니다. '
            '방수·방진·내열·내진동 설계가 적용되어 가혹한 차량 환경에서도 안정적으로 작동합니다. '
            'OTA(Over-The-Air) 업데이트로 소프트웨어를 무선 갱신하는 차량이 늘고 있습니다.',
      ),
      ContentSection(
        title: '고장과 진단',
        body:
            'ECU 고장은 엔진 경고등 점등, 비정상 공회전, 변속 충격 등으로 나타납니다. '
            'OBD 단자를 통해 고장 코드(DTC)를 읽으면 문제 원인을 좁힐 수 있습니다. '
            'ECU 자체 고장보다 커넥터 접촉 불량이나 전원 문제가 더 흔합니다.',
      ),
    ],
    examples: ['엔진 ECU의 연료 분사량 실시간 제어'],
    cautions: ['ECU 탈거 시 배터리를 먼저 분리하고 정전기 방지 조치 필요'],
    relatedIds: ['ck-ee-010'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-010',
    slug: 'can-bus',
    title: 'CAN 통신',
    shortDescription: '차량 내 ECU 간 데이터를 주고받는 CAN 버스 통신의 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 10,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'CAN 버스는 꼬인 2선으로 모든 ECU가 데이터를 공유하는 차량 내 통신망이다.',
    sections: [
      ContentSection(
        title: '기본 원리',
        body:
            'CAN(Controller Area Network)은 두 개의 꼬인 선(CAN-H, CAN-L)으로 통신합니다. '
            '차동 신호 방식으로 외부 전자기 노이즈에 강합니다. '
            '버스 구조여서 모든 노드가 동일한 선을 공유하며 메시지 ID로 우선순위를 구분합니다.',
      ),
      ContentSection(
        title: '차량 적용',
        body:
            '엔진 ECU, 변속기 ECU, ABS ECU 등이 CAN으로 연결되어 실시간 정보를 교환합니다. '
            '고속 CAN(500kbps)은 파워트레인, 저속 CAN(125kbps)은 편의장치에 사용됩니다. '
            '한 ECU가 보낸 데이터를 여러 ECU가 동시에 수신할 수 있어 배선이 간소화됩니다.',
      ),
      ContentSection(
        title: '농기계와 ISOBUS',
        body:
            '농기계에서는 ISOBUS(ISO 11783) 표준으로 트랙터와 작업기가 통신합니다. '
            '서로 다른 제조사의 트랙터와 작업기도 ISOBUS 호환이면 연결하여 사용할 수 있습니다. '
            '정밀 농업에서 파종량·살포량 등을 실시간 제어하는 데 필수적인 인프라입니다.',
      ),
    ],
    examples: ['OBD-II 스캐너로 CAN 데이터 읽기'],
    cautions: ['CAN 배선 수리 시 꼬임 구조와 종단저항(120Ω) 유지 필수'],
    relatedIds: ['ck-ee-009', 'ck-ee-011'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-011',
    slug: 'obd',
    title: 'OBD(차량 자기진단)',
    shortDescription: 'OBD 시스템을 통한 차량 고장 진단과 배출가스 관리의 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 11,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'OBD-II는 표준화된 진단 포트로 고장 코드와 실시간 데이터를 읽을 수 있다.',
    sections: [
      ContentSection(
        title: '개요',
        body:
            'OBD(On-Board Diagnostics)는 차량 스스로 고장을 감지하고 기록하는 시스템입니다. '
            'OBD-II는 1996년부터 표준화되어 모든 차량에 16핀 진단 커넥터가 장착됩니다. '
            '보통 운전석 대시보드 하단에 OBD-II 포트가 위치합니다.',
      ),
      ContentSection(
        title: '고장 코드(DTC)',
        body:
            'DTC는 P(파워트레인), B(바디), C(섀시), U(통신) 코드로 분류됩니다. '
            '예를 들어 P0300은 랜덤 실화(misfire)를 의미합니다. '
            '코드 확인 후 원인 정비 후에 코드를 삭제하면 경고등이 소등됩니다.',
      ),
      ContentSection(
        title: '활용',
        body:
            '블루투스 OBD 어댑터로 스마트폰 앱에서 실시간 데이터를 모니터링할 수 있습니다. '
            '배출가스 검사에서도 OBD 데이터를 활용하여 적합 여부를 판정합니다. '
            '정비소에서는 전문 스캐너로 더 상세한 제조사별 코드와 데이터를 확인합니다.',
      ),
    ],
    examples: ['엔진 경고등 점등 후 OBD 스캐너로 P0420 코드 확인'],
    cautions: ['DTC 삭제만으로는 근본 원인이 해결되지 않음'],
    relatedIds: ['ck-ee-009', 'ck-ee-010'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-012',
    slug: 'temperature-sensor',
    title: '온도 센서',
    shortDescription: '자동차와 농기계에서 온도를 측정하는 센서의 원리와 적용을 알아봅니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 12,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '온도 센서는 서미스터 등으로 온도를 전기 신호로 변환하여 ECU에 전달한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '냉각수 온도, 흡기 온도, 배기가스 온도, 외기 온도 등을 측정합니다. '
            '엔진 관리, 에어컨 제어, 배출가스 후처리에 필수적인 입력 데이터를 제공합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            'NTC(부특성) 서미스터는 온도가 올라가면 저항이 감소하는 반도체 소자입니다. '
            'ECU는 서미스터의 저항 변화를 전압으로 읽어 온도를 계산합니다. '
            '배기가스 온도 센서는 고온 환경에서 열전대(Thermocouple) 방식을 사용하기도 합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            '냉각수 온도 센서(ECT)는 연료 분사량과 점화 시기 보정에 핵심적입니다. '
            '흡기 온도 센서(IAT)는 공기 밀도를 보정하여 정확한 공연비를 유지합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '엔진 과열 방지, 유압 오일 온도 모니터링에 사용됩니다. '
            '곡물 건조기에서는 건조 온도를 정밀 제어하기 위해 다수의 온도 센서가 배치됩니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '냉각수 온도 센서 고장 시 냉간 시동 부조, 과열 경고등 오작동이 발생합니다. '
            '계기판 온도계가 고정되거나 비정상 수치를 표시합니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '멀티미터로 센서 저항을 측정하고 온도별 규격값과 비교합니다. '
            '커넥터 분리 후 ECU 측 전압(보통 5V 기준)도 확인합니다.',
      ),
    ],
    examples: ['냉각수 온도 센서 고장 시 팬 지속 작동'],
    cautions: ['센서 교환 시 냉각수 누출 주의'],
    relatedIds: ['ck-ee-009'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-013',
    slug: 'pressure-sensor',
    title: '압력 센서',
    shortDescription: '유체·기체 압력을 전기 신호로 변환하는 센서의 원리와 차량 적용을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 13,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '압력 센서는 다이어프램 변형을 전기 신호로 변환하여 엔진·유압 시스템을 제어한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '흡기 매니폴드 압력(MAP), 연료 압력, 오일 압력, 타이어 공기압(TPMS) 등을 측정합니다. '
            '에어컨 냉매 압력, 터보 부스트 압력도 압력 센서로 모니터링합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '압력이 가해지면 다이어프램(박막)이 변형되고, 이 변형을 피에조 저항이나 정전용량 변화로 감지합니다. '
            'MEMS(미세전자기계시스템) 기술로 소형화·고정밀화가 진행되고 있습니다. '
            'ECU에 0~5V 아날로그 신호 또는 디지털 신호로 압력값을 전송합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            'MAP 센서는 흡기량 추정에 사용되어 연료 분사량 결정에 핵심적입니다. '
            '오일 압력 센서는 윤활 시스템 이상을 조기에 감지하여 엔진 보호에 기여합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '유압 시스템 압력 센서가 작업기 부하와 유압 라인 상태를 모니터링합니다. '
            '과부하 보호와 자동 수평 조절에 압력 데이터가 활용됩니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            'MAP 센서 불량 시 출력 저하, 공회전 불안정, 연비 악화가 나타납니다. '
            'TPMS 센서 고장 시 타이어 공기압 경고등이 오점등됩니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '키 ON 상태에서 센서 출력 전압을 측정하여 규격 범위 내인지 확인합니다. '
            '진공 펌프를 이용해 MAP 센서에 부압을 가하며 출력 변화를 점검할 수 있습니다.',
      ),
    ],
    examples: ['MAP 센서 고장으로 엔진 출력 제한 모드 진입'],
    cautions: ['연료 압력 센서 탈거 시 잔압에 의한 연료 분출 주의'],
    relatedIds: ['ck-ee-012'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-014',
    slug: 'speed-sensor',
    title: '속도 센서',
    shortDescription: '바퀴 회전 속도와 차량 속도를 측정하는 센서의 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 14,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '속도 센서는 톤 링의 회전을 감지하여 ABS, 속도계, 변속 제어에 활용된다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '각 바퀴의 회전 속도(휠 스피드), 변속기 출력축 속도, 엔진 회전수를 측정합니다. '
            '이 데이터는 ABS, ESC, 속도계, 변속기 제어 등 핵심 시스템에 사용됩니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '자기 저항식(패시브)은 톤 링 통과 시 코일에 유도되는 전압 변화를 감지합니다. '
            '홀 센서식(액티브)은 저속에서도 정확한 신호를 출력하여 최신 차량에 주로 사용됩니다. '
            '펄스 주파수로 회전 속도를 계산하며 주파수가 높을수록 빠른 회전입니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            'ABS는 4개 휠 스피드 센서의 속도 차이를 분석하여 바퀴 잠김을 감지합니다. '
            '속도계와 주행 거리계도 속도 센서 신호를 기반으로 작동합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '트랙터 PTO 회전수 센서가 작업기 구동 속도를 모니터링합니다. '
            '대지 속도 센서(레이더식)는 바퀴 미끄러짐과 관계없이 실제 주행 속도를 측정합니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '휠 스피드 센서 고장 시 ABS 경고등이 점등되고 ABS 기능이 비활성화됩니다. '
            '속도계가 0을 가리키거나 불규칙하게 움직이는 현상이 나타납니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '센서와 톤 링 사이의 에어갭(간극)을 확인합니다. '
            '오실로스코프로 센서 출력 파형을 관찰하면 신호 품질을 정확히 판단할 수 있습니다.',
      ),
    ],
    examples: ['한쪽 휠 스피드 센서 오류로 ABS 비활성화'],
    cautions: ['센서 주변 금속 이물질이 오작동 원인이 될 수 있음'],
    relatedIds: ['ck-ee-012'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-015',
    slug: 'position-sensor',
    title: '위치 센서',
    shortDescription: '스로틀, 크랭크축 등의 위치와 각도를 감지하는 센서를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 15,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '위치 센서는 스로틀 개도, 크랭크 각도 등을 감지하여 정밀 엔진 제어를 가능케 한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '스로틀 밸브 개도(TPS), 크랭크축 위치(CKP), 캠축 위치(CMP), 가속 페달 위치(APS)를 측정합니다. '
            '이 데이터로 ECU가 연료 분사 시점, 점화 시기, 밸브 타이밍을 결정합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '가변 저항식(포텐셔미터)은 접촉 슬라이더의 위치에 따라 저항이 변합니다. '
            '홀 효과식은 자석과 홀 소자의 상대 위치 변화로 비접촉 감지하여 마모가 없습니다. '
            '크랭크 위치 센서는 톤 휠의 결치(missing tooth)를 감지하여 정확한 각도를 파악합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            'TPS는 운전자의 가속 의도를 ECU에 전달하여 연료 분사량을 조절합니다. '
            'CKP 센서는 점화 시기와 연료 분사 타이밍의 기준이 되는 가장 중요한 센서입니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '유압 실린더 위치 센서가 작업기 높이를 감지하여 자동 수평 제어에 사용됩니다. '
            '스로틀 위치 센서로 엔진 부하에 따라 PTO 속도를 자동 조절합니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            'TPS 고장 시 가속 응답이 불규칙하거나 급발진 유사 현상이 나타날 수 있습니다. '
            'CKP 센서 고장은 시동 불가의 직접적 원인이 됩니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '스로틀을 서서히 열면서 TPS 출력 전압이 부드럽게 변하는지 확인합니다. '
            '전압 점프나 끊김이 있으면 센서 불량입니다.',
      ),
    ],
    examples: ['크랭크 위치 센서 고장으로 시동 불가'],
    cautions: ['TPS 교체 후 ECU 학습(리셋) 필요'],
    relatedIds: ['ck-ee-014'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-016',
    slug: 'oxygen-sensor',
    title: '산소 센서(O₂ 센서)',
    shortDescription: '배기가스 중 산소 농도를 측정하여 공연비를 최적화하는 센서입니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 16,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '산소 센서는 배기가스의 잔류 산소를 감지하여 ECU의 연료 보정(피드백)을 가능하게 한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '배기가스 내 잔류 산소 농도를 측정하여 연소 상태(농후/희박)를 판단합니다. '
            '촉매 전(상류)과 촉매 후(하류)에 각각 설치되어 촉매 효율도 모니터링합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '지르코니아 방식은 배기가스와 대기의 산소 농도 차에서 전압을 발생시킵니다. '
            '농후하면 약 0.9V, 희박하면 약 0.1V를 출력하여 ECU가 연료량을 보정합니다. '
            '광대역(와이드밴드) 센서는 정확한 공연비 수치를 연속적으로 출력합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            '폐루프 연료 제어의 핵심으로 이론 공연비(14.7:1) 유지에 필수적입니다. '
            '촉매 하류 센서는 삼원촉매의 정화 효율을 감시합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '배출가스 규제가 강화됨에 따라 농기계 디젤 엔진에도 NOx 센서가 적용되고 있습니다. '
            'SCR(선택적 촉매 환원) 시스템과 연동하여 요소수 분사량을 제어합니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '연비 악화, 배출가스 증가, 엔진 경고등 점등이 대표적 증상입니다. '
            '센서 응답이 느려지면 연료 보정이 지연되어 공회전이 불안정해집니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '정상 센서는 공회전 시 0.1~0.9V 사이를 초당 수회 오가야 합니다. '
            '한쪽 전압에 고착되면 센서 노화 또는 히터 단선을 의심합니다.',
      ),
    ],
    examples: ['상류 O₂ 센서 노화로 연비 15% 악화'],
    cautions: ['센서 탈거 시 고온 배기관 화상 주의'],
    relatedIds: ['ck-ee-012'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-017',
    slug: 'camera-sensor',
    title: '카메라 센서',
    shortDescription: '영상 정보를 기반으로 주변 환경을 인식하는 차량용 카메라의 원리와 활용입니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 17,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '카메라는 차선, 표지판, 보행자를 영상으로 인식하여 ADAS의 핵심 센서 역할을 한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '차선 위치, 교통 표지판, 보행자, 차량, 신호등 등 시각 정보를 감지합니다. '
            '후방·측방·서라운드 뷰 카메라는 주차와 사각지대 감시에 사용됩니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            'CMOS 이미지 센서가 빛을 전기 신호로 변환하고 ISP(이미지 신호 처리기)가 보정합니다. '
            '딥러닝 기반 영상 처리로 객체를 분류·추적하며 거리를 추정합니다. '
            '스테레오 카메라는 두 렌즈의 시차로 정확한 거리 측정이 가능합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            '전방 카메라는 LKA(차선 유지), FCW(전방 충돌 경고), TSR(표지판 인식)에 사용됩니다. '
            '서라운드 뷰 모니터는 4개 카메라 영상을 합성하여 조감도를 제공합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '후방 카메라로 작업기 연결과 후진 시 안전을 확보합니다. '
            '머신비전 카메라는 작물 상태 분석, 잡초 구분에 활용되고 있습니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '렌즈 오염이나 김서림으로 인식률이 저하되면 ADAS 기능이 일시 비활성화됩니다. '
            '카메라 보정이 틀어지면 차선 인식 오류가 발생합니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '렌즈 표면 청결 상태를 육안으로 확인하고 정기적으로 세척합니다. '
            '앞유리 교체 시 카메라 캘리브레이션(보정)이 필요합니다.',
      ),
    ],
    examples: ['전방 카메라 기반 자동긴급제동(AEB) 시스템'],
    cautions: ['카메라 장착 위치의 앞유리는 항상 깨끗하게 유지'],
    relatedIds: ['ck-ee-018', 'ck-ee-019'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-018',
    slug: 'radar-sensor',
    title: '레이더 센서',
    shortDescription: '전파를 이용하여 물체의 거리와 속도를 측정하는 차량용 레이더입니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 18,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '레이더는 전파 반사 시간과 도플러 효과로 거리·속도를 측정하며 날씨 영향이 적다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '전방 차량과의 거리, 상대 속도, 방향을 동시에 측정합니다. '
            '측방·후방 레이더는 사각지대 차량과 후방 접근 차량을 감지합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '밀리미터파(77GHz 등)를 발사하고 반사파의 시간 차이로 거리를 계산합니다. '
            '도플러 효과로 상대 속도를 측정하며 FMCW 방식으로 거리와 속도를 동시에 파악합니다. '
            '비, 안개, 먼지 환경에서도 카메라보다 안정적으로 작동합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            'ACC(적응형 크루즈 컨트롤)에서 앞차와의 거리를 유지하는 핵심 센서입니다. '
            'AEB(자동긴급제동)에서 카메라와 함께 융합되어 인식 정확도를 높입니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '대지 속도 측정용 레이더가 바퀴 미끄러짐과 무관한 실제 속도를 제공합니다. '
            '장애물 감지 레이더가 무인 농기계의 안전 운행을 보조합니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '범퍼 뒤 레이더에 눈이나 얼음이 쌓이면 ACC가 비활성화됩니다. '
            '범퍼 교체 후 레이더 정렬 보정을 하지 않으면 오작동이 발생합니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '범퍼 표면에 금속 스티커나 두꺼운 도장이 레이더 신호를 차단할 수 있습니다. '
            '진단기로 레이더 감지 대상 목록을 실시간으로 확인할 수 있습니다.',
      ),
    ],
    examples: ['77GHz 전방 레이더 기반 ACC 시스템'],
    cautions: ['범퍼 앞 레이더 영역에 스티커나 장식물 부착 금지'],
    relatedIds: ['ck-ee-017', 'ck-ee-019'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-019',
    slug: 'lidar-sensor',
    title: '라이다(LiDAR) 센서',
    shortDescription: '레이저로 주변 환경의 3D 지도를 만드는 라이다 센서의 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 19,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '라이다는 레이저 펄스의 비행 시간으로 cm 단위 정밀 3D 점군을 생성한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '주변 물체의 정밀한 3차원 형상과 거리를 수십만 개의 점(Point Cloud)으로 측정합니다. '
            '보행자, 차량, 도로 구조물의 형태를 입체적으로 파악합니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '레이저 펄스를 발사하고 물체에 반사되어 돌아오는 시간(ToF)으로 거리를 계산합니다. '
            '회전형, 솔리드스테이트, MEMS 미러 등 다양한 스캔 방식이 있습니다. '
            '905nm 또는 1550nm 파장의 적외선 레이저를 사용합니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            '자율주행 레벨3 이상에서 주변 환경의 정밀 인지를 위해 활용됩니다. '
            '카메라·레이더와 센서 퓨전하여 인식 정확도와 안전성을 극대화합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '과수원에서 나무 형상을 3D로 스캔하여 정밀 방제(살포)에 활용합니다. '
            '지형 매핑용 드론에 장착하여 농지의 고저차를 측정합니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '렌즈 오염이나 손상으로 점군 밀도가 감소하면 인식 성능이 저하됩니다. '
            '직사광선이 강한 환경에서 노이즈가 증가할 수 있습니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '센서 표면 청결을 유지하고 렌즈 손상 여부를 정기 확인합니다. '
            '진단 소프트웨어로 점군 데이터의 밀도와 범위를 모니터링합니다.',
      ),
    ],
    examples: ['자율주행 택시의 루프 탑 라이다'],
    cautions: ['라이다 레이저를 직접 들여다보지 말 것(눈 손상 위험)'],
    relatedIds: ['ck-ee-017', 'ck-ee-018'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-020',
    slug: 'gps-sensor',
    title: 'GPS(위성항법)',
    shortDescription: '위성 신호로 차량의 위치를 파악하는 GPS 센서의 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 20,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'GPS는 4개 이상의 위성 신호 도달 시간 차이로 3차원 위치를 계산한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '차량의 위도, 경도, 고도와 정확한 시간을 측정합니다. '
            '연속 측정으로 이동 방향과 속도도 파악할 수 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            '최소 4개 위성에서 보내는 전파의 도달 시간 차이를 이용하여 삼변측량으로 위치를 계산합니다. '
            '민간 GPS의 정확도는 약 2~5m이며, RTK 보정을 적용하면 2.5cm 이내로 향상됩니다. '
            'GNSS는 GPS(미국), GLONASS(러시아), Galileo(EU), BeiDou(중국)를 통합한 용어입니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            '내비게이션 시스템의 위치 표시와 경로 안내에 기본으로 사용됩니다. '
            '텔레매틱스 서비스로 차량 위치 추적, 도난 방지, 원격 진단에 활용됩니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            'RTK-GPS 자동 조향으로 트랙터가 cm 단위로 정밀하게 작업합니다. '
            '구획별 작업 이력을 GPS 좌표로 기록하여 정밀 농업 데이터를 축적합니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            '위성 수신 불량 시 위치가 점프하거나 내비게이션 경로 이탈 알림이 잦아집니다. '
            '터널, 고층 빌딩 밀집 지역에서는 신호 차단과 반사로 정확도가 떨어집니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            '수신 위성 수와 HDOP(수평 정밀도 저하 계수) 값을 확인합니다. '
            'RTK 기지국과의 통신 상태(Fix/Float/Single) 표시를 모니터링합니다.',
      ),
    ],
    examples: ['RTK-GPS 자동조향 트랙터의 밭 작업'],
    cautions: ['GPS 안테나 위에 금속물 적재 시 수신 성능 저하'],
    relatedIds: ['ck-ee-021'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-021',
    slug: 'imu-sensor',
    title: 'IMU(관성측정장치)',
    shortDescription: '가속도와 각속도를 측정하여 차량의 자세와 움직임을 감지하는 센서입니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 21,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'IMU는 가속도계와 자이로스코프를 조합하여 차량의 6자유도 움직임을 감지한다.',
    sections: [
      ContentSection(
        title: '무엇을 측정하나',
        body:
            '3축 가속도(전후·좌우·상하)와 3축 각속도(롤·피치·요)를 측정합니다. '
            'GPS가 수신되지 않는 순간에도 관성으로 위치 변화를 추정할 수 있습니다.',
      ),
      ContentSection(
        title: '원리',
        body:
            'MEMS 가속도계는 미세한 질량체의 관성력에 의한 변위를 정전용량 변화로 감지합니다. '
            'MEMS 자이로스코프는 코리올리 힘을 이용하여 회전 각속도를 측정합니다. '
            '칼만 필터로 GPS 데이터와 IMU 데이터를 융합하여 정확도를 높입니다.',
      ),
      ContentSection(
        title: '자동차 사용',
        body:
            'ESC(차체 자세 제어)에서 요 레이트 센서로 차량 회전을 감지합니다. '
            '내비게이션에서 터널 진입 시 DR(Dead Reckoning)로 위치를 유지합니다.',
      ),
      ContentSection(
        title: '농기계 사용',
        body:
            '자동 조향 시스템에서 GPS와 IMU를 결합하여 경사지에서도 정밀 경로를 유지합니다. '
            '드론 방제기에서는 IMU가 비행 자세 제어의 핵심 센서입니다.',
      ),
      ContentSection(
        title: '고장 현상',
        body:
            'ESC 경고등 점등, 내비게이션 위치 드리프트 현상이 나타납니다. '
            '차량 자세 인식 오류로 ADAS 기능이 비정상 작동할 수 있습니다.',
      ),
      ContentSection(
        title: '확인 범위',
        body:
            'IMU는 보통 ECU에 내장되어 있어 개별 점검보다 시스템 진단으로 확인합니다. '
            '진단기에서 요 레이트, 횡가속도 등 실시간 값이 정지 시 0에 가까운지 확인합니다.',
      ),
    ],
    examples: ['ESC 요 레이트 센서의 차량 스핀 감지'],
    cautions: ['IMU 장착 위치 변경 시 반드시 캘리브레이션 수행'],
    relatedIds: ['ck-ee-020'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ee-022',
    slug: 'high-voltage-safety',
    title: '고전압 안전',
    shortDescription: '전기차 고전압 시스템의 위험성과 안전 수칙을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.electricElectronics,
    order: 22,
    reviewedAt: DateTime(2026, 7, 29),
    safetyWarning:
        '고전압 배터리, 인버터, 고전압 배선은 반드시 전문 정비사가 취급해야 합니다. 일반인의 임의 분해는 감전 위험이 있습니다.',
    keyTakeaway: '전기차 고전압 시스템은 400~800V로 감전 시 생명 위험이 있어 전문가만 취급해야 한다.',
    sections: [
      ContentSection(
        title: '고전압 시스템 구성',
        body:
            '전기차는 400V 또는 800V 배터리 팩, 인버터, 구동 모터, 고전압 배선으로 구성됩니다. '
            '고전압 부품과 배선은 주황색으로 표시되어 식별이 용이합니다. '
            '서비스 플러그(수동 차단기)를 뽑아야 배터리와 차량 간 고전압이 분리됩니다.',
      ),
      ContentSection(
        title: '감전 위험',
        body:
            '인체에 42V 이상의 직류 전압이 가해지면 감전 위험이 있으며, 전기차는 이를 훨씬 초과합니다. '
            '젖은 손이나 땀이 있으면 전기 저항이 낮아져 위험이 크게 증가합니다. '
            '사고 차량의 경우 배터리 케이스 손상으로 고전압이 차체에 누전될 수 있습니다.',
      ),
      ContentSection(
        title: '안전 수칙',
        body:
            '고전압 작업은 절연장갑(1000V 이상 등급)과 절연 공구를 반드시 사용해야 합니다. '
            '서비스 플러그 분리 후 최소 5분 이상 대기하여 잔류 전하가 방전되도록 합니다. '
            '고전압 절연 저항 측정으로 누전 여부를 확인한 후 작업을 시작합니다.',
      ),
      ContentSection(
        title: '사고 시 대응',
        body:
            '전기차 침수나 화재 시 고전압 감전 위험이 있으므로 함부로 접근하지 않습니다. '
            '배터리 화재는 일반 소화기로 진화가 어렵고 대량의 물로 냉각해야 합니다. '
            '구조 시에는 차량의 고전압 차단 위치를 파악한 전문 구조대의 도움을 받아야 합니다.',
      ),
    ],
    examples: ['전기차 정비 시 절연장갑·절연화 착용'],
    cautions: ['일반인은 절대 고전압 부품(주황색 배선)에 접촉하지 말 것', '사고 전기차 접근 시 반드시 전문 구조대 대기'],
    relatedIds: ['ck-ee-001', 'ck-ee-002'],
  ),
];
