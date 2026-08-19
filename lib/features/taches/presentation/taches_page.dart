import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/widgets.dart';

class TachesPage extends StatefulWidget {
  const TachesPage({super.key});

  @override
  State<TachesPage> createState() => _TachesPageState();
}

class _TachesPageState extends State<TachesPage> {
  final List<_Tache> _taches = [
    _Tache(title: 'Réserver la salle', assignee: 'Amina', done: true),
    _Tache(title: 'Confirmer le traiteur', assignee: 'Hassan', done: true),
    _Tache(title: 'Envoyer les invitations', assignee: 'Youssef', done: false),
    _Tache(title: 'Acheter les décorations', assignee: 'Fatima', done: false),
    _Tache(title: 'Organiser la playlist DJ', assignee: 'Karim', done: false),
    _Tache(title: 'Préparer le programme', assignee: 'Amina', done: false),
    _Tache(title: 'Réserver le transport', assignee: 'Hassan', done: true),
  ];

  @override
  Widget build(BuildContext context) {
    final int doneCount = _taches.where((t) => t.done).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppAppBar(titleText: 'Tâches'),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$doneCount / ${_taches.length} terminées',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      AppProgressBar(
                        value: _taches.isEmpty ? 0 : doneCount / _taches.length,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _taches.length,
              itemBuilder: (context, index) {
                final tache = _taches[index];
                return AppCard(
                  borderRadius: 14,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: CheckboxListTile(
                    value: tache.done,
                    onChanged: (bool? value) {
                      setState(() => _taches[index] = tache.copyWith(done: value ?? false));
                    },
                    activeColor: AppColors.accent,
                    title: Text(
                      tache.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        decoration: tache.done ? TextDecoration.lineThrough : null,
                        color: tache.done ? Colors.grey : AppColors.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      'Assigné à ${tache.assignee}',
                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ajout de tâche bientôt disponible.')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _Tache {
  const _Tache({required this.title, required this.assignee, required this.done});

  final String title;
  final String assignee;
  final bool done;

  _Tache copyWith({String? title, String? assignee, bool? done}) {
    return _Tache(
      title: title ?? this.title,
      assignee: assignee ?? this.assignee,
      done: done ?? this.done,
    );
  }
}
