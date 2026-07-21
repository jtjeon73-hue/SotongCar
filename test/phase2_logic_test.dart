import 'package:flutter_test/flutter_test.dart';
import 'package:sotong_car/models/app_data.dart';
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/models/equipment.dart';
import 'package:sotong_car/models/maintenance.dart';
import 'package:sotong_car/models/maintenance_rule.dart';
import 'package:sotong_car/providers/app_state.dart';
import 'package:sotong_car/services/export_service.dart';
import 'package:sotong_car/services/inspection_evaluator.dart';
import 'package:sotong_car/services/maintenance_workflow.dart';
import 'package:sotong_car/services/seasonal_recommendation_service.dart';
import 'package:sotong_car/services/storage/local_storage.dart';
import 'package:sotong_car/services/storage/memory_storage.dart';

Vehicle _v({int mileage = 10000}) => Vehicle(
  id: 'v1',
  nickname: '테스트카',
  maker: '테스트',
  model: 'A',
  year: 2020,
  vehicleType: VehicleType.passenger,
  fuelType: FuelType.gasoline,
  transmission: TransmissionType.automatic,
  currentMileage: mileage,
  registeredAt: DateTime(2024, 1, 1),
);

FarmMachine _f({double hours = 100}) => FarmMachine(
  id: 'f1',
  nickname: '테스트트랙터',
  farmMachineType: FarmMachineType.tractor,
  maker: '테스트',
  model: 'T',
  year: 2018,
  fuelType: FuelType.diesel,
  currentHours: hours,
  purchasedAt: DateTime(2023, 1, 1),
);

