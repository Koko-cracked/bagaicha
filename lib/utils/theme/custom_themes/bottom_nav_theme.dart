import 'package:flutter/material.dart';
import '../../constants/color.dart';

class KBottomNavTheme {
  KBottomNavTheme._();
  static final lightBottomNavTheme = BottomNavigationBarThemeData().copyWith(
    backgroundColor: KColor.backgroundLight,
    selectedItemColor: KColor.primary,
    unselectedItemColor: KColor.textSecondary,
    type: BottomNavigationBarType.fixed,
  );

  static final darkBottomNavTheme = BottomNavigationBarThemeData().copyWith(
    backgroundColor: KColor.backgroundDark,
    selectedItemColor: KColor.primary,
    unselectedItemColor: KColor.textSecondary,
    type: BottomNavigationBarType.fixed,
  );
}
