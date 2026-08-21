import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

/// PremiÃ¨re Ã©tape du questionnaire : nom, prÃ©nom et type de profil.
class NameQuestionScreen extends StatefulWidget {
  const NameQuestionScreen({super.key});

  @override
  State<NameQuestionScreen> createState() => _NameQuestionScreenState();
}

class _NameQuestionScreenState extends State<NameQuestionScreen> {
  // ContrÃ´leurs pour les champs Nom et PrÃ©nom
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();

  // Ã‰tat de la sÃ©lection du profil
  String _selectedProfile = 'MariÃ©e'; // "MariÃ©e" est sÃ©lectionnÃ© par dÃ©faut

  // Liste des options
  final List<String> _profiles = [
    'MariÃ©e',
    'MariÃ©',
    'Prestataire',
    'Organisateur',
  ];

  void _goNext() {
    context.pushNamed(AppRoutes.partner.name);
  }

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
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
                    'Quel est votre nom ?',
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
                      'CommenÃ§ons par faire connaissance.\nVeuillez renseigner votre nom.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Titre "Nom et Prenom"
                    const Text(
                      'Nom et Prenom',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Champs Nom et PrÃ©nom cÃ´te Ã  cÃ´te
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _lastNameController,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.black),
                            decoration: const InputDecoration(
                              hintText: 'Nom',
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
                        ),
                        const SizedBox(width: 20), // Espace entre les deux champs
                        Expanded(
                          child: TextField(
                            controller: _firstNameController,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.black),
                            decoration: const InputDecoration(
                              hintText: 'PrÃ©nom',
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
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    // Titre "Je suis le(la)"
                    const Text(
                      'Je suis le(la)',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Puces de sÃ©lection (Chips)
                    // Wrap pour passer automatiquement Ã  la ligne
                    Wrap(
                      spacing: 10.0,
                      runSpacing: 10.0,
                      children: _profiles.map((String profile) {
                        final bool isSelected = _selectedProfile == profile;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedProfile = profile;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              profile,
                              style: TextStyle(
                                fontSize: 15,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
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
                  // Texte d'avertissement gris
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

                  // Bouton "Suivant"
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
