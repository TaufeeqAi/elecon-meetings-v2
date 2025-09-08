// lib/features/auth/presentation/pages/onboarding_page.dart
import 'package:elecon_meetings/core/constant/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/animations/fade_in_animation.dart';
import '../../../../shared/widgets/animations/slide_animation.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';

class OnboardingPage extends HookWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final currentPage = useState(0);

    final onboardingData = useMemoized(
      () => [
        OnboardingData(
          title: 'Seamless Meeting Management',
          description:
              'Schedule, join, and manage all your meetings in one place with intelligent automation.',
          icon: Icons.calendar_today_outlined,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.tertiary,
            ],
          ),
        ),
        OnboardingData(
          title: 'Smart Recording & Analysis',
          description:
              'Automatically record meetings and get AI-powered insights and summaries.',
          icon: Icons.mic_outlined,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.secondary,
              Theme.of(context).colorScheme.primary,
            ],
          ),
        ),
        OnboardingData(
          title: 'Secure & Enterprise Ready',
          description:
              'End-to-end encryption with enterprise-grade security and compliance.',
          icon: Icons.security_outlined,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.tertiary,
              Theme.of(context).colorScheme.secondary,
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: pageController,
              onPageChanged: (index) => currentPage.value = index,
              itemCount: onboardingData.length,
              itemBuilder: (context, index) {
                return OnboardingSlide(
                  data: onboardingData[index],
                  isActive: currentPage.value == index,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: Column(
              children: [
                // Page Indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingData.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: currentPage.value == index ? 24 : 8,
                      decoration: BoxDecoration(
                        color: currentPage.value == index
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.outline,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingLarge),
                // Navigation Buttons
                Row(
                  children: [
                    if (currentPage.value > 0)
                      TextButton(
                        onPressed: () {
                          pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text('Previous'),
                      )
                    else
                      TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Skip'),
                      ),
                    const Spacer(),
                    PrimaryButton(
                      text: currentPage.value == onboardingData.length - 1
                          ? 'Get Started'
                          : 'Next',
                      onPressed: () {
                        if (currentPage.value == onboardingData.length - 1) {
                          context.go('/login');
                        } else {
                          pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;
  final Gradient gradient;

  const OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
    required this.gradient,
  });
}

class OnboardingSlide extends StatelessWidget {
  final OnboardingData data;
  final bool isActive;

  const OnboardingSlide({
    super.key,
    required this.data,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          SlideInAnimation(
            direction: SlideDirection.bottom,
            delay: const Duration(milliseconds: 200),
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                gradient: data.gradient,
                borderRadius: BorderRadius.circular(100),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: Icon(data.icon, size: 80, color: Colors.white),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXLarge),
          FadeInAnimation(
            delay: const Duration(milliseconds: 400),
            child: Text(
              data.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FadeInAnimation(
            delay: const Duration(milliseconds: 600),
            child: Text(
              data.description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
