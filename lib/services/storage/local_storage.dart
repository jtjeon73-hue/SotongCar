import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../models/app_data.dart';
import 'storage_interface.dart';

/// SharedPreferences 기반 로컬 저장소.
class LocalStorage implements AppStorage {
  LocalStorage({this._prefs});

  static const storageKey = 'sotong_car_user_data';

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
      return UserAppData.fromJson(map);
    } catch (_) {
      return UserAppData.empty;
    }
  }

  @override
  Future<void> save(UserAppData data) async {
    final prefs = await _ensurePrefs();
    await prefs.setString(storageKey, jsonEncode(data.toJson()));
  }

  @override
  Future<void> clear() async {
    final prefs = await _ensurePrefs();
    await prefs.remove(storageKey);
  }
}
