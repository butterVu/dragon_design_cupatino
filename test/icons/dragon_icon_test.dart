import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  testWidgets('uses token size and color by default', (tester) async {
    await pumpDragon(
      tester,
      const DragonIcon(CupertinoIcons.bell, semanticLabel: 'Thông báo'),
    );
    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.size, DragonTokens.light.iconSize);
    expect(icon.color, DragonTokens.light.text);
    expect(find.bySemanticsLabel('Thông báo'), findsOneWidget);
  });

  testWidgets('maps DragonColors override to tokens', (tester) async {
    await pumpDragon(
      tester,
      const DragonIcon(CupertinoIcons.bell, color: DragonColors.error),
    );
    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.color, DragonTokens.light.error);
  });
}
