// lib/features/auth/presentation/widgets/login_form.dart

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/auth_provider.dart' as auth_providers;
import '../../../../shared/widgets/inputs/custom_text_field.dart';
import '../../../../shared/widgets/inputs/password_field.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../core/utils/validators.dart';

class LoginForm extends HookConsumerWidget {
  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;

  const LoginForm({
    super.key,
    required this.onForgotPassword,
    required this.onSignUp,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final rememberMe = useState(false);
    final authState = ref.watch(auth_providers.authStateProvider);
    final isLoading = authState.isLoading;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Email Field
          CustomTextField(
            controller: emailController,
            label: 'Email',
            hint: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            prefixIcon: const Icon(Icons.email_outlined),
            validator: Validators.validateEmail,
            enabled: !isLoading,
          ),

          const SizedBox(height: 16),

          // Password Field
          PasswordField(
            controller: passwordController,
            label: 'Password',
            hint: 'Enter your password',
            textInputAction: TextInputAction.done,
            validator: Validators.validatePassword,
            enabled: !isLoading,
          ),

          const SizedBox(height: 16),

          // Remember Me & Forgot Password
          Row(
            children: [
              Checkbox(
                value: rememberMe.value,
                onChanged: isLoading
                    ? null
                    : (value) {
                        rememberMe.value = value ?? false;
                      },
              ),
              Text(
                'Remember me',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const Spacer(),
              TextButton(
                onPressed: isLoading ? null : onForgotPassword,
                child: const Text('Forgot password?'),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Login Button
          PrimaryButton(
            onPressed: isLoading
                ? null
                : () {
                    if (formKey.currentState?.validate() ?? false) {
                      ref.read(auth_providers.authStateNotifierProvider.notifier).login(
                            email: emailController.text.trim(),
                            password: passwordController.text,
                          );
                    }
                  },
            isLoading: isLoading,
            isEnabled: !isLoading,
            text: 'Sign In',
          ),

          const SizedBox(height: 16),

          // Sign Up Button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account?",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              TextButton(
                onPressed: isLoading ? null : onSignUp,
                child: const Text('Sign Up'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
