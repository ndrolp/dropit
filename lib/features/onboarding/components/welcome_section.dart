import 'package:dropit/core/components/app_svg.dart';
import 'package:dropit/features/onboarding/components/welcome_icon_label.dart';
import 'package:flutter/material.dart';

class WelcomeSection extends StatelessWidget {
  const new({super.key, required this.onStartPressed});
  final VoidCallback onStartPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text(
              'Tu camino para dejar de fumar',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                height: 1.1,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 95, top: 30),
              child: Text(
                'Un plan perzonalizado, un día cada vez',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
        AppSvg("onboarding_calendar.svg"),
        Column(
          spacing: 10,
          children: [
            WelcomeIconLabel(icon: Icons.check, label: "Plan adaptado a ti"),
            WelcomeIconLabel(
              icon: Icons.insights_outlined,
              label: "Entiende tus patrones",
            ),
            WelcomeIconLabel(
              icon: Icons.local_fire_department_outlined,
              label: "Reduce y supera el craving",
            ),
            WelcomeIconLabel(
              icon: Icons.emoji_events_outlined,
              label: "Celebra tus logros",
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                onPressed: onStartPressed,
                child: Text(
                  "Comenzar",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
