import 'dart:async';

import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_shadows.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';
import '../tokens/dragon_tokens.dart';

/// Visual intent of a toast.
enum DragonToastType { info, success, warning, error }

/// Short, non-blocking message shown at the bottom of the screen.
///
/// Only one toast is visible at a time; showing a new one replaces the old.
abstract final class DragonToast {
  static OverlayEntry? _entry;
  static Timer? _timer;

  /// Shows [message] for [duration].
  static void show(
    BuildContext context,
    String message, {
    DragonToastType type = DragonToastType.info,
    Duration duration = const Duration(seconds: 2),
  }) {
    dismiss();
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    final tokens = DragonTheme.of(context);
    final entry = OverlayEntry(
      builder: (_) =>
          _DragonToastView(message: message, type: type, tokens: tokens),
    );
    overlay.insert(entry);
    _entry = entry;
    _timer = Timer(duration, dismiss);
  }

  /// Removes the current toast, if any.
  static void dismiss() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}

class _DragonToastView extends StatelessWidget {
  const _DragonToastView({
    required this.message,
    required this.type,
    required this.tokens,
  });

  final String message;
  final DragonToastType type;
  final DragonTokens tokens;

  @override
  Widget build(BuildContext context) {
    final (background, icon) = switch (type) {
      DragonToastType.info => (tokens.primary, CupertinoIcons.info_circle),
      DragonToastType.success => (
        tokens.success,
        CupertinoIcons.check_mark_circled,
      ),
      DragonToastType.warning => (
        tokens.warning,
        CupertinoIcons.exclamationmark_triangle,
      ),
      DragonToastType.error => (tokens.error, CupertinoIcons.xmark_circle),
    };
    return Positioned(
      left: DragonSpacing.md,
      right: DragonSpacing.md,
      bottom: 0,
      child: SafeArea(
        minimum: const EdgeInsets.only(bottom: DragonSpacing.lg),
        child: Semantics(
          liveRegion: true,
          container: true,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: background,
              borderRadius: DragonRadius.borderMd,
              boxShadow: tokens.isDark ? null : DragonShadows.md,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DragonSpacing.md,
                vertical: DragonSpacing.sm + DragonSpacing.xs,
              ),
              child: Row(
                children: [
                  Icon(icon, size: tokens.iconSize, color: tokens.onPrimary),
                  const SizedBox(width: DragonSpacing.sm),
                  Expanded(
                    child: Text(
                      message,
                      style: tokens
                          .style(DragonTextStyles.body)
                          .copyWith(
                            color: tokens.onPrimary,
                            decoration: TextDecoration.none,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
