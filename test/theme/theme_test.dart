import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DragonTextStyles', () {
    test('has 36 base styles with expected size and weight', () {
      expect(DragonTextStyles.all, hasLength(36));
      const weights = {
        'regular': FontWeight.w400,
        'medium': FontWeight.w500,
        'semibold': FontWeight.w600,
        'bold': FontWeight.w700,
      };
      for (final MapEntry(key: name, value: style)
          in DragonTextStyles.all.entries) {
        final weightName = weights.keys.firstWhere(name.startsWith);
        final size = double.parse(name.substring(weightName.length));
        expect(style.fontSize, size, reason: name);
        expect(style.fontWeight, weights[weightName], reason: name);
        expect(style.height, isNotNull, reason: name);
        expect(style.letterSpacing, isNotNull, reason: name);
        expect(style.color, DragonColors.text, reason: name);
      }
    });

    test('role aliases reference base styles', () {
      expect(identical(DragonTextStyles.title, DragonTextStyles.bold20), true);
      expect(
        identical(DragonTextStyles.body, DragonTextStyles.regular14),
        true,
      );
      expect(
        identical(DragonTextStyles.caption, DragonTextStyles.regular12),
        true,
      );
      expect(
        identical(DragonTextStyles.button, DragonTextStyles.semibold16),
        true,
      );
    });
  });

  group('DragonTokens', () {
    test('resolve maps DragonColors to app tokens', () {
      const red = Color(0xFFFF0000);
      final tokens = DragonTokens.light.copyWith(primary: red);
      expect(tokens.resolve(DragonColors.primary), red);
      expect(
        DragonTokens.dark.resolve(DragonColors.text),
        DragonDarkPalette.text,
      );
    });

    test('resolve picks brightness for other dynamic colors', () {
      expect(
        DragonTokens.dark.resolve(CupertinoColors.systemRed),
        CupertinoColors.systemRed.darkColor,
      );
    });

    test('lerp interpolates colors', () {
      final mid = DragonTokens.light.lerp(DragonTokens.dark, 1);
      expect(mid.background, DragonTokens.dark.background);
      expect(mid.brightness, Brightness.dark);
    });
  });

  group('DragonTheme', () {
    Future<DragonTokens> captureTokens(
      WidgetTester tester,
      Widget Function(Widget child) wrap,
    ) async {
      late DragonTokens captured;
      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) {
              captured = DragonTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      return captured;
    }

    testWidgets('of() returns the provided tokens', (tester) async {
      final custom = DragonTokens.light.copyWith(
        primary: const Color(0xFF00FF00),
      );
      final tokens = await captureTokens(
        tester,
        (child) => DragonTheme(data: custom, child: child),
      );
      expect(tokens.primary, const Color(0xFF00FF00));
    });

    testWidgets('uses darkData when brightness is dark', (tester) async {
      final tokens = await captureTokens(
        tester,
        (child) => DragonTheme(
          data: DragonTokens.light,
          darkData: DragonTokens.dark,
          brightness: Brightness.dark,
          child: child,
        ),
      );
      expect(tokens.brightness, Brightness.dark);
    });

    testWidgets('falls back to defaults without DragonTheme', (tester) async {
      final tokens = await captureTokens(tester, (child) => child);
      expect(tokens.primary, DragonTokens.light.primary);
    });

    testWidgets('provides matching CupertinoTheme', (tester) async {
      late CupertinoThemeData theme;
      await tester.pumpWidget(
        DragonTheme(
          data: DragonTokens.light,
          child: Builder(
            builder: (context) {
              theme = CupertinoTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(theme.primaryColor, DragonTokens.light.primary);
      expect(theme.scaffoldBackgroundColor, DragonTokens.light.background);
    });
  });
}
