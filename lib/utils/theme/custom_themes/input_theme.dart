import 'package:flutter/material.dart';
import '../../constants/color.dart';
import '../../constants/sizes.dart';

class KInputTheme {
  KInputTheme._();
  static final lightInputTheme = InputDecorationTheme(
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.borderLight),
    ),
    filled: true,
    fillColor: KColor.primaryBackground,
    contentPadding: const EdgeInsets.all(KSizes.inputSpacing),
  );

  static final darkInputTheme = InputDecorationTheme(
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.borderDark),
    ),
    filled: true,
    fillColor: KColor.backgroundDark,
    contentPadding: const EdgeInsets.all(KSizes.inputSpacing),
  );
}
