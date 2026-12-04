import 'package:dragon_cupertino_design_example/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final (label, choice, scale) in [
    ('light 1x', 'Sáng', '1.5x'),
    ('dark 2x', 'Tối', '2x'),
  ]) {
    testWidgets('gallery renders without errors: $label', (tester) async {
      await tester.pumpWidget(const GalleryApp());
      await tester.tap(find.text(choice));
      await tester.tap(find.text(scale));
      await tester.pump(const Duration(milliseconds: 500));

      final list = find.byType(Scrollable).first;
      for (var i = 0; i < 30; i++) {
        await tester.drag(list, const Offset(0, -400));
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(tester.takeException(), isNull);
      expect(find.byType(CupertinoApp), findsOneWidget);
    });
  }
}
