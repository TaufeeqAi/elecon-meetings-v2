// lib/features/auth/presentation/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constant/dimensions.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/animations/fade_in_animation.dart';
import '../../../../shared/widgets/animations/slide_animation.dart';
import '../widgets/animated_logo.dart';
import '../widgets/login_form.dart';
import '../widgets/biometric_auth_button.dart';
import '../widgets/social_login_buttons.dart';
import '../providers/auth_provider.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen for auth state changes
    ref.listen<AuthState>(authStateProvider, (previous, next) {
      if (next.isAuthenticated) {
        // Use WidgetsBinding.instance.addPostFrameCallback to ensure navigation happens after the frame is built
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            context.go(RouteNames.dashboard);
          }
        });
      } else if (next.error != null) {
        // Show error message
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.error!),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      }
    });

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppDimensions.spacingLarge),

              // Logo and Title
              SlideInAnimation(
                direction: SlideDirection.top,
                child: Column(
                  children: [
                    const AnimatedLogo(),
                    const SizedBox(height: AppDimensions.spacingMedium),
                    FadeInAnimation(
                      delay: const Duration(milliseconds: 300),
                      child: Text(
                        'Welcome Back',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    FadeInAnimation(
                      delay: const Duration(milliseconds: 400),
                      child: Text(
                        'Sign in to continue to Elecon',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.spacingXLarge),

              // Biometric Auth Button
              Center(child: BiometricAuthButton(enabled: true, onPressed: () {})),
              const SizedBox(height: AppDimensions.spacingLarge),

              // Login Form
              LoginForm(
                onForgotPassword: () => _showForgotPasswordDialog(context),
                onSignUp: () => context.go(RouteNames.register),
              ),

              const SizedBox(height: AppDimensions.spacingLarge),

            // Social Login Buttons
            const SocialLoginButtons(),
            ],
          ),
        ),
      ),
    );
  }

  void _showForgotPasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ForgotPasswordDialog(),
    );
  }
}

class ForgotPasswordDialog extends HookConsumerWidget {
  const ForgotPasswordDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());

    return AlertDialog(
      title: const Text('Reset Password'),
      content: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter your email address and we\'ll send you a link to reset your password.',
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter your email';
                }
                if (!RegExp(
                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                ).hasMatch(value!)) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (formKey.currentState?.validate() ?? false) {
              ref
                  .read(authStateNotifierProvider.notifier)
                  .resetPassword(emailController.text.trim());
              Navigator.of(context).pop();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Password reset link sent to your email'),
                  ),
                );
              }
            }
          },
          child: const Text('Send Reset Link'),
        ),
      ],
    );
  }
}