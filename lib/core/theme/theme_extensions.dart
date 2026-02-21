import 'package:flutter/material.dart';

/// Custom theme extensions for app-specific styling
class AppThemeExtensions extends ThemeExtension<AppThemeExtensions> {
  final Color timerBackground;
  final Color timerText;
  final Color sessionCompleted;
  final Color sessionRunning;
  final Color sessionPaused;

  const AppThemeExtensions({
    required this.timerBackground,
    required this.timerText,
    required this.sessionCompleted,
    required this.sessionRunning,
    required this.sessionPaused,
  });

  /// Light theme extensions
  static const light = AppThemeExtensions(
    timerBackground: Color(0xFFFF6B6B),
    timerText: Color(0xFFFFFFFF),
    sessionCompleted: Color(0xFF4CAF50),
    sessionRunning: Color(0xFFFF6B6B),
    sessionPaused: Color(0xFFFFB74D),
  );

  /// Dark theme extensions
  static const dark = AppThemeExtensions(
    timerBackground: Color(0xFF2E3032),
    timerText: Color(0xFFFFFFFF),
    sessionCompleted: Color(0xFF66BB6A),
    sessionRunning: Color(0xFFFFB4AB),
    sessionPaused: Color(0xFFFFCC80),
  );

  @override
  AppThemeExtensions copyWith({
    Color? timerBackground,
    Color? timerText,
    Color? sessionCompleted,
    Color? sessionRunning,
    Color? sessionPaused,
  }) {
    return AppThemeExtensions(
      timerBackground: timerBackground ?? this.timerBackground,
      timerText: timerText ?? this.timerText,
      sessionCompleted: sessionCompleted ?? this.sessionCompleted,
      sessionRunning: sessionRunning ?? this.sessionRunning,
      sessionPaused: sessionPaused ?? this.sessionPaused,
    );
  }

  @override
  AppThemeExtensions lerp(ThemeExtension<AppThemeExtensions>? other, double t) {
    if (other is! AppThemeExtensions) {
      return this;
    }
    return AppThemeExtensions(
      timerBackground: Color.lerp(timerBackground, other.timerBackground, t)!,
      timerText: Color.lerp(timerText, other.timerText, t)!,
      sessionCompleted: Color.lerp(sessionCompleted, other.sessionCompleted, t)!,
      sessionRunning: Color.lerp(sessionRunning, other.sessionRunning, t)!,
      sessionPaused: Color.lerp(sessionPaused, other.sessionPaused, t)!,
    );
  }
}
