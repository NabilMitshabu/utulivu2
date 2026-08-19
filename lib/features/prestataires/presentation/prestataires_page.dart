import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/widgets.dart';

class PrestatairesPage extends StatelessWidget {
  const PrestatairesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppAppBar(titleText: 'Prestataires'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _PrestataireCard(
            icon: Icons.restaurant,
            name: 'Traiteur Safari',
            category: 'Catering',
            status: 'Confirm\u00e9',
          ),
          const SizedBox(height: 12),
          _PrestataireCard(
            icon: Icons.camera_alt,
            name: 'Studio Lumière',
            category: 'Photographie',
            status: 'En attente',
          ),
          const SizedBox(height: 12),
          _PrestataireCard(
            icon: Icons.local_florist,
            name: 'Fleurs du Nord',
            category: 'Décoration florale',
            status: 'Confirmé',
          ),
          const SizedBox(height: 12),
          _PrestataireCard(
            icon: Icons.music_note,
            name: 'DJ Rhythmix',
            category: 'Musique & Son',
            status: 'Proposé',
          ),
          const SizedBox(height: 12),
          _PrestataireCard(
            icon: Icons.directions_bus,
            name: 'TransExpress',
            category: 'Transport',
            status: 'Confirmé',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ajout de prestataire bientôt disponible.')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _PrestataireCard extends StatelessWidget {
  const _PrestataireCard({
    required this.icon,
    required this.name,
    required this.category,
    required this.status,
  });

  final IconData icon;
  final String name;
  final String category;
  final String status;

  @override
  Widget build(BuildContext context) {
    final Color statusColor;
    switch (status) {
      case 'Confirmé':
        statusColor = AppColors.success;
      case 'En attente':
        statusColor = AppColors.warning;
      default:
        statusColor = AppColors.accent;
    }

    return AppCard(
      child: Row(
        children: [
          IconCircle(icon: icon),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(category, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              ],
            ),
          ),
          StatusBadge(text: status, color: statusColor),
        ],
      ),
    );
  }
}
