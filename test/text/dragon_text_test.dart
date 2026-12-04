import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

void main() {
  testWidgets('applies style and maps color to app tokens', (tester) async {
    const brand = Color(0xFF123456);
    await pumpDragon(
      tester,
      const DragonText('Tổng tiền', style: DragonTextStyles.semibold16),
      tokens: DragonTokens.light.copyWith(text: brand),
    );
    final text = tester.widget<Text>(find.text('Tổng tiền'));
    expect(text.style?.fontSize, 16);
    expect(text.style?.fontWeight, FontWeight.w600);
    expect(text.style?.color, brand);
  });

  testWidgets('color override resolves DragonColors in dark mode', (
    tester,
  ) async {
    await pumpDragon(
      tester,
      const DragonText('Ghi chú', color: DragonColors.textSecondary),
      tokens: DragonTokens.dark,
    );
    final text = tester.widget<Text>(find.text('Ghi chú'));
    expect(text.style?.color, DragonTokens.dark.textSecondary);
  });
}
