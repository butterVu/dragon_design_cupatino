import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';

/// Scrollable list with iOS-style pull-to-refresh.
///
/// [onRefresh] must complete when the refresh is done; the spinner stays
/// until then. The list always scrolls, so pull-to-refresh also works when
/// there are few items.
class DragonRefreshableList extends StatelessWidget {
  const DragonRefreshableList({
    required this.itemCount,
    required this.itemBuilder,
    required this.onRefresh,
    this.separatorBuilder,
    this.padding = const EdgeInsets.all(DragonSpacing.md),
    this.controller,
    super.key,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Future<void> Function() onRefresh;

  /// Builds a widget between items; no separators when null.
  final IndexedWidgetBuilder? separatorBuilder;
  final EdgeInsetsGeometry padding;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final separator = separatorBuilder;
    return CustomScrollView(
      controller: controller,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        CupertinoSliverRefreshControl(onRefresh: onRefresh),
        SliverPadding(
          padding: padding,
          sliver: separator == null
              ? SliverList.builder(
                  itemCount: itemCount,
                  itemBuilder: itemBuilder,
                )
              : SliverList.separated(
                  itemCount: itemCount,
                  itemBuilder: itemBuilder,
                  separatorBuilder: separator,
                ),
        ),
      ],
    );
  }
}
