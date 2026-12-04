import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  group('DragonBanner', () {
    testWidgets('shows title and message with a default icon per tone', (
      tester,
    ) async {
      const icons = {
        DragonBannerTone.info: CupertinoIcons.info_circle,
        DragonBannerTone.success: CupertinoIcons.check_mark_circled,
        DragonBannerTone.warning: CupertinoIcons.exclamationmark_triangle,
        DragonBannerTone.error: CupertinoIcons.exclamationmark_circle,
      };
      for (final entry in icons.entries) {
        await pumpDragon(
          tester,
          DragonBanner(
            tone: entry.key,
            title: 'Tiêu đề',
            message: 'Nội dung cảnh báo',
          ),
        );
        expect(find.text('Tiêu đề'), findsOneWidget, reason: '${entry.key}');
        expect(find.text('Nội dung cảnh báo'), findsOneWidget);
        expect(find.byIcon(entry.value), findsOneWidget);
      }
    });

    testWidgets('title is optional and the icon can be replaced', (
      tester,
    ) async {
      await pumpDragon(
        tester,
        const DragonBanner(
          message: 'Chỉ có nội dung',
          icon: CupertinoIcons.bell,
        ),
      );
      expect(find.text('Chỉ có nội dung'), findsOneWidget);
      expect(find.byIcon(CupertinoIcons.bell), findsOneWidget);
    });

    testWidgets('colors follow the app tokens', (tester) async {
      const brandWarning = Color(0xFF665500);
      await pumpDragon(
        tester,
        const DragonBanner(tone: DragonBannerTone.warning, message: 'x'),
        tokens: DragonTokens.light.copyWith(warning: brandWarning),
      );
      expect(tester.widget<Icon>(find.byType(Icon)).color, brandWarning);
    });

    testWidgets('exposes one combined semantics label', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpDragon(
        tester,
        const DragonBanner(title: 'Lưu ý', message: 'Kiểm tra lại'),
      );
      expect(find.bySemanticsLabel('Lưu ý. Kiểm tra lại'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('wraps long text at large sizes without overflow', (
      tester,
    ) async {
      await pumpDragon(
        tester,
        const DragonBanner(
          tone: DragonBannerTone.error,
          title: 'Tên chủ tài khoản khác tên tài xế',
          message:
              'Hãy kiểm tra thật kỹ họ tên người nhận trước khi thực hiện chuyển khoản.',
        ),
        textScale: 2.5,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('DragonSelectableCard', () {
    testWidgets('reports taps and shows the selected state', (tester) async {
      var taps = 0;
      await pumpDragon(
        tester,
        StatefulBuilder(
          builder: (context, setState) => DragonSelectableCard(
            selected: taps.isOdd,
            onTap: () => setState(() => taps++),
            child: const Text('Giao dịch 150.000 ₫'),
          ),
        ),
      );
      expect(find.byIcon(CupertinoIcons.circle), findsOneWidget);

      await tester.tap(find.text('Giao dịch 150.000 ₫'));
      await tester.pump();

      expect(taps, 1);
      expect(find.byIcon(CupertinoIcons.checkmark_circle_fill), findsOneWidget);
    });

    testWidgets('selected card has a primary colored border', (tester) async {
      await pumpDragon(
        tester,
        DragonSelectableCard(
          selected: true,
          onTap: () {},
          child: const Text('A'),
        ),
      );
      final box = tester.widget<DecoratedBox>(
        find
            .descendant(
              of: find.byType(DragonSelectableCard),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      final border = (box.decoration as BoxDecoration).border! as Border;
      expect(border.top.color, DragonTokens.light.primary);
      expect(border.top.width, 2);
    });

    testWidgets('exposes radio semantics', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpDragon(
        tester,
        DragonSelectableCard(
          selected: true,
          semanticLabel: 'Giao dịch 150.000 ₫',
          onTap: () {},
          child: const Text('A'),
        ),
      );
      final node = tester.getSemantics(
        find.bySemanticsLabel('Giao dịch 150.000 ₫'),
      );
      expect(
        node,
        matchesSemantics(
          label: 'Giao dịch 150.000 ₫',
          hasCheckedState: true,
          isChecked: true,
          isInMutuallyExclusiveGroup: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
      handle.dispose();
    });

    testWidgets('survives large text', (tester) async {
      await pumpDragon(
        tester,
        DragonSelectableCard(
          selected: false,
          onTap: () {},
          child: const Text(
            'Nội dung giao dịch ngân hàng rất dài cần xuống dòng',
          ),
        ),
        textScale: 2.5,
      );
      expect(tester.takeException(), isNull);
    });
  });
}
