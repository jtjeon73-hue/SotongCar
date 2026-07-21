# 점검·정비 데이터 가이드

## 사용자 데이터 (로컬)

브라우저 `shared_preferences`에 저장됩니다. 키: `sotong_car_user_data`

포함 항목:

- 자동차 / 농기계 등록 정보
- 정비이력
- 점검 기록
- 점검 일정
- 선택 중인 장비 ID

## 일정 계산

- 날짜 기준: `dueAt`
- 주행거리 기준: `dueMileage` vs `Vehicle.currentMileage`
- 사용시간 기준: `dueHours` vs `FarmMachine.currentHours`
- 상태: upcoming / overdue / completed / deferred

주행거리와 기간 중 먼저 도래한 조건을 우선할 수 있다는 일반 원칙을 안내하되, **정확한 교환주기는 해당 장비 설명서를 우선**합니다.

## 내보내기 / 가져오기

JSON 형식:

```json
{
  "app": "SotongCar",
  "version": 1,
  "exportedAt": "...",
  "data": { "vehicles": [], "farmMachines": [], "maintenanceRecords": [], ... }
}
```

## 향후 Firestore 연동

`AppStorage` 인터페이스를 구현한 `FirestoreStorage`를 추가하고 `AppState` 생성 시 주입하면 됩니다. 1차 버전은 로그인 없이 로컬 저장만 사용합니다.
