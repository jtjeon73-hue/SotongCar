import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../models/app_data.dart';
import 'storage_interface.dart';

/// SharedPreferences 기반 로컬 저장소 + 스키마 마이그레이션.
class LocalStorage implements AppStorage {
  LocalStorage({this._prefs});

  static const storageKey = 'sotong_car_user_data';
  static const backupKey = 'sotong_car_user_data_pre_import';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _ensurePrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  @override
  Future<UserAppData> load() async {
    final prefs = await _ensurePrefs();
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) return UserAppData.empty;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final migrated = migrate(map);
      final data = UserAppData.fromJson(migrated);
      if ((map['schemaVersion'] as int? ?? 1) <
          UserAppData.currentSchemaVersion) {
        await save(
          data.copyWith(schemaVersion: UserAppData.currentSchemaVersion),
        );
      }
      return data.copyWith(schemaVersion: UserAppData.currentSchemaVersion);
    } catch (_) {
      try {
        await prefs.setString('${storageKey}_corrupt_backup', raw);
      } catch (_) {}
      return UserAppData.empty;
    }
  }

  /// v1 → v2: 새 필드 기본값 채우기 (기존 장비·이력 유지).
  static Map<String, dynamic> migrate(Map<String, dynamic> map) {
    final version = map['schemaVersion'] as int? ?? 1;
    final out = Map<String, dynamic>.from(map);
    if (version < 2) {
      out['schemaVersion'] = 2;
      out['maintenanceRules'] ??= <dynamic>[];
      out['meterChanges'] ??= <dynamic>[];
      out['settings'] ??= <String, dynamic>{};
    }
    out['schemaVersion'] = UserAppData.currentSchemaVersion;
    return out;
  }

  @override
  Future<void> save(UserAppData data) async {
    final prefs = await _ensurePrefs();
    final payload = data
        .copyWith(schemaVersion: UserAppData.currentSchemaVersion)
        .toJson();
    await prefs.setString(storageKey, jsonEncode(payload));
  }

  @override
  Future<void> clear() async {
    final prefs = await _ensurePrefs();
    await prefs.remove(storageKey);
  }

  Future<void> savePreImportBackup(UserAppData data) async {
    final prefs = await _ensurePrefs();
    await prefs.setString(backupKey, jsonEncode(data.toJson()));
  }

  Future<UserAppData?> loadPreImportBackup() async {
    final prefs = await _ensurePrefs();
    final raw = prefs.getString(backupKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserAppData.fromJson(
        migrate(jsonDecode(raw) as Map<String, dynamic>),
      );
    } catch (_) {
      return null;
    }
  }
}
