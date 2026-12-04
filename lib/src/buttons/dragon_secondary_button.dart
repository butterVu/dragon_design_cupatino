import 'package:flutter/cupertino.dart';

import 'dragon_button_base.dart';

/// Outlined button for secondary actions.
class DragonSecondaryButton extends StatelessWidget {
  const DragonSecondaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.expand = true,
    this.isDestructive = false,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  /// Whether the button fills the available width.
  final bool expand;

  /// Uses the error color (reject, delete...).
  final bool isDestructive;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => DragonButtonBase(
    label: label,
    variant: DragonButtonVariant.secondary,
    onPressed: onPressed,
    isLoading: isLoading,
    icon: icon,
    expand: expand,
    isDestructive: isDestructive,
    semanticLabel: semanticLabel,
  );
}
