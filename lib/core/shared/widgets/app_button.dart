import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../theme/text_styles.dart';

/// App Button Types
enum AppButtonType { primary, secondary, outline, text, danger, gradient }

/// App Button Sizes
enum AppButtonSize { small, medium, large }

/// Custom Button widget with app theming
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final Widget? icon;
  final bool isLoading;
  final bool isFullWidth;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final List<Color>? gradientColors;
  final EdgeInsetsGeometry? padding;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.gradientColors,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null && !isLoading;
    final buttonHeight = height ?? _getButtonHeight();
    final buttonPadding = padding ?? _getButtonPadding();
    final buttonRadius = borderRadius ?? 12.0;

    Widget buttonChild = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: _getIconSize(),
            height: _getIconSize(),
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_getTextColor(isEnabled)),
            ),
          )
        else if (icon != null) ...[
          icon!,
          const SizedBox(width: 8),
        ],
        Text(text, style: _getTextStyle().copyWith(color: _getTextColor(isEnabled))),
      ],
    );

    if (type == AppButtonType.gradient) {
      return Container(
        width: isFullWidth ? double.infinity : width,
        height: buttonHeight,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isEnabled
                ? (gradientColors ?? AppColors.blueGradient)
                : [AppColors.buttonDisabled, AppColors.buttonDisabled],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(buttonRadius),
          boxShadow: isEnabled
              ? [
                  BoxShadow(
                    color: (gradientColors?.first ?? AppColors.electricBlue).withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isEnabled ? onPressed : null,
            borderRadius: BorderRadius.circular(buttonRadius),
            child: Padding(padding: buttonPadding, child: buttonChild),
          ),
        ),
      );
    }

    return SizedBox(
      width: isFullWidth ? double.infinity : width,
      height: buttonHeight,
      child: type == AppButtonType.text
          ? TextButton(
              onPressed: isEnabled ? onPressed : null,
              style: TextButton.styleFrom(
                foregroundColor: _getButtonColor(isEnabled),
                padding: buttonPadding,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(buttonRadius)),
              ),
              child: buttonChild,
            )
          : type == AppButtonType.outline
          ? OutlinedButton(
              onPressed: isEnabled ? onPressed : null,
              style: OutlinedButton.styleFrom(
                foregroundColor: _getButtonColor(isEnabled),
                side: BorderSide(color: _getButtonColor(isEnabled), width: 2),
                padding: buttonPadding,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(buttonRadius)),
              ),
              child: buttonChild,
            )
          : ElevatedButton(
              onPressed: isEnabled ? onPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _getButtonColor(isEnabled),
                foregroundColor: _getTextColor(isEnabled),
                elevation: isEnabled ? 4 : 0,
                shadowColor: _getButtonColor(isEnabled).withOpacity(0.4),
                padding: buttonPadding,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(buttonRadius)),
              ),
              child: buttonChild,
            ),
    );
  }

  double _getButtonHeight() {
    switch (size) {
      case AppButtonSize.small:
        return 36.0;
      case AppButtonSize.medium:
        return 48.0;
      case AppButtonSize.large:
        return 56.0;
    }
  }

  EdgeInsetsGeometry _getButtonPadding() {
    switch (size) {
      case AppButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case AppButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
      case AppButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    }
  }

  TextStyle _getTextStyle() {
    switch (size) {
      case AppButtonSize.small:
        return AppTextStyles.labelMedium;
      case AppButtonSize.medium:
        return AppTextStyles.labelLarge;
      case AppButtonSize.large:
        return AppTextStyles.button;
    }
  }

  double _getIconSize() {
    switch (size) {
      case AppButtonSize.small:
        return 16.0;
      case AppButtonSize.medium:
        return 20.0;
      case AppButtonSize.large:
        return 24.0;
    }
  }

  Color _getButtonColor(bool isEnabled) {
    if (!isEnabled) return AppColors.buttonDisabled;
    if (backgroundColor != null) return backgroundColor!;

    switch (type) {
      case AppButtonType.primary:
        return AppColors.buttonPrimary;
      case AppButtonType.secondary:
        return AppColors.buttonSecondary;
      case AppButtonType.danger:
        return AppColors.buttonDanger;
      case AppButtonType.outline:
      case AppButtonType.text:
        return AppColors.electricBlue;
      case AppButtonType.gradient:
        return Colors.transparent;
    }
  }

  Color _getTextColor(bool isEnabled) {
    if (!isEnabled) return AppColors.textDisabled;
    if (textColor != null) return textColor!;

    if (type == AppButtonType.outline || type == AppButtonType.text) {
      return AppColors.electricBlue;
    }
    return AppColors.textPrimary;
  }
}

/// Icon Button with app theming
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? backgroundColor;
  final double? size;
  final double? iconSize;
  final String? tooltip;
  final bool hasBorder;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color,
    this.backgroundColor,
    this.size,
    this.iconSize,
    this.tooltip,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonSize = size ?? 48.0;
    final buttonIconSize = iconSize ?? 24.0;
    final isEnabled = onPressed != null;

    Widget button = Container(
      width: buttonSize,
      height: buttonSize,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: hasBorder ? Border.all(color: AppColors.border, width: 1.5) : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(12),
          child: Icon(
            icon,
            size: buttonIconSize,
            color: isEnabled ? (color ?? AppColors.textPrimary) : AppColors.textDisabled,
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }

    return button;
  }
}

/// Floating Action Button with app theming
class AppFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? label;
  final List<Color>? gradientColors;
  final bool mini;

  const AppFloatingActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.label,
    this.gradientColors,
    this.mini = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = gradientColors ?? AppColors.blueGradient;
    final isEnabled = onPressed != null;

    if (label != null) {
      // Extended FAB
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: colors.first.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isEnabled ? onPressed : null,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: AppColors.textPrimary),
                  const SizedBox(width: 12),
                  Text(label!, style: AppTextStyles.labelLarge),
                ],
              ),
            ),
          ),
        ),
      );
    }

    // Regular FAB
    return Container(
      width: mini ? 40 : 56,
      height: mini ? 40 : 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: colors.first.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          customBorder: const CircleBorder(),
          child: Icon(icon, color: AppColors.textPrimary, size: mini ? 20 : 24),
        ),
      ),
    );
  }
}
