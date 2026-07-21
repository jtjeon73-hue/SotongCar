import '../../models/app_data.dart';

/// 향후 Firebase 등으로 교체 가능한 저장소 인터페이스.
abstract class AppStorage {
  Future<UserAppData> load();

  Future<void> save(UserAppData data);

  Future<void> clear();
}
