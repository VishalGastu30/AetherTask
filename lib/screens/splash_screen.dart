import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      context.go('/home');
    } else {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      final bool onboardingDone = prefs.getBool('onboarding_done') ?? false;
      if (onboardingDone) {
        context.go('/login');
      } else {
        context.go('/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.bgGradient,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.blur_on,
              size: 140,
              color: AppColors.accentCopper,
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .fade(duration: 800.ms)
             .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.05, 1.05), duration: 1500.ms, curve: Curves.easeInOutSine)
             .tint(color: AppColors.accentOrchid, duration: 1500.ms),
            const SizedBox(height: 32),
            Text(
              'AetherTask',
              style: Theme.of(context).textTheme.displayMedium,
            ).animate()
             .fade(duration: 600.ms, delay: 400.ms)
             .slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOut)
             .shimmer(delay: 1000.ms, duration: 1200.ms, color: AppColors.textPrimary),
            const SizedBox(height: 24),
            const Text(
              'PRECISION • CRAFT • FLOW',
              style: TextStyle(
                color: AppColors.textTertiary,
                fontSize: 12,
                letterSpacing: 4.0,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fade(duration: 600.ms, delay: 800.ms),
          ],
        ),
      ),
    );
  }
}
