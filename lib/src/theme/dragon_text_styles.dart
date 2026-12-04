import 'package:flutter/widgets.dart';

import 'dragon_colors.dart';

/// Typography scale named `<weight><size>`.
///
/// Weights: regular (w400), medium (w500), semibold (w600), bold (w700).
/// Sizes (pt): 10, 12, 14, 16, 18, 20, 24, 28, 32.
/// Every style has a fixed `height` and `letterSpacing`, and defaults to
/// [DragonColors.text]. Override with `copyWith`.
abstract final class DragonTextStyles {
  static const FontWeight _regular = FontWeight.w400;
  static const FontWeight _medium = FontWeight.w500;
  static const FontWeight _semibold = FontWeight.w600;
  static const FontWeight _bold = FontWeight.w700;

  // Line heights (pt) divided by font size.
  static const double _h10 = 14 / 10;
  static const double _h12 = 16 / 12;
  static const double _h14 = 20 / 14;
  static const double _h16 = 22 / 16;
  static const double _h18 = 24 / 18;
  static const double _h20 = 26 / 20;
  static const double _h24 = 30 / 24;
  static const double _h28 = 34 / 28;
  static const double _h32 = 40 / 32;

  static const double _ls10 = 0.1;
  static const double _ls12 = 0;
  static const double _ls14 = -0.1;
  static const double _ls16 = -0.2;
  static const double _ls18 = -0.2;
  static const double _ls20 = -0.3;
  static const double _ls24 = -0.3;
  static const double _ls28 = -0.4;
  static const double _ls32 = -0.4;

  static const Color _c = DragonColors.text;

  // Regular
  static const TextStyle regular10 = TextStyle(
    fontSize: 10,
    fontWeight: _regular,
    height: _h10,
    letterSpacing: _ls10,
    color: _c,
  );
  static const TextStyle regular12 = TextStyle(
    fontSize: 12,
    fontWeight: _regular,
    height: _h12,
    letterSpacing: _ls12,
    color: _c,
  );
  static const TextStyle regular14 = TextStyle(
    fontSize: 14,
    fontWeight: _regular,
    height: _h14,
    letterSpacing: _ls14,
    color: _c,
  );
  static const TextStyle regular16 = TextStyle(
    fontSize: 16,
    fontWeight: _regular,
    height: _h16,
    letterSpacing: _ls16,
    color: _c,
  );
  static const TextStyle regular18 = TextStyle(
    fontSize: 18,
    fontWeight: _regular,
    height: _h18,
    letterSpacing: _ls18,
    color: _c,
  );
  static const TextStyle regular20 = TextStyle(
    fontSize: 20,
    fontWeight: _regular,
    height: _h20,
    letterSpacing: _ls20,
    color: _c,
  );
  static const TextStyle regular24 = TextStyle(
    fontSize: 24,
    fontWeight: _regular,
    height: _h24,
    letterSpacing: _ls24,
    color: _c,
  );
  static const TextStyle regular28 = TextStyle(
    fontSize: 28,
    fontWeight: _regular,
    height: _h28,
    letterSpacing: _ls28,
    color: _c,
  );
  static const TextStyle regular32 = TextStyle(
    fontSize: 32,
    fontWeight: _regular,
    height: _h32,
    letterSpacing: _ls32,
    color: _c,
  );

  // Medium
  static const TextStyle medium10 = TextStyle(
    fontSize: 10,
    fontWeight: _medium,
    height: _h10,
    letterSpacing: _ls10,
    color: _c,
  );
  static const TextStyle medium12 = TextStyle(
    fontSize: 12,
    fontWeight: _medium,
    height: _h12,
    letterSpacing: _ls12,
    color: _c,
  );
  static const TextStyle medium14 = TextStyle(
    fontSize: 14,
    fontWeight: _medium,
    height: _h14,
    letterSpacing: _ls14,
    color: _c,
  );
  static const TextStyle medium16 = TextStyle(
    fontSize: 16,
    fontWeight: _medium,
    height: _h16,
    letterSpacing: _ls16,
    color: _c,
  );
  static const TextStyle medium18 = TextStyle(
    fontSize: 18,
    fontWeight: _medium,
    height: _h18,
    letterSpacing: _ls18,
    color: _c,
  );
  static const TextStyle medium20 = TextStyle(
    fontSize: 20,
    fontWeight: _medium,
    height: _h20,
    letterSpacing: _ls20,
    color: _c,
  );
  static const TextStyle medium24 = TextStyle(
    fontSize: 24,
    fontWeight: _medium,
    height: _h24,
    letterSpacing: _ls24,
    color: _c,
  );
  static const TextStyle medium28 = TextStyle(
    fontSize: 28,
    fontWeight: _medium,
    height: _h28,
    letterSpacing: _ls28,
    color: _c,
  );
  static const TextStyle medium32 = TextStyle(
    fontSize: 32,
    fontWeight: _medium,
    height: _h32,
    letterSpacing: _ls32,
    color: _c,
  );

