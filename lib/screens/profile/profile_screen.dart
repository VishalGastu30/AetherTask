import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aether_button.dart';
import '../../services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _signOut(BuildContext context) async {
    await context.read<AuthService>().signOut();
    if (!context.mounted) return;
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('PROFILE'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.bgGradient,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.cardGradient,
                  border: Border.all(color: AppColors.accentCopper, width: 2),
                ),
                child: const Icon(Icons.person, size: 48, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              Text(
                user?.displayName ?? 'Aether User',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 8),
              Text(
                user?.email ?? 'No email linked',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 48),
              _buildSettingsRow(Icons.notifications_outlined, 'Notifications', true),
              const SizedBox(height: 16),
              _buildSettingsRow(Icons.dark_mode_outlined, 'Dark Theme', true),
              const SizedBox(height: 16),
              _buildSettingsRow(Icons.security_outlined, 'Privacy & Security', false),
              const SizedBox(height: 16),
              _buildSettingsRow(Icons.help_outline, 'Help & Support', false),
              const SizedBox(height: 48),
              AetherButton(
                label: 'DISCONNECT',
                icon: Icons.logout,
                onPressed: () => _signOut(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsRow(IconData icon, String title, bool hasToggle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.bgCardAlt,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (hasToggle)
            Switch(
              value: true,
              onChanged: (val) {},
              activeThumbColor: AppColors.accentCopper,
              activeTrackColor: AppColors.accentCopperGlow,
              inactiveThumbColor: AppColors.textSecondary,
              inactiveTrackColor: AppColors.bgDeep,
            )
          else
            const Icon(Icons.chevron_right, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
