import 'package:flutter/cupertino.dart';

import '../theme/dragon_spacing.dart';
import '../theme/dragon_text_styles.dart';
import '../theme/dragon_theme.dart';

/// Centered activity indicator with an optional message.
class DragonLoading extends StatelessWidget {
  const DragonLoading({
    this.message,
    this.semanticLabel = 'Đang tải',
    super.key,
  });

  final String? message;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = DragonTheme.of(context);
    final text = message;
    return Center(
      child: Semantics(
        label: semanticLabel,
        liveRegion: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoActivityIndicator(color: tokens.textSecondary),
            if (text != null) ...[
              const SizedBox(height: DragonSpacing.sm),
              Text(
                text,
                textAlign: TextAlign.center,
                style: tokens
                    .style(DragonTextStyles.body)
                    .copyWith(color: tokens.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
