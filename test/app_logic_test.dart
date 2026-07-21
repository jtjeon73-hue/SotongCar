import 'package:flutter_test/flutter_test.dart';
import 'package:sotong_car/models/app_data.dart';
import 'package:sotong_car/models/content.dart';
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/models/equipment.dart';
import 'package:sotong_car/models/maintenance.dart';
import 'package:sotong_car/providers/app_state.dart';
import 'package:sotong_car/services/content_catalog.dart';
import 'package:sotong_car/services/export_service.dart';
import 'package:sotong_car/services/schedule_service.dart';
import 'package:sotong_car/services/search_service.dart';
import 'package:sotong_car/services/storage/memory_storage.dart';

Vehicle _vehicle({
  String id = 'v1',
  int mileage = 10000,
  DateTime? inspectionDue,
  DateTime? insurance,
}) {
  return Vehicle(
    id: id,
    nickname: '테스트카',
    maker: '테스트',
    model: '모델A',
    year: 2020,
    vehicleType: VehicleType.passenger,
    fuelType: FuelType.gasoline,
    transmission: TransmissionType.automatic,
    currentMileage: mileage,
    registeredAt: DateTime(2024, 1, 1),
    inspectionDueAt: inspectionDue,
    insuranceExpiresAt: insurance,
  );
}

FarmMachine _farm({String id = 'f1', double hours = 100}) {
  return FarmMachine(
    id: id,
    nickname: '테스트트랙터',
    farmMachineType: FarmMachineType.tractor,
    maker: '테스트',
    model: 'T100',
    year: 2018,
    fuelType: FuelType.diesel,
    currentHours: hours,
    purchasedAt: DateTime(2023, 3, 1),
  );
}

