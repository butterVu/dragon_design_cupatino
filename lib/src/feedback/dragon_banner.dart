import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Meaning of a [DragonBanner]; picks its color and default icon.
enum DragonBannerTone { info, success, warning, error }

/// A tinted notice block with an icon, an optional title and a message that
/// wraps (also at large text sizes). Use it for warnings next to a form, e.g.
/// "the account holder differs from the driver's name".
class DragonBanner extends StatelessWidget {
  const DragonBanner({
    required this.message,
    this.title,
    this.tone = DragonBannerTone.info,
    this.icon,
    this.semanticLabel,
    super.key,
  });

  final String message;
  final String? title;
  final DragonBannerTone tone;

  /// Defaults to an icon matching [tone].
  final IconData? icon;

  /// Defaults to "[title]. [message]".
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final color = switch (tone) {
      DragonBannerTone.info => tokens.primary,
      DragonBannerTone.success => tokens.success,
      DragonBannerTone.warning => tokens.warning,
      DragonBannerTone.error => tokens.error,
    };
    final iconData =
        icon ??
        switch (tone) {
          DragonBannerTone.info => CupertinoIcons.info_circle,
          DragonBannerTone.success => CupertinoIcons.check_mark_circled,
          DragonBannerTone.warning => CupertinoIcons.exclamationmark_triangle,
          DragonBannerTone.error => CupertinoIcons.exclamationmark_circle,
        };
    final heading = title;

    return Semantics(
      container: true,
      liveRegion: tone == DragonBannerTone.error,
      label:
          semanticLabel ?? (heading == null ? message : '$heading. $message'),
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: DragonRadius.borderMd,
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(DragonSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(iconData, size: tokens.iconSize, color: color),
              const SizedBox(width: DragonSpacing.sm + DragonSpacing.xs),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (heading != null) ...[
                      Text(
                        heading,
                        style: tokens.style(DragonTextStyles.semibold14),
                      ),
                      const SizedBox(height: DragonSpacing.xs),
                    ],
                    Text(message, style: tokens.style(DragonTextStyles.body)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
