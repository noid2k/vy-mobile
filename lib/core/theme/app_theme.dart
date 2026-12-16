import 'package:flutter/material.dart';

import 'app_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static bool _active(Set<WidgetState> states) =>
      !states.contains(WidgetState.disabled) &&
      states.any(
        const {
          WidgetState.pressed,
          WidgetState.hovered,
          WidgetState.focused,
        }.contains,
      );

  static final _highlight = WidgetStateProperty.resolveWith<Color?>(
    (states) => _active(states) ? AppColors.green : null,
  );

  static ThemeData get lightTheme => ThemeData(
    splashFactory: NoSplash.splashFactory,
    highlightColor: AppColors.green,
    hoverColor: const Color(0x3300ff00),
    focusColor: AppColors.green,
    tooltipTheme: const TooltipThemeData(
      decoration: BoxDecoration(color: Colors.black),
      textStyle: TextStyle(
        fontFamily: AppFonts.robotoMono,
        color: Colors.white,
        fontSize: 12,
      ),
      waitDuration: Duration(milliseconds: 650),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        shape: const WidgetStatePropertyAll(RoundedRectangleBorder()),
        overlayColor: _highlight,
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: const RoundedRectangleBorder(),
      checkColor: const WidgetStatePropertyAll(Colors.black),
      fillColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? AppColors.green : null,
      ),
    ),
    useMaterial3: true,
    fontFamily: AppFonts.robotoMono,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(
      primary: Colors.black,
      onPrimary: Colors.white,
      surface: Colors.white,
      onSurface: Colors.black,
      secondary: Colors.black,
      surfaceTint: Colors.transparent,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0,
      elevation: 0,
      foregroundColor: Colors.black,
      centerTitle: true,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.zero),
      contentPadding: EdgeInsets.all(14),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        shape: const WidgetStatePropertyAll(RoundedRectangleBorder()),
        minimumSize: const WidgetStatePropertyAll(Size(0, 48)),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? null
              : _active(states)
              ? AppColors.green
              : Colors.black,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? null
              : _active(states)
              ? Colors.black
              : Colors.white,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(shape: const RoundedRectangleBorder())
          .copyWith(overlayColor: _highlight),
    ),
  );
}