void main() {
  late MemoryStorage storage;
  late AppState state;

  setUp(() async {
    storage = MemoryStorage();
    state = AppState(storage: storage);
    await state.init();
  });

  group('장비 등록', () {
    test('자동차 등록·수정·삭제', () async {
      final v = _vehicle();
      await state.addVehicle(v);
      expect(state.vehicles.length, 1);
      expect(state.selectedEquipmentId, 'v1');

      await state.updateVehicle(v.copyWith(nickname: '우리차'));
      expect(state.vehicles.first.nickname, '우리차');

      await state.deleteVehicle('v1');
      expect(state.vehicles, isEmpty);
    });

    test('농기계 등록·수정·삭제', () async {
      final f = _farm();
      await state.addFarmMachine(f);
      expect(state.farmMachines.length, 1);

      await state.updateFarmMachine(f.copyWith(nickname: '밭트랙터'));
      expect(state.farmMachines.first.nickname, '밭트랙터');

      await state.deleteFarmMachine('f1');
      expect(state.farmMachines, isEmpty);
    });

    test('주행거리·사용시간 변경', () async {
      await state.addVehicle(_vehicle());
      await state.addFarmMachine(_farm());
      await state.updateMileage('v1', 12500);
      await state.updateHours('f1', 155.5);
      expect(state.vehicles.first.currentMileage, 12500);
      expect(state.farmMachines.first.currentHours, 155.5);
    });

    test('잘못된 음수 숫자는 호출부에서 거부 가능(모델은 값 보관)', () {
      expect(() => _vehicle(mileage: -1).currentMileage, returnsNormally);
      expect(_vehicle(mileage: -1).currentMileage, -1);
    });
  });

  group('로컬 저장과 복원', () {
    test('저장 후 새 AppState에서 복원', () async {
      await state.addVehicle(_vehicle());
      await state.addFarmMachine(_farm());
      final state2 = AppState(storage: storage);
      await state2.init();
      expect(state2.vehicles.length, 1);
      expect(state2.farmMachines.length, 1);
    });
  });

  group('정비이력·비용', () {
    test('정비이력 추가와 비용 합계', () async {
      await state.addVehicle(_vehicle());
      await state.addMaintenance(
        MaintenanceRecord(
          id: 'm1',
          equipmentId: 'v1',
          title: '엔진오일',
          performedAt: DateTime(2026, 6, 1),
          cost: 80000,
          nextDueAt: DateTime(2026, 12, 1),
          nextDueMileage: 15000,
        ),
      );
      await state.addMaintenance(
        MaintenanceRecord(
          id: 'm2',
          equipmentId: 'v1',
          title: '에어컨필터',
          performedAt: DateTime(2026, 6, 10),
          cost: 20000,
        ),
      );
      expect(state.maintenanceRecords.length, 2);
      expect(state.totalExpenseFor('v1'), 100000);
      expect(
        state.expenseRecords.fold<double>(0, (s, e) => s + e.amount),
        100000,
      );
    });
  });

  group('점검 일정 계산', () {
    test('기한 경과·다음 점검일·거리·시간', () {
      final data = UserAppData(
        vehicles: [_vehicle(mileage: 12000)],
        farmMachines: [_farm(hours: 220)],
        schedules: [
          MaintenanceScheduleItem(
            id: 's1',
            equipmentId: 'v1',
            title: '오일교환',
            dueAt: DateTime(2026, 1, 1),
            status: ScheduleStatus.upcoming,
          ),
          MaintenanceScheduleItem(
            id: 's2',
            equipmentId: 'v1',
            title: '타이어',
            dueMileage: 11000,
            status: ScheduleStatus.upcoming,
          ),
          MaintenanceScheduleItem(
            id: 's3',
            equipmentId: 'f1',
            title: '유압오일',
            dueHours: 200,
            status: ScheduleStatus.upcoming,
          ),
          MaintenanceScheduleItem(
            id: 's4',
            equipmentId: 'v1',
            title: '배터리',
            dueAt: DateTime.now().add(const Duration(days: 3)),
            status: ScheduleStatus.upcoming,
          ),
        ],
      );
      final svc = ScheduleService();
      final overdue = svc.overdue(data: data, now: DateTime(2026, 7, 1));
      expect(overdue.any((e) => e.id == 's1'), isTrue);
      expect(overdue.any((e) => e.id == 's2'), isTrue);
      expect(overdue.any((e) => e.id == 's3'), isTrue);

      final due7 = svc.dueWithin7Days(data);
      expect(due7.any((e) => e.id == 's4'), isTrue);

      expect(svc.nextMaintenance(data)?.id, isNotNull);
    });
  });

  group('체크리스트', () {
    test('점검 기록 저장', () async {
      await state.addVehicle(_vehicle());
      await state.addInspectionRecord(
        InspectionRecord(
          id: 'ir1',
          checklistId: 'cl-001',
          equipmentId: 'v1',
          completedAt: DateTime(2026, 7, 1),
          memo: '완료',
          passed: true,
        ),
      );
      expect(state.inspectionRecords.length, 1);
      expect(state.inspectionRecords.first.memo, '완료');
    });
  });

  group('JSON 내보내기·가져오기', () {
    test('export/import roundtrip', () async {
      await state.addVehicle(_vehicle());
      await state.addFarmMachine(_farm());
      final json = state.exportJson();
      expect(json.contains('SotongCar'), isTrue);

      final state2 = AppState(storage: MemoryStorage());
      await state2.init();
      await state2.importJson(json, replace: true);
      expect(state2.vehicles.length, 1);
      expect(state2.farmMachines.length, 1);
    });

    test('잘못된 JSON은 예외', () {
      expect(
        () => const ExportService().importJson('[]'),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('검색·필터', () {
    test('콘텐츠 검색', () {
      final catalog = ContentCatalog.instance;
      final results = SearchService(catalog: catalog).search('엔진');
      expect(results, isNotEmpty);
    });
  });

  group('콘텐츠 품질', () {
    test('중복 ID 없음', () {
      final catalog = ContentCatalog.instance;
      final ids = <String>[];
      void collect(String id) => ids.add(id);
      for (final a in catalog.allArticles) {
        collect(a.id);
      }
      for (final c in catalog.allConsumables) {
        collect(c.id);
      }
      for (final w in catalog.warningLights) {
        collect(w.id);
      }
      for (final s in catalog.allSymptoms) {
        collect(s.id);
      }
      for (final c in catalog.checklists) {
        collect(c.id);
      }
      for (final t in catalog.tools) {
        collect(t.id);
      }
      for (final s in catalog.safetyGuides) {
        collect(s.id);
      }
      for (final g in catalog.glossaryTerms) {
        collect(g.id);
      }
      expect(ids.toSet().length, ids.length);
    });

    test('최소 콘텐츠 개수', () {
      final c = ContentCatalog.instance.counts;
      expect(c['vehicleArticles']!, greaterThanOrEqualTo(35));
      expect(c['farmArticles']!, greaterThanOrEqualTo(40));
      expect(c['vehicleConsumables']!, greaterThanOrEqualTo(20));
      expect(c['farmConsumables']!, greaterThanOrEqualTo(20));
      expect(c['warningLights']!, greaterThanOrEqualTo(15));
      expect(c['vehicleSymptoms']!, greaterThanOrEqualTo(20));
      expect(c['farmSymptoms']!, greaterThanOrEqualTo(20));
      expect(c['checklists']!, greaterThanOrEqualTo(12));
      expect(c['tools']!, greaterThanOrEqualTo(20));
      expect(c['safetyGuides']!, greaterThanOrEqualTo(20));
      expect(c['glossaryTerms']!, greaterThanOrEqualTo(80));
    });

    test('자동차·농기계 분류', () {
      final catalog = ContentCatalog.instance;
      expect(
        catalog.vehicleArticles.every((a) => a.domain == ContentDomain.vehicle),
        isTrue,
      );
      expect(
        catalog.farmArticles.every((a) => a.domain == ContentDomain.farm),
        isTrue,
      );
    });

    test('필수 안전경고 존재', () {
      final guides = ContentCatalog.instance.safetyGuides;
      expect(guides, isNotEmpty);
      final text = guides.map((g) => '${g.title}${g.description}').join();
      expect(
        text.contains('PTO') ||
            text.contains('고전압') ||
            text.contains('잭스탠드') ||
            text.contains('회전체'),
        isTrue,
      );
    });

    test('관련 ID 유효성(내부 ID)', () {
      final catalog = ContentCatalog.instance;
      final all = <String>{
        ...catalog.allArticles.map((e) => e.id),
        ...catalog.allConsumables.map((e) => e.id),
        ...catalog.warningLights.map((e) => e.id),
        ...catalog.allSymptoms.map((e) => e.id),
        ...catalog.checklists.map((e) => e.id),
        ...catalog.tools.map((e) => e.id),
        ...catalog.safetyGuides.map((e) => e.id),
        ...catalog.glossaryTerms.map((e) => e.id),
      };
      final prefixes = [
        'va-',
        'fa-',
        'vc-',
        'fc-',
        'wl-',
        'vs-',
        'fs-',
        'cl-',
        'tg-',
        'sg-',
        'gl-',
      ];
      for (final a in catalog.allArticles) {
        for (final rid in a.relatedIds) {
          if (prefixes.any(rid.startsWith)) {
            expect(all.contains(rid), isTrue, reason: '${a.id} -> $rid');
          }
        }
      }
    });
  });
}
