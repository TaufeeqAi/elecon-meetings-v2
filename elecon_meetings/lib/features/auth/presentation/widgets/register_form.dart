// lib/features/auth/presentation/widgets/register_form.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/constant/dimensions.dart';
import '../../../../core/utils/validators.dart';

import '../../../../shared/widgets/inputs/custom_text_field.dart';
import '../../../../shared/widgets/inputs/password_field.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/animations/fade_in_animation.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/auth_provider.dart';

class RegisterForm extends HookConsumerWidget {
  final VoidCallback? onSignIn;

  const RegisterForm({super.key, this.onSignIn});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final fullNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final usernameController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();
    final selectedRole = useState(UserRole.attendee);
    final acceptTerms = useState(false);

    final authState = ref.watch(authStateNotifierProvider);

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FadeInAnimation(
            delay: const Duration(milliseconds: 200),
            child: CustomTextField(
              controller: fullNameController,
              label: 'Full Name',
              hint: 'Enter your full name',
              textInputAction: TextInputAction.next,
              prefixIcon: const Icon(Icons.person_outline),
              validator: Validators.validateName,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FadeInAnimation(
            delay: const Duration(milliseconds: 300),
            child: CustomTextField(
              controller: emailController,
              label: 'Email',
              hint: 'Enter your email address',
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              prefixIcon: const Icon(Icons.email_outlined),
              validator: Validators.validateEmail,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FadeInAnimation(
            delay: const Duration(milliseconds: 400),
            child: CustomTextField(
              controller: usernameController,
              label: 'Username',
              hint: 'Enter your username',
              textInputAction: TextInputAction.next,
              prefixIcon: const Icon(Icons.account_circle_outlined),
              validator: Validators.validateUsername,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FadeInAnimation(
            delay: const Duration(milliseconds: 500),
            child: DropdownButtonFormField<UserRole>(
              initialValue: selectedRole.value,
              decoration: const InputDecoration(
                labelText: 'Role',
                prefixIcon: Icon(Icons.work_outline),
              ),
              items: UserRole.values.map((role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role.displayName),
                );
              }).toList(),
              onChanged: (role) =>
                  selectedRole.value = role ?? UserRole.attendee,
              validator: (value) =>
                  value == null ? 'Please select a role' : null,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FadeInAnimation(
            delay: const Duration(milliseconds: 600),
            child: PasswordField(
              controller: passwordController,
              label: 'Password',
              hint: 'Create a strong password',
              textInputAction: TextInputAction.next,
              validator: Validators.validatePassword,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FadeInAnimation(
            delay: const Duration(milliseconds: 700),
            child: PasswordField(
              controller: confirmPasswordController,
              label: 'Confirm Password',
              hint: 'Confirm your password',
              textInputAction: TextInputAction.done,
              validator: (value) =>
                  Validators.validateConfirmPassword(passwordController.text, value),
              onFieldSubmitted: (_) => _handleRegister(
                context,
                ref,
                formKey,
                fullNameController.text,
                emailController.text,
                usernameController.text,
                passwordController.text,
                selectedRole.value,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          FadeInAnimation(
            delay: const Duration(milliseconds: 800),
            child: Row(
              children: [
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Checkbox(
                    value: acceptTerms.value,
                    onChanged: (value) => acceptTerms.value = value ?? false,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.bodySmall,
                      children: [
                        const TextSpan(text: 'I agree to the '),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spacingLarge),
          FadeInAnimation(
            delay: const Duration(milliseconds: 900),
            child: PrimaryButton(
              text: 'Create Account',
              isLoading: authState.isLoading,
              onPressed: acceptTerms.value
                  ? () => _handleRegister(
                        context,
                        ref,
                        formKey,
                        fullNameController.text,
                        emailController.text,
                        usernameController.text,
                        passwordController.text,
                        selectedRole.value,
                      )
                  : null,
            ),
          ),
          if (onSignIn != null) ...[
            const SizedBox(height: AppDimensions.spacingMedium),
            FadeInAnimation(
              delay: const Duration(milliseconds: 1000),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? "),
                  TextButton(onPressed: onSignIn, child: const Text('Sign In')),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _handleRegister(
    BuildContext context,
    WidgetRef ref,
    GlobalKey<FormState> formKey,
    String fullName,
    String email,
    String username,
    String password,
    UserRole role,
  ) {
    if (formKey.currentState?.validate() ?? false) {
      ref.read(authStateNotifierProvider.notifier).register(
            email: email.trim(),
            password: password,
            firstName: fullName.split(' ').first, // Extract first name from full name
            lastName: fullName.split(' ').length > 1 
                ? fullName.split(' ').skip(1).join(' ') 
                : '', // Extract last name from full name
            organizationName: 'Elecon', // Placeholder
            role: role.name,
            username: username.trim(), // Add username parameter
          );
    }
  }
}
