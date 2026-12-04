import 'package:flutter/cupertino.dart';

/// Raw light-mode color values used by [DragonColors] and `DragonTokens.light`.
abstract final class DragonLightPalette {
  static const Color primary = Color(0xFF007AFF);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF5856D6);
  static const Color background = Color(0xFFF2F2F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFFF3B30);
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9500);
  static const Color text = Color(0xFF000000);
  static const Color textSecondary = Color(0x993C3C43);
  static const Color border = Color(0xFFC6C6C8);
}

/// Raw dark-mode color values used by [DragonColors] and `DragonTokens.dark`.
abstract final class DragonDarkPalette {
  static const Color primary = Color(0xFF0A84FF);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF5E5CE6);
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF1C1C1E);
  static const Color error = Color(0xFFFF453A);
  static const Color success = Color(0xFF30D158);
  static const Color warning = Color(0xFFFF9F0A);
  static const Color text = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0x99EBEBF5);
  static const Color border = Color(0xFF38383A);
}

/// Default brightness-aware color tokens.
///
/// Inside a `DragonTheme`, Dragon widgets map these constants to the
/// app's own `DragonTokens`, so `DragonColors.primary` always means
/// "the current app's primary color".
abstract final class DragonColors {
  static const CupertinoDynamicColor primary =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.primary,
        darkColor: DragonDarkPalette.primary,
      );
  static const CupertinoDynamicColor onPrimary =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.onPrimary,
        darkColor: DragonDarkPalette.onPrimary,
      );
  static const CupertinoDynamicColor secondary =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.secondary,
        darkColor: DragonDarkPalette.secondary,
      );
  static const CupertinoDynamicColor background =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.background,
        darkColor: DragonDarkPalette.background,
      );
  static const CupertinoDynamicColor surface =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.surface,
        darkColor: DragonDarkPalette.surface,
      );
  static const CupertinoDynamicColor error =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.error,
        darkColor: DragonDarkPalette.error,
      );
  static const CupertinoDynamicColor success =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.success,
        darkColor: DragonDarkPalette.success,
      );
  static const CupertinoDynamicColor warning =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.warning,
        darkColor: DragonDarkPalette.warning,
      );
  static const CupertinoDynamicColor text =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.text,
        darkColor: DragonDarkPalette.text,
      );
  static const CupertinoDynamicColor textSecondary =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.textSecondary,
        darkColor: DragonDarkPalette.textSecondary,
      );
  static const CupertinoDynamicColor border =
      CupertinoDynamicColor.withBrightness(
        color: DragonLightPalette.border,
        darkColor: DragonDarkPalette.border,
      );
}
