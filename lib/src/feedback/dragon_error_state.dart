import 'package:flutter/cupertino.dart';

import '../theme/dragon_theme.dart';
import 'dragon_empty_state.dart';

/// Error placeholder with an optional retry button.
class DragonErrorState extends StatelessWidget {
  const DragonErrorState({
    this.title = 'Đã có lỗi xảy ra',
    this.message,
    this.onRetry,
    this.retryLabel = 'Thử lại',
    this.icon = CupertinoIcons.exclamationmark_circle,
    super.key,
  });

  final String title;
  final String? message;

  /// The retry button shows only when this is set.
  final VoidCallback? onRetry;
  final String retryLabel;
  final IconData icon;

  @override
  Widget build(BuildContext context) => DragonEmptyState(
    title: title,
    message: message,
    icon: icon,
    iconColor: DragonTheme.of(context).error,
    actionLabel: retryLabel,
    onAction: onRetry,
  );
}
