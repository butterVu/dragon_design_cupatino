import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_shadows.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_theme.dart';

/// Rounded surface container. Becomes tappable when [onTap] is set.
///
/// Shadows are dropped in dark mode, where they are not visible.
class DragonCard extends StatelessWidget {
  const DragonCard({
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(DragonSpacing.md),
    this.color,
    this.borderRadius = DragonRadius.borderLg,
    this.shadows = DragonShadows.sm,
    this.showBorder = false,
    this.semanticLabel,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  /// Defaults to the surface token.
  final Color? color;
  final BorderRadius borderRadius;
  final List<BoxShadow> shadows;
  final bool showBorder;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final tap = onTap;
    Widget card = DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.resolve(color ?? tokens.surface),
        borderRadius: borderRadius,
        boxShadow: tokens.isDark ? null : shadows,
        border: showBorder ? Border.all(color: tokens.border) : null,
      ),
      child: Padding(padding: padding, child: child),
    );
    if (tap != null) {
      card = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tap,
        child: card,
      );
    }
    return Semantics(
      container: true,
      button: tap != null,
      label: semanticLabel,
      child: card,
    );
  }
}