  // Semibold
  static const TextStyle semibold10 = TextStyle(
    fontSize: 10,
    fontWeight: _semibold,
    height: _h10,
    letterSpacing: _ls10,
    color: _c,
  );
  static const TextStyle semibold12 = TextStyle(
    fontSize: 12,
    fontWeight: _semibold,
    height: _h12,
    letterSpacing: _ls12,
    color: _c,
  );
  static const TextStyle semibold14 = TextStyle(
    fontSize: 14,
    fontWeight: _semibold,
    height: _h14,
    letterSpacing: _ls14,
    color: _c,
  );
  static const TextStyle semibold16 = TextStyle(
    fontSize: 16,
    fontWeight: _semibold,
    height: _h16,
    letterSpacing: _ls16,
    color: _c,
  );
  static const TextStyle semibold18 = TextStyle(
    fontSize: 18,
    fontWeight: _semibold,
    height: _h18,
    letterSpacing: _ls18,
    color: _c,
  );
  static const TextStyle semibold20 = TextStyle(
    fontSize: 20,
    fontWeight: _semibold,
    height: _h20,
    letterSpacing: _ls20,
    color: _c,
  );
  static const TextStyle semibold24 = TextStyle(
    fontSize: 24,
    fontWeight: _semibold,
    height: _h24,
    letterSpacing: _ls24,
    color: _c,
  );
  static const TextStyle semibold28 = TextStyle(
    fontSize: 28,
    fontWeight: _semibold,
    height: _h28,
    letterSpacing: _ls28,
    color: _c,
  );
  static const TextStyle semibold32 = TextStyle(
    fontSize: 32,
    fontWeight: _semibold,
    height: _h32,
    letterSpacing: _ls32,
    color: _c,
  );

  // Bold
  static const TextStyle bold10 = TextStyle(
    fontSize: 10,
    fontWeight: _bold,
    height: _h10,
    letterSpacing: _ls10,
    color: _c,
  );
  static const TextStyle bold12 = TextStyle(
    fontSize: 12,
    fontWeight: _bold,
    height: _h12,
    letterSpacing: _ls12,
    color: _c,
  );
  static const TextStyle bold14 = TextStyle(
    fontSize: 14,
    fontWeight: _bold,
    height: _h14,
    letterSpacing: _ls14,
    color: _c,
  );
  static const TextStyle bold16 = TextStyle(
    fontSize: 16,
    fontWeight: _bold,
    height: _h16,
    letterSpacing: _ls16,
    color: _c,
  );
  static const TextStyle bold18 = TextStyle(
    fontSize: 18,
    fontWeight: _bold,
    height: _h18,
    letterSpacing: _ls18,
    color: _c,
  );
  static const TextStyle bold20 = TextStyle(
    fontSize: 20,
    fontWeight: _bold,
    height: _h20,
    letterSpacing: _ls20,
    color: _c,
  );
  static const TextStyle bold24 = TextStyle(
    fontSize: 24,
    fontWeight: _bold,
    height: _h24,
    letterSpacing: _ls24,
    color: _c,
  );
  static const TextStyle bold28 = TextStyle(
    fontSize: 28,
    fontWeight: _bold,
    height: _h28,
    letterSpacing: _ls28,
    color: _c,
  );
  static const TextStyle bold32 = TextStyle(
    fontSize: 32,
    fontWeight: _bold,
    height: _h32,
    letterSpacing: _ls32,
    color: _c,
  );

  // Role aliases: references only, not new styles.
  static const TextStyle title = bold20;
  static const TextStyle body = regular14;
  static const TextStyle caption = regular12;
  static const TextStyle button = semibold16;

  /// All 36 base styles keyed by name, useful for galleries and tests.
  static const Map<String, TextStyle> all = {
    'regular10': regular10,
    'regular12': regular12,
    'regular14': regular14,
    'regular16': regular16,
    'regular18': regular18,
    'regular20': regular20,
    'regular24': regular24,
    'regular28': regular28,
    'regular32': regular32,
    'medium10': medium10,
    'medium12': medium12,
    'medium14': medium14,
    'medium16': medium16,
    'medium18': medium18,
    'medium20': medium20,
    'medium24': medium24,
    'medium28': medium28,
    'medium32': medium32,
    'semibold10': semibold10,
    'semibold12': semibold12,
    'semibold14': semibold14,
    'semibold16': semibold16,
    'semibold18': semibold18,
    'semibold20': semibold20,
    'semibold24': semibold24,
    'semibold28': semibold28,
    'semibold32': semibold32,
    'bold10': bold10,
    'bold12': bold12,
    'bold14': bold14,
    'bold16': bold16,
    'bold18': bold18,
    'bold20': bold20,
    'bold24': bold24,
    'bold28': bold28,
    'bold32': bold32,
  };
}
