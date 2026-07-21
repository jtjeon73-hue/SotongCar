import 'package:flutter/material.dart';

import 'brand_colors.dart';

/// SotongCar 라이트 테마.
abstract final class AppTheme {
  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: BrandColors.deepNavy,
      onPrimary: BrandColors.white,
      primaryContainer: Color(0xFF163A63),
      onPrimaryContainer: BrandColors.white,
      secondary: BrandColors.autoBlue,
      onSecondary: BrandColors.white,
      secondaryContainer: Color(0xFFD6E6F8),
      onSecondaryContainer: BrandColors.deepNavy,
      tertiary: BrandColors.agriGreen,
      onTertiary: BrandColors.white,
      tertiaryContainer: Color(0xFFD7ECD8),
      onTertiaryContainer: Color(0xFF0F3D14),
      error: BrandColors.danger,
      onError: BrandColors.white,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      surface: BrandColors.surface,
      onSurface: BrandColors.textPrimary,
      surfaceContainerHighest: Color(0xFFE8EDF3),
      onSurfaceVariant: BrandColors.textSecondary,
      outline: BrandColors.divider,
      outlineVariant: BrandColors.divider,
      shadow: Color(0x33000000),
      scrim: Color(0x66000000),
      inverseSurface: BrandColors.deepNavy,
      onInverseSurface: BrandColors.white,
      inversePrimary: BrandColors.teal,
    );

    final baseText = Typography.material2021(platform: TargetPlatform.android)
        .black
        .apply(
          bodyColor: BrandColors.textPrimary,
          displayColor: BrandColors.textPrimary,
        );

    final textTheme = baseText.copyWith(
      displayLarge: baseText.displayLarge?.copyWith(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: BrandColors.deepNavy,
      ),
      displayMedium: baseText.displayMedium?.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: BrandColors.deepNavy,
      ),
      headlineLarge: baseText.headlineLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: BrandColors.deepNavy,
      ),
      headlineMedium: baseText.headlineMedium?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: BrandColors.deepNavy,
      ),
      headlineSmall: baseText.headlineSmall?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: BrandColors.deepNavy,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: baseText.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(fontSize: 16, height: 1.5),
      bodyMedium: baseText.bodyMedium?.copyWith(fontSize: 14, height: 1.45),
      bodySmall: baseText.bodySmall?.copyWith(
        fontSize: 12,
        height: 1.4,
        color: BrandColors.textSecondary,
      ),
      labelLarge: baseText.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: baseText.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: baseText.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: BrandColors.textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme.copyWith(outlineVariant: BrandColors.divider),
      scaffoldBackgroundColor: BrandColors.surface,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: BrandColors.deepNavy,
        foregroundColor: BrandColors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: BrandColors.white,
        ),
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: BrandColors.deepNavy,
        selectedIconTheme: IconThemeData(color: BrandColors.white),
        unselectedIconTheme: IconThemeData(color: Color(0xFFB0C0D0)),
        selectedLabelTextStyle: TextStyle(
          color: BrandColors.white,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelTextStyle: TextStyle(color: Color(0xFFB0C0D0)),
        indicatorColor: BrandColors.autoBlue,
      ),
      drawerTheme: const DrawerThemeData(backgroundColor: BrandColors.deepNavy),
      cardTheme: CardThemeData(
        color: BrandColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: BrandColors.divider),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: BrandColors.divider,
        thickness: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: BrandColors.autoBlue,
          foregroundColor: BrandColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: BrandColors.deepNavy,
          side: const BorderSide(color: BrandColors.divider),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: BrandColors.autoBlue,
        foregroundColor: BrandColors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BrandColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: BrandColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: BrandColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: BrandColors.autoBlue, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFE8EDF3),
        selectedColor: BrandColors.teal.withValues(alpha: 0.2),
        labelStyle: textTheme.labelMedium,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: BrandColors.deepNavy,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: BrandColors.white,
        ),
        behavior: SnackBarBehavior.floating,
      ),
      // 안전 주황은 accent로만 제한적으로 사용
      extensions: const <ThemeExtension<dynamic>>[
        BrandAccent(safety: BrandColors.safetyOrange, teal: BrandColors.teal),
      ],
    );
  }
}

/// 안전·강조 포인트 컬러 확장.
@immutable
class BrandAccent extends ThemeExtension<BrandAccent> {
  const BrandAccent({required this.safety, required this.teal});

  final Color safety;
  final Color teal;

  @override
  BrandAccent copyWith({Color? safety, Color? teal}) {
    return BrandAccent(safety: safety ?? this.safety, teal: teal ?? this.teal);
  }

  @override
  BrandAccent lerp(ThemeExtension<BrandAccent>? other, double t) {
    if (other is! BrandAccent) return this;
    return BrandAccent(
      safety: Color.lerp(safety, other.safety, t) ?? safety,
      teal: Color.lerp(teal, other.teal, t) ?? teal,
    );
  }
}
