import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  testWidgets('destructive primary button uses the error color', (
    tester,
  ) async {
    await pumpDragon(
      tester,
      DragonPrimaryButton(label: 'Xoá', isDestructive: true, onPressed: () {}),
    );
    final button = tester.widget<CupertinoButton>(find.byType(CupertinoButton));
    expect(button.color, DragonTokens.light.error);
  });

  testWidgets('destructive secondary button outlines in the error color', (
    tester,
  ) async {
    await pumpDragon(
      tester,
      DragonSecondaryButton(
        label: 'Từ chối',
        isDestructive: true,
        onPressed: () {},
      ),
    );
    final text = tester.widget<Text>(find.text('Từ chối'));
    expect(text.style?.color, DragonTokens.light.error);
    // The outline is the outermost DecoratedBox of the button.
    final box = tester.widget<DecoratedBox>(
      find
          .descendant(
            of: find.byType(DragonSecondaryButton),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    expect(
      ((box.decoration as BoxDecoration).border! as Border).top.color,
      DragonTokens.light.error,
    );
  });

  testWidgets('default buttons keep the primary color', (tester) async {
    await pumpDragon(tester, DragonTextButton(label: 'OK', onPressed: () {}));
    expect(
      tester.widget<Text>(find.text('OK')).style?.color,
      DragonTokens.light.primary,
    );
  });
}
