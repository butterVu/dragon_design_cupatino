import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  testWidgets('DragonLoading shows indicator and message', (tester) async {
    await pumpDragon(tester, const DragonLoading(message: 'Đang tải dữ liệu'));
    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
    expect(find.text('Đang tải dữ liệu'), findsOneWidget);
  });

  testWidgets('DragonEmptyState shows action when provided', (tester) async {
    var taps = 0;
    await pumpDragon(
      tester,
      DragonEmptyState(
        title: 'Chưa có đơn',
        message: 'Đơn mới sẽ hiện ở đây',
        actionLabel: 'Tạo đơn',
        onAction: () => taps++,
      ),
    );
    expect(find.text('Chưa có đơn'), findsOneWidget);
    await tester.tap(find.text('Tạo đơn'));
    expect(taps, 1);
  });

  testWidgets('DragonErrorState calls onRetry', (tester) async {
    var retries = 0;
    await pumpDragon(tester, DragonErrorState(onRetry: () => retries++));
    expect(find.text('Đã có lỗi xảy ra'), findsOneWidget);
    await tester.tap(find.text('Thử lại'));
    expect(retries, 1);
  });

  testWidgets('DragonErrorState hides retry without callback', (tester) async {
    await pumpDragon(tester, const DragonErrorState());
    expect(find.text('Thử lại'), findsNothing);
  });

  group('DragonDialog', () {
    Future<void> pumpTrigger(
      WidgetTester tester,
      Future<void> Function(BuildContext) onTap,
    ) => pumpDragon(
      tester,
      Builder(
        builder: (context) =>
            DragonTextButton(label: 'Mở', onPressed: () => onTap(context)),
      ),
    );

    testWidgets('confirm returns true on confirm', (tester) async {
      bool? result;
      await pumpTrigger(tester, (context) async {
        result = await DragonDialog.confirm(context, title: 'Xoá đơn?');
      });
      await tester.tap(find.text('Mở'));
      await tester.pumpAndSettle();
      expect(find.text('Xoá đơn?'), findsOneWidget);
      await tester.tap(find.text('Đồng ý'));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });

    testWidgets('confirm returns false on cancel', (tester) async {
      bool? result;
      await pumpTrigger(tester, (context) async {
        result = await DragonDialog.confirm(context, title: 'Xoá đơn?');
      });
      await tester.tap(find.text('Mở'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Huỷ'));
      await tester.pumpAndSettle();
      expect(result, isFalse);
    });

    testWidgets('alert closes on OK', (tester) async {
      await pumpTrigger(
        tester,
        (context) => DragonDialog.alert(context, title: 'Đã lưu'),
      );
      await tester.tap(find.text('Mở'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('Đã lưu'), findsNothing);
    });
  });

  group('DragonToast', () {
    tearDown(DragonToast.dismiss);

    testWidgets('shows message then hides after duration', (tester) async {
      await pumpDragon(
        tester,
        Builder(
          builder: (context) => DragonTextButton(
            label: 'Báo',
            onPressed: () => DragonToast.show(
              context,
              'Đã lưu thành công',
              type: DragonToastType.success,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Báo'));
      await tester.pump();
      expect(find.text('Đã lưu thành công'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('Đã lưu thành công'), findsNothing);
    });
  });
}
