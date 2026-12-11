import 'package:flutter/material.dart';
import 'package:gharkhoj/app/theme/app_colors.dart';
import 'package:gharkhoj/features/onboarding/presentation/pages/onboarding_page.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingPageData item;

  const OnboardingContent({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(item.imagePath, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}