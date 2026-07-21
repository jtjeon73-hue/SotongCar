import 'dart:convert';

import '../models/app_data.dart';

/// 사용자 데이터 JSON 내보내기/가져오기.
class ExportService {
  const ExportService();

  String exportJson(UserAppData data, {bool pretty = true}) {
    final map = {
      'app': 'SotongCar',
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'data': data.toJson(),
    };
    if (pretty) {
      return const JsonEncoder.withIndent('  ').convert(map);
    }
    return jsonEncode(map);
  }

  UserAppData importJson(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('잘못된 JSON 형식입니다.');
    }
    final dataNode = decoded['data'];
    if (dataNode is Map<String, dynamic>) {
      return UserAppData.fromJson(dataNode);
    }
    // 순수 UserAppData JSON도 허용
    if (decoded.containsKey('vehicles') ||
        decoded.containsKey('farmMachines')) {
      return UserAppData.fromJson(decoded);
    }
    throw const FormatException('SotongCar 데이터 형식이 아닙니다.');
  }

  /// 기존 데이터에 가져오기 결과를 병합.
  UserAppData mergeImport({
    required UserAppData current,
    required UserAppData imported,
    bool replace = false,
  }) {
    if (replace) return imported;

    final vehicleMap = {
      for (final v in current.vehicles) v.id: v,
      for (final v in imported.vehicles) v.id: v,
    };
    final farmMap = {
      for (final f in current.farmMachines) f.id: f,
      for (final f in imported.farmMachines) f.id: f,
    };
    final maintMap = {
      for (final r in current.maintenanceRecords) r.id: r,
      for (final r in imported.maintenanceRecords) r.id: r,
    };
    final inspMap = {
      for (final r in current.inspectionRecords) r.id: r,
      for (final r in imported.inspectionRecords) r.id: r,
    };
    final scheduleMap = {
      for (final s in current.schedules) s.id: s,
      for (final s in imported.schedules) s.id: s,
    };

    return UserAppData(
      vehicles: vehicleMap.values.toList(),
      farmMachines: farmMap.values.toList(),
      maintenanceRecords: maintMap.values.toList(),
      inspectionRecords: inspMap.values.toList(),
      schedules: scheduleMap.values.toList(),
      selectedEquipmentId:
          imported.selectedEquipmentId ?? current.selectedEquipmentId,
    );
  }
}
