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

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  
  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;

  void _signup() async {
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmError = null;
    });

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    bool hasError = false;
    
    if (name.length < 2) {
      _nameError = 'Name must be at least 2 characters.';
      hasError = true;
    }
    if (email.isEmpty || !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      _emailError = 'Please enter a valid email address.';
      hasError = true;
    }
    if (password.length < 6) {
      _passwordError = 'Password must be at least 6 characters.';
      hasError = true;
    }
    if (password != confirm) {
      _confirmError = 'Passwords do not match.';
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
      await authService.signUp(email, password, name);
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
                height: MediaQuery.of(context).size.height * 0.35,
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
                          'Create Account',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Begin your craft.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 28),
                        AetherTextField(
                          label: 'FULL NAME',
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          errorText: _nameError,
                        ),
                        const SizedBox(height: 20),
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
                        const SizedBox(height: 20),
                        AetherTextField(
                          label: 'CONFIRM PASSWORD',
                          controller: _confirmController,
                          obscureText: _obscureConfirm,
                          errorText: _confirmError,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                              color: AppColors.textTertiary,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirm = !_obscureConfirm;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 32),
                        AetherButton(
                          label: 'SIGN UP',
                          isLoading: _isLoading,
                          onPressed: _signup,
                        ),
                        const SizedBox(height: 24),
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              text: 'Already have an account? ',
                              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                              children: [
                                TextSpan(
                                  text: 'SIGN IN',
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
