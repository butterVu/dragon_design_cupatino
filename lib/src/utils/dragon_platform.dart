import 'package:flutter/foundation.dart';

/// Platform checks for the rare cases that need an iOS/Android branch.
///
/// Uses [defaultTargetPlatform], so tests can override it with
/// `debugDefaultTargetPlatformOverride`.
abstract final class DragonPlatform {
  static bool get isWeb => kIsWeb;

  static bool get isIOS => defaultTargetPlatform == TargetPlatform.iOS;

  static bool get isAndroid => defaultTargetPlatform == TargetPlatform.android;

  static bool get isMacOS => defaultTargetPlatform == TargetPlatform.macOS;

  /// iOS or macOS: platforms where Cupertino is native.
  static bool get isApple => isIOS || isMacOS;

  static bool get isMobile => isIOS || isAndroid;
}
