import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Navigation bar built on [CupertinoNavigationBar], themed by tokens.
///
/// Use [DragonIconButton]s for [leading] and [trailing] actions.
class DragonAppBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const DragonAppBar({
    this.title,
    this.middle,
    this.leading,
    this.trailing,
    this.previousPageTitle,
    this.automaticallyImplyLeading = true,
    this.backgroundColor,
    super.key,
  });

  /// Title text; ignored when [middle] is set.
  final String? title;
  final Widget? middle;
  final Widget? leading;
  final Widget? trailing;
  final String? previousPageTitle;
  final bool automaticallyImplyLeading;

  /// Defaults to the surface token.
  final Color? backgroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(DragonSpacing.minTapTarget);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final tokens = DragonTheme.of(context);
    return tokens.resolve(backgroundColor ?? tokens.surface).a == 1.0;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final titleText = title;
    return CupertinoNavigationBar(
      middle:
          middle ??
          (titleText == null
              ? null
              : Text(
                  titleText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tokens.style(DragonTextStyles.semibold16),
                )),
      leading: leading,
      trailing: trailing,
      previousPageTitle: previousPageTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      backgroundColor: tokens.resolve(backgroundColor ?? tokens.surface),
      border: Border(bottom: BorderSide(color: tokens.border, width: 0)),
    );
  }
}
