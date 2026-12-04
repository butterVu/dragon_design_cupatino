import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('detects iOS', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(DragonPlatform.isIOS, isTrue);
    expect(DragonPlatform.isApple, isTrue);
    expect(DragonPlatform.isAndroid, isFalse);
    expect(DragonPlatform.isMobile, isTrue);
  });

  test('detects Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(DragonPlatform.isAndroid, isTrue);
    expect(DragonPlatform.isApple, isFalse);
  });
}
