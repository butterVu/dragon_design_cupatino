import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Shows a themed bottom sheet.
///
/// The sheet moves above the keyboard and scrolls when its content is taller
/// than 90% of the screen. Close it with `Navigator.of(sheetContext).pop(value)`
/// using the context given to [builder]; the future resolves to that value, or
/// `null` when dismissed.
abstract final class DragonBottomSheet {
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    String? title,
    bool isDismissible = true,
  }) {
    return showCupertinoModalPopup<T>(
      context: context,
      barrierDismissible: isDismissible,
      builder: (sheetContext) =>
          _SheetFrame(title: title, child: builder(sheetContext)),
    );
  }
}

class _SheetFrame extends StatelessWidget {
  const _SheetFrame({required this.child, this.title});

  final Widget child;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final media = MediaQuery.of(context);
    final heading = title;
    return Padding(
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: media.size.height * 0.9),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(DragonRadius.xl),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                DragonSpacing.md,
                DragonSpacing.sm,
                DragonSpacing.md,
                DragonSpacing.md,
              ),
              child: DefaultTextStyle(
                style: tokens.style(DragonTextStyles.body),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: SizedBox(
                        width: 36,
                        height: 4,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: tokens.border,
                            borderRadius: DragonRadius.borderFull,
                          ),
                        ),
                      ),
                    ),
                    if (heading != null) ...[
                      const SizedBox(height: DragonSpacing.md),
                      Text(
                        heading,
                        textAlign: TextAlign.center,
                        style: tokens.style(DragonTextStyles.semibold18),
                      ),
                    ],
                    const SizedBox(height: DragonSpacing.md),
                    child,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
