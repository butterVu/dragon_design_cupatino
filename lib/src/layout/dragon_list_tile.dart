import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Row with leading widget, title, optional subtitle and trailing widget.
///
/// Height grows with text size; minimum height is 44pt. A chevron is shown
/// by default when [onTap] is set.
class DragonListTile extends StatelessWidget {
  const DragonListTile({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.showChevron,
    this.enabled = true,
    this.padding = const EdgeInsets.symmetric(
      horizontal: DragonSpacing.md,
      vertical: DragonSpacing.sm + DragonSpacing.xs,
    ),
    this.semanticLabel,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Defaults to `onTap != null`.
  final bool? showChevron;
  final bool enabled;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final leadingWidget = leading;
    final trailingWidget = trailing;
    final subtitleText = subtitle;
    final tap = enabled ? onTap : null;
    final chevron = showChevron ?? onTap != null;

    final tile = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: DragonSpacing.minTapTarget),
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            if (leadingWidget != null) ...[
              leadingWidget,
              const SizedBox(width: DragonSpacing.md),
            ],
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: tokens
                        .style(DragonTextStyles.regular16)
                        .copyWith(
                          color: enabled ? tokens.text : tokens.textSecondary,
                        ),
                  ),
                  if (subtitleText != null) ...[
                    const SizedBox(height: DragonSpacing.xs),
                    Text(
                      subtitleText,
                      style: tokens
                          .style(DragonTextStyles.regular14)
                          .copyWith(color: tokens.textSecondary),
                    ),
                  ],
                ],
              ),
            ),
            if (trailingWidget != null) ...[
              const SizedBox(width: DragonSpacing.sm),
              trailingWidget,
            ],
            if (chevron) ...[
              const SizedBox(width: DragonSpacing.sm),
              Icon(
                CupertinoIcons.chevron_forward,
                size: tokens.iconSizeSmall,
                color: tokens.textSecondary,
              ),
            ],
          ],
        ),
      ),
    );

    return Semantics(
      button: onTap != null,
      enabled: enabled,
      label: semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tap,
        child: tile,
      ),
    );
  }
}
