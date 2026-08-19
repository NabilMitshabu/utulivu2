import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/dashboard_item.dart';
import '../../../core/widgets/event_countdown_card.dart';
import '../../../core/widgets/home_header.dart';
import '../../../core/widgets/service_providers_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeader(name: 'Nabil'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    const SizedBox(height: 25),
                    EventCountdownCard(
                      eventDate: DateTime(2026, 9, 15, 18, 0),
                    ),
                    const SizedBox(height: 16),
                    const DashboardGrid(),
                    const SizedBox(height: 30),
                    const ServiceProvidersSection(),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardGrid extends StatelessWidget {
  const DashboardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.55,
      children: [
        DashboardItem(
          icon: Icons.people_rounded,
          title: "Invités",
          subtitle: "Voir les invités",
          number: "12",
          color: AppColors.blue,
        ),
        DashboardItem(
          icon: Icons.work_rounded,
          title: "Prestataires",
          subtitle: "Gérer les prestataires",
          number: "8",
          color: AppColors.success,
        ),
        DashboardItem(
          icon: Icons.task_alt_rounded,
          title: "Tâches",
          subtitle: "Aujourd'hui",
          number: "6",
          color: AppColors.accent,
        ),
        DashboardItem(
          icon: Icons.pie_chart_rounded,
          title: "Budget",
          subtitle: "Suivi du budget",
          number: "3",
          color: AppColors.warning,
        ),
      ],
    );
  }
}
