import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:vy_mobile/core/di/injection.dart';
import 'package:vy_mobile/core/routing/app_router.dart';
import 'package:vy_mobile/core/theme/app_theme.dart';

class VyApp extends StatelessWidget {
  const VyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          ...const MaterialScrollBehavior().dragDevices,
          PointerDeviceKind.mouse,
        },
      ),
      title: 'VY Online',
      theme: AppTheme.lightTheme,
      routerConfig: getIt<AppRouter>().router,
      debugShowCheckedModeBanner: false,
    );
  }
}
