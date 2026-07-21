import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import 'app.dart';
import 'providers/app_state.dart';
import 'theme/brand_colors.dart';
import 'widgets/brand_logo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    SemanticsBinding.instance.ensureSemantics();
  }
  final appState = AppState();
  runApp(_Bootstrap(appState: appState));
  await appState.init();
}

class _Bootstrap extends StatelessWidget {
  const _Bootstrap({required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        if (appState.loading) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: BrandColors.autoBlue,
                brightness: Brightness.light,
              ),
              scaffoldBackgroundColor: BrandColors.deepNavy,
            ),
            home: const Scaffold(
              backgroundColor: BrandColors.deepNavy,
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BrandLogo(size: 64),
                    SizedBox(height: 28),
                    SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: BrandColors.teal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        if (appState.error != null) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: BrandColors.danger,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '데이터 로드 실패\n${appState.error}',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () => appState.init(),
                        child: const Text('다시 시도'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return SotongCarApp(appState: appState);
      },
    );
  }
}
