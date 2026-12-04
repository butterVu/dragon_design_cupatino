import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  group('DragonTextField', () {
    testWidgets('shows label, error and reports changes', (tester) async {
      String? changed;
      await pumpDragon(
        tester,
        DragonTextField(
          label: 'Email',
          placeholder: 'you@example.com',
          errorText: 'Email không hợp lệ',
          onChanged: (v) => changed = v,
        ),
      );
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Email không hợp lệ'), findsOneWidget);
      await tester.enterText(find.byType(CupertinoTextField), 'a@b.c');
      expect(changed, 'a@b.c');
    });

    testWidgets('disabled field is not editable', (tester) async {
      await pumpDragon(tester, const DragonTextField(enabled: false));
      final field = tester.widget<CupertinoTextField>(
        find.byType(CupertinoTextField),
      );
      expect(field.enabled, isFalse);
    });

    testWidgets('is at least 44pt tall', (tester) async {
      await pumpDragon(tester, const DragonTextField());
      expect(
        tester.getSize(find.byType(CupertinoTextField)).height,
        greaterThanOrEqualTo(DragonSpacing.minTapTarget),
      );
    });
  });

  group('DragonSearchBar', () {
    testWidgets('reports changes', (tester) async {
      String? query;
      await pumpDragon(tester, DragonSearchBar(onChanged: (v) => query = v));
      await tester.enterText(find.byType(CupertinoSearchTextField), 'abc');
      expect(query, 'abc');
      expect(find.text('Tìm kiếm'), findsOneWidget);
    });
  });

  group('DragonDropdown', () {
    const items = [
      DragonDropdownItem(value: 1, label: 'Một'),
      DragonDropdownItem(value: 2, label: 'Hai'),
    ];

    testWidgets('opens sheet and returns selected value', (tester) async {
      int? picked;
      await pumpDragon(
        tester,
        DragonDropdown<int>(
          label: 'Số',
          items: items,
          onChanged: (v) => picked = v,
        ),
      );
      expect(find.text('Chọn'), findsOneWidget);
      await tester.tap(find.text('Chọn'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hai'));
      await tester.pumpAndSettle();
      expect(picked, 2);
    });

    testWidgets('shows selected label and ignores taps when disabled', (
      tester,
    ) async {
      await pumpDragon(
        tester,
        const DragonDropdown<int>(items: items, value: 1, onChanged: null),
      );
      expect(find.text('Một'), findsOneWidget);
      await tester.tap(find.text('Một'));
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoActionSheet), findsNothing);
    });
  });
}
