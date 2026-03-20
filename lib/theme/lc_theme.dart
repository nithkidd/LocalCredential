import 'package:flutter/material.dart';

///
/// Definition of App colors.
///
class LcColors {
  // Brand / logo colors
  static Color primary = const Color(0xFF00AFF5);
  static Color primaryLight = const Color(0xFF4FEFFF);
  static Color primaryDark = const Color(0xFF008DCC);

  // Dark app backgrounds
  static Color background = const Color(0xFF07111F);
  static Color backgroundSecondary = const Color(0xFF0B1728);
  static Color backgroundAccent = const Color(0xFF10233A);

  // Surface / cards
  static Color surface = const Color(0xFF0F1C2E);
  static Color surfaceLight = const Color(0xFF16263B);
  static Color border = const Color(0xFF22354D);

  // Text
  static Color textPrimary = const Color(0xFFF5FBFF);
  static Color textSecondary = const Color(0xFFB7C9D6);
  static Color textMuted = const Color(0xFF7F97A8);

  // Icons
  static Color iconNormal = const Color(0xFFD7E7F1);
  static Color iconLight = const Color(0xFF89A3B5);

  // States
  static Color success = const Color(0xFF22C55E);
  static Color warning = const Color(0xFFF59E0B);
  static Color error = const Color(0xFFEF4444);
  static Color disabled = const Color(0xFF3A4B5C);

  static Color white = Colors.white;
  static Color black = Colors.black;

  static Color get backGroundColor {
    return background;
  }

  static Color get textNormal {
    return textPrimary;
  }

  static Color get textLight {
    return textSecondary;
  }
}

///
/// Definition of App text styles.
///
class LcTextStyles {
  static TextStyle heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: LcColors.textPrimary,
  );

  static TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: LcColors.textSecondary,
  );

  static TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: LcColors.textMuted,
  );

  static TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: LcColors.background,
  );
}

///
/// Definition of App spacings, in pixels.
/// Basically small (S), medium (m), large (l), extra large (xl), extra extra large (xxl)
///
class LcSpacings {
  static const double s = 12;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
  static const double xxl = 40;

  static const double radius = 16;
  static const double radiusLarge = 24;
}

///
/// Definition of App Theme.
///
ThemeData appTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Eesti',
  brightness: Brightness.dark,
  scaffoldBackgroundColor: LcColors.background,
  primaryColor: LcColors.primary,

  colorScheme: ColorScheme.dark(
    primary: LcColors.primary,
    secondary: LcColors.primaryLight,
    surface: LcColors.surface,
    error: LcColors.error,
    onPrimary: LcColors.background,
    onSecondary: LcColors.background,
    onSurface: LcColors.textPrimary,
    onError: LcColors.white,
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: LcColors.background,
    elevation: 0,
    centerTitle: false,
    iconTheme: IconThemeData(color: LcColors.iconNormal),
    titleTextStyle: TextStyle(
      fontFamily: 'Eesti',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: LcColors.textPrimary,
    ),
  ),

  cardColor: LcColors.surface,

  iconTheme: IconThemeData(color: LcColors.iconNormal, size: 24),

  dividerColor: LcColors.border,

  textTheme: TextTheme(
    headlineLarge: LcTextStyles.heading,
    bodyLarge: LcTextStyles.body,
    bodyMedium: LcTextStyles.body,
    labelMedium: LcTextStyles.label,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: LcColors.primary,
      foregroundColor: LcColors.background,
      disabledBackgroundColor: LcColors.disabled,
      disabledForegroundColor: LcColors.textMuted,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LcSpacings.radius),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      textStyle: TextStyle(
        fontFamily: 'Eesti',
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: LcColors.surfaceLight,
    hintStyle: TextStyle(color: LcColors.textMuted, fontFamily: 'Eesti'),
    labelStyle: TextStyle(color: LcColors.textSecondary, fontFamily: 'Eesti'),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.primary, width: 1.4),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.error, width: 1.4),
    ),
  ),
);
