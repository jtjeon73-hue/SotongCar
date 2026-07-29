import 'package:flutter/material.dart';
import 'navigation/app_router.dart';
import 'theme/app_theme.dart';

class SotongCarApp extends StatefulWidget {
  const SotongCarApp({super.key});
  @override
  State<SotongCarApp> createState() => _SotongCarAppState();
}

class _SotongCarAppState extends State<SotongCarApp> {
  late final _router = createAppRouter();
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SotongCar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}
