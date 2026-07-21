import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'navigation/app_router.dart';
import 'providers/app_state.dart';
import 'theme/app_theme.dart';
import 'widgets/app_scope.dart';

class SotongCarApp extends StatefulWidget {
  const SotongCarApp({super.key, required this.appState});

  final AppState appState;

  @override
  State<SotongCarApp> createState() => _SotongCarAppState();
}

class _SotongCarAppState extends State<SotongCarApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      notifier: widget.appState,
      child: ListenableBuilder(
        listenable: widget.appState,
        builder: (context, _) {
          return MaterialApp.router(
            title: 'SotongCar',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
