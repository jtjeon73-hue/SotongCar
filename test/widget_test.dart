import 'package:flutter_test/flutter_test.dart';
import 'package:sotong_car/providers/app_state.dart';
import 'package:sotong_car/app.dart';
import 'package:sotong_car/services/storage/storage_interface.dart';
import 'package:sotong_car/models/app_data.dart';

class _MemoryStorage implements AppStorage {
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

void main() {
  testWidgets('SotongCar app loads dashboard shell', (tester) async {
    final state = AppState(storage: _MemoryStorage());
    await state.init();
    await tester.pumpWidget(SotongCarApp(appState: state));
    await tester.pumpAndSettle();
    expect(find.text('대시보드'), findsWidgets);
  });
}
