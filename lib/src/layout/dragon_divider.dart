import 'package:flutter/cupertino.dart';

import '../theme/dragon_theme.dart';

/// Thin horizontal line in the border token color.
class DragonDivider extends StatelessWidget {
  const DragonDivider({
    this.thickness = 1,
    this.indent = 0,
    this.endIndent = 0,
    super.key,
  });

  final double thickness;

  /// Space before the line starts.
  final double indent;

  /// Space after the line ends.
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(start: indent, end: endIndent),
      child: SizedBox(
        height: thickness,
        width: double.infinity,
        child: ColoredBox(color: tokens.border.withValues(alpha: 0.6)),
      ),
    );
  }
}
