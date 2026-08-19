import 'dart:async';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class EventCountdownCard extends StatefulWidget {
  final DateTime eventDate;
  final DateTime? startDate;

  const EventCountdownCard({
    super.key,
    required this.eventDate,
    this.startDate,
  });

  @override
  State<EventCountdownCard> createState() => _EventCountdownCardState();
}

class _EventCountdownCardState extends State<EventCountdownCard> {
  Timer? _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final difference = widget.eventDate.difference(_now);

    final bool isPast = difference.isNegative || difference.inSeconds <= 0;

    final int days = isPast ? 0 : difference.inDays;
    final int hours = isPast ? 0 : difference.inHours % 24;
    final int minutes = isPast ? 0 : difference.inMinutes % 60;
    final int seconds = isPast ? 0 : difference.inSeconds % 60;

    final double progress = _calculateProgress();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: AppColors.accent,
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
              ),

              const Expanded(
                child: Center(
                  child: Text(
                    "Jusqu'à l'événement",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 40),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CountdownUnit(value: days, label: 'Jours'),
              _Dot(),
              _CountdownUnit(value: hours, label: 'Heures'),
              _Dot(),
              _CountdownUnit(value: minutes, label: 'Min'),
              _Dot(),
              _CountdownUnit(value: seconds, label: 'Sec'),
            ],
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: Colors.white.withValues(alpha: 0.20),
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            isPast
                ? "C'est aujourd'hui !"
                : "${(progress * 100).round()}% du temps écoulé",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.70),
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  double _calculateProgress() {
    final start = widget.startDate ?? _now;
    final total = widget.eventDate.difference(start).inSeconds;
    final elapsed = _now.difference(start).inSeconds;
    if (total <= 0) return 1.0;
    return (elapsed / total).clamp(0.0, 1.0);
  }
}

class _CountdownUnit extends StatelessWidget {
  final int value;
  final String label;

  const _CountdownUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final padded = value.toString().padLeft(2, '0');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          padded,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.0,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.60),
            fontSize: 9,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        ":",
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.50),
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
