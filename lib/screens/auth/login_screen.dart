import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aether_button.dart';
import '../../widgets/aether_text_field.dart';
import '../../services/auth_service.dart';
import '../../utils/helpers.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _emailError;
  String? _passwordError;

  void _login() async {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    bool hasError = false;
    if (email.isEmpty || !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      _emailError = 'Please enter a valid email address.';
      hasError = true;
    }
    if (password.length < 6) {
      _passwordError = 'Password must be at least 6 characters.';
      hasError = true;
    }

    if (hasError) {
      setState(() {});
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authService = context.read<AuthService>();
      await authService.signIn(email, password);
      if (!mounted) return;
      context.go('/home');
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      showAetherSnackBar(context, mapAuthError(e.code), isError: true);
    } catch (e) {
      if (!mounted) return;
      showAetherSnackBar(context, 'An unexpected error occurred.', isError: true);
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.4,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.bgSurface,
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.borderSubtle,
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.blur_on,
                        size: 80,
                        color: AppColors.accentCopper,
                      ).animate().fade(duration: 800.ms).scale(begin: const Offset(0.8, 0.8), duration: 800.ms, curve: Curves.easeOutBack),
                      const SizedBox(height: 16),
                      Text(
                        'AetherTask',
                        style: Theme.of(context).textTheme.displaySmall,
                      ).animate().fade(duration: 600.ms, delay: 200.ms).slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOut),
                      const SizedBox(height: 8),
                      const Text(
                        'ELEVATE YOUR FOCUS',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                          letterSpacing: 3.0,
                        ),
                      ).animate().fade(duration: 600.ms, delay: 400.ms),
                    ],
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -32),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.bgCard,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: AppColors.borderSubtle),
                    ),
                    padding: const EdgeInsets.all(28.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Welcome Back',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Sign in to your sanctuary',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 28),
                        AetherTextField(
                          label: 'EMAIL ADDRESS',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          errorText: _emailError,
                        ),
                        const SizedBox(height: 20),
                        AetherTextField(
                          label: 'PASSWORD',
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          errorText: _passwordError,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? Icons.visibility_off : Icons.visibility,
                              color: AppColors.textTertiary,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              'FORGOT PASSWORD?',
                              style: TextStyle(
                                color: AppColors.accentCopper,
                                fontSize: 12,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        AetherButton(
                          label: 'SIGN IN',
                          isLoading: _isLoading,
                          onPressed: _login,
                        ),
                        const SizedBox(height: 24),
                        GestureDetector(
                          onTap: () => context.push('/signup'),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              text: 'New to the craft? ',
                              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                              children: [
                                TextSpan(
                                  text: 'CREATE ACCOUNT',
                                  style: TextStyle(
                                    color: AppColors.accentCopper,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(duration: 600.ms, delay: 600.ms).slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'PRIVACY · TERMS · CONTACT',
                  style: TextStyle(
                    color: AppColors.textTertiary,
                    fontSize: 10,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
