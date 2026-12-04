import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Visual style of a Dragon button.
enum DragonButtonVariant { primary, secondary, text }

/// Shared implementation for all labeled Dragon buttons.
///
/// While [isLoading] is true the button shows a spinner, keeps its size and
/// ignores taps. A null [onPressed] renders the disabled state.
class DragonButtonBase extends StatelessWidget {
  const DragonButtonBase({
    required this.label,
    required this.variant,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.expand = false,
    this.isDestructive = false,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final DragonButtonVariant variant;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool expand;

  /// Uses the error color instead of the primary one (reject, delete...).
  final bool isDestructive;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final isDisabled = onPressed == null;
    final canTap = !isDisabled && !isLoading;

    final accent = isDestructive ? tokens.error : tokens.primary;
    final foreground = switch (variant) {
      _ when isDisabled => tokens.textSecondary,
      DragonButtonVariant.primary => tokens.onPrimary,
      DragonButtonVariant.secondary || DragonButtonVariant.text => accent,
    };
    final background = variant == DragonButtonVariant.primary
        ? (isDisabled ? tokens.border : accent)
        : null;
    final borderColor = variant == DragonButtonVariant.secondary
        ? (isDisabled ? tokens.border : accent)
        : null;

    final iconData = icon;
    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (iconData != null) ...[
          Icon(iconData, size: tokens.iconSizeSmall, color: foreground),
          const SizedBox(width: DragonSpacing.sm),
        ],
        Flexible(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: tokens
                .style(DragonTextStyles.button)
                .copyWith(color: foreground),
          ),
        ),
      ],
    );

    if (isLoading) {
      content = Stack(
        alignment: Alignment.center,
        children: [
          Visibility(
            visible: false,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: content,
          ),
          CupertinoActivityIndicator(color: foreground),
        ],
      );
    }

    Widget button = CupertinoButton(
      onPressed: canTap ? onPressed : null,
      color: background,
      disabledColor: background ?? const Color(0x00000000),
      borderRadius: DragonRadius.borderMd,
      minimumSize: const Size.square(DragonSpacing.minTapTarget),
      padding: const EdgeInsets.symmetric(
        horizontal: DragonSpacing.md,
        vertical: DragonSpacing.sm + DragonSpacing.xs,
      ),
      child: content,
    );

    if (borderColor != null) {
      button = DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: DragonRadius.borderMd,
        ),
        child: button,
      );
    }

    if (expand) {
      button = SizedBox(width: double.infinity, child: button);
    }

    return Semantics(
      label: semanticLabel,
      button: true,
      enabled: canTap,
      child: button,
    );
  }
}
