import 'dart:async';

import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

typedef _ButtonBuilder =
    Widget Function({VoidCallback? onPressed, bool isLoading});

void main() {
  final labeled = <String, _ButtonBuilder>{
    'DragonPrimaryButton': ({onPressed, isLoading = false}) =>
        DragonPrimaryButton(
          label: 'Lưu',
          onPressed: onPressed,
          isLoading: isLoading,
        ),
    'DragonSecondaryButton': ({onPressed, isLoading = false}) =>
        DragonSecondaryButton(
          label: 'Lưu',
          onPressed: onPressed,
          isLoading: isLoading,
        ),
    'DragonTextButton': ({onPressed, isLoading = false}) => DragonTextButton(
      label: 'Lưu',
      onPressed: onPressed,
      isLoading: isLoading,
    ),
  };

  for (final MapEntry(key: name, value: build) in labeled.entries) {
    group(name, () {
      testWidgets('renders label and calls onPressed', (tester) async {
        var taps = 0;
        await pumpDragon(tester, build(onPressed: () => taps++));
        expect(find.text('Lưu'), findsOneWidget);
        await tester.tap(find.text('Lưu'));
        expect(taps, 1);
      });

      testWidgets('disabled when onPressed is null', (tester) async {
        await pumpDragon(tester, build());
        final button = tester.widget<CupertinoButton>(
          find.byType(CupertinoButton),
        );
        expect(button.onPressed, isNull);
      });

      testWidgets('loading shows spinner and blocks taps', (tester) async {
        var taps = 0;
        await pumpDragon(
          tester,
          build(onPressed: () => taps++, isLoading: true),
        );
        expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
        await tester.tap(find.byType(CupertinoButton), warnIfMissed: false);
        expect(taps, 0);
      });

      testWidgets('touch target is at least 44x44', (tester) async {
        await pumpDragon(tester, build(onPressed: () {}));
        final size = tester.getSize(find.byType(CupertinoButton));
        expect(size.width, greaterThanOrEqualTo(DragonSpacing.minTapTarget));
        expect(size.height, greaterThanOrEqualTo(DragonSpacing.minTapTarget));
      });
    });
  }

  testWidgets('primary button handles large text without overflow', (
    tester,
  ) async {
    await pumpDragon(
      tester,
      DragonPrimaryButton(label: 'Xác nhận thanh toán', onPressed: () {}),
      textScale: 2.5,
    );
    expect(tester.takeException(), isNull);
  });

  group('DragonIconButton', () {
    testWidgets('calls onPressed and exposes semantic label', (tester) async {
      var taps = 0;
      await pumpDragon(
        tester,
        DragonIconButton(
          icon: CupertinoIcons.add,
          semanticLabel: 'Thêm',
          onPressed: () => taps++,
        ),
      );
      await tester.tap(find.byType(DragonIconButton));
      expect(taps, 1);
      expect(find.bySemanticsLabel('Thêm'), findsOneWidget);
      final size = tester.getSize(find.byType(CupertinoButton));
      expect(size.width, greaterThanOrEqualTo(DragonSpacing.minTapTarget));
    });

    testWidgets('uses secondary color when disabled', (tester) async {
      await pumpDragon(
        tester,
        const DragonIconButton(
          icon: CupertinoIcons.add,
          semanticLabel: 'Thêm',
          onPressed: null,
        ),
      );
      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.color, DragonTokens.light.textSecondary);
    });
  });

  group('DragonLoadingButton', () {
    testWidgets('shows spinner while running and ignores second tap', (
      tester,
    ) async {
      var calls = 0;
      final completer = Completer<void>();
      await pumpDragon(
        tester,
        DragonLoadingButton(
          label: 'Gửi',
          onPressed: () {
            calls++;
            return completer.future;
          },
        ),
      );

      await tester.tap(find.text('Gửi'));
      await tester.pump();
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

      await tester.tap(find.byType(CupertinoButton), warnIfMissed: false);
      await tester.pump();
      expect(calls, 1);

      completer.complete();
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoActivityIndicator), findsNothing);
    });

    testWidgets('disabled when onPressed is null', (tester) async {
      await pumpDragon(
        tester,
        const DragonLoadingButton(label: 'Gửi', onPressed: null),
      );
      final button = tester.widget<CupertinoButton>(
        find.byType(CupertinoButton),
      );
      expect(button.onPressed, isNull);
    });
  });
}
