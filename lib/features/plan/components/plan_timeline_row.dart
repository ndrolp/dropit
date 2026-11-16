import 'package:dropit/app/theme.dart';
import 'package:flutter/material.dart';

/// How the rail joins a row to its neighbour on one side.
enum RailConnector {
  /// No neighbour on this side: the rail stops at the dot.
  none,

  /// The stretch is behind the user: a solid line.
  past,

  /// The stretch is still ahead: a dashed line.
  upcoming,
}

/// One row of the plan timeline: a time label, the rail with its status dot,
/// and a card. The dot sits on the card's vertical centre, and the rail runs
/// from the top of the row to the dot and from the dot to the bottom of the
/// row (gap included), so consecutive rows join into one unbroken line and
/// the first and last rows end exactly at their dots.
class PlanTimelineRow extends StatelessWidget {
  const PlanTimelineRow({
    super.key,
    required this.time,
    required this.tone,
    required this.icon,
    required this.above,
    required this.below,
    required this.child,
    this.highlighted = false,
    this.emphasiseTime = false,
    this.onTap,
  });

  /// Vertical space between cards; the rail keeps running through it.
  static const gap = 12.0;
  static const timeWidth = 52.0;
  static const railWidth = 36.0;
  static const dotSize = 26.0;

  final String time;
  final StatusTone tone;
  final IconData icon;
  final RailConnector above;
  final RailConnector below;
  final Widget child;

  /// Marks the Next cigarette: a halo round the dot and a stronger border.
  final bool highlighted;

  /// Colours the time label with the status tone instead of the body colour.
  final bool emphasiseTime;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final borderColor = highlighted ? tone.solid : colorScheme.outlineVariant;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // TIME
          SizedBox(
            width: timeWidth,
            child: Padding(
              padding: const EdgeInsets.only(bottom: gap),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  time,
                  maxLines: 1,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: emphasiseTime || highlighted
                        ? tone.ink
                        : colorScheme.onSurface,
                    fontWeight: highlighted ? FontWeight.w700 : FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
          ),

          // RAIL
          SizedBox(
            width: railWidth,
            child: CustomPaint(
              painter: _RailPainter(
                above: above,
                below: below,
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                dotRadius: dotSize / 2,
                bottomGap: gap,
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: gap),
                child: Center(
                  child: _StatusDot(
                    tone: tone,
                    icon: icon,
                    highlighted: highlighted,
                  ),
                ),
              ),
            ),
          ),

          // CARD
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 4, bottom: gap),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: borderColor,
                    width: highlighted ? 1.5 : 1,
                  ),
                  boxShadow: highlighted
                      ? [
                          BoxShadow(
                            color: tone.solid.withValues(alpha: 0.18),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: onTap,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({
    required this.tone,
    required this.icon,
    required this.highlighted,
  });

  final StatusTone tone;
  final IconData icon;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    const size = PlanTimelineRow.dotSize;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: highlighted ? tone.solid : tone.fill,
        border: Border.all(color: highlighted ? tone.solid : tone.border),
        boxShadow: highlighted
            ? [BoxShadow(color: tone.fill, spreadRadius: 5)]
            : null,
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          icon,
          key: ValueKey(icon),
          size: 14,
          color: highlighted ? Colors.white : tone.ink,
        ),
      ),
    );
  }
}

/// Draws the rail: from the top edge to the dot, and from the dot to the
/// bottom edge. The dot is centred in the area above [bottomGap], matching
/// the card it sits beside.
class _RailPainter extends CustomPainter {
  _RailPainter({
    required this.above,
    required this.below,
    required this.color,
    required this.dotRadius,
    required this.bottomGap,
  });

  final RailConnector above;
  final RailConnector below;
  final Color color;
  final double dotRadius;
  final double bottomGap;

  static const _strokeWidth = 2.0;
  static const _dash = 4.0;
  static const _dashGap = 4.0;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final centre = (size.height - bottomGap) / 2;
    final paint = Paint()
      ..color = color
      ..strokeWidth = _strokeWidth
      ..strokeCap = StrokeCap.round;

    _segment(canvas, paint, x, 0, centre - dotRadius, above);
    _segment(canvas, paint, x, centre + dotRadius, size.height, below);
  }

  void _segment(
    Canvas canvas,
    Paint paint,
    double x,
    double from,
    double to,
    RailConnector kind,
  ) {
    if (kind == RailConnector.none || to <= from) return;
    if (kind == RailConnector.past) {
      canvas.drawLine(Offset(x, from), Offset(x, to), paint);
      return;
    }
    final faded = Paint()
      ..color = paint.color.withValues(alpha: 0.7)
      ..strokeWidth = paint.strokeWidth
      ..strokeCap = StrokeCap.round;
    for (var y = from; y < to; y += _dash + _dashGap) {
      canvas.drawLine(
        Offset(x, y),
        Offset(x, (y + _dash).clamp(from, to)),
        faded,
      );
    }
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.above != above ||
      old.below != below ||
      old.color != color ||
      old.dotRadius != dotRadius ||
      old.bottomGap != bottomGap;
}
