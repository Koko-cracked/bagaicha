import 'package:flutter/material.dart';
import '../../constants/color.dart';
import '../../constants/sizes.dart';

class KButtonTheme {
  KButtonTheme._();
  static final lightButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: KColor.buttonPrimary,
      foregroundColor: KColor.textWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KSizes.borderRadiusMd),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      elevation: KSizes.cardElevation,
    ),
  );

  static final darkButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: KColor.buttonSecondary,
      foregroundColor: KColor.textPrimary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KSizes.borderRadiusMd),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      elevation: KSizes.cardElevation,
    ),
  );
}
