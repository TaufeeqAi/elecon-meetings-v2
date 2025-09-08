// lib/features/auth/domain/entities/onboarding_data.dart
import 'package:flutter/material.dart';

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
