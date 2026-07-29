import 'models.dart';

final List<LearningTrail> ckLearningTrails = [
  LearningTrail(
    id: 'trail-beginner-car',
    title: '자동차 처음 배우는 사람',
    description: '자동차의 역사부터 기본 원리까지, 초보자가 기계를 이해하기 위한 첫 걸음입니다.',
    steps: [
      LearningTrailStep(
        order: 1,
        title: '자동차의 역사',
        targetId: 'ck-hist-001',
        description: '바퀴에서 소프트웨어 자동차까지, 자동차가 걸어온 길을 따라가 봅니다.',
      ),
      LearningTrailStep(
        order: 2,
        title: '토크란 무엇인가',
        targetId: 'ck-hmw-005',
        description: '기계를 움직이는 회전력, 토크의 개념을 이해합니다.',
      ),
      LearningTrailStep(
        order: 3,
        title: '가솔린 엔진의 원리',
        targetId: 'ck-ps-003',
        description: '가장 흔한 동력원인 가솔린 엔진이 어떻게 작동하는지 알아봅니다.',
      ),
      LearningTrailStep(
        order: 4,
        title: '클러치의 역할',
        targetId: 'ck-pt-001',
        description: '엔진 동력을 변속기에 연결하고 끊는 클러치의 원리를 배웁니다.',
      ),
      LearningTrailStep(
        order: 5,
        title: '조향의 원리',
        targetId: 'ck-sb-001',
        description: '핸들을 돌리면 바퀴가 꺾이는 조향 시스템의 구조를 이해합니다.',
      ),
      LearningTrailStep(
        order: 6,
        title: '전압과 전류',
        targetId: 'ck-ee-001',
        description: '자동차 전기 시스템의 기초인 전압과 전류 개념을 배웁니다.',
      ),
      LearningTrailStep(
        order: 7,
        title: 'ABS의 원리',
        targetId: 'ck-avt-001',
        description: '급제동 시 바퀴 잠김을 방지하는 ABS의 작동 원리를 이해합니다.',
      ),
    ],
  ),
  LearningTrail(
    id: 'trail-farm',
    title: '농기계 사용하는 사람',
    description: '농기계를 안전하고 효율적으로 사용하기 위해 알아야 할 기본 지식을 단계별로 배웁니다.',
    steps: [
      LearningTrailStep(
        order: 1,
        title: '농기계의 역사',
        targetId: 'ck-hist-002',
        description: '손도구에서 스마트 농업까지, 농기계 기술의 변천사를 살펴봅니다.',
      ),
      LearningTrailStep(
        order: 2,
        title: '디젤 엔진의 원리',
        targetId: 'ck-ps-004',
        description: '농기계의 핵심 동력원인 디젤 엔진의 작동 원리를 이해합니다.',
      ),
      LearningTrailStep(
        order: 3,
        title: 'PTO의 원리',
        targetId: 'ck-pt-015',
        description: '트랙터에서 작업기로 동력을 전달하는 PTO 시스템을 배웁니다.',
      ),
      LearningTrailStep(
        order: 4,
        title: '트랙터 가이드',
        targetId: 'ck-fi-f03',
        description: '트랙터의 구조, 사용법, 안전 수칙을 종합적으로 배웁니다.',
      ),
      LearningTrailStep(
        order: 5,
        title: '경운기 가이드',
        targetId: 'ck-fi-f01',
        description: '한국 농촌의 대표 기계인 경운기의 구조와 안전 사용법을 익힙니다.',
      ),
      LearningTrailStep(
        order: 6,
        title: 'PTO 안전과 방호',
        targetId: 'ck-st-015',
        description: 'PTO 축에 의한 안전사고를 예방하기 위한 방호 장치와 수칙을 배웁니다.',
      ),
      LearningTrailStep(
        order: 7,
        title: '장기 보관 관리',
        targetId: 'ck-mp-021',
        description: '비시즌 장기 보관 시 농기계를 관리하는 방법을 알아봅니다.',
      ),
    ],
  ),
  LearningTrail(
    id: 'trail-curious',
    title: '기계 원리가 궁금한 사람',
    description: '기계가 어떻게 작동하는지 원리가 궁금한 분을 위한 탐구 코스입니다.',
    steps: [
      LearningTrailStep(
        order: 1,
        title: '토크란 무엇인가',
        targetId: 'ck-hmw-005',
        description: '회전력의 기본 개념부터 시작합니다.',
      ),
      LearningTrailStep(
        order: 2,
        title: '기어의 원리',
        targetId: 'ck-pt-008',
        description: '기어가 속도와 힘을 교환하는 원리를 이해합니다.',
      ),
      LearningTrailStep(
        order: 3,
        title: '베어링의 역할',
        targetId: 'ck-pt-012',
        description: '마찰을 줄이고 회전을 지지하는 베어링의 구조를 배웁니다.',
      ),
      LearningTrailStep(
        order: 4,
        title: '윤활의 원리',
        targetId: 'ck-mp-002',
        description: '오일이 기계를 보호하는 윤활의 과학을 알아봅니다.',
      ),
      LearningTrailStep(
        order: 5,
        title: '모터의 원리',
        targetId: 'ck-fi-i01',
        description: '전기를 회전 에너지로 바꾸는 모터의 작동 원리를 배웁니다.',
      ),
      LearningTrailStep(
        order: 6,
        title: '접지의 중요성',
        targetId: 'ck-ee-007',
        description: '전기 시스템의 기준점인 접지(그라운드)의 역할을 이해합니다.',
      ),
      LearningTrailStep(
        order: 7,
        title: '진동의 의미',
        targetId: 'ck-su-m01',
        description: '기계에서 느껴지는 진동이 정상인지 이상인지 구분하는 법을 배웁니다.',
      ),
    ],
  ),
  LearningTrail(
    id: 'trail-tech',
    title: '최신 자동차 기술',
    description: '자율주행, 커넥티드 카, AI 등 최신 자동차 기술을 단계별로 알아봅니다.',
    steps: [
      LearningTrailStep(
        order: 1,
        title: '차선 유지 보조(LKA)',
        targetId: 'ck-avt-008',
        description: '차선을 벗어나지 않도록 도와주는 LKA 기술을 이해합니다.',
      ),
      LearningTrailStep(
        order: 2,
        title: '자동 긴급 제동(AEB)',
        targetId: 'ck-avt-005',
        description: '충돌 위험 시 자동으로 브레이크를 거는 AEB 시스템을 배웁니다.',
      ),
      LearningTrailStep(
        order: 3,
        title: '커넥티드 카',
        targetId: 'ck-avt-021',
        description: '인터넷에 연결된 자동차가 제공하는 서비스와 기술을 알아봅니다.',
      ),
      LearningTrailStep(
        order: 4,
        title: 'OTA 업데이트',
        targetId: 'ck-avt-022',
        description: '무선으로 차량 소프트웨어를 업데이트하는 OTA 기술을 이해합니다.',
      ),
      LearningTrailStep(
        order: 5,
        title: 'SDV(소프트웨어 정의 차량)',
        targetId: 'ck-avt-026',
        description: '소프트웨어가 자동차를 정의하는 SDV 개념을 배웁니다.',
      ),
      LearningTrailStep(
        order: 6,
        title: '차량용 AI',
        targetId: 'ck-ft-005',
        description: '자동차에 적용되는 인공지능 기술의 현재와 미래를 살펴봅니다.',
      ),
      LearningTrailStep(
        order: 7,
        title: '자율주행의 미래',
        targetId: 'ck-ft-006',
        description: '자율주행 기술이 어디까지 왔고 어디로 가는지 알아봅니다.',
      ),
    ],
  ),
];
