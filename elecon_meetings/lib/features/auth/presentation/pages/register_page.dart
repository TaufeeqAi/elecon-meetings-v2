// lib/features/auth/presentation/pages/register_page.dart
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constant/dimensions.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/animations/fade_in_animation.dart';
import '../../../../shared/widgets/animations/slide_animation.dart';
import '../widgets/animated_logo.dart';
import '../widgets/register_form.dart';
import '../widgets/social_login_buttons.dart';
import '../providers/auth_provider.dart';

class RegisterPage extends HookConsumerWidget {
  const RegisterPage({super.key});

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
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                        'Create Account',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    FadeInAnimation(
                      delay: const Duration(milliseconds: 400),
                      child: Text(
                        'Join Elecon to start managing meetings',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.spacingXLarge),

              // Register Form
              RegisterForm(onSignIn: () => context.go(RouteNames.login)),

              const SizedBox(height: AppDimensions.spacingLarge),

              // Social Login Buttons
              const SocialLoginButtons(),
            ],
          ),
        ),
      ),
    );
  }
}