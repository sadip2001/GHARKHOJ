import 'package:flutter/material.dart';
import 'package:gharkhoj/core/routes/app.route.dart';
import 'package:gharkhoj/features/dashboard/pages/dashboard_page.dart';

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

  void _navigateToDashboard() {
    AppRoutes.pushReplacement(context, const DashboardPage());
  }

  void _onNext() {
    if (_isLastPage) {
      _navigateToDashboard();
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
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return OnboardingContent(item: _pages[index]);
            },
          ),

          // Skip button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 20,
            child: TextButton(
              onPressed: _navigateToDashboard,
              child: const Text(
                "Skip",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Column(
              children: [
                PageIndicator(
                  itemCount: _pages.length,
                  currentPage: _currentPage,
                  activeColor: const Color(0xff99DAB3),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff142725),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _onNext,
                      child: Text(
                        _isLastPage ? "GET STARTED" : "NEXT",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}