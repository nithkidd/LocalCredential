import 'package:flutter/material.dart';

///
/// Definition of App colors.
///
class LcColors {
  // Neutral Apple-style grayscale palette
  static Color background = const Color(0xFF000000);
  static Color backgroundSecondary = const Color(0xFF0A0A0A);
  static Color backgroundTertiary = const Color(0xFF111111);

  // Surface / cards
  static Color surface = const Color(0xFF1C1C1E);
  static Color surfaceLight = const Color(0xFF2C2C2E);
  static Color surfaceLighter = const Color(0xFF3A3A3C);

  // Borders / dividers
  static Color border = const Color(0xFF3A3A3C);
  static Color divider = const Color(0xFF2C2C2E);

  // Text
  static Color textPrimary = const Color(0xFFFFFFFF);
  static Color textSecondary = const Color(0xFFAEAEB2);
  static Color textMuted = const Color(0xFF8E8E93);

  // General icon colors
  static Color iconNormal = const Color(0xFFE5E5EA);
  static Color iconLight = const Color(0xFFAEAEB2);
  static Color iconMuted = const Color(0xFF8E8E93);

  // Tile icon background colors
  static Color iconBlue = const Color(0xFF0A84FF);
  static Color iconGreen = const Color(0xFF30D158);
  static Color iconYellow = const Color(0xFFFFD60A);
  static Color iconCyan = const Color(0xFF64D2FF);
  static Color iconRed = const Color(0xFFFF453A);
  static Color iconOrange = const Color(0xFFFF9F0A);

  // Accent
  static Color primary = const Color(0xFFFFFFFF);

  // States
  static Color success = const Color(0xFF30D158);
  static Color warning = const Color(0xFFFF9F0A);
  static Color error = const Color(0xFFFF453A);
  static Color disabled = const Color(0xFF48484A);

  static Color white = Colors.white;
  static Color black = Colors.black;

  static Color get backGroundColor => background;
  static Color get textNormal => textPrimary;
  static Color get textLight => textSecondary;

  // Optional helper colors for password category icons
  static Color get allTileIconBg => iconBlue;
  static Color get passkeyTileIconBg => iconGreen;
  static Color get codesTileIconBg => iconYellow;
  static Color get wifiTileIconBg => iconCyan;
  static Color get securityTileIconBg => iconRed;
  static Color get deletedTileIconBg => iconOrange;

  // Icon color placed on colored circles
  static Color get tileIconFg => black;
}

///
/// Definition of App text styles.
///
class LcTextStyles {
  static TextStyle heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: LcColors.textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: LcColors.textPrimary,
    letterSpacing: -0.3,
  );

  static TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: LcColors.textSecondary,
    height: 1.35,
  );

  static TextStyle bodyPrimary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: LcColors.textPrimary,
    height: 1.35,
  );

  static TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: LcColors.textMuted,
  );

  static TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: LcColors.black,
    letterSpacing: -0.2,
  );

  static TextStyle tileTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: LcColors.textPrimary,
    letterSpacing: -0.2,
  );

  static TextStyle tileCount = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: LcColors.textSecondary,
  );

  static TextStyle sectionTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: LcColors.textMuted,
    letterSpacing: 0.2,
  );
}

///
/// Definition of App spacings.
///
class LcSpacings {
  static const double xs = 8;
  static const double s = 12;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
  static const double xxl = 40;

  static const double radius = 18;
  static const double radiusLarge = 24;
  static const double radiusXLarge = 28;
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
    secondary: LcColors.surfaceLight,
    surface: LcColors.surface,
    error: LcColors.error,
    onPrimary: LcColors.black,
    onSecondary: LcColors.textPrimary,
    onSurface: LcColors.textPrimary,
    onError: LcColors.white,
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: LcColors.background,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    iconTheme: IconThemeData(color: LcColors.iconNormal, size: 22),
    titleTextStyle: TextStyle(
      fontFamily: 'Eesti',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: LcColors.textPrimary,
      letterSpacing: -0.3,
    ),
  ),

  cardColor: LcColors.surface,

  iconTheme: IconThemeData(color: LcColors.iconNormal, size: 24),

  dividerColor: LcColors.divider,

  textTheme: TextTheme(
    headlineLarge: LcTextStyles.heading,
    titleLarge: LcTextStyles.title,
    bodyLarge: LcTextStyles.bodyPrimary,
    bodyMedium: LcTextStyles.body,
    labelMedium: LcTextStyles.label,
  ),

  cardTheme: CardThemeData(
    color: LcColors.surface,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radiusLarge),
      side: BorderSide(color: LcColors.border.withOpacity(0.25), width: 1),
    ),
    margin: EdgeInsets.zero,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: LcColors.white,
      foregroundColor: LcColors.black,
      disabledBackgroundColor: LcColors.disabled,
      disabledForegroundColor: LcColors.textMuted,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LcSpacings.radius),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      textStyle: TextStyle(
        fontFamily: 'Eesti',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: LcColors.textPrimary,
      side: BorderSide(color: LcColors.border, width: 1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LcSpacings.radius),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      textStyle: TextStyle(
        fontFamily: 'Eesti',
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: LcColors.surface,
    hintStyle: TextStyle(
      color: LcColors.textMuted,
      fontFamily: 'Eesti',
      fontSize: 16,
    ),
    labelStyle: TextStyle(
      color: LcColors.textSecondary,
      fontFamily: 'Eesti',
      fontSize: 15,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.border, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.surfaceLighter, width: 1.2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.error, width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      borderSide: BorderSide(color: LcColors.error, width: 1.2),
    ),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: LcColors.background,
    selectedItemColor: LcColors.textPrimary,
    unselectedItemColor: LcColors.textMuted,
    elevation: 0,
    type: BottomNavigationBarType.fixed,
  ),

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: LcColors.surface,
    foregroundColor: LcColors.textPrimary,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(color: LcColors.border.withOpacity(0.3)),
    ),
  ),
);
