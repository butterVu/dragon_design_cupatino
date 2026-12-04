import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// iOS-style search field built on [CupertinoSearchTextField].
class DragonSearchBar extends StatelessWidget {
  const DragonSearchBar({
    this.controller,
    this.focusNode,
    this.placeholder = 'Tìm kiếm',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
    this.enabled = true,
    this.semanticLabel,
    super.key,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Called after the clear (x) button empties the field.
  final VoidCallback? onClear;
  final bool autofocus;
  final bool enabled;

  /// Defaults to [placeholder].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final style = tokens.style(DragonTextStyles.regular16);
    final clear = onClear;
    return Semantics(
      label: semanticLabel ?? placeholder,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: DragonSpacing.minTapTarget,
        ),
        child: CupertinoSearchTextField(
          controller: controller,
          focusNode: focusNode,
          placeholder: placeholder,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          onSuffixTap: clear == null
              ? null
              : () {
                  controller?.clear();
                  onChanged?.call('');
                  clear();
                },
          autofocus: autofocus,
          enabled: enabled,
          style: style,
          placeholderStyle: style.copyWith(color: tokens.textSecondary),
          itemColor: tokens.textSecondary,
          borderRadius: DragonRadius.borderMd,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: DragonSpacing.sm,
            vertical: DragonSpacing.sm + DragonSpacing.xs,
          ),
        ),
      ),
    );
  }
}
