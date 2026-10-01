import 'package:flutter/material.dart';

class FagerstromResultSection extends StatelessWidget {
  final int score;
  final VoidCallback onFinish;

  const FagerstromResultSection({
    super.key,
    required this.score,
    required this.onFinish,
  });

  String get dependencyLevel {
    if (score <= 2) {
      return 'Muy baja';
    } else if (score <= 4) {
      return 'Baja';
    } else if (score == 5) {
      return 'Moderada';
    } else if (score <= 7) {
      return 'Alta';
    } else {
      return 'Muy alta';
    }
  }

  String get description {
    if (score <= 2) {
      return 'Tu nivel de dependencia a la nicotina es muy bajo.';
    } else if (score <= 4) {
      return 'Tu nivel de dependencia a la nicotina es bajo.';
    } else if (score == 5) {
      return 'Tu nivel de dependencia a la nicotina es moderado.';
    } else if (score <= 7) {
      return 'Tu nivel de dependencia a la nicotina es alto.';
    } else {
      return 'Tu nivel de dependencia a la nicotina es muy alto.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Align(
          child: Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.celebration_outlined,
              color: theme.colorScheme.onPrimaryContainer,
              size: 30,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Test completado',
          style: theme.textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 32),

        Text(
          '$score',
          style: theme.textTheme.displayLarge,
          textAlign: TextAlign.center,
        ),

        Text(
          'de 10 puntos',
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 24),

        Text(
          dependencyLevel,
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 16),

        Text(
          description,
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),

        const Spacer(),

        FilledButton(onPressed: onFinish, child: const Text('Finalizar')),
      ],
    );
  }
}
