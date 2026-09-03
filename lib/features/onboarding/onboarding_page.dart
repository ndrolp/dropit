import 'package:dropit/app/router_destinations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => context.pushReplacement(Routes.dashboard),
              child: Text('Go to Register Page'),
            ),
          ],
        ),
      ),
    );
  }
}
