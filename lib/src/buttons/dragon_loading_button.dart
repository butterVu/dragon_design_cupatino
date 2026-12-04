import 'package:flutter/cupertino.dart';

import 'dragon_button_base.dart';

/// Button that runs an async [onPressed] and shows a spinner until the
/// returned future completes. Taps during that time are ignored.
///
/// Set [isLoading] to also drive the loading state from outside.
class DragonLoadingButton extends StatefulWidget {
  const DragonLoadingButton({
    required this.label,
    required this.onPressed,
    this.variant = DragonButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.expand = true,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final Future<void> Function()? onPressed;
  final DragonButtonVariant variant;
  final bool isLoading;
  final IconData? icon;
  final bool expand;
  final String? semanticLabel;

  @override
  State<DragonLoadingButton> createState() => _DragonLoadingButtonState();
}

class _DragonLoadingButtonState extends State<DragonLoadingButton> {
  bool _busy = false;

  Future<void> _handlePressed() async {
    final action = widget.onPressed;
    if (_busy || action == null) return;
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => DragonButtonBase(
    label: widget.label,
    variant: widget.variant,
    onPressed: widget.onPressed == null ? null : _handlePressed,
    isLoading: _busy || widget.isLoading,
    icon: widget.icon,
    expand: widget.expand,
    semanticLabel: widget.semanticLabel,
  );
}
