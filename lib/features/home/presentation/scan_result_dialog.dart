import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class ScanResultDialog extends StatelessWidget {
  const ScanResultDialog({super.key, required this.rawValue});

  final String rawValue;

  @override
  Widget build(BuildContext context) {
    final parsed = _parse(rawValue);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: 280,
            padding: const EdgeInsets.fromLTRB(26, 60, 26, 26),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 30,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Field(label: 'Nom', value: parsed.name ?? '—'),
                const SizedBox(height: 22),
                _Field(label: 'Groupe', value: parsed.group ?? '—'),
                const SizedBox(height: 22),
                _Field(
                  label: 'Table',
                  value: parsed.table ?? '—',
                  emphasize: true,
                ),
                const SizedBox(height: 26),
                _StatusPill(text: parsed.status ?? 'Déjà présent'),
              ],
            ),
          ),
          Positioned(
            top: -48,
            child: Container(
              width: 86,
              height: 86,
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 14,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 52,
              ),
            ),
          ),
        ],
      ),
    );
  }

  ({String? name, String? group, String? table, String? status}) _parse(String raw) {
    String? pick(List<String> keys) {
      for (final k in keys) {
        final r = RegExp(
          '^\\s*${RegExp.escape(k)}\\s*[:=]\\s*(.+)\\s*\$',
          multiLine: true,
          caseSensitive: false,
        );
        final m = r.firstMatch(raw);
        if (m != null) return m.group(1)?.trim();
      }
      return null;
    }

    return (
      name: pick(['Nom', 'Name']),
      group: pick(['Groupe', 'Group']),
      table: pick(['Table']),
      status: pick(['Statut', 'Status']),
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const notchRadius = 18.0;

    final path = Path();

    path.moveTo(0, 0);

    path.lineTo(0, size.height / 2 - notchRadius);

    path.arcToPoint(
      Offset(0, size.height / 2 + notchRadius),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );

    path.lineTo(0, size.height);

    path.lineTo(size.width, size.height);

    path.lineTo(size.width, size.height / 2 + notchRadius);

    path.arcToPoint(
      Offset(size.width, size.height / 2 - notchRadius),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );

    path.lineTo(size.width, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      color: Colors.grey.shade600,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    );

    final valueStyle = TextStyle(
      color: AppColors.textPrimary,
      fontSize: emphasize ? 26 : 22,
      fontWeight: FontWeight.w700,
      fontFamily: 'Serif',
    );

    return Column(
      children: [
        Text(label, style: labelStyle),
        const SizedBox(height: 6),
        Text(
          value,
          style: valueStyle,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.errorLight,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.errorDark,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }
}
