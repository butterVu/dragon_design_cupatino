# dragon_cupertino_design

Cupertino-first design system shared across Dragon apps: theme tokens and
presentational widgets only. No business logic, no API calls, no
state-management dependency (works with Riverpod, GetX, Bloc or plain
`setState`).

## Install

The package is not published. Add it as a path dependency:

```yaml
dependencies:
  dragon_cupertino_design:
    path: ../dragon_cupertino_design
```

Requirements: Dart `>=3.8.0 <4.0.0`, Flutter `>=3.32.0`.

## Setup

Put `DragonTheme` in `CupertinoApp.builder` so pages, dialogs, popups and
toasts all get the tokens:

```dart
import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';

CupertinoApp(
  builder: (context, child) => DragonTheme(
    data: DragonTokens.light,
    darkData: DragonTokens.dark, // follows the system brightness
    child: child!,
  ),
  home: const HomePage(),
);
```

`DragonTheme` also provides a matching `CupertinoTheme`, so stock Cupertino
widgets use the same primary color and fonts.

### App-specific colors

Override tokens without touching the package:

```dart
final brandLight = DragonTokens.light.copyWith(
  primary: const Color(0xFFE5482D),
  fontFamily: 'Inter',
);
final brandDark = DragonTokens.dark.copyWith(primary: const Color(0xFFFF6A4D));

DragonTheme(data: brandLight, darkData: brandDark, child: child!);
```

Material apps can register the tokens as a theme extension instead:
`ThemeData(extensions: [brandLight])`. `DragonTheme.of(context)` reads
`DragonTheme` first, then the extension, then the package defaults.

## Tokens

| Token | API |
|---|---|
| Colors | `DragonColors.primary`, `secondary`, `background`, `surface`, `error`, `success`, `warning`, `text`, `textSecondary`, `border`, `onPrimary` (brightness-aware `CupertinoDynamicColor`) |
| App tokens | `DragonTokens` (`ThemeExtension`), `DragonTheme.of(context)` |
| Typography | `DragonTextStyles.<weight><size>`: weights `regular`, `medium`, `semibold`, `bold` × sizes `10, 12, 14, 16, 18, 20, 24, 28, 32` (36 styles). Aliases: `title` = bold20, `body` = regular14, `caption` = regular12, `button` = semibold16 |
| Spacing | `DragonSpacing.xs` 4, `sm` 8, `md` 16, `lg` 24, `xl` 32, `minTapTarget` 44 |
| Radius | `DragonRadius.sm/md/lg/xl/full`, `borderSm/borderMd/borderLg/borderXl/borderFull` |
| Shadows | `DragonShadows.none/sm/md/lg` |

```dart
DragonText('Tổng tiền', style: DragonTextStyles.semibold16);
DragonText('Ghi chú', style: DragonTextStyles.regular12, color: DragonColors.textSecondary);

// With a plain Text, resolve through the tokens to follow the app theme:
final tokens = DragonTheme.of(context);
Text('Ghi chú', style: tokens.style(DragonTextStyles.regular12.copyWith(color: DragonColors.textSecondary)));
```

`DragonColors.*` constants used inside Dragon widgets (or passed through
`DragonTokens.resolve` / `DragonTokens.style`) are mapped to the current
app's tokens and to the current light/dark mode.

## Components

| Group | Widget | Notes |
|---|---|---|
| Buttons | `DragonPrimaryButton` | Filled; `isLoading`, disabled when `onPressed` is null |
| | `DragonSecondaryButton` | Outlined |
| | `DragonTextButton` | Borderless |
| | `DragonIconButton` | 44×44 target, required `semanticLabel` |
| | `DragonLoadingButton` | Async `onPressed`; spinner until the future completes, blocks double taps |
| Text & icons | `DragonText` | `Text` with token-resolved style |
| | `DragonIcon` | Token size/color, for `CupertinoIcons` |
| Inputs | `DragonTextField` | Label, placeholder, helper/error text, prefix/suffix |
| | `DragonSearchBar` | `CupertinoSearchTextField` |
| | `DragonDropdown<T>` | Picks from a `CupertinoActionSheet` |
| Layout | `DragonScaffold` | `CupertinoPageScaffold` + safe area |
| | `DragonAppBar` | `CupertinoNavigationBar` |
| | `DragonCard` | Surface, radius, shadow (none in dark mode), optional `onTap` |
| | `DragonListTile` | Leading/title/subtitle/trailing/chevron, min height 44 |
| | `DragonAvatar` | Circle; `image`, else `initials`, else icon; fixed `size` |
| | `DragonRefreshableList` | List with iOS pull-to-refresh (`onRefresh` returns a `Future`) |
| | `DragonSegmentedTabs` | Segmented control; each tab can show a count badge |
| | `DragonBottomNavBar` | Bottom navigation with icon, label and count badge |
| | `DragonSelectableCard` | Card to pick one among several (border + check mark) |
| | `DragonDivider` | Thin line in the border color |
| | `DragonInfoRow` | `label ... value` row for detail screens |
| Feedback | `DragonBadge` | Pill label with 5 tones (neutral, info, success, warning, error) |
| | `DragonBanner` | Tinted notice block with icon, optional title and message (4 tones) |
| | `DragonBottomSheet.show` | Themed bottom sheet that rises above the keyboard |
| Feedback | `DragonLoading` | Activity indicator + message |
| | `DragonEmptyState` | Icon, title, message, optional action |
| | `DragonErrorState` | Error variant with retry |
| | `DragonDialog.alert` / `DragonDialog.confirm` | `CupertinoAlertDialog`; `confirm` returns `bool` |
| | `DragonToast.show` / `dismiss` | Overlay toast: info, success, warning, error |
| Utils | `DragonPlatform` | `isIOS`, `isAndroid`, `isMacOS`, `isApple`, `isMobile`, `isWeb` |

### Conventions

- Every tappable control has a touch target of at least 44×44 pt.
- No fixed text heights: widgets grow with the system text size.
- Disabled = `onPressed: null`. Loading keeps the button size and blocks taps.
- Default UI strings (`Thử lại`, `Huỷ`, `Đồng ý`, `Chọn`, `Tìm kiếm`, …) are
  Vietnamese; every one of them is a parameter you can override.
- Dartdoc is in English.

## Example

`example/` is a gallery of every component with light/dark and 1x/1.5x/2x
text size toggles:

```sh
cd example
flutter run
```

## Development

```sh
flutter analyze
flutter test
```
