import 'package:flutter/cupertino.dart';

import '../theme/dragon_theme.dart';

/// [Icon] whose size and color come from `DragonTokens`.
///
/// Intended for [CupertinoIcons], e.g. `DragonIcon(CupertinoIcons.bell)`.
class DragonIcon extends StatelessWidget {
  const DragonIcon(
    this.icon, {
    this.size,
    this.color,
    this.semanticLabel,
    super.key,
  });

  final IconData icon;

  /// Defaults to `DragonTokens.iconSize`.
  final double? size;

  /// Defaults to the text token.
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    return Icon(
      icon,
      size: size ?? tokens.iconSize,
      color: tokens.resolve(color ?? tokens.text),
      semanticLabel: semanticLabel,
    );
  }
}
