import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/widgets.dart';

class InvitationsPage extends StatelessWidget {
  const InvitationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppAppBar(titleText: 'Invitations'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _InvitationCard(
            eventName: 'Mariage Amina & Hassan',
            date: '15 Août 2026',
            guests: 120,
            confirmed: 85,
            color: AppColors.success,
          ),
          const SizedBox(height: 12),
          _InvitationCard(
            eventName: 'Anniversaire de Youssef',
            date: '22 Sept 2026',
            guests: 50,
            confirmed: 20,
            color: AppColors.warning,
          ),
          const SizedBox(height: 12),
          _InvitationCard(
            eventName: 'Baptême de Lily',
            date: '10 Oct 2026',
            guests: 80,
            confirmed: 0,
            color: AppColors.accent,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Création d\'invitation bientôt disponible.')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _InvitationCard extends StatelessWidget {
  const _InvitationCard({
    required this.eventName,
    required this.date,
    required this.guests,
    required this.confirmed,
    required this.color,
  });

  final String eventName;
  final String date;
  final int guests;
  final int confirmed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final double progress = guests > 0 ? confirmed / guests : 0;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconCircle(
                icon: Icons.mail_outline,
                size: 44,
                iconSize: 22,
                color: color,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(eventName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(date, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          AppProgressBar(value: progress, color: color),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$confirmed / $guests invités confirmés',
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              Text('${(progress * 100).toInt()}%',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
            ],
          ),
        ],
      ),
    );
  }
}
