import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/widgets.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double totalBudget = 5000000;
    const double depenses = 2350000;

    final List<_BudgetItem> items = [
      _BudgetItem(category: 'Salle', allocated: 1500000, spent: 1500000, icon: Icons.house_outlined),
      _BudgetItem(category: 'Traiteur', allocated: 1200000, spent: 600000, icon: Icons.restaurant),
      _BudgetItem(category: 'Décoration', allocated: 500000, spent: 200000, icon: Icons.local_florist),
      _BudgetItem(category: 'Musique / DJ', allocated: 400000, spent: 0, icon: Icons.music_note),
      _BudgetItem(category: 'Photographie', allocated: 350000, spent: 50000, icon: Icons.camera_alt),
      _BudgetItem(category: 'Transport', allocated: 300000, spent: 0, icon: Icons.directions_bus),
      _BudgetItem(category: 'Divers', allocated: 750000, spent: 0, icon: Icons.more_horiz),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppAppBar(titleText: 'Budget'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            borderRadius: 20,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Vue d\'ensemble', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _BudgetStat(label: 'Budget total', value: _formatCurrency(totalBudget), color: AppColors.accent),
                    const SizedBox(width: 16),
                    _BudgetStat(label: 'Dépensé', value: _formatCurrency(depenses), color: AppColors.warning),
                    const SizedBox(width: 16),
                    _BudgetStat(
                      label: 'Restant',
                      value: _formatCurrency(totalBudget - depenses),
                      color: AppColors.success,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppProgressBar(
                  value: depenses / totalBudget,
                  height: 10,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Détails par catégorie',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _BudgetCategoryCard(item: item),
              )),
        ],
      ),
    );
  }

  static String _formatCurrency(double amount) {
    final String formatted = amount.toStringAsFixed(0);
    final RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return '${formatted.replaceAllMapped(reg, (Match m) => '${m[1]}.')} F';
  }
}

class _BudgetStat extends StatelessWidget {
  const _BudgetStat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _BudgetItem {
  const _BudgetItem({
    required this.category,
    required this.allocated,
    required this.spent,
    required this.icon,
  });

  final String category;
  final double allocated;
  final double spent;
  final IconData icon;
}

class _BudgetCategoryCard extends StatelessWidget {
  const _BudgetCategoryCard({required this.item});

  final _BudgetItem item;

  @override
  Widget build(BuildContext context) {
    final double ratio = item.allocated > 0 ? item.spent / item.allocated : 0;

    return AppCard(
      borderRadius: 14,
      child: Row(
        children: [
          IconCircle(
            icon: item.icon,
            size: 40,
            iconSize: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.category, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                AppProgressBar(
                  value: ratio,
                  height: 6,
                  borderRadius: 4,
                  color: ratio >= 1.0 ? AppColors.error : AppColors.accent,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_fmt(item.spent)} / ${_fmt(item.allocated)} F',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(double v) {
    final String s = v.toStringAsFixed(0);
    final RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return s.replaceAllMapped(reg, (Match m) => '${m[1]}.');
  }
}
