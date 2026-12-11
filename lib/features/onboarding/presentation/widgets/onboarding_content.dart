import 'package:flutter/material.dart';
import 'package:gharkhoj/features/onboarding/presentation/pages/onboarding_page.dart';


class OnboardingContent extends StatelessWidget {
  final OnboardingPageData item;

  const OnboardingContent({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Full-screen background image with a dark overlay
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(item.imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.4),
            BlendMode.darken,
          ),
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              item.icon,
              size: 140,
              color: const Color(0xff99DAB3),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}