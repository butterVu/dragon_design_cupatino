import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  group('DragonBadge', () {
    testWidgets('renders label and tone color', (tester) async {
      await pumpDragon(
        tester,
        const DragonBadge(label: 'Đã giao', tone: DragonBadgeTone.success),
      );
      final text = tester.widget<Text>(find.text('Đã giao'));
      expect(text.style?.color, DragonTokens.light.success);
      expect(find.bySemanticsLabel('Đã giao'), findsOneWidget);
    });

    testWidgets('tone follows app tokens', (tester) async {
      const brand = Color(0xFF112233);
      await pumpDragon(
        tester,
        const DragonBadge(label: 'Mới', tone: DragonBadgeTone.info),
        tokens: DragonTokens.light.copyWith(primary: brand),
      );
      expect(tester.widget<Text>(find.text('Mới')).style?.color, brand);
    });

    testWidgets('shows optional icon', (tester) async {
      await pumpDragon(
        tester,
        const DragonBadge(label: 'OK', icon: CupertinoIcons.check_mark),
      );
      expect(find.byIcon(CupertinoIcons.check_mark), findsOneWidget);
    });
  });

  group('DragonSegmentedTabs', () {
    testWidgets('shows tabs, count badge and reports changes', (tester) async {
      var selected = 0;
      await pumpDragon(
        tester,
        StatefulBuilder(
          builder: (context, setState) => DragonSegmentedTabs(
            tabs: const [
              DragonSegmentedTab(label: 'Đơn mới', badgeCount: 120),
              DragonSegmentedTab(label: 'Đã xử lý'),
            ],
            selectedIndex: selected,
            onChanged: (value) => setState(() => selected = value),
          ),
        ),
      );
      expect(find.text('Đơn mới'), findsOneWidget);
      expect(find.text('99+'), findsOneWidget);

      await tester.tap(find.text('Đã xử lý'));
      await tester.pumpAndSettle();
      expect(selected, 1);
    });

    testWidgets('fills the width by default, with centered equal tabs', (
      tester,
    ) async {
      await pumpDragon(
        tester,
        Align(
          alignment: Alignment.topCenter,
          child: DragonSegmentedTabs(
            tabs: const [
              DragonSegmentedTab(label: 'Đơn mới', badgeCount: 3),
              DragonSegmentedTab(label: 'Đã xử lý'),
            ],
            selectedIndex: 0,
            onChanged: (_) {},
          ),
        ),
      );
      final control = tester.getRect(find.byType(DragonSegmentedTabs));
      final screen = tester.getRect(find.byType(CupertinoApp));
      // pumpDragon pads the child by DragonSpacing.md on both sides.
      expect(control.width, screen.width - 2 * DragonSpacing.md);

      // Each label sits in the middle of its own half.
      final first = tester.getCenter(find.text('Đơn mới'));
      final second = tester.getCenter(find.text('Đã xử lý'));
      expect((second.dx - first.dx).abs(), greaterThan(control.width / 4));
      expect(second.dx, closeTo(control.left + control.width * 0.75, 40));
    });

    testWidgets('expand: false keeps it as wide as the labels', (tester) async {
      await pumpDragon(
        tester,
        DragonSegmentedTabs(
          expand: false,
          tabs: const [
            DragonSegmentedTab(label: 'A'),
            DragonSegmentedTab(label: 'B'),
          ],
          selectedIndex: 0,
          onChanged: (_) {},
        ),
      );
      final control = tester.getRect(find.byType(DragonSegmentedTabs));
      final screen = tester.getRect(find.byType(CupertinoApp));
      expect(control.width, lessThan(screen.width / 2));
    });

    testWidgets('hides badge when the count is 0', (tester) async {
      await pumpDragon(
        tester,
        DragonSegmentedTabs(
          tabs: const [
            DragonSegmentedTab(label: 'A', badgeCount: 0),
            DragonSegmentedTab(label: 'B'),
          ],
          selectedIndex: 0,
          onChanged: (_) {},
        ),
      );
      expect(find.text('0'), findsNothing);
    });

    testWidgets('is at least 44pt tall and survives large text', (
      tester,
    ) async {
      await pumpDragon(
        tester,
        DragonSegmentedTabs(
          tabs: const [
            DragonSegmentedTab(label: 'Đơn mới', badgeCount: 7),
            DragonSegmentedTab(label: 'Đã xử lý'),
          ],
          selectedIndex: 0,
          onChanged: (_) {},
        ),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byType(DragonSegmentedTabs)).height,
        greaterThanOrEqualTo(DragonSpacing.minTapTarget),
      );
    });
  });

  group('DragonBottomSheet', () {
    testWidgets('shows title and content, returns the popped value', (
      tester,
    ) async {
      String? result;
      await pumpDragon(
        tester,
        Builder(
          builder: (context) => DragonTextButton(
            label: 'Mở',
            onPressed: () async {
              result = await DragonBottomSheet.show<String>(
                context,
                title: 'Lý do',
                builder: (sheetContext) => DragonPrimaryButton(
                  label: 'Gửi',
                  onPressed: () => Navigator.of(sheetContext).pop('ok'),
                ),
              );
            },
          ),
        ),
      );
      await tester.tap(find.text('Mở'));
      await tester.pumpAndSettle();
      expect(find.text('Lý do'), findsOneWidget);

      await tester.tap(find.text('Gửi'));
      await tester.pumpAndSettle();
      expect(result, 'ok');
      expect(find.text('Lý do'), findsNothing);
    });

    testWidgets('rises above the keyboard', (tester) async {
      await pumpDragon(
        tester,
        Builder(
          builder: (context) => DragonTextButton(
            label: 'Mở',
            onPressed: () => DragonBottomSheet.show<void>(
              context,
              builder: (_) => const DragonTextField(placeholder: 'Lý do'),
            ),
          ),
        ),
      );
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.resetViewInsets);
      await tester.tap(find.text('Mở'));
      await tester.pumpAndSettle();

      final field = tester.getRect(find.byType(CupertinoTextField));
      final screenHeight =
          tester.view.physicalSize.height / tester.view.devicePixelRatio;
      expect(
        field.bottom,
        lessThanOrEqualTo(screenHeight - 300 / tester.view.devicePixelRatio),
      );
    });
  });

  group('DragonDivider and DragonInfoRow', () {
    testWidgets('divider draws a line of the given thickness', (tester) async {
      await pumpDragon(tester, const DragonDivider(thickness: 2));
      expect(tester.getSize(find.byType(DragonDivider)).height, 2);
    });

    testWidgets('info row shows label, value and a combined semantics label', (
      tester,
    ) async {
      await pumpDragon(
        tester,
        const DragonInfoRow(label: 'Tổng', value: '120.000 ₫', emphasize: true),
      );
      expect(find.text('Tổng'), findsOneWidget);
      expect(find.text('120.000 ₫'), findsOneWidget);
      expect(find.bySemanticsLabel('Tổng: 120.000 ₫'), findsOneWidget);
    });

    testWidgets('info row wraps long text at large sizes', (tester) async {
      await pumpDragon(
        tester,
        const DragonInfoRow(
          label: 'Địa chỉ giao hàng của khách',
          value:
              '123 Đường Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',
        ),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('DragonBottomNavBar', () {
    const items = [
      DragonBottomNavItem(
        icon: CupertinoIcons.list_bullet,
        label: 'Đơn hàng',
        badgeCount: 3,
      ),
      DragonBottomNavItem(icon: CupertinoIcons.person, label: 'Hồ sơ'),
    ];

    testWidgets('reports taps, shows badge, uses selected color', (
      tester,
    ) async {
      var tapped = -1;
      await pumpDragon(
        tester,
        DragonBottomNavBar(
          items: items,
          currentIndex: 0,
          onTap: (index) => tapped = index,
        ),
      );
      expect(find.text('3'), findsOneWidget);

      final selectedText = tester.widget<Text>(find.text('Đơn hàng'));
      final otherText = tester.widget<Text>(find.text('Hồ sơ'));
      expect(selectedText.style?.color, DragonTokens.light.primary);
      expect(otherText.style?.color, DragonTokens.light.textSecondary);

      await tester.tap(find.text('Hồ sơ'));
      expect(tapped, 1);
    });

    testWidgets(
      'each item is at least 49pt tall; large text does not overflow',
      (tester) async {
        await pumpDragon(
          tester,
          DragonBottomNavBar(items: items, currentIndex: 1, onTap: (_) {}),
          textScale: 2,
        );
        expect(tester.takeException(), isNull);
        expect(
          tester.getSize(find.byType(DragonBottomNavBar)).height,
          greaterThanOrEqualTo(49),
        );
      },
    );

    testWidgets('exposes selected state to accessibility', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpDragon(
        tester,
        DragonBottomNavBar(items: items, currentIndex: 0, onTap: (_) {}),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Đơn hàng, 3')),
        matchesSemantics(
          label: 'Đơn hàng, 3',
          isButton: true,
          isSelected: true,
          hasSelectedState: true,
          hasTapAction: true,
          hasEnabledState: false,
        ),
      );
      handle.dispose();
    });
  });

  testWidgets('DragonTextField maxLength limits input', (tester) async {
    await pumpDragon(tester, const DragonTextField(maxLength: 5));
    await tester.enterText(find.byType(CupertinoTextField), '1234567890');
    expect(find.text('12345'), findsOneWidget);
  });
}
