# 콘텐츠 작성 가이드

## ID 규칙

| 접두사 | 의미 |
|--------|------|
| va- | 자동차 관리 글 |
| fa- | 농기계 관리 글 |
| vc- / fc- | 소모품 |
| wl- | 경고등 |
| vs- / fs- | 이상 증상 |
| cl- | 체크리스트 |
| tg- | 정비공구 |
| sg- | 안전정보 |
| gl- | 용어 |
| ms- / hs- / sz- | 주행거리·사용시간·계절 일정 |

## 파일 위치

- `lib/data/vehicle/`
- `lib/data/farm_machine/`
- `lib/data/maintenance/`
- `lib/data/symptoms/`
- `lib/data/tools/`
- `lib/data/safety/`
- `lib/data/glossary/`

## 작성 원칙

1. 제목·설명을 비우지 않는다.
2. 동일 문장 반복으로 분량을 채우지 않는다.
3. `source`, `writtenAt`, `reviewedAt`, `manufacturerManualPriority: true`를 포함한다.
4. 위험 주제에는 `safetyNotes`를 명시한다.
5. 고장을 “확정”하지 않고 “가능한 원인”으로 적는다.
6. 추가 후 `dart run tool/validate_content.dart`를 실행한다.
