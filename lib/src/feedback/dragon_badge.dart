import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Meaning of a [DragonBadge]; picks its color from the theme tokens.
enum DragonBadgeTone { neutral, info, success, warning, error }

/// Small pill-shaped label, e.g. an order status.
///
/// The text uses the tone color on a soft tint of the same color, so it stays
/// readable in light and dark mode.
class DragonBadge extends StatelessWidget {
  const DragonBadge({
    required this.label,
    this.tone = DragonBadgeTone.neutral,
    this.icon,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final DragonBadgeTone tone;

  /// Optional leading icon (a [CupertinoIcons] glyph).
  final IconData? icon;

  /// Defaults to [label].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final color = switch (tone) {
      DragonBadgeTone.neutral => tokens.textSecondary,
      DragonBadgeTone.info => tokens.primary,
      DragonBadgeTone.success => tokens.success,
      DragonBadgeTone.warning => tokens.warning,
      DragonBadgeTone.error => tokens.error,
    };
    final iconData = icon;
    return Semantics(
      label: semanticLabel ?? label,
      container: true,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: const BorderRadius.all(Radius.circular(999)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DragonSpacing.sm + DragonSpacing.xs / 2,
            vertical: DragonSpacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconData != null) ...[
                Icon(iconData, size: 12, color: color),
                const SizedBox(width: DragonSpacing.xs),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tokens
                      .style(DragonTextStyles.semibold12)
                      .copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
