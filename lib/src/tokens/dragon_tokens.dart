import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show ThemeExtension;

import '../theme/dragon_colors.dart';

/// App-level design tokens.
///
/// Pass to `DragonTheme(data: ...)`, or register as a `ThemeExtension` in a
/// Material `ThemeData`. Each app overrides values with [copyWith] without
/// changing the package.
class DragonTokens extends ThemeExtension<DragonTokens> {
  const DragonTokens({
    required this.brightness,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.error,
    required this.success,
    required this.warning,
    required this.text,
    required this.textSecondary,
    required this.border,
    this.fontFamily,
    this.iconSize = 24,
    this.iconSizeSmall = 16,
    this.iconSizeLarge = 48,
  });

  /// Default light tokens.
  static const DragonTokens light = DragonTokens(
    brightness: Brightness.light,
    primary: DragonLightPalette.primary,
    onPrimary: DragonLightPalette.onPrimary,
    secondary: DragonLightPalette.secondary,
    background: DragonLightPalette.background,
    surface: DragonLightPalette.surface,
    error: DragonLightPalette.error,
    success: DragonLightPalette.success,
    warning: DragonLightPalette.warning,
    text: DragonLightPalette.text,
    textSecondary: DragonLightPalette.textSecondary,
    border: DragonLightPalette.border,
  );

  /// Default dark tokens.
  static const DragonTokens dark = DragonTokens(
    brightness: Brightness.dark,
    primary: DragonDarkPalette.primary,
    onPrimary: DragonDarkPalette.onPrimary,
    secondary: DragonDarkPalette.secondary,
    background: DragonDarkPalette.background,
    surface: DragonDarkPalette.surface,
    error: DragonDarkPalette.error,
    success: DragonDarkPalette.success,
    warning: DragonDarkPalette.warning,
    text: DragonDarkPalette.text,
    textSecondary: DragonDarkPalette.textSecondary,
    border: DragonDarkPalette.border,
  );

  final Brightness brightness;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color error;
  final Color success;
  final Color warning;
  final Color text;
  final Color textSecondary;
  final Color border;

  /// Optional font family applied to every Dragon text style.
  final String? fontFamily;
  final double iconSize;
  final double iconSizeSmall;
  final double iconSizeLarge;

  bool get isDark => brightness == Brightness.dark;

  static final Map<Color, Color Function(DragonTokens)> _aliases = {
    DragonColors.primary: (t) => t.primary,
    DragonColors.onPrimary: (t) => t.onPrimary,
    DragonColors.secondary: (t) => t.secondary,
    DragonColors.background: (t) => t.background,
    DragonColors.surface: (t) => t.surface,
    DragonColors.error: (t) => t.error,
    DragonColors.success: (t) => t.success,
    DragonColors.warning: (t) => t.warning,
    DragonColors.text: (t) => t.text,
    DragonColors.textSecondary: (t) => t.textSecondary,
    DragonColors.border: (t) => t.border,
  };

  /// Maps a [DragonColors] constant to this app's token, and resolves any
  /// other [CupertinoDynamicColor] by [brightness].
  Color resolve(Color color) {
    final alias = _aliases[color];
    if (alias != null) return alias(this);
    if (color is CupertinoDynamicColor) {
      return isDark ? color.darkColor : color.color;
    }
    return color;
  }

  /// Applies token color (default [text]) and [fontFamily] to [style].
  TextStyle style(TextStyle style) => style.copyWith(
    color: resolve(style.color ?? text),
    fontFamily: fontFamily,
  );

  @override
  DragonTokens copyWith({
    Brightness? brightness,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? background,
    Color? surface,
    Color? error,
    Color? success,
    Color? warning,
    Color? text,
    Color? textSecondary,
    Color? border,
    String? fontFamily,
    double? iconSize,
    double? iconSizeSmall,
    double? iconSizeLarge,
  }) => DragonTokens(
    brightness: brightness ?? this.brightness,
    primary: primary ?? this.primary,
    onPrimary: onPrimary ?? this.onPrimary,
    secondary: secondary ?? this.secondary,
    background: background ?? this.background,
    surface: surface ?? this.surface,
    error: error ?? this.error,
    success: success ?? this.success,
    warning: warning ?? this.warning,
    text: text ?? this.text,
    textSecondary: textSecondary ?? this.textSecondary,
    border: border ?? this.border,
    fontFamily: fontFamily ?? this.fontFamily,
    iconSize: iconSize ?? this.iconSize,
    iconSizeSmall: iconSizeSmall ?? this.iconSizeSmall,
    iconSizeLarge: iconSizeLarge ?? this.iconSizeLarge,
  );

  @override
  DragonTokens lerp(covariant DragonTokens? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    double d(double a, double b) => a + (b - a) * t;
    return DragonTokens(
      brightness: t < 0.5 ? brightness : other.brightness,
      primary: c(primary, other.primary),
      onPrimary: c(onPrimary, other.onPrimary),
      secondary: c(secondary, other.secondary),
      background: c(background, other.background),
      surface: c(surface, other.surface),
      error: c(error, other.error),
      success: c(success, other.success),
      warning: c(warning, other.warning),
      text: c(text, other.text),
      textSecondary: c(textSecondary, other.textSecondary),
      border: c(border, other.border),
      fontFamily: t < 0.5 ? fontFamily : other.fontFamily,
      iconSize: d(iconSize, other.iconSize),
      iconSizeSmall: d(iconSizeSmall, other.iconSizeSmall),
      iconSizeLarge: d(iconSizeLarge, other.iconSizeLarge),
    );
  }
}
