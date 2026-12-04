import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// One option of a [DragonDropdown].
class DragonDropdownItem<T> {
  const DragonDropdownItem({required this.value, required this.label});

  final T value;
  final String label;
}

/// Field that opens a [CupertinoActionSheet] to pick one of [items].
///
/// Set [onChanged] to null to disable it.
class DragonDropdown<T> extends StatelessWidget {
  const DragonDropdown({
    required this.items,
    required this.onChanged,
    this.value,
    this.label,
    this.placeholder = 'Chọn',
    this.errorText,
    this.cancelLabel = 'Huỷ',
    this.semanticLabel,
    super.key,
  });

  final List<DragonDropdownItem<T>> items;
  final ValueChanged<T>? onChanged;
  final T? value;
  final String? label;
  final String placeholder;
  final String? errorText;
  final String cancelLabel;

  /// Defaults to [label].
  final String? semanticLabel;

  DragonDropdownItem<T>? get _selected {
    for (final item in items) {
      if (item.value == value) return item;
    }
    return null;
  }

  Future<void> _open(BuildContext context) async {
    final labelText = label;
    final picked = await showCupertinoModalPopup<DragonDropdownItem<T>>(
      context: context,
      builder: (sheetContext) => CupertinoActionSheet(
        title: labelText == null ? null : Text(labelText),
        actions: [
          for (final item in items)
            CupertinoActionSheetAction(
              isDefaultAction: item.value == value,
              onPressed: () => Navigator.of(sheetContext).pop(item),
              child: Text(item.label),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(sheetContext).pop(),
          child: Text(cancelLabel),
        ),
      ),
    );
    if (picked != null) onChanged?.call(picked.value);
  }

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final enabled = onChanged != null;
    final selected = _selected;
    final labelText = label;
    final error = errorText;
    final valueStyle = tokens
        .style(DragonTextStyles.regular16)
        .copyWith(
          color: selected == null || !enabled
              ? tokens.textSecondary
              : tokens.text,
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (labelText != null)
          Padding(
            padding: const EdgeInsets.only(bottom: DragonSpacing.xs),
            child: Text(
              labelText,
              style: tokens.style(DragonTextStyles.medium14),
            ),
          ),
        Semantics(
          button: true,
          enabled: enabled,
          label: semanticLabel ?? labelText,
          value: selected?.label,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: enabled ? () => _open(context) : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: DragonSpacing.minTapTarget,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: enabled ? tokens.surface : tokens.background,
                  border: Border.all(
                    color: error != null ? tokens.error : tokens.border,
                  ),
                  borderRadius: DragonRadius.borderMd,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DragonSpacing.md,
                    vertical: DragonSpacing.sm + DragonSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          selected?.label ?? placeholder,
                          style: valueStyle,
                        ),
                      ),
                      const SizedBox(width: DragonSpacing.sm),
                      Icon(
                        CupertinoIcons.chevron_down,
                        size: tokens.iconSizeSmall,
                        color: tokens.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: DragonSpacing.xs),
            child: Text(
              error,
              style: tokens
                  .style(DragonTextStyles.caption)
                  .copyWith(color: tokens.error),
            ),
          ),
      ],
    );
  }
}
