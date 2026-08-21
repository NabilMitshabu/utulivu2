import 'package:flutter/material.dart';

import '../models/service_provider.dart';
import '../theme/app_colors.dart';

class ServiceProvidersSection extends StatelessWidget {
  const ServiceProvidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final providers = [
      const ServiceProvider(
        name: "Maison Kivu",
        service: "Traiteur",
        rating: "4.8",
        imageUrl:
            "https://images.unsplash.com/photo-1555244162-803834f70033?w=500",
        isFavorite: false,
      ),
      const ServiceProvider(
        name: "Event Délice",
        service: "Décoration",
        rating: "4.9",
        imageUrl:
            "https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=500",
        isFavorite: true,
      ),
      const ServiceProvider(
        name: "Studio Lumière",
        service: "Photographe",
        rating: "4.7",
        imageUrl:
            "https://images.unsplash.com/photo-1519741497674-611481863552?w=500",
        isFavorite: false,
      ),
      const ServiceProvider(
        name: "Belle Ambiance",
        service: "Organisation",
        rating: "4.9",
        imageUrl:
            "https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?w=500",
        isFavorite: false,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                "Prestataires recommandés",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Text(
                "Voir tout",
                style: TextStyle(
                  color: AppColors.blue,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        SizedBox(
          height: 235,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: providers.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return ServiceProviderCard(
                provider: providers[index],
              );
            },
          ),
        ),
      ],
    );
  }
}

class ServiceProviderCard extends StatelessWidget {
  final ServiceProvider provider;

  const ServiceProviderCard({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        // Contour + ombre douce
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.035),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            spreadRadius: 0,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─────────────────────────────
            // IMAGE — PREND TOUTE LA LARGEUR
            // ─────────────────────────────
            Stack(
              children: [
                Image.network(
                  provider.imageUrl,
                  width: double.infinity,
                  height: 125,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) {
                    return Container(
                      width: double.infinity,
                      height: 125,
                      color: AppColors.background,
                      child: const Center(
                        child: Icon(
                          Icons.image_outlined,
                          color: AppColors.textMuted,
                          size: 30,
                        ),
                      ),
                    );
                  },
                ),

                // Léger dégradé en bas de l'image
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.18),
                        ],
                      ),
                    ),
                  ),
                ),

                // ─────────────────────────
                // FAVORI
                // ─────────────────────────
                Positioned(
                  top: 9,
                  right: 9,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.10),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      provider.isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 17,
                      color: provider.isFavorite
                          ? Colors.redAccent
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),

            // ─────────────────────────────
            // PARTIE INFÉRIEURE
            // ─────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                11,
                10,
                11,
                10,
              ),
              decoration: BoxDecoration(
                color: Colors.white,

                // Petite ombre interne visuelle au niveau
                // de la séparation image / contenu
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    provider.service,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 15,
                      ),

                      const SizedBox(width: 3),

                      Text(
                        provider.rating,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const Spacer(),

                      Container(
                        width: 25,
                        height: 25,
                        decoration: BoxDecoration(
                          color: AppColors.blue.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.blue,
                          size: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}