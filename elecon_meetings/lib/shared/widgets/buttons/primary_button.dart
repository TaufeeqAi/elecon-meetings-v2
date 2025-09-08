// lib/shared/widgets/buttons/primary_button.dart
import 'package:elecon_meetings/core/constant/dimensions.dart';
import 'package:elecon_meetings/core/constant/durations.dart';
import 'package:flutter/material.dart';
import 'button_size.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final ButtonSize size;
  final Widget? icon;
  final bool fullWidth;

  const PrimaryButton({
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
                  theme.colorScheme.onPrimary,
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

    Widget button = ElevatedButton(
      onPressed: isDisabled ? null : onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(fullWidth ? double.infinity : 0, height),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        disabledBackgroundColor: theme.colorScheme.onSurface.withAlpha(31),
        disabledForegroundColor: theme.colorScheme.onSurface.withAlpha(97),
        elevation: isDisabled ? 0 : 2,
      ),
      child: buttonChild,
    );

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}
