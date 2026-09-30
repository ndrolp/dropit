import 'package:flutter/material.dart';

class AddNavigationButton extends StatelessWidget {
  const AddNavigationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Transform.translate(
      offset: const Offset(0, -10),
      child: Material(
        color: colorScheme.primary,
        shape: const CircleBorder(),
        elevation: 4,
        child: const SizedBox(
          width: 56,
          height: 56,
          child: Icon(Icons.add, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}
