import 'package:flutter/cupertino.dart';

/// Helpers for showing [CupertinoAlertDialog]s.
abstract final class DragonDialog {
  /// Shows an informational dialog with a single button.
  static Future<void> alert(
    BuildContext context, {
    required String title,
    String? message,
    String confirmLabel = 'OK',
  }) => showCupertinoDialog<void>(
    context: context,
    builder: (dialogContext) => CupertinoAlertDialog(
      title: Text(title),
      content: message == null ? null : Text(message),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );

  /// Shows a confirm/cancel dialog. Resolves to `true` only on confirm.
  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    String? message,
    String confirmLabel = 'Đồng ý',
    String cancelLabel = 'Huỷ',
    bool isDestructive = false,
  }) async {
    final result = await showCupertinoDialog<bool>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Text(title),
        content: message == null ? null : Text(message),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(cancelLabel),
          ),
          CupertinoDialogAction(
            isDefaultAction: !isDestructive,
            isDestructiveAction: isDestructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}
