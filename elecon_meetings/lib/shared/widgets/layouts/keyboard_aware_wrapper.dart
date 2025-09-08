// lib/shared/widgets/layouts/keyboard_aware_wrapper.dart
import 'package:flutter/material.dart';

class KeyboardAwareWrapper extends StatelessWidget {
  final Widget child;
  final bool automaticallyImplyLeading;
  final EdgeInsets? padding;

  const KeyboardAwareWrapper({
    super.key,
    required this.child,
    this.automaticallyImplyLeading = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final keyboardHeight = mediaQuery.viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      padding: padding ?? EdgeInsets.only(bottom: keyboardHeight),
      child: child,
    );
  }
}
