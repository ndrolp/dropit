import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/features/tour/guided_tour.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Dims the app, spotlights [target] (the highlighted navigation
/// destination) and explains the current [step] in a card above it.
class GuidedTourOverlay extends StatelessWidget {
  const GuidedTourOverlay({
    super.key,
    required this.step,
    required this.target,
    required this.onNext,
    required this.onBack,
    required this.onFinish,
  });

  final int step;

  /// The spotlight, in this overlay's coordinates; null before layout.
  final Rect? target;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final tourStep = guidedTourSteps[step];
    final tone = tourStep.tone(Pastels.of(context));
    final dark = Theme.of(context).brightness == Brightness.dark;
    final scrim = Colors.black.withValues(alpha: dark ? 0.7 : 0.55);

    return LayoutBuilder(
      builder: (context, constraints) {
        final target = this.target;
        final cardBottom = target == null
            ? 32.0
            : constraints.maxHeight - target.top + 16;

        return Stack(
          children: [
            // Swallows taps so the app underneath stays still mid-tour.
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {},
                child: CustomPaint(
                  painter: _SpotlightPainter(
                    target: target,
                    scrim: scrim,
                    ring: tone.solid,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: cardBottom,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: _StepCard(
                      key: ValueKey(step),
                      step: step,
                      tone: tone,
                      onNext: onNext,
                      onBack: onBack,
                      onFinish: onFinish,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    super.key,
    required this.step,
    required this.tone,
    required this.onNext,
    required this.onBack,
    required this.onFinish,
  });

  final int step;
  final StatusTone tone;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final tourStep = guidedTourSteps[step];
    final isLast = step == guidedTourSteps.length - 1;
    final title = tourStep.title(l10n);

    return Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: title,
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: tone.border),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 12, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Row(
                  children: [
                    ToneBadge(icon: tourStep.icon, tone: tone),
                    const Spacer(),
                    _ProgressDots(step: step, tone: tone),
                    const SizedBox(width: 10),
                    Text(
                      l10n.stepOf(step + 1, guidedTourSteps.length),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  tourStep.body(l10n),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (!isLast)
                    TextButton(onPressed: onFinish, child: Text(l10n.tourSkip)),
                  const Spacer(),
                  if (step > 0)
                    IconButton(
                      onPressed: onBack,
                      tooltip: l10n.previous,
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                  const SizedBox(width: 4),
                  FilledButton(
                    onPressed: onNext,
                    child: Text(isLast ? l10n.tourStart : l10n.next),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressDots extends StatelessWidget {
  const _ProgressDots({required this.step, required this.tone});

  final int step;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final idle = Theme.of(context).colorScheme.outlineVariant;
    return ExcludeSemantics(
      child: Row(
        children: [
          for (var i = 0; i < guidedTourSteps.length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(left: 4),
              width: i == step ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == step ? tone.solid : idle,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter({
    required this.target,
    required this.scrim,
    required this.ring,
  });

  final Rect? target;
  final Color scrim;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Path()..addRect(Offset.zero & size);
    final target = this.target;
    if (target == null) {
      canvas.drawPath(screen, Paint()..color = scrim);
      return;
    }
    final hole = RRect.fromRectAndRadius(target, const Radius.circular(24));
    canvas.drawPath(
      Path.combine(PathOperation.difference, screen, Path()..addRRect(hole)),
      Paint()..color = scrim,
    );
    canvas.drawRRect(
      hole,
      Paint()
        ..color = ring
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) =>
      old.target != target || old.scrim != scrim || old.ring != ring;
}
