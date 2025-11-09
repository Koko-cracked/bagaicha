import 'package:flutter/material.dart';
import '../../constants/color.dart';

class KSwitchTheme {
  KSwitchTheme._();
  static final lightSwitchTheme = SwitchThemeData().copyWith(
    thumbColor: WidgetStatePropertyAll(KColor.primary),
    trackColor: WidgetStatePropertyAll(KColor.secondary),
  );

  static final darkSwitchTheme = SwitchThemeData().copyWith(
    thumbColor: WidgetStatePropertyAll(KColor.primary),
    trackColor: WidgetStatePropertyAll(KColor.secondary),
  );
}
