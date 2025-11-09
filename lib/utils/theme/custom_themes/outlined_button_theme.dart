import 'package:flutter/material.dart';
import '../../constants/color.dart';
import '../../constants/sizes.dart';

class KOutlinedButtonTheme {
  static final lightOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: KColor.primary, width: 2),
      foregroundColor: KColor.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KSizes.borderRadiusMd),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    ),
  );

  static final darkOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: KColor.primary, width: 2),
      foregroundColor: KColor.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KSizes.borderRadiusMd),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    ),
  );
}
