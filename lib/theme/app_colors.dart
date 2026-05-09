import 'package:flutter/material.dart';

class AppColors {
  // === BACKGROUNDS ===
  static const Color bgDeep        = Color(0xFF0F0D14);   // Very deep graphite-plum
  static const Color bgSurface     = Color(0xFF1A1622);   // Secondary surface, smoky aubergine
  static const Color bgCard        = Color(0xFF221E2E);   // Card surface, dark mauve
  static const Color bgCardAlt     = Color(0xFF1E1A28);   // Alternate card surface
  static const Color bgGlass       = Color(0x1AFFFFFF);   // Glass surface overlay (10% white)

  // === ACCENTS ===
  static const Color accentCopper  = Color(0xFFD4956A);   // Rose-gold / copper glow — PRIMARY CTA
  static const Color accentCopperLight = Color(0xFFEBB99A); // Lighter copper for hover/focus
  static const Color accentCopperGlow  = Color(0x33D4956A); // Copper ambient glow (20% opacity)
  static const Color accentViolet  = Color(0xFF9B7FD4);   // Muted amethyst-violet — secondary accent
  static const Color accentOrchid  = Color(0xFFB892C8);   // Iridescent orchid for highlights

  // === STATUS COLORS ===
  static const Color statusPending    = Color(0xFFD4956A); // Copper — pending
  static const Color statusCompleted  = Color(0xFFD4956A); // Amber-coral — completed (dimmed)
  static const Color statusInProgress = Color(0xFF9B7FD4); // Violet — in progress
  static const Color priorityHigh     = Color(0xFFC0644A); // Wine-tinted copper — high priority
  static const Color priorityMid      = Color(0xFFD4956A); // Copper — mid priority
  static const Color priorityLow      = Color(0xFF6B6480); // Muted lavender — low priority

  // === TEXT ===
  static const Color textPrimary   = Color(0xFFF2EEF7);   // Off-white pearl
  static const Color textSecondary = Color(0xFFB0A8C0);   // Muted lavender-gray
  static const Color textTertiary  = Color(0xFF6B6480);   // Dimmed lavender
  static const Color textHint      = Color(0xFF4A4358);   // Very dim hint text

  // === BORDERS & DIVIDERS ===
  static const Color borderSubtle  = Color(0x1AFFFFFF);   // 10% white border
  static const Color borderGlow    = Color(0x33D4956A);   // Copper-glow border on focus

  // === BOTTOM NAV ===
  static const Color navActive     = Color(0xFFD4956A);   // Active tab copper
  static const Color navInactive   = Color(0xFF4A4358);   // Inactive tab dim

  // === GRADIENTS ===
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F0D14), Color(0xFF1A1224), Color(0xFF0F0D14)],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient copperGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4956A), Color(0xFFBF7A52)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2A2438), Color(0xFF1A1622)],
  );
}
