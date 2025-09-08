// lib/shared/widgets/buttons/secondary_button.dart
import 'package:flutter/material.dart';

import 'package:elecon_meetings/core/constant/dimensions.dart';
import 'package:elecon_meetings/core/constant/durations.dart';
import 'button_size.dart';

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final ButtonSize size;
  final Widget? icon;
  final bool fullWidth;

  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.size = ButtonSize.medium,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = !isEnabled || isLoading || onPressed == null;

    final height = switch (size) {
      ButtonSize.small => AppDimensions.buttonSmall,
      ButtonSize.medium => AppDimensions.buttonMedium,
      ButtonSize.large => AppDimensions.buttonLarge,
    };

    Widget buttonChild = AnimatedSwitcher(
      duration: AppDurations.shortTransition,
      child: isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  theme.colorScheme.primary,
                ),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[icon!, const SizedBox(width: 8)],
                Text(text),
              ],
            ),
    );

    Widget button = OutlinedButton(
      onPressed: isDisabled ? null : onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: Size(fullWidth ? double.infinity : 0, height),
        foregroundColor: theme.colorScheme.primary,
        disabledForegroundColor: theme.colorScheme.onSurface.withAlpha(97),
        side: BorderSide(
          color: isDisabled
              ? theme.colorScheme.onSurface.withAlpha(31)
              : theme.colorScheme.primary,
        ),
      ),
      child: buttonChild,
    );

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}
