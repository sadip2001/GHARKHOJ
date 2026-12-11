import 'package:flutter/material.dart';
import 'package:gharkhoj/core/routes/app.route.dart';
import 'package:gharkhoj/features/auth/presentation/pages/login_page.dart';

import '../widgets/onboarding_content.dart';
import '../widgets/page_indicator.dart';

class OnboardingPageData {
  final String title;
  final String imagePath;
  final IconData icon;

  const OnboardingPageData({
    required this.title,
    required this.imagePath,
    required this.icon,
  });
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageData> _pages = const [
    OnboardingPageData(
      title: "Discover your dream home \nin just a few taps..",
      imagePath: 'assets/images/onboardingoneimage.png',
      icon: Icons.home_work,
    ),
    OnboardingPageData(
      title: "Safe and Secure \nRentals for everyone.",
      imagePath: 'assets/images/onboardingtwoimage.png',
      icon: Icons.security,
    ),
    OnboardingPageData(
      title: "List your property \nand start earning.",
      imagePath: 'assets/images/onboardingthreeimage.png',
      icon: Icons.add_business,
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  // void _navigateToDashboard() {
  //   AppRoutes.pushReplacement(context, const DashboardPage());
  // }
  
  void _navigateToLogin() {
  AppRoutes.pushReplacement(context, const LoginPage());
}

  void _onNext() {
    if (_isLastPage) {
      _navigateToLogin();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 12, top: 4),
              child: TextButton(
                onPressed: _navigateToLogin,
                child: const Text('Skip'),
              ),
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _pages.length,
              itemBuilder: (context, index) =>
                  OnboardingContent(item: _pages[index]),
            ),
          ),
          PageIndicator(
            itemCount: _pages.length,
            currentPage: _currentPage,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
            child: ElevatedButton(
              onPressed: _onNext,
              child: Text(_isLastPage ? 'Get Started' : 'Next'),
            ),
          ),
        ],
      ),
    ),
  );
}
}