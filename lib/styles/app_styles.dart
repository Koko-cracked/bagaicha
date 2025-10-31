import 'package:flutter/material.dart'
    show
        Alignment,
        BorderRadius,
        BoxShadow,
        Color,
        Colors,
        EdgeInsets,
        FontWeight,
        LinearGradient,
        Offset,
        SizedBox,
        TextStyle;

class AppStyles {
  // Colors
  static const primaryColor = Color(0xFFE91E63); // Romantic pink
  static const secondaryColor = Color(0xFF4CAF50); // Fresh green
  static const accentColor = Color(0xFFFF9800); // Warm orange
  static const backgroundColor = Color(0xFFFFFFFF);
  static const surfaceColor = Color(0xFFF5F5F5);
  static const textColor = Color(0xFF333333);
  static const lightTextColor = Color(0xFF666666);
  static const borderColor = Color(0xFFE0E0E0);

  // Text Styles
  static const headlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textColor,
    height: 1.3,
  );

  static const headlineMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: textColor,
  );

  static const titleMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: textColor,
  );
  static const bodyExtraLarge = TextStyle(
    fontSize: 64,
    fontWeight: FontWeight.bold,
    color: textColor,
    height: 1.3,
  );

  static const bodyLarge = TextStyle(
    fontSize: 16,
    color: textColor,
    height: 1.5,
  );

  static const bodyMedium = TextStyle(
    fontSize: 14,
    color: lightTextColor,
    height: 1.4,
  );

  // Spacing
  static const screenPadding = EdgeInsets.all(16.0);
  static const sectionSpacing = SizedBox(height: 24.0);
  static const itemSpacing = SizedBox(height: 16.0);

  // Borders
  static final cardBorderRadius = BorderRadius.circular(12.0);
  static final imageBorderRadius = BorderRadius.circular(8.0);

  // Shadows
  static final cardShadow = BoxShadow(
    color: Colors.black.withOpacity(0.1),
    blurRadius: 8,
    offset: Offset(0, 2),
  );

  // Gradients
  static const primaryGradient = LinearGradient(
    colors: [primaryColor, Color(0xFFFF6B8A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
