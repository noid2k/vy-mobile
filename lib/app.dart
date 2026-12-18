import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:vy_mobile/core/di/injection.dart';
import 'package:vy_mobile/core/routing/app_router.dart';
import 'package:vy_mobile/core/theme/app_theme.dart';
import 'package:vy_mobile/features/community/community.dart';
import 'package:vy_mobile/features/community/access_page.dart';

class VyApp extends StatelessWidget {
  const VyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: community.access.locked,
      builder: (_, locked, child) => locked
          ? MaterialApp(
              key: const ValueKey("storefront-locked"),
              theme: AppTheme.lightTheme,
              debugShowCheckedModeBanner: false,
              home: const AccessPage(),
            )
          : child!,
      child: MaterialApp.router(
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
      ),
    );
  }
}
