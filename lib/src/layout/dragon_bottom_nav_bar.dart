import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// One destination of [DragonBottomNavBar].
class DragonBottomNavItem {
  const DragonBottomNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.badgeCount,
  });

  final IconData icon;

  /// Icon of the selected item; defaults to [icon].
  final IconData? activeIcon;
  final String label;

  /// Shown as a count pill when greater than 0 (`99+` above 99).
  final int? badgeCount;
}

/// Bottom navigation bar styled by the theme tokens.
///
/// Each item is at least 49pt tall (the iOS tab bar height), covers the bottom
/// safe area and grows with the system text size.
class DragonBottomNavBar extends StatelessWidget {
  const DragonBottomNavBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    super.key,
  }) : assert(items.length >= 2, 'Provide at least two items');

  final List<DragonBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.surface,
        border: Border(top: BorderSide(color: tokens.border, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: _NavItem(
                  item: items[i],
                  selected: i == currentIndex,
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final DragonBottomNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final color = selected ? tokens.primary : tokens.textSecondary;
    final count = item.badgeCount ?? 0;
    return Semantics(
      button: true,
      selected: selected,
      label: count > 0 ? '${item.label}, $count' : item.label,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 49),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: DragonSpacing.xs),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      selected ? item.activeIcon ?? item.icon : item.icon,
                      size: tokens.iconSize,
                      color: color,
                    ),
                    if (count > 0)
                      PositionedDirectional(
                        top: -4,
                        end: -10,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: tokens.error,
                            borderRadius: DragonRadius.borderFull,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            child: Text(
                              count > 99 ? '99+' : '$count',
                              style: tokens
                                  .style(DragonTextStyles.semibold10)
                                  .copyWith(color: tokens.onPrimary),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tokens
                      .style(
                        selected
                            ? DragonTextStyles.semibold10
                            : DragonTextStyles.medium10,
                      )
                      .copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
