import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/features/onboarding/components/welcome_section.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _currentPageIndex = 0;

  Widget _buildPageContent() {
    switch (_currentPageIndex) {
      case 0:
        return WelcomeSection(
          onStartPressed: () {
            // Navigate to the next page in the onboarding flow
            setState(() {
              _currentPageIndex++;
            });
          },
        );
      case 1:
        return SizedBox();
      default:
        return SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: SizedBox.expand(child: _buildPageContent()),
        ),
      ),
    );
  }
}
