import 'package:flutter/material.dart';
import 'package:stitch/core/theme/app_colors.dart';

enum AppButtonVariant { primary, secondary, ghost, outline }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? icon;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = _getStyle();
    final button = ElevatedButton(
      onPressed: onPressed,
      style: style,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: 8),
          ],
          Text(label),
        ],
      ),
    );

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }

  ButtonStyle _getStyle() {
    Color bg;
    Color fg;
    Color? border;

    switch (variant) {
      case AppButtonVariant.primary:
        bg = backgroundColor ?? AppColors.accent; // Default Red
        fg = textColor ?? Colors.white;
        break;
      case AppButtonVariant.secondary:
        bg = backgroundColor ?? AppColors.inputBackground;
        fg = textColor ?? AppColors.primaryText;
        break;
      case AppButtonVariant.ghost:
        bg = Colors.transparent;
        fg = textColor ?? AppColors.secondaryText;
        break;
      case AppButtonVariant.outline:
        bg = Colors.transparent;
        fg = textColor ?? AppColors.primaryText;
        border = AppColors.inputBackground;
        break;
    }

    return ElevatedButton.styleFrom(
      backgroundColor: bg,
      foregroundColor: fg,
      elevation: 0,
      side: border != null ? BorderSide(color: border) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.15,
      ),
    );
  }
}
