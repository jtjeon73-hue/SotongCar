import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../models/app_data.dart';

class BackupPreview {
  const BackupPreview({
    required this.schemaVersion,
    required this.appName,
    required this.exportDate,
    required this.dataCounts,
    required this.checksum,
    required this.valid,
    this.error,
  });

  final int schemaVersion;
  final String appName;
  final String? exportDate;
  final Map<String, int> dataCounts;
  final String checksum;
  final bool valid;
  final String? error;
}

/// 사용자 데이터 JSON 내보내기/가져오기 (schemaVersion·체크섬·미리보기).
class ExportService {
  const ExportService();

  static const supportedSchema = UserAppData.currentSchemaVersion;

  Map<String, int> _counts(UserAppData data) => {
    'vehicles': data.vehicles.length,
    'farmMachines': data.farmMachines.length,
    'maintenanceRecords': data.maintenanceRecords.length,
    'inspectionRecords': data.inspectionRecords.length,
    'schedules': data.schedules.length,
    'maintenanceRules': data.maintenanceRules.length,
    'meterChanges': data.meterChanges.length,
  };

  String checksumFor(UserAppData data) {
    final payload = jsonEncode(data.toJson());
    return sha256.convert(utf8.encode(payload)).toString();
  }

  String exportJson(UserAppData data, {bool pretty = true}) {
    final normalized = data.copyWith(
      schemaVersion: UserAppData.currentSchemaVersion,
    );
    final counts = _counts(normalized);
    final map = {
      'app': 'SotongCar',
      'appName': 'SotongCar',
      'schemaVersion': UserAppData.currentSchemaVersion,
      'version': UserAppData.currentSchemaVersion,
      'exportDate': DateTime.now().toIso8601String(),
      'exportedAt': DateTime.now().toIso8601String(),
      'dataCounts': counts,
      'checksum': checksumFor(normalized),
      'data': normalized.toJson(),
    };
    if (pretty) {
      return const JsonEncoder.withIndent('  ').convert(map);
    }
    return jsonEncode(map);
  }

  BackupPreview preview(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return const BackupPreview(
          schemaVersion: 0,
          appName: '',
          exportDate: null,
          dataCounts: {},
          checksum: '',
          valid: false,
          error: '잘못된 JSON 형식입니다.',
        );
      }
      final data = _extractData(decoded);
      final counts = _counts(data);
      final schema =
          decoded['schemaVersion'] as int? ??
          decoded['version'] as int? ??
          data.schemaVersion;
      if (schema > supportedSchema) {
        return BackupPreview(
          schemaVersion: schema,
          appName:
              decoded['appName'] as String? ?? decoded['app'] as String? ?? '',
          exportDate:
              decoded['exportDate'] as String? ??
              decoded['exportedAt'] as String?,
          dataCounts: counts,
          checksum: decoded['checksum'] as String? ?? '',
          valid: false,
          error: '지원하지 않는 schemaVersion: $schema',
        );
      }
      final provided = decoded['checksum'] as String? ?? '';
      final computed = checksumFor(data);
      if (provided.isNotEmpty && provided != computed) {
        return BackupPreview(
          schemaVersion: schema,
          appName:
              decoded['appName'] as String? ?? decoded['app'] as String? ?? '',
          exportDate:
              decoded['exportDate'] as String? ??
              decoded['exportedAt'] as String?,
          dataCounts: counts,
          checksum: provided,
          valid: false,
          error: '체크섬이 일치하지 않습니다. 파일이 손상되었거나 변조되었을 수 있습니다.',
        );
      }
      return BackupPreview(
        schemaVersion: schema,
        appName:
            decoded['appName'] as String? ?? decoded['app'] as String? ?? '',
        exportDate:
            decoded['exportDate'] as String? ??
            decoded['exportedAt'] as String?,
        dataCounts: counts,
        checksum: provided.isNotEmpty ? provided : computed,
        valid: true,
      );
    } catch (e) {
      return BackupPreview(
        schemaVersion: 0,
        appName: '',
        exportDate: null,
        dataCounts: const {},
        checksum: '',
        valid: false,
        error: e.toString(),
      );
    }
  }

  UserAppData importJson(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('잘못된 JSON 형식입니다.');
    }
    final previewResult = preview(raw);
    if (!previewResult.valid) {
      throw FormatException(previewResult.error ?? '백업 검증 실패');
    }
    return _extractData(
      decoded,
    ).copyWith(schemaVersion: UserAppData.currentSchemaVersion);
  }

  UserAppData _extractData(Map<String, dynamic> decoded) {
    final dataNode = decoded['data'];
    if (dataNode is Map<String, dynamic>) {
      return UserAppData.fromJson(dataNode);
    }
    if (decoded.containsKey('vehicles') ||
        decoded.containsKey('farmMachines')) {
      return UserAppData.fromJson(decoded);
    }
    throw const FormatException('SotongCar 데이터 형식이 아닙니다.');
  }

  UserAppData mergeImport({
    required UserAppData current,
    required UserAppData imported,
    bool replace = false,
  }) {
    if (replace) {
      return imported.copyWith(schemaVersion: UserAppData.currentSchemaVersion);
    }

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
    final ruleMap = {
      for (final r in current.maintenanceRules) r.id: r,
      for (final r in imported.maintenanceRules) r.id: r,
    };
    final meterMap = {
      for (final m in current.meterChanges) m.id: m,
      for (final m in imported.meterChanges) m.id: m,
    };

    return UserAppData(
      schemaVersion: UserAppData.currentSchemaVersion,
      vehicles: vehicleMap.values.toList(),
      farmMachines: farmMap.values.toList(),
      maintenanceRecords: maintMap.values.toList(),
      inspectionRecords: inspMap.values.toList(),
      schedules: scheduleMap.values.toList(),
      maintenanceRules: ruleMap.values.toList(),
      meterChanges: meterMap.values.toList(),
      settings: imported.settings,
      selectedEquipmentId:
          imported.selectedEquipmentId ?? current.selectedEquipmentId,
    );
  }
}
