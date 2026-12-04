import 'package:flutter/cupertino.dart';

import '../theme/dragon_radius.dart';
import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// One tab of [DragonSegmentedTabs].
class DragonSegmentedTab {
  const DragonSegmentedTab({required this.label, this.badgeCount});

  final String label;

  /// Shown as a small count pill when greater than 0 (`99+` above 99).
  final int? badgeCount;
}

/// iOS-style segmented control with optional count badges.
///
/// Controlled: keep [selectedIndex] in your state and update it in
/// [onChanged]. The control grows with the system text size.
class DragonSegmentedTabs extends StatelessWidget {
  const DragonSegmentedTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
    this.expand = true,
    this.semanticLabel,
    super.key,
  }) : assert(tabs.length >= 2, 'Provide at least two tabs');

  final List<DragonSegmentedTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  /// Fills the available width, with equally wide tabs. When false the control
  /// is only as wide as its labels.
  final bool expand;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final control = CupertinoSlidingSegmentedControl<int>(
      groupValue: selectedIndex,
      backgroundColor: tokens.border.withValues(alpha: 0.35),
      thumbColor: tokens.surface,
      padding: const EdgeInsets.all(DragonSpacing.xs),
      onValueChanged: (value) {
        if (value != null) onChanged(value);
      },
      children: {
        for (var i = 0; i < tabs.length; i++)
          i: _TabLabel(tab: tabs[i], selected: i == selectedIndex),
      },
    );
    return Semantics(
      label: semanticLabel,
      container: true,
      // A tight width makes the segments share it equally.
      child: expand
          ? SizedBox(width: double.infinity, child: control)
          : control,
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.tab, required this.selected});

  final DragonSegmentedTab tab;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final count = tab.badgeCount;
    final style = tokens
        .style(
          selected ? DragonTextStyles.semibold14 : DragonTextStyles.medium14,
        )
        .copyWith(color: selected ? tokens.text : tokens.textSecondary);
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: DragonSpacing.minTapTarget - 8,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DragonSpacing.sm,
          vertical: DragonSpacing.sm,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                tab.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style,
              ),
            ),
            if (count != null && count > 0) ...[
              const SizedBox(width: DragonSpacing.xs + 2),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: tokens.error,
                  borderRadius: DragonRadius.borderFull,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DragonSpacing.xs + 2,
                    vertical: 1,
                  ),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: tokens
                        .style(DragonTextStyles.semibold12)
                        .copyWith(color: tokens.onPrimary),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
