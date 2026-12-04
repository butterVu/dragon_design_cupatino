import 'package:flutter/cupertino.dart';

import '../theme/dragon_theme.dart';

/// Page scaffold built on [CupertinoPageScaffold].
class DragonScaffold extends StatelessWidget {
  const DragonScaffold({
    required this.body,
    this.appBar,
    this.backgroundColor,
    this.padding,
    this.safeArea = true,
    this.resizeToAvoidBottomInset = true,
    super.key,
  });

  final Widget body;

  /// Usually a [DragonAppBar].
  final ObstructingPreferredSizeWidget? appBar;

  /// Defaults to the background token.
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  /// Wraps [body] in a [SafeArea].
  final bool safeArea;
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final bodyPadding = padding;
    Widget content = body;
    if (bodyPadding != null) {
      content = Padding(padding: bodyPadding, child: content);
    }
    if (safeArea) content = SafeArea(child: content);
    return CupertinoPageScaffold(
      navigationBar: appBar,
      backgroundColor: tokens.resolve(backgroundColor ?? tokens.background),
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      child: content,
    );
  }
}
