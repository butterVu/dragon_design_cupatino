import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';
import '../theme/dragon_theme.dart';

/// Icon-only button with a 44x44 touch target.
///
/// [semanticLabel] is required because the button has no visible text.
class DragonIconButton extends StatelessWidget {
  const DragonIconButton({
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.color,
    this.size,
    super.key,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String semanticLabel;

  /// Icon color; defaults to the primary token.
  final Color? color;

  /// Icon size; defaults to `DragonTokens.iconSize`.
  final double? size;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final custom = color;
    final iconColor = onPressed == null
        ? tokens.textSecondary
        : (custom == null ? tokens.primary : tokens.resolve(custom));
    return Semantics(
      label: semanticLabel,
      button: true,
      enabled: onPressed != null,
      child: CupertinoButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        minimumSize: const Size.square(DragonSpacing.minTapTarget),
        child: Icon(icon, size: size ?? tokens.iconSize, color: iconColor),
      ),
    );
  }
}
