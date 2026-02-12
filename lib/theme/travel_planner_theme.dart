import 'package:flutter/material.dart';
import 'dart:ui';

class TravelPlannerStyles {
  // Core Colors from Reference Image
  static const Color bgDark = Color(0xFF0A0F1D);
  static const Color cardDark = Color(0xFF161C2C);
  static const Color primaryCyan = Color(0xFF00D2FF);
  static const Color accentBlue = Color(0xFF007AFF);
  static const Color neonGreen = Color(0xFF10B981);
  static const Color neonOrange = Color(0xFFFF5200);
  
  static const Color textWhite = Colors.white;
  static const Color textGrey = Color(0xFF94A3B8);
  static const Color textDarkGrey = Color(0xFF475569);

  // Gradients
  static const LinearGradient mainBgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0F172A), bgDark],
  );

  static const LinearGradient cyanGradient = LinearGradient(
    colors: [Color(0xFF00D2FF), Color(0xFF007AFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFFF8A00), Color(0xFFFF5200)],
  );

  // Glass Effects
  static Widget glassCard({
    required Widget child,
    double opacity = 0.1,
    double blur = 20,
    BorderRadius? borderRadius,
    Color? borderColor,
  }) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(opacity),
            borderRadius: borderRadius ?? BorderRadius.circular(24),
            border: Border.all(
              color: borderColor ?? Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  // Text Styles
  static TextStyle title(double size, {Color? color}) => TextStyle(
    fontSize: size,
    fontWeight: FontWeight.bold,
    color: color ?? textWhite,
    letterSpacing: -0.5,
  );

  static TextStyle body(double size, {Color? color}) => TextStyle(
    fontSize: size,
    color: color ?? textGrey,
    height: 1.5,
  );

  static TextStyle label(double size) => TextStyle(
    fontSize: size,
    fontWeight: FontWeight.w600,
    color: primaryCyan,
    letterSpacing: 1.2,
  );

  // Common UI Elements
  static BoxDecoration neonButtonDecoration = BoxDecoration(
    gradient: cyanGradient,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: primaryCyan.withOpacity(0.3),
        blurRadius: 20,
        offset: const Offset(0, 8),
      ),
    ],
  );
}
