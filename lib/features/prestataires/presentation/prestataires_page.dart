import 'package:flutter/material.dart';

// Imports de votre projet
import '../../../core/theme/app_colors.dart';

class PrestatairesPage extends StatefulWidget {
  const PrestatairesPage({super.key});

  @override
  State<PrestatairesPage> createState() => _PrestatairesPageState();
}

class _PrestatairesPageState extends State<PrestatairesPage> {
  // Contrôleur pour le carrousel
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Données des 3 cartes
  final List<Map<String, String>> _promoCards = [
    {
      'title': 'Burn your',
      'subtitle': 'Calories',
      'image': 'assets/images/cardio_1.jpg', // Remplacez par votre image
    },
    {
      'title': 'Find your',
      'subtitle': 'Photographer',
      'image': 'assets/images/cardio_2.jpg', // Remplacez par votre image
    },
    {
      'title': 'Enjoy your',
      'subtitle': 'Wedding',
      'image': 'assets/images/cardio_3.jpg', // Remplacez par votre image
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                child: Row(
                  children: [
                    Container(
                      height: 30,
                      width: 30,
                      decoration: const BoxDecoration(
                        color: AppColors.coral,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Prestataires',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const Icon(Icons.search, color: Colors.black, size: 28),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // --- CARROUSEL PRINCIPAL (Style "Burn your Calories") ---
              SizedBox(
                height: 200, // Hauteur du carrousel
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _promoCards.length,
                  itemBuilder: (context, index) {
                    final card = _promoCards[index];
                    return _buildGradientCard(
                      title: card['title']!,
                      subtitle: card['subtitle']!,
                      imagePath: card['image']!,
                    );
                  },
                ),
              ),

              // --- INDICATEURS (3 points) ---
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _promoCards.length,
                      (index) => _buildDot(index == _currentPage),
                ),
              ),

              const SizedBox(height: 30),

              // Le reste de votre interface (Catégories, Deals, etc.)
              // ... (Votre code existant pour le reste de la page) ...
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget de la carte avec dégradé, image et texte ---
  Widget _buildGradientCard({
    required String title,
    required String subtitle,
    required String imagePath,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Image de fond
            Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Image placeholder si l'image n'est pas trouvée
                return Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, color: Colors.grey),
                );
              },
            ),

            // 2. Dégradé de couleurs (Violet / Orange / Rouge)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    const Color(0xFF6A1B9A).withValues(alpha: 0.9), // Violet profond
                    const Color(0xFFE91E63).withValues(alpha: 0.8), // Rose/Fuchsia
                    const Color(0xFFFF9800).withValues(alpha: 0.8), // Orange
                  ],
                ),
              ),
            ),

            // 3. Texte en surimpression
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20.0),
              child: Align(
                alignment: Alignment.centerRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            offset: Offset(0, 2),
                            blurRadius: 4,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget des points indicateurs ---
  Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 10 : 8,
      height: isActive ? 10 : 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.coral : Colors.grey[300],
      ),
    );
  }
}