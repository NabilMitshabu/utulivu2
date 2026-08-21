import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

/// TroisiÃ¨me Ã©tape du questionnaire : localisation.
class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  // ContrÃ´leurs pour les champs
  final TextEditingController _countryController =
      TextEditingController(text: 'RD-Congo');
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _eventCityController = TextEditingController();

  // Ã‰tat de la case Ã  cocher
  bool _isNotDecided = false;

  void _goNext() {
    context.pushNamed(AppRoutes.eventDate.name);
  }

  @override
  void dispose() {
    _countryController.dispose();
    _cityController.dispose();
    _eventCityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // --- Barre de navigation supÃ©rieure ---
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.black, size: 22),
                      onPressed: () => context.pop(),
                    ),
                  ),
                  const Text(
                    'Localisation',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            // --- Contenu scrollable ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // Texte de description
                    const Text(
                      'Indiquez oÃ¹ vous vivez et oÃ¹ se dÃ©roulera votre Ã©vÃ©nement pour une expÃ©rience personnalisÃ©e.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // --- Champ Pays ---
                    const Text(
                      'Pays',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextField(
                      controller: _countryController,
                      style:
                          const TextStyle(fontSize: 16, color: Colors.black),
                      decoration: const InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.black26),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.primary, width: 2),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // --- Champ Ville ---
                    const Text(
                      'Ville',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextField(
                      controller: _cityController,
                      style:
                          const TextStyle(fontSize: 16, color: Colors.black),
                      decoration: const InputDecoration(
                        hintText: 'Select location',
                        hintStyle: TextStyle(color: Colors.grey),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.black26),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.primary, width: 2),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // --- Champ Ville de l'Ã©vÃ©nement ---
                    const Text(
                      "Ville de l'Ã©vÃ©nement",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextField(
                      controller: _eventCityController,
                      style:
                          const TextStyle(fontSize: 16, color: Colors.black),
                      decoration: const InputDecoration(
                        hintText: 'Select location',
                        hintStyle: TextStyle(color: Colors.grey),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.black26),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.primary, width: 2),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // --- Case Ã  cocher "Pas encore dÃ©cidÃ©" ---
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isNotDecided = !_isNotDecided;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                              color: _isNotDecided
                                  ? AppColors.primary
                                  : Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _isNotDecided
                                    ? AppColors.primary
                                    : Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            child: _isNotDecided
                                ? const Icon(Icons.check,
                                    color: Colors.white, size: 16)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "Nous n'avons pas encore dÃ©cidÃ©",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- Bas de page : Texte et Bouton ---
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: Column(
                children: [
                  const Text(
                    'Vous pourrez modifier ces informations Ã \ntout moment dans votre profil.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _goNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Suivant',
                        style: TextStyle(
                          fontSize: 17,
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
