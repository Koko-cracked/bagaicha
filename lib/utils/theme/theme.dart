import 'package:flutter/material.dart';
import 'custom_themes/text_theme.dart';
import 'custom_themes/button_theme.dart';
import 'custom_themes/outlined_button_theme.dart';
import 'custom_themes/textfield_theme.dart';
import 'custom_themes/appbar_theme.dart';
import 'custom_themes/icon_theme.dart';
import 'custom_themes/switch_theme.dart';
import 'custom_themes/bottom_nav_theme.dart';
import 'custom_themes/chip_theme.dart';
import 'custom_themes/checkbox_theme.dart';
import '../constants/color.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: KColor.primary,
      secondary: KColor.secondary,
      background: KColor.backgroundLight,
      surface: KColor.primaryBackground,
      onPrimary: KColor.textWhite,
      onSecondary: KColor.textPrimary,
      onBackground: KColor.textPrimary,
      onSurface: KColor.textPrimary,
    ),
    textTheme: AppTextTheme.lightTextTheme,
    appBarTheme: KAppBarTheme.lightAppBarTheme,
    elevatedButtonTheme: KButtonTheme.lightButtonTheme,
    outlinedButtonTheme: KOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: KTextFieldTheme.lightTextFieldTheme,
    iconTheme: KIconTheme.lightIconTheme,
    switchTheme: KSwitchTheme.lightSwitchTheme,
    bottomNavigationBarTheme: KBottomNavTheme.lightBottomNavTheme,
    chipTheme: KChipTheme.lightChipTheme,
    checkboxTheme: KCheckboxTheme.lightCheckboxTheme,
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: KColor.primary,
      secondary: KColor.secondary,
      background: KColor.backgroundDark,
      surface: KColor.backgroundDark,
      onPrimary: KColor.textWhite,
      onSecondary: KColor.textPrimary,
      onBackground: KColor.textWhite,
      onSurface: KColor.textWhite,
    ),
    textTheme: AppTextTheme.darkTextTheme,
    appBarTheme: KAppBarTheme.darkAppBarTheme,
    elevatedButtonTheme: KButtonTheme.darkButtonTheme,
    outlinedButtonTheme: KOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: KTextFieldTheme.darkTextFieldTheme,
    iconTheme: KIconTheme.darkIconTheme,
    switchTheme: KSwitchTheme.darkSwitchTheme,
    bottomNavigationBarTheme: KBottomNavTheme.darkBottomNavTheme,
    chipTheme: KChipTheme.darkChipTheme,
    checkboxTheme: KCheckboxTheme.darkCheckboxTheme,
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
