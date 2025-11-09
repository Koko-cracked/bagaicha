import 'package:flutter/material.dart';
import '../../constants/color.dart';

class KAppBarTheme {
  KAppBarTheme._();
  static final lightAppBarTheme = AppBarTheme().copyWith(
    elevation: 0,
    backgroundColor: KColor.backgroundLight,
    foregroundColor: KColor.textPrimary,
    centerTitle: true,
  );

  static final darkAppBarTheme = AppBarTheme().copyWith(
    elevation: 0,
    backgroundColor: KColor.backgroundDark,
    foregroundColor: KColor.textWhite,
    centerTitle: true,
  );
}
