import 'package:flutter/material.dart';
import 'dart:ui';

class FitnessStyles {
  // Colors - Primary (Theme Independent)
  static const Color primaryLime = Color(0xFFCCFF00);
  static const Color secondaryPurple = Color(0xFFB084FF);
  static const Color alertOrange = Color(0xFFF59E0B);
  static const Color healthGreen = Color(0xFF10B981);
  static const Color alertRed = Color(0xFFEF4444);

  // Dark Theme Colors
  static const Color bgDark = Color(0xFF0F0F0F);
  static const Color cardDark = Color(0xFF1A1A1A);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFAAAAAA);
  
  // Light Theme Colors
  static const Color bgLight = Color(0xFFF5F5F5);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textBlack = Color(0xFF000000);
  static const Color textDarkGrey = Color(0xFF666666);

  // Theme-aware getters
  static Color getBgColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? bgDark : bgLight;
  }

  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? cardDark : cardLight;
  }

  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? textWhite : textBlack;
  }

  static Color getTextSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? textGrey : textDarkGrey;
  }

  static Color getBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? Colors.white.withOpacity(0.1) 
        : Colors.black.withOpacity(0.1);
  }

  // Gradients
  static const LinearGradient mainGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      bgDark,
      Color(0xFF151515),
    ],
  );

  static const LinearGradient mainGradientLight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF0F0F0),
    ],
  );

  static LinearGradient limeGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryLime,
      Color(0xFFAADD00),
    ],
  );

  static LinearGradient purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      const Color(0xFFD8B4FE),
      secondaryPurple,
    ],
  );

  // Theme-aware Decorations
  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: getCardColor(context),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: getBorderColor(context),
        width: 1,
      ),
      boxShadow: Theme.of(context).brightness == Brightness.light 
          ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ]
          : [],
    );
  }

  static BoxDecoration limeCardDecoration = BoxDecoration(
    gradient: limeGradient,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: primaryLime.withOpacity(0.2),
        blurRadius: 15,
        offset: const Offset(0, 5),
      ),
    ],
  );

  // Widget Helper for Glow Effect
  static List<BoxShadow> glow(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.3),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  // Text Styles
  static TextStyle headline(BuildContext context) => TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: getTextColor(context),
        letterSpacing: -0.5,
        fontFamily: 'Outfit',
      );

  static TextStyle title(BuildContext context) => TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: getTextColor(context),
        fontFamily: 'Outfit',
      );

  static TextStyle body(BuildContext context) => TextStyle(
        fontSize: 14,
        color: getTextSecondaryColor(context),
        fontWeight: FontWeight.w400,
        fontFamily: 'Outfit',
        height: 1.5,
      );
      
  static TextStyle bigNumber(BuildContext context) => TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: getTextColor(context),
        fontFamily: 'Outfit',
      );
}
