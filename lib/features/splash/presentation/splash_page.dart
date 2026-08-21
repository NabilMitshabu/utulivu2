import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

/// Ã‰cran de dÃ©marrage (splash) affichÃ© au lancement.
///
/// Fond violet uni, logo centrÃ© avec animation de fondu,
/// puis redirection automatique vers la connexion aprÃ¨s 3 secondes.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _background = AppColors.primaryDark;

  late final AnimationController _controller;
  late final Animation<double> _opacityAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Animation d'apparition du logo (fondu)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();

    // Navigation vers l'onboarding aprÃ¨s 3 secondes
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      context.goNamed(AppRoutes.onboarding.name);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: Center(
        child: FadeTransition(
          opacity: _opacityAnimation,
          child: Image.asset(
            'assets/images/logo.webp',
            width: 250,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
