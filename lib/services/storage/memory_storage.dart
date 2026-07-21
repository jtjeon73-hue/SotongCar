import 'package:sotong_car/models/app_data.dart';
import 'package:sotong_car/services/storage/storage_interface.dart';

/// 테스트용 인메모리 저장소.
class MemoryStorage implements AppStorage {
  UserAppData _data = UserAppData.empty;

  @override
  Future<UserAppData> load() async => _data;

  @override
  Future<void> save(UserAppData data) async {
    _data = data;
  }

  @override
  Future<void> clear() async {
    _data = UserAppData.empty;
  }
}
