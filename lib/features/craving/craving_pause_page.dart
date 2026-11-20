import 'dart:async';

import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// A Craving pause: about two minutes of paced breathing with an Advice
/// tip, ending with whether the Craving was Resisted. Pops `true` when
/// Resisted, `false` when not, and `null` when the user backs out of the
/// question.
class CravingPausePage extends StatefulWidget {
  const CravingPausePage({super.key});

  static const duration = Duration(minutes: 2);

  /// One breath: [_inhale] in, the rest out.
  static const _breath = Duration(seconds: 10);
  static const _inhale = Duration(seconds: 4);

  @override
  State<CravingPausePage> createState() => _CravingPausePageState();
}

class _CravingPausePageState extends State<CravingPausePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathing = AnimationController(
    vsync: this,
    duration: CravingPausePage._breath,
  )..repeat();
  late final Timer _ticker;
  int _elapsed = 0;
  bool _asking = false;

  int get _total => CravingPausePage.duration.inSeconds;

  bool get _inhaling =>
      _elapsed % CravingPausePage._breath.inSeconds <
      CravingPausePage._inhale.inSeconds;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _elapsed++);
      if (_elapsed >= _total) _ask();
    });
  }

  void _ask() {
    _ticker.cancel();
    _breathing.stop();
    setState(() => _asking = true);
  }

  @override
  void dispose() {
    _ticker.cancel();
    _breathing.dispose();
    super.dispose();
  }

  /// Circle scale over one breath: grows while inhaling, shrinks after.
  double _scale(double t) {
    final inhale =
        CravingPausePage._inhale.inMilliseconds /
        CravingPausePage._breath.inMilliseconds;
    final grown = t < inhale
        ? Curves.easeInOut.transform(t / inhale)
        : 1 - Curves.easeInOut.transform((t - inhale) / (1 - inhale));
    return 0.6 + 0.4 * grown;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: _asking,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _ask();
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.cravingPauseTitle), centerTitle: true),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: _asking ? _question(context, l10n) : _pause(context, l10n),
          ),
        ),
      ),
    );
  }

  Widget _pause(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final tone = Pastels.of(context).sky;
    final remaining = Duration(seconds: _total - _elapsed);
    final seconds = (remaining.inSeconds % 60).toString().padLeft(2, '0');

    return Column(
      children: [
        Expanded(
          child: Center(
            child: AnimatedBuilder(
              animation: _breathing,
              builder: (context, child) => Transform.scale(
                scale: _scale(_breathing.value),
                child: child,
              ),
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: tone.fill,
                  shape: BoxShape.circle,
                  border: Border.all(color: tone.border, width: 2),
                ),
                alignment: Alignment.center,
                child: Text(
                  _inhaling ? l10n.breatheIn : l10n.breatheOut,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: tone.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
        Text(
          '${remaining.inMinutes}:$seconds',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 16),
        _AdviceTip(text: l10n.cravingPauseTip),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton(onPressed: _ask, child: Text(l10n.endPause)),
        ),
      ],
    );
  }

  Widget _question(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final status = StatusColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Spacer(),
        ToneBadge(
          icon: Icons.self_improvement_rounded,
          tone: Pastels.of(context).lavender,
          size: 52,
        ),
        const SizedBox(height: 16),
        Text(
          l10n.cravingResistedQuestion,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: status.skipped.fill,
              foregroundColor: status.skipped.ink,
              side: BorderSide(color: status.skipped.border),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            icon: const Icon(Icons.check_rounded),
            label: Text(l10n.cravingResistedYes),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(false),
            icon: const Icon(Icons.smoking_rooms_outlined),
            label: Text(l10n.cravingResistedNo),
          ),
        ),
      ],
    );
  }
}

class _AdviceTip extends StatelessWidget {
  const _AdviceTip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final tone = Pastels.of(context).butter;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tone.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: tone.ink, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(color: tone.ink)),
          ),
        ],
      ),
    );
  }
}
