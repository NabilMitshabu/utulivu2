import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

/// Ã‰cran de bienvenue affichÃ© aprÃ¨s la connexion.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ============================================================
          // 1. PHOTO DE FOND
          // ============================================================
          Positioned.fill(
            child: Image.asset(
              'assets/images/background_welcome.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white,
                        AppColors.primaryLight,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ============================================================
          // 2. FLOU SUPPLÃ‰MENTAIRE SUR LA PHOTO
          // ============================================================
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 3,
                sigmaY: 3,
              ),
              child: const SizedBox(),
            ),
          ),

          // ============================================================
          // 3. VOILE BLANC TRANSPARENT
          //    Permet de garder le texte parfaitement lisible
          // ============================================================
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.94),
                    Colors.white.withValues(alpha: 0.72),
                    Colors.white.withValues(alpha: 0.30),
                    Colors.white.withValues(alpha: 0.12),
                  ],
                  stops: const [
                    0.0,
                    0.38,
                    0.72,
                    1.0,
                  ],
                ),
              ),
            ),
          ),

          // ============================================================
          // 4. CONTENU
          // ============================================================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 22.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // ==================================================
                  // PASTILLE VIOLETTE
                  // ==================================================
                  Container(
                    height: 50,
                    width: 50,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // ==================================================
                  // TITRE
                  // ==================================================
                  const Text(
                    'Bienvenue\nsur Utulivu',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // DESCRIPTION
                  // ==================================================
                  const Text(
                    'CommenÃ§ons par mieux vous connaÃ®tre afin de vous proposer les prestataires, les services et les recommandations les plus adaptÃ©s Ã  votre Ã©vÃ©nement.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),

                  const Spacer(),

                  // ==================================================
                  // BOUTON "PLUS TARD"
                  // ==================================================
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 10,
                        sigmaY: 10,
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: 0.35,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: 0.6,
                            ),
                            width: 1,
                          ),
                        ),
                        child: TextButton(
                          onPressed: () {
                            context.goNamed(
                              AppRoutes.home.name,
                            );
                          },
                          child: const Text(
                            'Plus tard',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ==================================================
                  // BOUTON "COMMENCER"
                  // ==================================================
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        // "Commencer" : questionnaire (nom, prÃ©nom, profil)
                        context.pushNamed(
                          AppRoutes.nameQuestion.name,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          0xFF7C3AED,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Commencer',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}