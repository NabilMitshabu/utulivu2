import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

/// Ã‰cran d'onboarding : carrousel d'images avec effet de profondeur.
///
/// Un PageView transparent sert uniquement de moteur de swipe ; les images
/// sont positionnÃ©es dans un Stack en fonction de la position continue
/// ([_page]) du contrÃ´leur. L'image voisine apparaÃ®t en retrait (rÃ©duite)
/// et son texte est masquÃ©.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _purple = AppColors.primary;
  static const double _viewportFraction = 0.82;

  late final PageController _pageController;
  double _page = 0.0;
  int _currentPage = 0;

  // DonnÃ©es des 3 Ã©crans
  final List<Map<String, String>> _pagesData = [
    {
      'image': 'assets/images/marriage_car.png',
      'title': 'Moins de stress, plus\nde cÃ©lÃ©bration',
      'subtitle':
          'Simplifiez l\u2019organisation de votre Ã©vÃ©nement, de la prÃ©paration jusqu\u2019au jour J.',
    },
    {
      'image': 'assets/images/invites_phone.png',
      'title': 'Ne perdez plus le\ncontrÃ´le de vos invitÃ©s',
      'subtitle':
          'Suivez les rÃ©ponses et gardez une vue claire sur votre liste d\u2019invitÃ©s.',
    },
    {
      'image': 'assets/images/party.png',
      'title': 'Profitez de votre\nÃ©vÃ©nement, nous\ngÃ©rons le reste',
      'subtitle':
          'Invitations digitales, QR codes, suivi des invitÃ©s et organisation simplifiÃ©e pour une expÃ©rience sans stress.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: _viewportFraction);
    _pageController.addListener(_onPageScroll);
  }

  void _onPageScroll() {
    final bool ready = _pageController.hasClients &&
        _pageController.position.haveDimensions;
    final double? page = ready ? _pageController.page : null;
    if (page != null && mounted && page != _page) {
      setState(() => _page = page);
    }
  }

  void _goToLogin() {
    context.goNamed(AppRoutes.login.name);
  }

  @override
  void dispose() {
    _pageController.removeListener(_onPageScroll);
    _pageController.dispose();
    super.dispose();
  }

  /// Carrousel : les 3 images empilÃ©es + le PageView transparent par-dessus
  /// qui rÃ©cupÃ¨re le swipe.
  Widget _buildCarousel() {
    return Expanded(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double screenWidth = constraints.maxWidth;
          final double imageHeight = constraints.maxHeight;

          // Peindre d'abord les images les plus Ã©loignÃ©es afin que
          // l'image principale reste toujours au premier plan.
          final List<int> orderedIndexes = List<int>.generate(
            _pagesData.length,
            (int i) => i,
          )..sort(
              (int a, int b) => ((b - _page).abs())
                  .compareTo(((a - _page).abs())),
            );

          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Les 3 images
              for (final int index in orderedIndexes)
                _buildImage(
                  index: index,
                  page: _page,
                  screenWidth: screenWidth,
                  imageHeight: imageHeight,
                ),

              // Zone qui rÃ©cupÃ¨re le swipe
              Positioned.fill(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pagesData.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return const SizedBox.expand();
                  },
                  onPageChanged: (int index) {
                    setState(() => _currentPage = index);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Une image du carrousel, dÃ©calÃ©e et rÃ©duite selon sa distance Ã  la
  /// page courante.
  Widget _buildImage({
    required int index,
    required double page,
    required double screenWidth,
    required double imageHeight,
  }) {
    final double offset = index - page;
    final double absOffset =
        (offset.abs()).clamp(0.0, 1.0).toDouble();

    // RÃ©duction verticale/horizontale : l'image voisine ne commence ni ne
    // finit Ã  la mÃªme hauteur que l'image principale.
    final double scale = 1.0 - absOffset * 0.18;

    // DÃ©calage horizontal : une "colonne" par page.
    final double dx = offset * screenWidth * 0.80;

    return Transform.translate(
      offset: Offset(dx, 0),
      child: Transform.scale(
        scale: scale,
        child: Opacity(
          opacity: 1.0 - absOffset * 0.25,
          child: SizedBox(
            width: screenWidth * _viewportFraction,
            height: imageHeight,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage(_pagesData[index]['image']!),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  // DÃ©gradÃ© noir pour la lisibilitÃ© du texte
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.7),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Texte sur l'image (Nom + Lieu), masquÃ© dÃ¨s que la page
                  // s'Ã©carte du centre
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Opacity(
                      opacity: 1.0 - absOffset,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            index == 0
                                ? 'Le mariage parfait'
                                : index == 1
                                    ? 'Barry & Iris'
                                    : 'Espace Paradja',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            index == 0
                                ? 'Lubumbashi, RD Congo'
                                : index == 1
                                    ? 'Kolwezi, RD Congo'
                                    : 'Lubumbashi, RD Congo',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Bouton "Sauter" en haut Ã  droite
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: TextButton(
                  onPressed: _goToLogin,
                  child: const Text(
                    'Sauter',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              ),
            ),

            // Carrousel d'images
            _buildCarousel(),

            const SizedBox(height: 30),

            // Titre + sous-titre de la page courante uniquement
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Column(
                key: ValueKey<int>(_currentPage),
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      _pagesData[_currentPage]['title']!,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      _pagesData[_currentPage]['subtitle']!,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bas de page : Indicateur 01 / 03, Barre de progression et Bouton
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Indicateur "01 / 03"
                  Text(
                    '0${_currentPage + 1} / 03',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Barre de progression fine et violette
                  Container(
                    height: 2,
                    width: 60 + (_currentPage * 60),
                    decoration: BoxDecoration(
                      color: _purple,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Bouton "Suivant" / "Commencer"
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < 2) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        } else {
                          _goToLogin();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _purple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        _currentPage == 2 ? 'Commencer' : 'Suivant',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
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
