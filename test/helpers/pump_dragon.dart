import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps [child] inside a CupertinoApp wrapped by [DragonTheme].
Future<void> pumpDragon(
  WidgetTester tester,
  Widget child, {
  DragonTokens tokens = DragonTokens.light,
  double textScale = 1,
}) {
  return tester.pumpWidget(
    CupertinoApp(
      builder: (context, navigator) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: DragonTheme(data: tokens, child: navigator ?? const SizedBox()),
      ),
      home: CupertinoPageScaffold(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(DragonSpacing.md),
            child: child,
          ),
        ),
      ),
    ),
  );
}
