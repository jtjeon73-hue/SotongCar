import 'models.dart';

final List<CommonKnowledgeEntry> ckControlAutomationEntries = [
  CommonKnowledgeEntry(
    id: 'ck-ca-001',
    slug: 'mechanical-control',
    title: '기계식 제어',
    shortDescription: '링크, 캠, 기어 등 순수 기계 요소만으로 작동하는 초기 제어 방식입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 1,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '기계식 제어는 전기 없이 물리적 구조로 동작 순서와 조건을 결정한다.',
    sections: [
      ContentSection(
        title: '개념',
        body:
            '링크, 캠, 기어, 스프링 등 기계 부품의 형상과 배치로 동작을 제어합니다. '
            '가솔린 엔진의 기계식 가버너는 원심력으로 스로틀을 조절하여 회전수를 일정하게 유지했습니다. '
            '전기가 필요 없어 극한 환경에서도 신뢰성이 높습니다.',
      ),
      ContentSection(
        title: '자동차 적용 사례',
        body:
            '과거 차량의 케이블식 스로틀은 가속 페달과 스로틀 밸브를 와이어로 직접 연결했습니다. '
            '기계식 연료 분사 펌프(보쉬 VE 타입)는 캠과 플런저로 분사량을 조절했습니다. '
            '현재는 대부분 전자제어로 대체되었지만 비상 백업으로 일부 기계식 구조가 남아있습니다.',
      ),
      ContentSection(
        title: '농기계 적용',
        body:
            '구형 트랙터의 3점 히치는 기계식 링크로 작업기 높이를 조절합니다. '
            '기계식 유량 조절 밸브는 비료 살포기의 토출량을 조절하는 데 사용됩니다. '
            '단순 구조로 현장 수리가 용이한 것이 큰 장점입니다.',
      ),
    ],
    examples: ['구형 디젤 엔진의 기계식 가버너'],
    cautions: ['기계식 부품의 마모와 유격이 제어 정밀도에 직접 영향'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-002',
    slug: 'relay-control',
    title: '릴레이 제어',
    shortDescription: '릴레이와 타이머를 조합하여 순서 제어와 조건 제어를 구현하는 방식입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 2,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '릴레이 제어는 접점의 ON/OFF 조합으로 논리 회로를 구성하는 전기식 제어이다.',
    sections: [
      ContentSection(
        title: '원리',
        body:
            '여러 릴레이의 접점(a접점, b접점)을 직렬·병렬로 연결하여 AND, OR 등 논리를 구현합니다. '
            '타이머 릴레이를 추가하면 지연 동작과 순서 제어가 가능해집니다. '
            '자기유지 회로로 버튼 한 번 누름으로 연속 동작을 유지할 수 있습니다.',
      ),
      ContentSection(
        title: '장단점',
        body:
            '구조가 직관적이고 소규모 제어에 적합하여 현장 정비가 용이합니다. '
            '제어 조건이 복잡해지면 릴레이 수가 기하급수적으로 늘어나 유지보수가 어려워집니다. '
            '접점 마모, 아크 발생 등으로 수명이 제한적이며 속도가 느립니다.',
      ),
      ContentSection(
        title: '현재 적용',
        body:
            '소형 농기계나 구형 산업 설비에서 여전히 릴레이 제어판이 사용됩니다. '
            '차량에서는 단순 ON/OFF 부하(경적, 조명 등)에 릴레이가 남아있습니다. '
            '복잡한 제어는 PLC나 ECU로 대체되었지만 릴레이의 기본 원리 이해는 필수입니다.',
      ),
    ],
    examples: ['컨베이어 벨트의 순차 기동 릴레이 회로'],
    cautions: ['릴레이 접점 용착 시 의도치 않은 동작 위험'],
    relatedIds: ['ck-ca-001'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-003',
    slug: 'electronic-control',
    title: '전자 제어 개요',
    shortDescription: '반도체와 마이크로프로세서를 이용한 현대적 제어 방식의 기본을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 3,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '전자 제어는 센서 입력 → 마이크로프로세서 연산 → 액추에이터 출력의 3단계로 작동한다.',
    sections: [
      ContentSection(
        title: '기본 구조',
        body:
            '센서가 물리량을 전기 신호로 변환하고, 제어기(ECU/PLC)가 프로그램에 따라 연산합니다. '
            '연산 결과를 액추에이터(모터, 밸브 등)에 출력하여 기계를 제어합니다. '
            '소프트웨어 변경만으로 제어 로직을 수정할 수 있어 유연성이 매우 높습니다.',
      ),
      ContentSection(
        title: '아날로그 vs 디지털',
        body:
            '아날로그 제어는 연속적인 전압·전류 신호로 동작하며 초기 전자 제어에 사용되었습니다. '
            '디지털 제어는 0과 1로 처리하여 노이즈에 강하고 복잡한 알고리즘 구현이 가능합니다. '
            '현대 차량과 농기계는 거의 모두 디지털 전자 제어를 사용합니다.',
      ),
      ContentSection(
        title: '발전 방향',
        body:
            '인공지능과 머신러닝을 접목한 지능형 제어가 확산되고 있습니다. '
            'OTA 업데이트로 차량이 출고 후에도 제어 소프트웨어가 계속 개선됩니다. '
            '에지 컴퓨팅으로 차량 자체에서 고성능 연산이 가능해지고 있습니다.',
      ),
    ],
    examples: ['스로틀 바이 와이어: 가속 페달 센서 → ECU → 전자 스로틀'],
    cautions: ['전자 부품은 정전기에 취약하므로 취급 시 ESD 방지 필수'],
    relatedIds: ['ck-ca-001', 'ck-ca-002'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-004',
    slug: 'ecu-control',
    title: 'ECU 기반 제어',
    shortDescription: '자동차 전용 전자제어유닛(ECU)의 제어 구조와 역할을 상세히 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 4,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'ECU는 맵 데이터와 실시간 센서로 엔진·변속기·제동 등을 최적 제어한다.',
    sections: [
      ContentSection(
        title: 'ECU 제어 방식',
        body:
            'ECU는 ROM에 저장된 맵(Look-up Table)을 기반으로 최적 제어값을 결정합니다. '
            '엔진 ECU는 RPM, 부하, 온도 등의 조건에 따라 연료량과 점화 시기를 실시간으로 조절합니다. '
            '학습 기능으로 사용 환경에 맞게 제어 보정값을 자동으로 갱신합니다.',
      ),
      ContentSection(
        title: '도메인별 ECU',
        body:
            '파워트레인, 섀시, 바디, ADAS 등 기능 도메인별로 전담 ECU가 배치됩니다. '
            '최근에는 여러 ECU를 통합한 도메인 컨트롤러 방식으로 진화하고 있습니다. '
            '중앙 집중형 아키텍처에서는 하나의 고성능 컴퓨터가 대부분의 기능을 처리합니다.',
      ),
      ContentSection(
        title: '농기계 ECU',
        body:
            '트랙터 ECU는 엔진 제어 외에 유압, PTO, 히치 제어도 통합합니다. '
            'ISOBUS 터미널은 작업기 ECU와 통신하여 파종·살포 등을 자동 제어합니다. '
            '환경 조건(먼지, 진동, 온도)이 가혹하여 차량용보다 높은 내환경 사양이 요구됩니다.',
      ),
    ],
    examples: ['엔진 ECU의 공연비 14.7:1 유지 피드백 제어'],
    cautions: ['ECU 튜닝(리맵)은 보증 상실 및 배출가스 기준 초과 위험'],
    relatedIds: ['ck-ca-003'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-005',
    slug: 'plc',
    title: 'PLC(프로그래머블 로직 컨트롤러)',
    shortDescription: '산업 현장에서 시퀀스 제어를 담당하는 PLC의 원리와 활용을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 5,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'PLC는 래더 다이어그램 등으로 프로그래밍되는 산업용 디지털 제어기이다.',
    sections: [
      ContentSection(
        title: '개요',
        body:
            'PLC는 릴레이 제어반을 대체하기 위해 개발된 산업용 컴퓨터입니다. '
            '입력 모듈(센서, 스위치)과 출력 모듈(모터, 밸브)을 프로그램으로 연결합니다. '
            '래더 다이어그램(LD), 구조화 텍스트(ST) 등의 언어로 프로그래밍합니다.',
      ),
      ContentSection(
        title: '차량과의 차이',
        body:
            'ECU는 차량에 내장되어 실시간 고속 제어에 최적화되어 있습니다. '
            'PLC는 공장·설비에서 I/O 확장이 용이하고 현장 수정이 간편합니다. '
            '스캔 타임이 ms 단위로 ECU보다는 느리지만 시퀀스 제어에 충분합니다.',
      ),
      ContentSection(
        title: '농업 분야 적용',
        body:
            '곡물 건조기, 선별기, 냉장 창고의 자동 온습도 제어에 PLC가 사용됩니다. '
            '관개 시스템에서 센서 데이터에 따른 자동 밸브 제어를 수행합니다. '
            '비닐하우스의 창문 개폐, 난방기 제어 등 스마트팜 인프라의 핵심입니다.',
      ),
    ],
    examples: ['곡물 건조기의 PLC 기반 온도·수분 자동 제어'],
    cautions: ['PLC 프로그램 변경 시 백업 필수'],
    relatedIds: ['ck-ca-002', 'ck-ca-003'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-006',
    slug: 'feedback-control',
    title: '피드백 제어',
    shortDescription: '출력을 다시 입력에 반영하여 목표값을 유지하는 폐루프 제어의 원리입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 6,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '피드백 제어는 목표값과 실제값의 차이(오차)를 줄이는 방향으로 지속 보정한다.',
    sections: [
      ContentSection(
        title: '개루프 vs 폐루프',
        body:
            '개루프(Open-loop)는 출력 결과를 확인하지 않고 정해진 대로만 동작합니다. '
            '폐루프(Closed-loop)는 센서로 출력을 측정하여 목표와 비교·보정합니다. '
            '대부분의 차량 제어는 정밀성이 필요하므로 폐루프 방식을 사용합니다.',
      ),
      ContentSection(
        title: 'PID 제어',
        body:
            'P(비례)는 오차 크기에 비례하여 보정하고, I(적분)는 누적 오차를 해소합니다. '
            'D(미분)는 오차 변화 속도를 감지하여 오버슈트를 줄입니다. '
            'PID 3요소의 튜닝이 제어 성능을 결정하며, 크루즈 컨트롤이 대표적 예시입니다.',
      ),
      ContentSection(
        title: '차량·농기계 적용',
        body:
            '엔진 공회전 제어, 차간 거리 유지(ACC), 실내 온도 조절이 모두 피드백 제어입니다. '
            '트랙터 자동 조향도 GPS 위치와 목표 경로의 차이를 지속 보정하는 피드백 루프입니다. '
            '센서 고장 시 피드백이 끊기면 제어가 불가능해지므로 센서 신뢰성이 매우 중요합니다.',
      ),
    ],
    examples: ['에어컨 자동 모드: 설정 온도와 실내 온도 비교 제어'],
    cautions: ['PID 게인 부적절 시 진동(헌팅) 또는 느린 응답 발생'],
    relatedIds: ['ck-ca-003'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-007',
    slug: 'sensor-actuator',
    title: '센서와 액추에이터',
    shortDescription: '제어 시스템의 입력(센서)과 출력(액추에이터) 요소의 역할을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 7,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '센서는 물리량을 전기 신호로, 액추에이터는 전기 신호를 물리적 동작으로 변환한다.',
    sections: [
      ContentSection(
        title: '센서의 역할',
        body:
            '온도, 압력, 위치, 속도 등 물리적 상태를 전기 신호로 변환하여 제어기에 전달합니다. '
            '센서의 정확도와 응답 속도가 전체 제어 시스템의 성능 상한을 결정합니다. '
            '자동차 한 대에 100개 이상, 자율주행차에는 200개 이상의 센서가 탑재됩니다.',
      ),
      ContentSection(
        title: '액추에이터의 역할',
        body:
            '제어기의 출력 신호를 받아 모터 회전, 밸브 개폐, 실린더 이동 등 물리적 동작을 수행합니다. '
            '인젝터(연료 분사), 점화 코일, 솔레노이드 밸브, 전동 모터가 대표적 액추에이터입니다. '
            '액추에이터의 응답 속도와 정밀도도 제어 품질에 직접적으로 영향을 미칩니다.',
      ),
      ContentSection(
        title: '농기계 응용',
        body:
            '트랙터 유압 밸브(액추에이터)가 작업기 높이와 경사를 조절합니다. '
            '정밀 살포기는 유량 센서와 노즐 밸브(액추에이터)로 구간별 살포량을 조절합니다. '
            '센서와 액추에이터의 적절한 조합이 자동화 수준을 결정합니다.',
      ),
    ],
    examples: ['전자 스로틀: TPS(센서) + 스로틀 모터(액추에이터)'],
    cautions: ['센서-액추에이터 사양 불일치 시 제어 불안정 발생'],
    relatedIds: ['ck-ca-006'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-008',
    slug: 'servo-motor',
    title: '서보 모터',
    shortDescription: '정밀한 위치·속도·토크 제어가 가능한 서보 모터의 원리를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 8,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '서보 모터는 엔코더 피드백으로 목표 위치·속도를 정밀하게 추종하는 모터이다.',
    sections: [
      ContentSection(
        title: '구조와 원리',
        body:
            '모터 본체, 엔코더(위치 감지), 서보 드라이버(제어기)로 구성됩니다. '
            '엔코더가 현재 회전 위치를 실시간으로 피드백하여 목표값과 비교·보정합니다. '
            'AC 서보(영구자석 동기 모터)가 현재 산업 분야의 주류입니다.',
      ),
      ContentSection(
        title: '특성',
        body:
            '빠른 응답성과 높은 위치 정밀도(0.01도 이하)가 최대 장점입니다. '
            '넓은 속도 범위에서 일정한 토크를 유지할 수 있습니다. '
            '과부하 시 즉각 멈추거나 토크를 제한하는 보호 기능이 내장되어 있습니다.',
      ),
      ContentSection(
        title: '차량·농기계 적용',
        body:
            'EPS(전동 파워스티어링)의 보조 모터가 서보 제어 방식으로 작동합니다. '
            '자동 조향 시스템에서 핸들을 정밀하게 회전시키는 서보 모터가 사용됩니다. '
            '정밀 파종기에서 씨앗 간격을 정확히 제어하는 데 서보 모터가 활용됩니다.',
      ),
    ],
    examples: ['로봇팔의 관절 서보 모터 제어'],
    cautions: ['서보 드라이버 파라미터 설정 오류 시 진동·발열 발생'],
    relatedIds: ['ck-ca-007', 'ck-ca-006'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-009',
    slug: 'inverter',
    title: '인버터',
    shortDescription: '직류를 교류로 변환하여 모터 속도를 자유롭게 제어하는 인버터를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 9,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '인버터는 DC를 가변 주파수 AC로 변환하여 모터 회전 속도를 무단 제어한다.',
    sections: [
      ContentSection(
        title: '작동 원리',
        body:
            '입력 전력을 정류기(AC→DC)로 변환 후, IGBT 등 스위칭 소자로 원하는 주파수의 AC를 합성합니다. '
            '주파수를 높이면 모터가 빨라지고, 낮추면 느려지는 원리입니다. '
            'PWM(펄스 폭 변조) 방식으로 부드러운 사인파에 가까운 전류를 만들어냅니다.',
      ),
      ContentSection(
        title: '전기차 적용',
        body:
            '전기차의 인버터는 배터리 DC를 3상 AC로 변환하여 구동 모터를 제어합니다. '
            '가속, 정속, 감속(회생 제동) 모든 상황에서 인버터가 모터 토크를 관리합니다. '
            'SiC(실리콘 카바이드) 소자 적용으로 효율이 크게 향상되고 있습니다.',
      ),
      ContentSection(
        title: '산업·농업 적용',
        body:
            '공장의 팬, 펌프, 컨베이어에 인버터를 적용하면 에너지를 30~50% 절감할 수 있습니다. '
            '관개 펌프의 인버터 제어로 수압과 유량을 효율적으로 조절합니다. '
            '곡물 건조기 팬 모터에도 인버터를 적용하여 건조 품질을 높입니다.',
      ),
    ],
    examples: ['전기차 테슬라 모델3의 SiC 인버터'],
    cautions: ['인버터 출력 배선은 노이즈가 심하므로 센서 배선과 분리 배치'],
    relatedIds: ['ck-ca-008'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-010',
    slug: 'vehicle-can',
    title: '차량 CAN 통신 제어',
    shortDescription: 'CAN 통신을 기반으로 한 차량 내 분산 제어 시스템의 구조를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 10,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'CAN 버스를 통해 여러 ECU가 실시간으로 데이터를 공유하며 협조 제어를 수행한다.',
    sections: [
      ContentSection(
        title: '분산 제어 구조',
        body:
            '각 기능(엔진, 변속, 제동 등)을 전담하는 ECU가 CAN으로 연결됩니다. '
            '한 ECU의 데이터를 다른 ECU가 활용하여 기능 간 협조가 이루어집니다. '
            '예를 들어 ESC는 엔진·브레이크·조향 ECU 데이터를 모두 활용합니다.',
      ),
      ContentSection(
        title: '메시지 우선순위',
        body:
            'CAN 메시지 ID가 낮을수록 우선순위가 높아 충돌 시 먼저 전송됩니다. '
            '제동이나 조향 같은 안전 관련 메시지가 가장 높은 우선순위를 가집니다. '
            '이 중재(Arbitration) 방식 덕분에 별도의 마스터 없이도 충돌이 해결됩니다.',
      ),
      ContentSection(
        title: '진화 방향',
        body:
            'CAN-FD는 기존 CAN 대비 데이터 전송량을 8배로 늘렸습니다. '
            '이더넷 기반 통신이 ADAS와 인포테인먼트 영역에서 도입되고 있습니다. '
            '차량 내 통신은 점점 IT 네트워크와 유사한 구조로 발전하고 있습니다.',
      ),
    ],
    examples: ['ESC가 엔진 토크 제한을 요청하는 CAN 메시지'],
    cautions: ['CAN 버스 배선 단선 시 다수 시스템 동시 장애 가능'],
    relatedIds: ['ck-ca-004'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-011',
    slug: 'industrial-modbus',
    title: '산업용 Modbus 통신',
    shortDescription: '산업 현장에서 PLC와 기기 간 통신에 사용되는 Modbus 프로토콜을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 11,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: 'Modbus는 마스터-슬레이브 구조의 단순한 산업용 통신 프로토콜이다.',
    sections: [
      ContentSection(
        title: '개요',
        body:
            '1979년 모디콘에서 개발한 오래된 프로토콜이지만 단순함 때문에 현재도 널리 사용됩니다. '
            '마스터(PLC)가 슬레이브(센서, 구동기)에 명령을 보내고 응답을 받는 구조입니다. '
            'Modbus RTU(시리얼), Modbus TCP(이더넷) 두 가지 변형이 주로 사용됩니다.',
      ),
      ContentSection(
        title: 'CAN과의 비교',
        body:
            'CAN은 차량처럼 실시간성이 중요한 환경에, Modbus는 공장·설비 모니터링에 적합합니다. '
            'CAN은 멀티마스터 방식이지만 Modbus는 단일 마스터 구조입니다. '
            'Modbus는 최대 247개 장치를 연결할 수 있어 대규모 설비 관리에 유리합니다.',
      ),
      ContentSection(
        title: '농업 분야 적용',
        body:
            '스마트팜 센서(온습도, CO₂, 토양 수분)를 Modbus로 중앙 제어기에 연결합니다. '
            '관개 밸브, 환기 팬 등 액추에이터도 Modbus로 제어하는 경우가 많습니다. '
            'IoT 게이트웨이가 Modbus 데이터를 클라우드로 전송하여 원격 모니터링을 가능하게 합니다.',
      ),
    ],
    examples: ['비닐하우스 Modbus 센서 → PLC → 클라우드 모니터링'],
    cautions: ['Modbus는 보안 기능이 없으므로 외부 네트워크 연결 시 별도 보안 필요'],
    relatedIds: ['ck-ca-010', 'ck-ca-005'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-012',
    slug: 'auto-steering',
    title: '자동 조향',
    shortDescription: 'GPS와 센서를 이용하여 차량이나 농기계가 스스로 경로를 따라가는 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 12,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '자동 조향은 RTK-GPS 위치와 목표 경로의 편차를 피드백하여 핸들을 제어한다.',
    sections: [
      ContentSection(
        title: '원리',
        body:
            'RTK-GPS로 현재 위치를 cm 단위로 파악하고 미리 설정된 경로와 비교합니다. '
            '경로 이탈량을 계산하여 서보 모터가 핸들을 보정하는 폐루프 제어입니다. '
            'IMU 데이터를 보조로 활용하여 경사지나 미끄러운 노면에서의 정밀도를 높입니다.',
      ),
      ContentSection(
        title: '자동차 적용',
        body:
            '고속도로 주행보조(HDA)에서 차선 중앙을 유지하는 것이 자동 조향의 일종입니다. '
            '자율주행 레벨2 이상에서 운전자 감시 하에 자동 조향이 작동합니다. '
            '카메라, 레이더, 라이다를 복합 활용하여 다양한 도로 환경에 대응합니다.',
      ),
      ContentSection(
        title: '농기계 적용',
        body:
            '트랙터 자동 조향으로 직선·곡선 경로를 2.5cm 이내 오차로 추종합니다. '
            '중복 작업과 미작업 구간을 최소화하여 종자·비료·농약을 절감합니다. '
            '야간 작업에서도 정밀한 작업이 가능하여 농번기 작업 시간을 크게 늘립니다.',
      ),
    ],
    examples: ['존디어 오토트랙의 밭 자동 왕복 작업'],
    cautions: ['자동 조향 중에도 운전자는 항상 즉시 개입할 준비를 해야 함'],
    relatedIds: ['ck-ca-006', 'ck-ca-008'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-013',
    slug: 'cruise-control',
    title: '크루즈 컨트롤',
    shortDescription: '설정 속도를 자동으로 유지하는 크루즈 컨트롤의 원리와 종류를 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 13,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '크루즈 컨트롤은 속도 피드백 제어이며, ACC는 여기에 거리 제어를 추가한 것이다.',
    sections: [
      ContentSection(
        title: '기본 크루즈 컨트롤',
        body:
            '운전자가 설정한 속도를 차속 센서로 감시하며 스로틀을 자동 조절합니다. '
            '오르막에서는 스로틀을 열고 내리막에서는 줄이는 피드백 제어를 수행합니다. '
            '브레이크를 밟거나 클러치를 밟으면 즉시 해제되어 안전을 확보합니다.',
      ),
      ContentSection(
        title: 'ACC(적응형)',
        body:
            'ACC는 전방 레이더로 앞차 거리를 측정하여 자동으로 속도를 조절합니다. '
            '앞차가 느려지면 자동 감속하고, 앞차가 사라지면 설정 속도까지 재가속합니다. '
            '정차까지 지원하는 풀스톱 ACC는 도심 정체 구간에서 운전 피로를 줄여줍니다.',
      ),
      ContentSection(
        title: '트랙터 적용',
        body:
            '트랙터 크루즈 컨트롤은 작업 속도를 일정하게 유지하여 균일한 작업 품질을 확보합니다. '
            '부하에 따라 엔진·변속을 자동 조절하는 지능형 속도 제어도 도입되고 있습니다. '
            '파종이나 살포 작업에서 속도 균일성은 작물 품질에 직접적 영향을 줍니다.',
      ),
    ],
    examples: ['고속도로 ACC로 앞차와 자동 거리 유지'],
    cautions: ['크루즈 컨트롤은 운전자 보조 기능이며 주의를 대체하지 않음'],
    relatedIds: ['ck-ca-006', 'ck-ca-012'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-014',
    slug: 'smart-farm-auto-control',
    title: '스마트팜 자동 제어',
    shortDescription: '센서와 제어기를 결합하여 농업 환경을 자동으로 관리하는 시스템입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 14,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '스마트팜은 환경 센서와 자동 제어로 최적의 작물 생육 조건을 24시간 유지한다.',
    sections: [
      ContentSection(
        title: '환경 모니터링',
        body:
            '온도, 습도, CO₂, 광량, 토양 수분, EC(전기전도도) 센서를 비닐하우스 곳곳에 배치합니다. '
            '데이터는 수초~수분 간격으로 수집되어 중앙 제어기와 클라우드에 저장됩니다. '
            '이상치 감지 시 알림을 보내 농업인이 즉시 대응할 수 있도록 합니다.',
      ),
      ContentSection(
        title: '자동 제어 항목',
        body:
            '난방기·냉방기로 온도를, 환기팬·미스트로 습도를, CO₂ 공급기로 탄산가스 농도를 조절합니다. '
            '양액기가 작물별 맞춤 영양 용액을 자동으로 배합하고 공급합니다. '
            'LED 보광등으로 일조량 부족을 보완하여 겨울철 생산성을 높입니다.',
      ),
      ContentSection(
        title: '데이터 활용',
        body:
            '축적된 환경·생육 데이터를 분석하여 최적 재배 레시피를 도출합니다. '
            '인공지능이 기상 예보와 연동하여 선제적으로 환경을 조절하는 단계로 발전하고 있습니다. '
            '원격 모니터링으로 농장주가 현장에 없어도 상태를 확인하고 제어할 수 있습니다.',
      ),
    ],
    examples: ['딸기 비닐하우스의 자동 온습도·양액 관리'],
    cautions: ['통신 장애 시 수동 전환 가능한 백업 시스템 반드시 구비'],
    relatedIds: ['ck-ca-005', 'ck-ca-011'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-015',
    slug: 'robot',
    title: '로봇',
    shortDescription: '산업용·농업용 로봇의 기본 구조와 제어 방식을 개괄합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 15,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '로봇은 센서·제어기·액추에이터가 통합된 자율 또는 반자율 기계 시스템이다.',
    sections: [
      ContentSection(
        title: '기본 구성',
        body:
            '기구부(링크, 관절), 구동부(모터, 감속기), 센서부, 제어기로 구성됩니다. '
            '6축 다관절 로봇은 사람 팔처럼 유연한 동작이 가능합니다. '
            '협동 로봇(코봇)은 사람 옆에서 안전하게 함께 작업할 수 있도록 설계되었습니다.',
      ),
      ContentSection(
        title: '산업 적용',
        body:
            '자동차 공장에서 용접, 도장, 조립 로봇이 24시간 정밀 작업을 수행합니다. '
            '물류 창고의 AMR(자율이동로봇)이 물품을 자동으로 운반합니다. '
            '반복적이고 위험한 작업에서 인간을 대체하여 안전성과 생산성을 높입니다.',
      ),
      ContentSection(
        title: '농업 적용',
        body:
            '수확 로봇이 카메라와 AI로 과일 성숙도를 판단하고 선택적으로 수확합니다. '
            '제초 로봇은 카메라로 작물과 잡초를 구분하여 잡초만 제거합니다. '
            '축사 로봇은 사료 공급, 분뇨 청소, 착유를 자동화합니다.',
      ),
    ],
    examples: ['딸기 수확 로봇의 과일 인식 및 채취'],
    cautions: ['로봇 작업 반경 내 안전 펜스 또는 센서 기반 안전 시스템 필수'],
    relatedIds: ['ck-ca-008', 'ck-ca-016'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-016',
    slug: 'machine-vision',
    title: '머신비전',
    shortDescription: '카메라와 영상처리로 물체를 인식·분류·측정하는 기술을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 16,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '머신비전은 카메라 영상을 AI로 분석하여 품질 검사·분류·위치 인식을 자동화한다.',
    sections: [
      ContentSection(
        title: '기본 구성',
        body:
            '산업용 카메라, 조명, 영상처리 소프트웨어, 판정 알고리즘으로 구성됩니다. '
            '적절한 조명이 인식 정확도의 50% 이상을 결정할 만큼 중요합니다. '
            '딥러닝 기반 이미지 분류가 기존 규칙 기반 검사를 빠르게 대체하고 있습니다.',
      ),
      ContentSection(
        title: '산업 적용',
        body:
            '생산 라인에서 제품 외관 불량, 치수 측정, 라벨 확인을 자동으로 수행합니다. '
            '자동차 부품의 미세 균열이나 표면 결함을 사람 눈보다 정확하게 감지합니다. '
            '초당 수백 개의 제품을 검사할 수 있어 전수 검사가 가능해졌습니다.',
      ),
      ContentSection(
        title: '농업 적용',
        body:
            '과일 선별기에서 크기, 색상, 흠집을 자동 분류하여 등급을 매깁니다. '
            '드론 촬영 영상으로 병충해 발생 지역을 조기에 감지합니다. '
            '제초 로봇에서 작물과 잡초를 구분하는 핵심 기술입니다.',
      ),
    ],
    examples: ['사과 선별기의 색상·크기 자동 분류'],
    cautions: ['조명 환경 변화에 민감하므로 안정적인 조명 설계 필수'],
    relatedIds: ['ck-ca-015'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-017',
    slug: 'digital-twin',
    title: '디지털 트윈',
    shortDescription: '물리적 시스템의 가상 복제본을 만들어 시뮬레이션하는 기술입니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 17,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '디지털 트윈은 실제 기계의 가상 모델로 운영 최적화와 이상 예측을 가능하게 한다.',
    sections: [
      ContentSection(
        title: '개념',
        body:
            '실제 기계·설비의 물리적 특성, 동작, 상태를 소프트웨어로 정밀하게 복제합니다. '
            '실시간 센서 데이터가 가상 모델에 반영되어 현재 상태를 디지털로 미러링합니다. '
            '가상 환경에서 다양한 시나리오를 시뮬레이션하여 최적 운영 조건을 찾습니다.',
      ),
      ContentSection(
        title: '산업 적용',
        body:
            '자동차 공장에서 생산 라인 전체를 디지털 트윈으로 구축하여 병목을 분석합니다. '
            '엔진이나 변속기의 디지털 트윈으로 내구성 시험을 가상으로 수행하여 개발 기간을 단축합니다. '
            '운영 중인 설비의 이상 징후를 디지털 트윈에서 먼저 감지할 수 있습니다.',
      ),
      ContentSection(
        title: '농업 적용',
        body:
            '비닐하우스 디지털 트윈으로 환경 변화에 따른 작물 생육을 시뮬레이션합니다. '
            '관개 시스템의 가상 모델로 물 사용량을 최적화합니다. '
            '아직 초기 단계이지만 데이터 축적과 함께 정밀도가 빠르게 향상되고 있습니다.',
      ),
    ],
    examples: ['BMW 공장의 생산 라인 디지털 트윈'],
    cautions: ['디지털 트윈의 정확도는 입력 데이터 품질에 의존'],
    relatedIds: ['ck-ca-018'],
  ),
  CommonKnowledgeEntry(
    id: 'ck-ca-018',
    slug: 'predictive-maintenance',
    title: '예지 보전',
    shortDescription: '데이터 분석으로 고장을 예측하여 적시에 정비하는 예지 보전 개념을 설명합니다.',
    categoryId: CommonKnowledgeCategoryId.controlAutomation,
    order: 18,
    reviewedAt: DateTime(2026, 7, 29),
    keyTakeaway: '예지 보전은 센서 데이터와 AI로 고장 시점을 예측하여 최적 시기에 정비한다.',
    sections: [
      ContentSection(
        title: '보전 방식 비교',
        body:
            '사후 보전은 고장 난 후 수리하므로 비용과 다운타임이 큽니다. '
            '예방 보전은 주기적으로 교체하므로 아직 사용 가능한 부품도 버려집니다. '
            '예지 보전은 실제 상태를 기반으로 정비하여 비용과 다운타임을 모두 최소화합니다.',
      ),
      ContentSection(
        title: '기술 요소',
        body:
            '진동, 온도, 전류, 음향 등 센서 데이터를 지속적으로 수집합니다. '
            '머신러닝이 정상 패턴을 학습하고 이상 징후가 나타나면 조기 경보를 발생시킵니다. '
            '잔여 수명(RUL)을 추정하여 교체 시기를 최적으로 계획합니다.',
      ),
      ContentSection(
        title: '차량·농기계 적용',
        body:
            '원격 텔레매틱스로 트럭 엔진 상태를 모니터링하여 도로 위 고장을 예방합니다. '
            '트랙터 원격 진단 서비스가 주요 부품 상태를 클라우드에서 분석합니다. '
            '농번기 직전 예측 결과를 바탕으로 사전 정비하면 작업 중단 위험을 줄입니다.',
      ),
    ],
    examples: ['베어링 진동 패턴 분석으로 교체 시기 2주 전 예측'],
    cautions: ['데이터 품질과 양이 부족하면 예측 정확도 저하'],
    relatedIds: ['ck-ca-017'],
  ),
];
