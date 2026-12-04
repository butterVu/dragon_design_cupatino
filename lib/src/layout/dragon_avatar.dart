import 'package:flutter/cupertino.dart';

import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';
import '../tokens/dragon_tokens.dart';

/// Circular avatar.
///
/// Shows [image] when given; falls back to [initials], then to [icon] when
/// there is no image, or when the image fails to load. The avatar has a fixed
/// [size] and its initials ignore the system text scale so they never overflow.
class DragonAvatar extends StatelessWidget {
  const DragonAvatar({
    this.image,
    this.initials,
    this.size = 40,
    this.icon = CupertinoIcons.person_fill,
    this.backgroundColor,
    this.semanticLabel,
    super.key,
  });

  /// Avatar picture, e.g. `NetworkImage(url)`.
  final ImageProvider? image;

  /// Fallback text; at most the first two characters are shown, uppercased.
  final String? initials;

  /// Diameter in logical pixels.
  final double size;

  /// Fallback icon when there is neither image nor initials.
  final IconData icon;

  /// Defaults to the border token.
  final Color? backgroundColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final picture = image;

    final fallback = Center(child: _fallback(tokens));
    return Semantics(
      label: semanticLabel,
      image: true,
      excludeSemantics: semanticLabel != null,
      child: ClipOval(
        child: SizedBox.square(
          dimension: size,
          child: ColoredBox(
            color: tokens.resolve(backgroundColor ?? tokens.border),
            child: picture == null
                ? fallback
                : Image(
                    image: picture,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => fallback,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _fallback(DragonTokens tokens) {
    final text = initials?.trim();
    if (text != null && text.isNotEmpty) {
      return Text(
        text.characters.take(2).toString().toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: tokens
            .style(DragonTextStyles.semibold16)
            .copyWith(fontSize: size * 0.4, height: 1, color: tokens.text),
      );
    }
    return Icon(icon, size: size * 0.55, color: tokens.textSecondary);
  }
}
