import 'package:flutter/material.dart';

class WelcomeIconLabel extends StatelessWidget {
  const new({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor),
        SizedBox(width: 8.0),
        Text(label),
      ],
    );
  }
}
