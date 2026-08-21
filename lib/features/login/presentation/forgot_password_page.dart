import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';

/// Ã‰cran "Mot de passe oubliÃ©" : saisie de l'e-mail pour recevoir
/// les instructions de rÃ©initialisation.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // ContrÃ´leur pour prÃ©-remplir l'email
  final TextEditingController _emailController =
      TextEditingController(text: 'mail@utulivuevent.com');

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendResetEmail() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Instructions envoyÃ©es Ã  ${_emailController.text.trim()} (Ã  connecter plus tard).'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SafeArea pour Ã©viter que l'interface passe sous l'encoche du tÃ©lÃ©phone
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barre supÃ©rieure avec la flÃ¨che retour et le titre centrÃ©
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // FlÃ¨che retour alignÃ©e Ã  gauche
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.black, size: 22),
                      onPressed: () => context.pop(),
                    ),
                  ),
                  // Titre centrÃ©
                  const Text(
                    'Mot de passe oubliÃ©',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Contenu principal
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Texte explicatif
                  const Text(
                    'Saisissez votre adresse e-mail et nous vous enverrons les instructions pour rÃ©initialiser votre mot de passe',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5, // Espacement entre les lignes
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Label "Email"
                  const Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 5),

                  // Champ Email
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(fontSize: 16, color: Colors.black),
                    decoration: const InputDecoration(
                      hintText: 'Entrez votre email',
                      hintStyle: TextStyle(color: Colors.grey),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.black26),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: AppColors.primary, width: 2),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Bouton "Envoyer"
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _sendResetEmail,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Envoyer',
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
