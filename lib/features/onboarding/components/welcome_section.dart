import 'package:flutter/material.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key, required this.onStartPressed});

  final VoidCallback onStartPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Spacer(),
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(
            Icons.smoke_free_outlined,
            color: colorScheme.onPrimaryContainer,
            size: 28,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Dejar de fumar,\nun día a la vez.',
          style: Theme.of(context).textTheme.displayMedium
              ?.copyWith(fontWeight: FontWeight.w700, height: 1.1),
        ),
        const SizedBox(height: 16),
        Text(
          'Crearemos un plan que se adapta a tus hábitos, comidas y antojos.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const Spacer(),
        Text(
          'Te llevará menos de 3 minutos.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: onStartPressed,
            child: const Text('Crear mi plan'),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'Sin juicios. A tu ritmo.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
