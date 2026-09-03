import 'package:dropit/features/onboarding/components/welcome_section.dart';
import 'package:dropit/features/user_data/components/user_data_recollection_section.dart';
import 'package:flutter/material.dart';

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
          key: const ValueKey(0),
          onStartPressed: () {
            setState(() {
              _currentPageIndex++;
            });
          },
        );

      case 1:
        return UserDataRecollectionSection(
          key: ValueKey(1),
          onNextPressed: () {
            setState(() {
              _currentPageIndex++;
            });
          },
        );

      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox.expand(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                );
              },
              child: _buildPageContent(),
            ),
          ),
        ),
      ),
    );
  }
}
