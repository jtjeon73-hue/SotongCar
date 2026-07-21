# SotongCar

**자동차·농기계 관리정보** 통합 플랫폼

자동차와 농기계의 점검주기, 소모품, 정비이력, 고장증상, 계절별 관리를 한곳에서 확인하는 Flutter Web 앱입니다.

- GitHub: [jtjeon73-hue/SotongCar](https://github.com/jtjeon73-hue/SotongCar)
- Firebase 프로젝트 ID: `sotong-car`
- 운영 URL: https://sotong-car.web.app

## 영역

1. **자동차 관리** — 계통별 정보, 주행거리·기간·계절 점검, 경고등, EV/하이브리드
2. **농기계 관리** — 작업 전후 점검, 사용시간 관리, 기종별 안내, PTO·유압 안전

## 주요 기능

- 통합 관리 대시보드 (등록 장비·기한·비용 실계산)
- 내 자동차·농기계 등록/수정/삭제 (로컬 저장)
- 오늘의 점검 · 점검 캘린더
- 정비이력 · 비용관리
- 체크리스트 · 이상 증상 · 경고등
- 통합 검색 · JSON 내보내기/가져오기
- 데스크톱 사이드바 / 태블릿·모바일 반응형

## 전체 메뉴 그룹

- 공통 관리 (대시보드, 장비, 오늘, 캘린더, 이력, 비용, 검색)
- 자동차 관리 (홈~검사·보험·세금)
- 농기계 관리 (홈~운반·도로주행)
- 공통 지식·도구 (오일~자료 출처)

## 프로젝트 구조

```
lib/
  data/           # 정적 관리 콘텐츠
  models/         # 장비·정비·콘텐츠 모델
  services/       # 저장소·일정·검색·내보내기
  providers/      # AppState
  screens/        # 화면
  widgets/        # 셸·공통 UI
  navigation/     # 메뉴·라우터
web/              # PWA·favicon·manifest
tool/             # 검증·배포 스크립트
docs/             # 콘텐츠·안전·데이터 가이드
```

## 로컬 실행

```bash
flutter pub get
flutter run -d chrome
```

## 테스트 · 검증 · 빌드

```bash
dart run tool/validate_content.dart
flutter analyze
flutter test
flutter build web --release
```

## Firebase 배포

```powershell
.\tool\deploy_web.ps1
```

또는:

```bash
firebase deploy --only hosting --project sotong-car
```

## 콘텐츠 추가

- 가이드: [docs/content-guide.md](docs/content-guide.md)
- 안전 원칙: [docs/safety-policy.md](docs/safety-policy.md)
- 점검 데이터: [docs/maintenance-data-guide.md](docs/maintenance-data-guide.md)

**제조사 사용설명서·정비지침을 항상 우선**합니다. 본 사이트의 주기는 참고값입니다.

## 2차 고도화 요약

- 장비별 맞춤 점검주기 (`/rules`)
- 정상·예정·임박·오늘·초과·정보부족 등 상태 판정
- 정비 완료 시 다음 일정 자동 생성
- 주행거리·사용시간 변경이력과 감소 예외 사유
- 계절·농번기 추천, 캘린더 필터·연기·완료
- JSON 백업 `schemaVersion`·체크섬·미리보기·병합/교체
- Playwright E2E (`e2e/`) — 5종 뷰포트

## 로컬 E2E

```bash
flutter build web --release
python tool/serve_web.py 4173
cd e2e && npm install && npx playwright test
```