void main() {
  const evaluator = InspectionEvaluator();

  group('점검 상태 판정', () {
    test('날짜 기준 예정·임박·초과', () {
      final data = UserAppData(vehicles: [_v()]);
      final overdue = MaintenanceScheduleItem(
        id: 's1',
        equipmentId: 'v1',
        title: '오일',
        dueAt: DateTime(2026, 1, 1),
      );
      final soon = MaintenanceScheduleItem(
        id: 's2',
        equipmentId: 'v1',
        title: '필터',
        dueAt: DateTime.now().add(const Duration(days: 5)),
      );
      final scheduled = MaintenanceScheduleItem(
        id: 's3',
        equipmentId: 'v1',
        title: '타이어',
        dueAt: DateTime.now().add(const Duration(days: 60)),
      );
      expect(
        evaluator.evaluateSchedule(
          item: overdue,
          data: data,
          now: DateTime(2026, 7, 1),
        ),
        InspectionCondition.overdue,
      );
      expect(
        evaluator.evaluateSchedule(item: soon, data: data),
        InspectionCondition.soon,
      );
      expect(
        evaluator.evaluateSchedule(item: scheduled, data: data),
        InspectionCondition.scheduled,
      );
    });

    test('주행거리 먼저 도래하면 초과', () {
      final data = UserAppData(vehicles: [_v(mileage: 12000)]);
      final item = MaintenanceScheduleItem(
        id: 's',
        equipmentId: 'v1',
        title: '오일',
        dueAt: DateTime.now().add(const Duration(days: 90)),
        dueMileage: 11000,
      );
      expect(
        evaluator.evaluateSchedule(item: item, data: data),
        InspectionCondition.overdue,
      );
    });

    test('사용시간 기준 예정 판정', () {
      final data = UserAppData(farmMachines: [_f(hours: 95)]);
      final item = MaintenanceScheduleItem(
        id: 's',
        equipmentId: 'f1',
        title: '유압',
        dueHours: 100,
      );
      expect(
        evaluator.evaluateSchedule(item: item, data: data, soonHours: 10),
        InspectionCondition.soon,
      );
    });

    test('정보 부족·검토 필요', () {
      final data = UserAppData(vehicles: [_v()]);
      final noDue = MaintenanceScheduleItem(
        id: 's',
        equipmentId: 'v1',
        title: '?',
      );
      expect(
        evaluator.evaluateSchedule(item: noDue, data: data),
        InspectionCondition.needsReview,
      );
      final rule = MaintenanceRule(
        id: 'r1',
        equipmentId: 'v1',
        title: '오일',
        intervalDays: 180,
        intervalKm: 5000,
      );
      expect(
        evaluator.evaluateRule(rule: rule, data: data),
        InspectionCondition.insufficientInfo,
      );
    });

    test('오늘 점검', () {
      final now = DateTime.now();
      final data = UserAppData(vehicles: [_v()]);
      final item = MaintenanceScheduleItem(
        id: 's',
        equipmentId: 'v1',
        title: '오늘',
        dueAt: DateTime(now.year, now.month, now.day, 18),
      );
      expect(
        evaluator.evaluateSchedule(item: item, data: data, now: now),
        InspectionCondition.dueToday,
      );
    });

    test('먼저 도래(whicheverFirst) — 거리만 초과해도 기한 초과', () {
      final data = UserAppData(vehicles: [_v(mileage: 12000)]);
      final item = MaintenanceScheduleItem(
        id: 's',
        equipmentId: 'v1',
        title: '오일',
        dueAt: DateTime.now().add(const Duration(days: 60)),
        dueMileage: 10000,
      );
      expect(
        evaluator.evaluateSchedule(
          item: item,
          data: data,
          whicheverFirst: true,
        ),
        InspectionCondition.overdue,
      );
      // 날짜만 보면 아직 남음 → whicheverFirst=false 이면 정상/예정
      expect(
        evaluator.evaluateSchedule(
          item: item,
          data: data,
          whicheverFirst: false,
        ),
        isNot(InspectionCondition.overdue),
      );
    });
  });

  group('정비 완료 워크플로', () {
    test('다음 일정 자동 생성·중복 방지', () {
      final workflow = MaintenanceWorkflow();
      final rule = MaintenanceRule(
        id: 'r1',
        equipmentId: 'v1',
        title: '엔진오일',
        intervalDays: 180,
        intervalKm: 5000,
        lastServicedAt: DateTime(2026, 1, 1),
        lastMileage: 8000,
      );
      var data = UserAppData(
        vehicles: [_v(mileage: 10000)],
        maintenanceRules: [rule],
        schedules: [
          MaintenanceScheduleItem(
            id: 'sch1',
            equipmentId: 'v1',
            title: '엔진오일',
            ruleId: 'r1',
            dueMileage: 13000,
            dueAt: DateTime(2026, 7, 1),
          ),
        ],
      );
      final r1 = workflow.complete(
        data: data,
        equipmentId: 'v1',
        title: '엔진오일',
        performedAt: DateTime(2026, 7, 1),
        mileageAtService: 10000,
        cost: 80000,
        ruleId: 'r1',
        scheduleId: 'sch1',
      );
      expect(r1.record.cost, 80000);
      expect(r1.nextSchedule, isNotNull);
      expect(r1.nextSchedule!.dueMileage, 15000);
      expect(
        r1.data.schedules.where((s) => s.id == 'sch1').first.status,
        ScheduleStatus.completed,
      );

      final r2 = workflow.complete(
        data: r1.data,
        equipmentId: 'v1',
        title: '엔진오일',
        performedAt: DateTime(2026, 7, 2),
        mileageAtService: 10050,
        ruleId: 'r1',
      );
      final activeSame = r2.data.schedules
          .where(
            (s) => s.ruleId == 'r1' && s.status != ScheduleStatus.completed,
          )
          .length;
      expect(activeSame, lessThanOrEqualTo(1));
    });
  });

  group('주행거리·사용시간', () {
    late AppState state;
    setUp(() async {
      state = AppState(storage: MemoryStorage());
      await state.init();
      await state.addVehicle(_v());
      await state.addFarmMachine(_f());
    });

    test('감소 시 예외 없으면 오류', () async {
      expect(
        () => state.updateMileage('v1', 5000),
        throwsA(isA<ArgumentError>()),
      );
      expect(() => state.updateHours('f1', 10), throwsA(isA<ArgumentError>()));
    });

    test('예외 사유 있으면 저장·이력 기록', () async {
      await state.updateMileage('v1', 5000, exceptionReason: '계기판 교체');
      expect(state.vehicles.first.currentMileage, 5000);
      expect(state.meterChanges, isNotEmpty);
      await state.updateHours('f1', 10, exceptionReason: '시간계 초기화');
      expect(state.farmMachines.first.currentHours, 10);
    });
  });

  group('비용 합계', () {
    test('월간·연간', () async {
      final state = AppState(storage: MemoryStorage());
      await state.init();
      await state.addVehicle(_v());
      final now = DateTime.now();
      await state.addMaintenance(
        MaintenanceRecord(
          id: 'm1',
          equipmentId: 'v1',
          title: 'a',
          performedAt: DateTime(now.year, now.month, 2),
          cost: 30000,
        ),
      );
      await state.addMaintenance(
        MaintenanceRecord(
          id: 'm2',
          equipmentId: 'v1',
          title: 'b',
          performedAt: DateTime(now.year, 1, 2),
          cost: 70000,
        ),
      );
      expect(state.monthExpense, 30000);
      expect(state.yearExpense, 100000);
    });
  });

  group('장비 삭제 cascade', () {
    test('관련 규칙·이력·일정 제거', () async {
      final state = AppState(storage: MemoryStorage());
      await state.init();
      await state.addVehicle(_v());
      await state.addMaintenanceRule(
        MaintenanceRule(
          id: 'r1',
          equipmentId: 'v1',
          title: '오일',
          intervalKm: 5000,
          lastMileage: 5000,
        ),
      );
      await state.completeMaintenance(
        equipmentId: 'v1',
        title: '오일',
        performedAt: DateTime(2026, 6, 1),
        mileageAtService: 10000,
        ruleId: 'r1',
      );
      await state.deleteVehicle('v1');
      expect(state.maintenanceRules, isEmpty);
      expect(state.maintenanceRecords, isEmpty);
      expect(state.schedules.where((s) => s.equipmentId == 'v1'), isEmpty);
    });
  });

  group('백업·마이그레이션', () {
    test('전체 백업·미리보기·병합·교체', () async {
      final state = AppState(storage: MemoryStorage());
      await state.init();
      await state.addVehicle(_v());
      final json = state.exportJson();
      final preview = state.previewImport(json);
      expect(preview.valid, isTrue);
      expect(preview.schemaVersion, UserAppData.currentSchemaVersion);
      expect(preview.dataCounts['vehicles'], 1);

      final state2 = AppState(storage: MemoryStorage());
      await state2.init();
      await state2.addFarmMachine(_f());
      await state2.importJson(json, replace: false);
      expect(state2.vehicles.length, 1);
      expect(state2.farmMachines.length, 1);

      await state2.importJson(json, replace: true);
      expect(state2.farmMachines, isEmpty);
      expect(state2.vehicles.length, 1);
    });

    test('잘못된 JSON 거부', () {
      expect(
        () => const ExportService().importJson('[]'),
        throwsA(isA<FormatException>()),
      );
      final bad = const ExportService().preview('{');
      expect(bad.valid, isFalse);
    });

    test('체크섬 불일치 거부', () {
      final data = UserAppData(vehicles: [_v()]);
      final raw = const ExportService().exportJson(data);
      final broken = raw.replaceFirstMapped(
        RegExp(r'"checksum":\s*"[^"]+"'),
        (m) => '"checksum": "deadbeef"',
      );
      final preview = const ExportService().preview(broken);
      expect(preview.valid, isFalse);
      expect(preview.error, contains('체크섬'));
    });

    test('schemaVersion 1 마이그레이션', () {
      final migrated = LocalStorage.migrate({
        'vehicles': [_v().toJson()],
        'farmMachines': <dynamic>[],
        'maintenanceRecords': <dynamic>[],
        'inspectionRecords': <dynamic>[],
        'schedules': <dynamic>[],
      });
      expect(migrated['schemaVersion'], UserAppData.currentSchemaVersion);
      expect(migrated['maintenanceRules'], isA<List>());
      final data = UserAppData.fromJson(migrated);
      expect(data.vehicles.length, 1);
      expect(data.maintenanceRules, isEmpty);
    });

    test('로컬 저장 후 복원(메모리)', () async {
      final storage = MemoryStorage();
      final state = AppState(storage: storage);
      await state.init();
      await state.addVehicle(_v());
      await state.addMaintenanceRule(
        MaintenanceRule(
          id: 'r1',
          equipmentId: 'v1',
          title: '오일',
          intervalDays: 180,
          lastServicedAt: DateTime(2026, 1, 1),
        ),
      );
      final state2 = AppState(storage: storage);
      await state2.init();
      expect(state2.vehicles.length, 1);
      expect(state2.maintenanceRules.length, 1);
    });
  });

  group('계절·농번기 추천', () {
    test('등록 장비 기준으로 생성', () {
      final data = UserAppData(vehicles: [_v()], farmMachines: [_f()]);
      final list = const SeasonalRecommendationService().recommend(
        data: data,
        now: DateTime(2026, 3, 15),
      );
      expect(list, isNotEmpty);
      expect(list.any((e) => e.domain == ContentDomain.vehicle), isTrue);
      expect(list.any((e) => e.domain == ContentDomain.farm), isTrue);
    });
  });
}
