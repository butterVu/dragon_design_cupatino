import 'package:flutter/cupertino.dart';

import '../buttons/dragon_primary_button.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Placeholder for screens with no content, with an optional action.
class DragonEmptyState extends StatelessWidget {
  const DragonEmptyState({
    required this.title,
    this.message,
    this.icon = CupertinoIcons.tray,
    this.iconColor,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? message;
  final IconData icon;

  /// Defaults to the secondary text token.
  final Color? iconColor;

  /// The action button shows only when both [actionLabel] and [onAction]
  /// are set.
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final text = message;
    final label = actionLabel;
    final action = onAction;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(DragonSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: tokens.iconSizeLarge,
              color: tokens.resolve(iconColor ?? tokens.textSecondary),
            ),
            const SizedBox(height: DragonSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: tokens.style(DragonTextStyles.semibold18),
            ),
            if (text != null) ...[
              const SizedBox(height: DragonSpacing.sm),
              Text(
                text,
                textAlign: TextAlign.center,
                style: tokens
                    .style(DragonTextStyles.body)
                    .copyWith(color: tokens.textSecondary),
              ),
            ],
            if (label != null && action != null) ...[
              const SizedBox(height: DragonSpacing.lg),
              DragonPrimaryButton(
                label: label,
                onPressed: action,
                expand: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
