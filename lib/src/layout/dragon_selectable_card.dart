import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_theme.dart';

/// A card to pick one among several (radio behavior): a primary border and a
/// filled check mark show the selected one.
///
/// Controlled: keep the selection in your state and update it in [onTap].
class DragonSelectableCard extends StatelessWidget {
  const DragonSelectableCard({
    required this.selected,
    required this.onTap,
    required this.child,
    this.padding = const EdgeInsets.all(DragonSpacing.md),
    this.semanticLabel,
    super.key,
  });

  final bool selected;
  final VoidCallback? onTap;
  final Widget child;
  final EdgeInsetsGeometry padding;

  /// Read by screen readers instead of the card's content.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final accent = selected ? tokens.primary : tokens.border;
    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: onTap != null,
      label: semanticLabel,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: DragonRadius.borderLg,
            border: Border.all(color: accent, width: selected ? 2 : 1),
          ),
          child: Padding(
            padding: padding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: child),
                const SizedBox(width: DragonSpacing.sm),
                Icon(
                  selected
                      ? CupertinoIcons.checkmark_circle_fill
                      : CupertinoIcons.circle,
                  size: tokens.iconSize,
                  color: accent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
