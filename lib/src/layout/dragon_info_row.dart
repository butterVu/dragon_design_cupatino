import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// A "label ... value" row, e.g. `Tổng tiền   120.000 ₫`.
///
/// Both texts wrap, so the row stays readable at large text sizes.
class DragonInfoRow extends StatelessWidget {
  const DragonInfoRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.emphasize = false,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final String value;

  /// Defaults to the text token.
  final Color? valueColor;

  /// Bigger, bolder text for totals.
  final bool emphasize;

  /// Defaults to "[label]: [value]".
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    return Semantics(
      label: semanticLabel ?? '$label: $value',
      container: true,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: DragonSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Text(
                label,
                style: tokens
                    .style(DragonTextStyles.regular14)
                    .copyWith(color: tokens.textSecondary),
              ),
            ),
            const SizedBox(width: DragonSpacing.md),
            Expanded(
              flex: 3,
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: tokens
                    .style(
                      emphasize
                          ? DragonTextStyles.semibold16
                          : DragonTextStyles.medium14,
                    )
                    .copyWith(color: tokens.resolve(valueColor ?? tokens.text)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
