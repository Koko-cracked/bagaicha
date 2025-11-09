import 'package:flutter/material.dart';
import '../../constants/color.dart';
import '../../constants/sizes.dart';

class KTextFieldTheme {
  static final lightTextFieldTheme = InputDecorationTheme(
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.borderLight),
    ),
    enabledBorder: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.borderLight),
    ),
    focusedBorder: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.error),
    ),
    filled: true,
    fillColor: KColor.primaryBackground,
    contentPadding: const EdgeInsets.all(KSizes.inputSpacing),
  );

  static final darkTextFieldTheme = InputDecorationTheme(
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.borderDark),
    ),
    enabledBorder: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.borderDark),
    ),
    focusedBorder: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(KSizes.inputRadius),
      borderSide: BorderSide(color: KColor.error),
    ),
    filled: true,
    fillColor: KColor.backgroundDark,
    contentPadding: const EdgeInsets.all(KSizes.inputSpacing),
  );
}
