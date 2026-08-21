import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Interface Prestataires : détails du mariage, catégories,
/// offres de la semaine et grille de produits.
class PrestatairesPage extends StatelessWidget {
  const PrestatairesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Barre de navigation supérieure ---
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                child: Row(
                  children: [
                    // Icône logo
                    Container(
                      height: 30,
                      width: 30,
                      decoration: const BoxDecoration(
                        color: AppColors.coral,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Titre
                    const Expanded(
                      child: Text(
                        'My Wedding Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    // Icône recherche
                    const Icon(Icons.search, color: Colors.black, size: 28),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // --- Bannière (Carrousel) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[300],
                  ),
                  child: Stack(
                    children: [
                      // Simulation de l'image de fond
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            color: Colors.grey[350],
                            // child: Image.asset('assets/wedding_cake.jpg', fit: BoxFit.cover),
                          ),
                        ),
                      ),

                      // Dégradé pour la lisibilité
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.white.withValues(alpha: 0.3),
                                Colors.white.withValues(alpha: 0.6),
                                Colors.white.withValues(alpha: 0.9),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Texte de la bannière
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Wedding Cake',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Give the Best Cake',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color:
                                    AppColors.coral.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                '50% Discount',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.coral,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Indicateurs de page (Points)
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(true),
                  const SizedBox(width: 6),
                  _buildDot(false),
                  const SizedBox(width: 6),
                  _buildDot(false),
                ],
              ),

              const SizedBox(height: 25),

              // --- Section Categories ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Categories',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'See all >',
                        style: TextStyle(
                            fontSize: 14, color: AppColors.coral),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Puces de catégories
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildCategoryChip('Venue', isSelected: true),
                    const SizedBox(width: 10),
                    _buildCategoryChip('Photography'),
                    const SizedBox(width: 10),
                    _buildCategoryChip('Hair & Makeup'),
                    const SizedBox(width: 10),
                    _buildCategoryChip('Wedding...'),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // --- Section Compte à rebours (Deals of the Week) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Deals of the Week',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'See all >',
                        style: TextStyle(
                            fontSize: 14, color: AppColors.coral),
                      ),
                    ),
                  ],
                ),
              ),

              // Timer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTimerItem('2', 'Days'),
                    _buildTimerSeparator(),
                    _buildTimerItem('17', 'Hours'),
                    _buildTimerSeparator(),
                    _buildTimerItem('45', 'Minutes'),
                    _buildTimerSeparator(),
                    _buildTimerItem('36', 'Seconds'),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // --- Grille de produits ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Carte 1
                    Expanded(
                      child: _buildProductCard(
                        title: 'Brown Wood Cutlery',
                        location: 'San Francisco, CA · Accessories',
                        oldPrice: '\$50',
                        newPrice: '\$25',
                        discount: 'Save 50%',
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Carte 2
                    Expanded(
                      child: _buildProductCard(
                        title: 'Pink Rose B...',
                        location: 'San Francis...',
                        oldPrice: '\$100',
                        newPrice: '\$50',
                        discount: '',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widgets Helpers ---

  Widget _buildTimerSeparator() {
    return const Text(
      ':',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.coral,
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      height: 8,
      width: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.coral : Colors.grey[300],
      ),
    );
  }

  Widget _buildCategoryChip(String label, {bool isSelected = false}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.coral : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.coral.withValues(alpha: 0.5),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.coral,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimerItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.coral,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildProductCard({
    required String title,
    required String location,
    required String oldPrice,
    required String newPrice,
    required String discount,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            // Image du produit
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  '256 x 168',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ),
            ),
            // Badge de réduction
            if (discount.isNotEmpty)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.coral,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    discount,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        const SizedBox(height: 4),
        // Ligne lieu
        Row(
          children: [
            const Icon(Icons.location_on_outlined,
                size: 14, color: Colors.grey),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                location,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Ligne prix
        Row(
          children: [
            Text(
              oldPrice,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              newPrice,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
          ],
        ),
      ],
    );
  }
}
