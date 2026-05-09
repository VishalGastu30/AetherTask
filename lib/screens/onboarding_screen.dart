import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';
import '../widgets/aether_button.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'icon': Icons.center_focus_strong,
      'title': 'Master Your Focus',
      'body': 'Eliminate distractions and achieve absolute clarity with precision task management.',
    },
    {
      'icon': Icons.auto_awesome_mosaic,
      'title': 'Organize Everything',
      'body': 'Structure your daily protocol with elegant simplicity and powerful insights.',
    },
    {
      'icon': Icons.insights,
      'title': 'Track Your Progress',
      'body': 'Monitor your velocity and build unstoppable momentum in your craft.',
    },
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (!mounted) return;
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.bgGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0, top: 16.0),
                  child: TextButton(
                    onPressed: _completeOnboarding,
                    child: const Text(
                      'SKIP',
                      style: TextStyle(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.all(40),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.accentCopper.withValues(alpha: 0.1),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.accentCopper.withValues(alpha: 0.2),
                                      blurRadius: 40,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _pages[index]['icon'] as IconData,
                                  size: 120,
                                  color: AppColors.accentCopper,
                                ),
                              ).animate(key: ValueKey(_currentPage))
                               .scale(duration: 400.ms, curve: Curves.easeOutBack)
                               .fadeIn(duration: 400.ms),
                            ),
                          ),
                          const SizedBox(height: 48),
                          Text(
                            _pages[index]['title']!,
                            style: Theme.of(context).textTheme.displaySmall,
                            textAlign: TextAlign.center,
                          ).animate(key: ValueKey('title_$_currentPage'))
                           .fade(duration: 400.ms, delay: 200.ms)
                           .slideY(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut),
                          const SizedBox(height: 16),
                          Text(
                            _pages[index]['body']!,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ).animate(key: ValueKey('body_$_currentPage'))
                           .fade(duration: 400.ms, delay: 400.ms)
                           .slideY(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut),
                          const SizedBox(height: 48),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pages.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: _currentPage == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? AppColors.accentCopper : AppColors.textTertiary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: AetherButton(
                  label: 'GET STARTED',
                  onPressed: _completeOnboarding,
                ).animate()
                 .shimmer(delay: 1000.ms, duration: 1500.ms, color: Colors.white24),
              ),
              const SizedBox(height: 24),
              const Text(
                'CRAFTED FOR HIGH-ACHIEVERS',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 10,
                  letterSpacing: 2.5,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
