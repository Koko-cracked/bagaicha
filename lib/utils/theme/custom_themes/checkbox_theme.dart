import 'package:flutter/material.dart';
import '../../constants/color.dart';

class KCheckboxTheme {
  static final lightCheckboxTheme = CheckboxThemeData().copyWith(
    fillColor: WidgetStatePropertyAll(KColor.primary),
    checkColor: WidgetStatePropertyAll(KColor.textWhite),
    side: BorderSide(color: KColor.borderLight),
  );

  static final darkCheckboxTheme = CheckboxThemeData().copyWith(
    fillColor: WidgetStatePropertyAll(KColor.primary),
    checkColor: WidgetStatePropertyAll(KColor.textWhite),
    side: BorderSide(color: KColor.borderDark),
  );
}
