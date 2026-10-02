import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalculatorButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onTap,
    this.backgroundColor,
    this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final effectiveBgColor = backgroundColor ?? colorScheme.surfaceContainerHighest;
    final effectiveTextColor = textColor ?? colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Material(
        color: effectiveBgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
          child: Center(
            child: icon != null
                ? Icon(icon, color: effectiveTextColor, size: 28)
                : Text(
                    label,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                      color: effectiveTextColor,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
