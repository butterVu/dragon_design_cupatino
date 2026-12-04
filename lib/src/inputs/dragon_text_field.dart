import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// [CupertinoTextField] with an optional label above and error/helper text
/// below. The field grows with the system text size.
class DragonTextField extends StatelessWidget {
  const DragonTextField({
    this.controller,
    this.focusNode,
    this.label,
    this.placeholder,
    this.errorText,
    this.helperText,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.prefix,
    this.suffix,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.semanticLabel,
    super.key,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? placeholder;

  /// When non-null, the border turns red and this message is shown.
  final String? errorText;
  final String? helperText;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? prefix;
  final Widget? suffix;
  final int? maxLines;
  final int? minLines;

  /// Hard limit on the number of characters (no built-in counter; show one
  /// with [helperText] if needed).
  final int? maxLength;

  /// Defaults to [label].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final error = errorText;
    final helper = helperText;
    final labelText = label;
    final prefixWidget = prefix;
    final suffixWidget = suffix;
    final inputStyle = tokens.style(DragonTextStyles.regular16);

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
          label: semanticLabel ?? labelText,
          child: CupertinoTextField(
            controller: controller,
            focusNode: focusNode,
            placeholder: placeholder,
            obscureText: obscureText,
            enabled: enabled,
            readOnly: readOnly,
            autofocus: autofocus,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            maxLines: obscureText ? 1 : maxLines,
            minLines: minLines,
            maxLength: maxLength,
            style: inputStyle.copyWith(
              color: enabled ? tokens.text : tokens.textSecondary,
            ),
            placeholderStyle: inputStyle.copyWith(color: tokens.textSecondary),
            cursorColor: tokens.primary,
            padding: const EdgeInsets.symmetric(
              horizontal: DragonSpacing.md,
              vertical: DragonSpacing.sm + DragonSpacing.xs,
            ),
            prefix: prefixWidget == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(left: DragonSpacing.sm),
                    child: prefixWidget,
                  ),
            suffix: suffixWidget == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(right: DragonSpacing.sm),
                    child: suffixWidget,
                  ),
            decoration: BoxDecoration(
              color: enabled ? tokens.surface : tokens.background,
              border: Border.all(
                color: error != null ? tokens.error : tokens.border,
              ),
              borderRadius: DragonRadius.borderMd,
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: DragonSpacing.xs),
            child: Semantics(
              liveRegion: true,
              child: Text(
                error,
                style: tokens
                    .style(DragonTextStyles.caption)
                    .copyWith(color: tokens.error),
              ),
            ),
          )
        else if (helper != null)
          Padding(
            padding: const EdgeInsets.only(top: DragonSpacing.xs),
            child: Text(
              helper,
              style: tokens
                  .style(DragonTextStyles.caption)
                  .copyWith(color: tokens.textSecondary),
            ),
          ),
      ],
    );
  }
}
