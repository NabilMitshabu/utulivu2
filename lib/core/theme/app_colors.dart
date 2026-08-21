import 'package:flutter/material.dart';

/// Palette de couleurs officielle de l'application Utulivu.
///
/// Utiliser exclusivement ces tokens dans toute l'app :
/// aucune couleur codée en dur dans les écrans.
sealed class AppColors {
  // ── Couleur principale : VIOLET ──────────────────────────
  static const primary = Color(0xFF7C3AED);
  static const primaryDark = Color(0xFF4B1EA8);
  static const primaryLight = Color(0xFFE0D4F5);
  static const primaryOverlay = Color(0x207C3AED);

  // ── Compatibilité (anciens tokens) ───────────────────────
  static const accent = primary;
  static const blue = Color(0xFF5B8CFF);
  static const green = Color(0xFF75A84B);

  // ── Marques / réseaux sociaux ────────────────────────────
  static const facebook = Color(0xFF1877F2);

  // ── Feedback positif (case conditions, etc.) ─────────────
  static const greenCheck = Color(0xFF22C55E);

  // ── Accents boutique / promos ────────────────────────────
  static const coral = Color(0xFFFF8A80);

  // ── Fonds ────────────────────────────────────────────────
  static const background = Color(0xFFF6F1EF);
  static const backgroundLight = Color(0xFFF7F8FC);

  // ── Textes ───────────────────────────────────────────────
  static const textPrimary = Color(0xFF2E2E2E);
  static const textSecondary = Color(0xFF6B6B6B);
  static const textMuted = Color(0xFF858585);

  // ── États ────────────────────────────────────────────────
  static const success = Color(0xFF19B36B);
  static const warning = Color(0xFFE6A817);
  static const error = Color(0xFFE57373);
  static const errorDark = Color(0xFFD32F2F);
  static const errorLight = Color(0xFFFFE5E5);
  static const placeholderGrey = Color(0xFFD3D3D3);

  // ── Ombres ───────────────────────────────────────────────
  static const cardShadow = Color(0x0D000000);
  static const shadowBlue = Color(0x405B8CFF);

  // ── Dégradés ─────────────────────────────────────────────
  static const gradientPrimary = LinearGradient(
    colors: [primary, Color(0xFF5B21B6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientBlue = LinearGradient(
    colors: [blue, Color(0xFF2F5BFF)],
  );
}
