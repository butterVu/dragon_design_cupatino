import 'package:flutter/widgets.dart';

import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// [Text] that resolves its style against the current `DragonTokens`.
///
/// Colors from `DragonColors` map to the app's tokens, so
/// `DragonText('Hi', style: DragonTextStyles.semibold16)` follows the app
/// theme and light/dark mode automatically.
class DragonText extends StatelessWidget {
  const DragonText(
    this.data, {
    this.style = DragonTextStyles.body,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.semanticsLabel,
    super.key,
  });

  final String data;
  final TextStyle style;

  /// Overrides the style color.
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final custom = color;
    final resolved = tokens.style(
      custom == null ? style : style.copyWith(color: custom),
    );
    return Text(
      data,
      style: resolved,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      semanticsLabel: semanticsLabel,
    );
  }
}
