import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Theme;

import '../tokens/dragon_tokens.dart';
import 'dragon_text_styles.dart';

/// Provides [DragonTokens] to Dragon widgets and a matching
/// [CupertinoThemeData] to Cupertino widgets.
///
/// Place it in `CupertinoApp.builder` so dialogs, popups and toasts are
/// covered too:
///
/// ```dart
/// CupertinoApp(
///   builder: (context, child) => DragonTheme(
///     data: DragonTokens.light,
///     darkData: DragonTokens.dark,
///     child: child!,
///   ),
/// )
/// ```
class DragonTheme extends StatelessWidget {
  const DragonTheme({
    required this.data,
    required this.child,
    this.darkData,
    this.brightness,
    super.key,
  });

  /// Tokens used in light mode, or always when [darkData] is null.
  final DragonTokens data;

  /// Tokens used when the effective brightness is dark.
  final DragonTokens? darkData;

  /// Forces a brightness; defaults to the platform brightness.
  final Brightness? brightness;

  final Widget child;

  /// Nearest tokens: [DragonTheme], then a Material `ThemeExtension`,
  /// then the package defaults for the current brightness.
  static DragonTokens of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_DragonThemeScope>();
    if (scope != null) return scope.tokens;
    final extension = Theme.of(context).extension<DragonTokens>();
    if (extension != null) return extension;
    final brightness =
        CupertinoTheme.maybeBrightnessOf(context) ?? Brightness.light;
    return brightness == Brightness.dark
        ? DragonTokens.dark
        : DragonTokens.light;
  }

  /// Builds the [CupertinoThemeData] matching [tokens].
  static CupertinoThemeData cupertinoThemeData(DragonTokens tokens) =>
      CupertinoThemeData(
        brightness: tokens.brightness,
        primaryColor: tokens.primary,
        primaryContrastingColor: tokens.onPrimary,
        scaffoldBackgroundColor: tokens.background,
        barBackgroundColor: tokens.surface,
        textTheme: CupertinoTextThemeData(
          primaryColor: tokens.primary,
          textStyle: tokens.style(DragonTextStyles.regular16),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final effective =
        brightness ??
        MediaQuery.maybePlatformBrightnessOf(context) ??
        Brightness.light;
    final dark = darkData;
    final tokens = effective == Brightness.dark && dark != null ? dark : data;
    return _DragonThemeScope(
      tokens: tokens,
      child: CupertinoTheme(data: cupertinoThemeData(tokens), child: child),
    );
  }
}

class _DragonThemeScope extends InheritedWidget {
  const _DragonThemeScope({required this.tokens, required super.child});

  final DragonTokens tokens;

  @override
  bool updateShouldNotify(_DragonThemeScope oldWidget) =>
      tokens != oldWidget.tokens;
}
