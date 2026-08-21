import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';

// ==========================================================
// Ã‰CRAN 1 : Date de votre Ã©vÃ©nement
// ==========================================================
class EventDateScreen extends StatefulWidget {
  const EventDateScreen({super.key});

  @override
  State<EventDateScreen> createState() => _EventDateScreenState();
}

class _EventDateScreenState extends State<EventDateScreen> {
  String? _selectedYear;
  String? _selectedDate;
  bool _isDateUndecided = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, 'Date de votre Ã©vÃ©nement'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Indiquez la date prÃ©vue de votre Ã©vÃ©nement.',
                      style: TextStyle(
                          fontSize: 16, color: Colors.black87, height: 1.5),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "Date de l'evenement",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildDropdown(
                      hint: 'AnnÃ©e',
                      value: _selectedYear,
                      items: ['2024', '2025', '2026'],
                      onChanged: (val) => setState(() => _selectedYear = val),
                    ),
                    const SizedBox(height: 20),
                    _buildDropdown(
                      hint: 'Select Preferred Date',
                      value: _selectedDate,
                      items: ['Janvier', 'FÃ©vrier', 'Mars', 'Avril'],
                      onChanged: (val) => setState(() => _selectedDate = val),
                    ),
                    const SizedBox(height: 20),
                    _buildRoundCheckbox(
                      label: "Je n'ai pas encore fixÃ© la date",
                      value: _isDateUndecided,
                      onTap: () =>
                          setState(() => _isDateUndecided = !_isDateUndecided),
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomButton('Suivant', onPressed: () {
              context.pushNamed(AppRoutes.eventBudget.name);
            }),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// Ã‰CRAN 2 : Budget de votre Ã©vÃ©nement
// ==========================================================
class EventBudgetScreen extends StatefulWidget {
  const EventBudgetScreen({super.key});

  @override
  State<EventBudgetScreen> createState() => _EventBudgetScreenState();
}

class _EventBudgetScreenState extends State<EventBudgetScreen> {
  double _budget = 10000;
  bool _isBudgetUndecided = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, 'Budget de votre Ã©vÃ©nement'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Indiquez votre budget prÃ©visionnel afin de recevoir des recommandations adaptÃ©es Ã  vos besoins.',
                      style: TextStyle(
                          fontSize: 16, color: Colors.black87, height: 1.5),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Quel est votre budget prÃ©visionnel ?',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: AppColors.primary,
                        inactiveTrackColor: AppColors.primaryLight,
                        thumbColor: AppColors.primary,
                        overlayColor: AppColors.primaryOverlay,
                        trackHeight: 4.0,
                      ),
                      child: Slider(
                        value: _budget,
                        min: 0,
                        max: 50000,
                        divisions: 50,
                        onChanged: (value) => setState(() => _budget = value),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '\$${_budget.toStringAsFixed(0)}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 40),
                    _buildRoundCheckbox(
                      label: "Je n'ai pas encore dÃ©fini mon budget",
                      value: _isBudgetUndecided,
                      onTap: () => setState(
                          () => _isBudgetUndecided = !_isBudgetUndecided),
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomButton('Suivant', onPressed: () {
              context.pushNamed(AppRoutes.guestCount.name);
            }),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// Ã‰CRAN 3 : Nombre d'invitÃ©s
// ==========================================================
class GuestCountScreen extends StatefulWidget {
  const GuestCountScreen({super.key});

  @override
  State<GuestCountScreen> createState() => _GuestCountScreenState();
}

class _GuestCountScreenState extends State<GuestCountScreen> {
  double _guests = 250;
  bool _isGuestUndecided = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, "Nombre d'invitÃ©s"),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Estimez le nombre de personnes que vous prÃ©voyez d\'inviter Ã  votre Ã©vÃ©nement.',
                      style: TextStyle(
                          fontSize: 16, color: Colors.black87, height: 1.5),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "Combien d'invitÃ©s prÃ©voyez-vous ?",
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: AppColors.primary,
                        inactiveTrackColor: AppColors.primaryLight,
                        thumbColor: AppColors.primary,
                        overlayColor: AppColors.primaryOverlay,
                        trackHeight: 4.0,
                      ),
                      child: Slider(
                        value: _guests,
                        min: 0,
                        max: 1000,
                        divisions: 100,
                        onChanged: (value) => setState(() => _guests = value),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          _guests.toStringAsFixed(0),
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 20),
                        const Text(
                          'InvitÃ©s',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildRoundCheckbox(
                      label: "Je ne sais pas encore",
                      value: _isGuestUndecided,
                      onTap: () =>
                          setState(() => _isGuestUndecided = !_isGuestUndecided),
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomButton('Suivant', onPressed: () {
              context.pushNamed(AppRoutes.vendorSelection.name);
            }),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// Ã‰CRAN 4 : Prestataires recherchÃ©s
// ==========================================================
class VendorSelectionScreen extends StatefulWidget {
  const VendorSelectionScreen({super.key});

  @override
  State<VendorSelectionScreen> createState() => _VendorSelectionScreenState();
}

class _VendorSelectionScreenState extends State<VendorSelectionScreen> {
  final List<String> _allCategories = [
    'Photography', 'Venue', 'Wedding Planning',
    'Bridal', 'Videography', 'Catering',
    'Hair & Makeup', 'Dress & Attire', 'Flowers',
    'Decoration & Lighting', 'Favors & Gifts', 'Entertainment',
    'Photo Booth', 'Jewelry', 'Honeymoon',
    'Wedding Accessories', 'Wedding Cake', 'Dance & Choreography',
    'Health & Beauty', 'Wedding Shoes',
  ];

  final Set<String> _selectedCategories = {
    'Photography', 'Venue', 'Wedding Planning', 'Bridal', 'Videography',
    'Catering'
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, 'Prestataires recherchÃ©s'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'SÃ©lectionnez les catÃ©gories de prestataires dont vous avez besoin pour votre Ã©vÃ©nement.',
                      style: TextStyle(
                          fontSize: 16, color: Colors.black87, height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 10.0,
                      runSpacing: 10.0,
                      children: _allCategories.map((category) {
                        final bool isSelected =
                            _selectedCategories.contains(category);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _selectedCategories.remove(category);
                              } else {
                                _selectedCategories.add(category);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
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
                              category,
                              style: TextStyle(
                                fontSize: 14,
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
            // DerniÃ¨re Ã©tape : retour Ã  l'accueil
            _buildBottomButton('Terminer', onPressed: () {
              context.goNamed(AppRoutes.home.name);
            }),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// WIDGETS RÃ‰UTILISABLES (Pour Ã©viter de rÃ©pÃ©ter le code)
// ==========================================================

Widget _buildHeader(BuildContext context, String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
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
        Text(
          title,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ],
    ),
  );
}

Widget _buildDropdown({
  required String hint,
  required String? value,
  required List<String> items,
  required Function(String?) onChanged,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
    decoration: const BoxDecoration(
      border:
          Border(bottom: BorderSide(color: Colors.black26, width: 1.0)),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        hint: Text(hint,
            style: const TextStyle(fontSize: 16, color: Colors.grey)),
        value: value,
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item,
                style:
                    const TextStyle(fontSize: 16, color: Colors.black)),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    ),
  );
}

Widget _buildRoundCheckbox({
  required String label,
  required bool value,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Row(
      children: [
        Container(
          height: 24,
          width: 24,
          decoration: BoxDecoration(
            color: value ? AppColors.primary : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
                color: value ? AppColors.primary : Colors.grey,
                width: 1.5),
          ),
          child: value
              ? const Icon(Icons.check, color: Colors.white, size: 16)
              : null,
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
      ],
    ),
  );
}

Widget _buildBottomButton(String text, {required VoidCallback onPressed}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
    child: Column(
      children: [
        const Text(
          'Vous pourrez modifier ces informations Ã \ntout moment dans votre profil.',
          textAlign: TextAlign.center,
          style:
              TextStyle(fontSize: 14, color: Colors.grey, height: 1.4),
        ),
        const SizedBox(height: 25),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child: Text(
              text,
              style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
        ),
      ],
    ),
  );
}
