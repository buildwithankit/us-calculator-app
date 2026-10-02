import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Display extends StatelessWidget {
  final String expression;
  final String result;

  const Display({
    super.key,
    required this.expression,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onLongPress: () {
        if (result != '0' && result != 'Error') {
          Clipboard.setData(ClipboardData(text: result));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Result copied to clipboard'),
              duration: Duration(seconds: 2),
            ),
          );
          HapticFeedback.mediumImpact();
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        color: Colors.transparent, // Ensures GestureDetector catches taps across the whole area
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Expression (Previous input + operator)
            Expanded(
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  expression,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w300,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Result (Current input)
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                result,
                style: theme.textTheme.displayLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
