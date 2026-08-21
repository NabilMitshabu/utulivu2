import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

/// Ã‰cran d'inscription.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // ContrÃ´leurs pour prÃ©-remplir les champs
  final TextEditingController _nameController =
      TextEditingController(text: 'Iris West');
  final TextEditingController _emailController =
      TextEditingController(text: 'iriswest@mail.com');
  final TextEditingController _passwordController =
      TextEditingController(text: 'â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢');

  // Ã‰tat de la case Ã  cocher
  bool _isTermsAccepted = true;

  void _signUp() {
    context.goNamed(AppRoutes.welcome.name);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // --- En-tÃªte avec Titre et Cercle Photo de Profil ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Partie Titre
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bienvenue',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'CrÃ©ez votre compte pour commencer',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),


                ],
              ),

              const SizedBox(height: 20),

              // --- Champs de formulaire ---

              // Nom
              const Text(
                'Nom',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 5),
              TextField(
                controller: _nameController,
                style: const TextStyle(fontSize: 16, color: Colors.black),
                decoration: const InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Email
              const Text(
                'Email',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 5),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(fontSize: 16, color: Colors.black),
                decoration: const InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Mot de passe
              const Text(
                'Mot de passe',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 5),
              TextField(
                controller: _passwordController,
                obscureText: true,
                style: const TextStyle(
                    fontSize: 16, color: Colors.black, letterSpacing: 2),
                decoration: const InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary, width: 2),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // --- Case Ã  cocher Conditions d'utilisation ---
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isTermsAccepted = !_isTermsAccepted;
                  });
                },
                child: Row(
                  children: [
                    // Cercle vert avec coche
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: _isTermsAccepted
                            ? AppColors.greenCheck
                            : Colors.transparent, // Vert
                        shape: BoxShape.circle,
                        border: _isTermsAccepted
                            ? null
                            : Border.all(color: Colors.grey),
                      ),
                      child: _isTermsAccepted
                          ? const Icon(Icons.check,
                              color: Colors.white, size: 14)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    // Texte (Text.rich hÃ©rite de Montserrat via le thÃ¨me)
                    const Flexible(
                      child: Text.rich(
                        TextSpan(
                          text: "J'accepte les ",
                          children: [
                            TextSpan(
                              text: "Conditions d'utilisation",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        style: TextStyle(fontSize: 12, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // --- Bouton S'inscrire ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _signUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "S'inscrire",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // --- Bas de page : Lien Connexion ---
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Flexible(
                      child: Text(
                        'Vous avez dÃ©jÃ  un compte ? ',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.goNamed(AppRoutes.login.name),
                      child: const Text(
                        'Se connecter',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
