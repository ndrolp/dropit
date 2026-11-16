import 'package:dropit/app/theme.dart';
import 'package:flutter/material.dart';

/// An icon on a rounded pastel square with a tonal border.
class ToneBadge extends StatelessWidget {
  const ToneBadge({
    super.key,
    required this.icon,
    required this.tone,
    this.size = 36,
  });

  final IconData icon;
  final StatusTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(size * 0.32),
        border: Border.all(color: tone.border),
      ),
      child: Icon(icon, size: size * 0.52, color: tone.ink),
    );
  }
}

/// The header row of a card: a [ToneBadge], the title, and an optional
/// trailing widget.
class CardHeader extends StatelessWidget {
  const CardHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.tone,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final StatusTone tone;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ToneBadge(icon: icon, tone: tone),
        const SizedBox(width: 12),
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        ?trailing,
      ],
    );
  }
}
