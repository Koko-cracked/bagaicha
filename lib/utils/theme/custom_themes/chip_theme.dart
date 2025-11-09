import 'package:flutter/material.dart';
import '../../constants/color.dart';
import '../../constants/sizes.dart';

class KChipTheme {
  static final lightChipTheme = ChipThemeData().copyWith(
    backgroundColor: KColor.secondary,
    disabledColor: KColor.buttonDisabled,
    selectedColor: KColor.primary,
    labelStyle: const TextStyle(color: KColor.textWhite),
    secondaryLabelStyle: const TextStyle(color: KColor.textWhite),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(KSizes.borderRadiusSm),
    ),
  );

  static final darkChipTheme = ChipThemeData().copyWith(
    backgroundColor: KColor.secondary,
    disabledColor: KColor.buttonDisabled,
    selectedColor: KColor.primary,
    labelStyle: const TextStyle(color: KColor.textWhite),
    secondaryLabelStyle: const TextStyle(color: KColor.textWhite),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(KSizes.borderRadiusSm),
    ),
  );
}
