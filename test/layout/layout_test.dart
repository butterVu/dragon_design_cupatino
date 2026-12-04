import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  testWidgets('DragonScaffold shows app bar and body', (tester) async {
    await tester.pumpWidget(
      CupertinoApp(
        builder: (context, child) => DragonTheme(
          data: DragonTokens.light,
          child: child ?? const SizedBox(),
        ),
        home: DragonScaffold(
          appBar: DragonAppBar(
            title: 'Đơn hàng',
            trailing: DragonIconButton(
              icon: CupertinoIcons.add,
              semanticLabel: 'Thêm',
              onPressed: () {},
            ),
          ),
          body: const DragonText('Nội dung'),
        ),
      ),
    );
    expect(find.byType(CupertinoNavigationBar), findsOneWidget);
    expect(find.text('Đơn hàng'), findsOneWidget);
    expect(find.text('Nội dung'), findsOneWidget);
    final scaffold = tester.widget<CupertinoPageScaffold>(
      find.byType(CupertinoPageScaffold),
    );
    expect(scaffold.backgroundColor, DragonTokens.light.background);
  });

  group('DragonCard', () {
    testWidgets('renders child and handles tap', (tester) async {
      var taps = 0;
      await pumpDragon(
        tester,
        DragonCard(onTap: () => taps++, child: const DragonText('Thẻ')),
      );
      await tester.tap(find.text('Thẻ'));
      expect(taps, 1);
    });

    testWidgets('drops shadows in dark mode', (tester) async {
      await pumpDragon(
        tester,
        const DragonCard(child: DragonText('Thẻ')),
        tokens: DragonTokens.dark,
      );
      final box = tester.widget<DecoratedBox>(
        find
            .descendant(
              of: find.byType(DragonCard),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      expect((box.decoration as BoxDecoration).boxShadow, isNull);
    });
  });

  group('DragonListTile', () {
    testWidgets('shows texts, chevron and handles tap', (tester) async {
      var taps = 0;
      await pumpDragon(
        tester,
        DragonListTile(
          title: 'Hồ sơ',
          subtitle: 'Thông tin cá nhân',
          onTap: () => taps++,
        ),
      );
      expect(find.text('Thông tin cá nhân'), findsOneWidget);
      expect(find.byIcon(CupertinoIcons.chevron_forward), findsOneWidget);
      await tester.tap(find.text('Hồ sơ'));
      expect(taps, 1);
      expect(
        tester.getSize(find.byType(DragonListTile)).height,
        greaterThanOrEqualTo(DragonSpacing.minTapTarget),
      );
    });

    testWidgets('disabled tile ignores taps', (tester) async {
      var taps = 0;
      await pumpDragon(
        tester,
        DragonListTile(title: 'Hồ sơ', enabled: false, onTap: () => taps++),
      );
      await tester.tap(find.text('Hồ sơ'));
      expect(taps, 0);
    });
  });
}
