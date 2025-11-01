import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../theme/text_styles.dart';
import 'app_button.dart';

/// Alert/Dialog Types
enum AppAlertType { info, success, warning, error }

/// Custom Alert Dialog
class AppAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final AppAlertType type;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Widget? customIcon;
  final bool isDismissible;
  final List<Widget>? actions;

  const AppAlertDialog({
    super.key,
    required this.title,
    required this.message,
    this.type = AppAlertType.info,
    this.confirmText,
    this.cancelText,
    this.onConfirm,
    this.onCancel,
    this.customIcon,
    this.isDismissible = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _getTypeColor(), width: 2),
          boxShadow: [
            BoxShadow(
              color: _getTypeColor().withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: _getTypeColor().withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: customIcon ?? Icon(_getTypeIcon(), size: 32, color: _getTypeColor()),
              ),
              const SizedBox(height: 16),

              // Title
              Text(
                title,
                style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Message
              Text(
                message,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Actions
              if (actions != null)
                ...actions!
              else
                Row(
                  children: [
                    if (cancelText != null) ...[
                      Expanded(
                        child: AppButton(
                          text: cancelText!,
                          onPressed: () {
                            if (onCancel != null) {
                              onCancel!();
                            } else {
                              Navigator.of(context).pop(false);
                            }
                          },
                          type: AppButtonType.outline,
                          size: AppButtonSize.medium,
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: AppButton(
                        text: confirmText ?? 'OK',
                        onPressed: () {
                          if (onConfirm != null) {
                            onConfirm!();
                          } else {
                            Navigator.of(context).pop(true);
                          }
                        },
                        type: type == AppAlertType.error
                            ? AppButtonType.danger
                            : AppButtonType.gradient,
                        size: AppButtonSize.medium,
                        gradientColors: _getGradientColors(),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getTypeColor() {
    switch (type) {
      case AppAlertType.info:
        return AppColors.info;
      case AppAlertType.success:
        return AppColors.success;
      case AppAlertType.warning:
        return AppColors.warning;
      case AppAlertType.error:
        return AppColors.error;
    }
  }

  IconData _getTypeIcon() {
    switch (type) {
      case AppAlertType.info:
        return Icons.info_outline;
      case AppAlertType.success:
        return Icons.check_circle_outline;
      case AppAlertType.warning:
        return Icons.warning_amber_outlined;
      case AppAlertType.error:
        return Icons.error_outline;
    }
  }

  List<Color> _getGradientColors() {
    switch (type) {
      case AppAlertType.info:
        return AppColors.cyanGradient;
      case AppAlertType.success:
        return [AppColors.success, AppColors.cyan];
      case AppAlertType.warning:
        return [AppColors.warning, AppColors.pink];
      case AppAlertType.error:
        return [AppColors.error, AppColors.hotPink];
    }
  }

  /// Show Alert Dialog
  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String message,
    AppAlertType type = AppAlertType.info,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool isDismissible = true,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: isDismissible,
      builder: (context) => AppAlertDialog(
        title: title,
        message: message,
        type: type,
        confirmText: confirmText,
        cancelText: cancelText,
        onConfirm: onConfirm,
        onCancel: onCancel,
        isDismissible: isDismissible,
      ),
    );
  }
}

/// Snackbar Alert
class AppSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    AppAlertType type = AppAlertType.info,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(_getTypeIcon(type), color: AppColors.textPrimary),
          const SizedBox(width: 12),
          Expanded(child: Text(message, style: AppTextStyles.bodyMedium)),
        ],
      ),
      backgroundColor: _getTypeColor(type),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: duration,
      action: actionLabel != null
          ? SnackBarAction(
              label: actionLabel,
              textColor: AppColors.textPrimary,
              onPressed: onAction ?? () {},
            )
          : null,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static Color _getTypeColor(AppAlertType type) {
    switch (type) {
      case AppAlertType.info:
        return AppColors.info;
      case AppAlertType.success:
        return AppColors.success;
      case AppAlertType.warning:
        return AppColors.warning;
      case AppAlertType.error:
        return AppColors.error;
    }
  }

  static IconData _getTypeIcon(AppAlertType type) {
    switch (type) {
      case AppAlertType.info:
        return Icons.info_outline;
      case AppAlertType.success:
        return Icons.check_circle_outline;
      case AppAlertType.warning:
        return Icons.warning_amber_outlined;
      case AppAlertType.error:
        return Icons.error_outline;
    }
  }
}

/// Bottom Sheet Alert
class AppBottomSheet extends StatelessWidget {
  final String title;
  final Widget content;
  final List<Widget>? actions;
  final bool isDismissible;
  final bool showDragHandle;

  const AppBottomSheet({
    super.key,
    required this.title,
    required this.content,
    this.actions,
    this.isDismissible = true,
    this.showDragHandle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDragHandle)
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleLarge),
                const SizedBox(height: 16),
                content,
                if (actions != null) ...[const SizedBox(height: 24), ...actions!],
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget content,
    List<Widget>? actions,
    bool isDismissible = true,
    bool showDragHandle = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => AppBottomSheet(
        title: title,
        content: content,
        actions: actions,
        isDismissible: isDismissible,
        showDragHandle: showDragHandle,
      ),
    );
  }
}

/// Loading Dialog
class AppLoadingDialog extends StatelessWidget {
  final String? message;

  const AppLoadingDialog({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 48,
              height: 48,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.electricBlue),
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 16),
              Text(message!, style: AppTextStyles.bodyMedium, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }

  static Future<void> show(BuildContext context, {String? message}) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AppLoadingDialog(message: message),
    );
  }

  static void hide(BuildContext context) {
    Navigator.of(context).pop();
  }
}
