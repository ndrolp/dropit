import 'dart:convert';

import 'package:dropit/features/meals/meals_recolection_section.dart';
import 'package:go_router/go_router.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/database/database.dart';
import 'package:drift/drift.dart' as drift;
import 'package:dropit/features/fagerstrom/components/fagerstrom_result_section.dart';
import 'package:dropit/features/fagerstrom/fagerstrom_test.dart';
import 'package:dropit/features/fagerstrom/model/questions.dart';
import 'package:dropit/features/onboarding/components/welcome_section.dart';
import 'package:dropit/features/onboarding/components/onboarding_loading_view.dart';
import 'package:dropit/features/user_data/components/user_data_recollection_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropit/l10n/app_localizations.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  int _currentPageIndex = 0;
  int _fagerstromScore = 0;
  bool _checkingExistingData = true;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkDatabase();
    });
  }

  Future<void> _checkDatabase() async {
    final db = ref.read(databaseProvider);

    try {
      final exists = await db.fagerstromResultDao.existsFagerstromResult();

      if (!mounted) return;

      if (exists) {
        context.go(Routes.dashboard);
        return;
      }
    } on Exception catch (error, stackTrace) {
      debugPrint('Error checking onboarding completion: $error');
      debugPrintStack(stackTrace: stackTrace);
    }

    if (!mounted) return;
    setState(() {
      _checkingExistingData = false;
    });
  }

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
      case 2:
        return MealsRecollectionSection(
          key: const ValueKey(2),
          onNextPressed: () {
            setState(() {
              _currentPageIndex++;
            });
          },
        );
      case 3:
        final db = ref.read(databaseProvider);

        return FagerstromTest(
          key: const ValueKey(3),
          questions: fagerstromQuestions(AppLocalizations.of(context)!),
          onCompleted: (score, answers) async {
            await db.fagerstromResultDao.insertFagerstromResult(
              FagerstromResultCompanion.insert(
                score: drift.Value(score),
                answers: drift.Value(jsonEncode(answers)),
              ),
            );

            setState(() {
              _currentPageIndex++;
              _fagerstromScore = score;
            });
          },
        );

      case 4:
        return FagerstromResultSection(
          score: _fagerstromScore,
          onFinish: () {
            context.go(Routes.dashboard);
          },
        );

      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_checkingExistingData) {
      return const Scaffold(body: SafeArea(child: OnboardingLoadingView()));
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          child: Column(
            children: [
              if (_currentPageIndex > 0) ...[
                Row(
                  children: [
                    Text(
                      l10n.onboardingPlan,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    Text(
                      l10n.stepOf(_currentPageIndex, 4),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TweenAnimationBuilder<double>(
                  tween: Tween(end: _currentPageIndex / 4),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) =>
                      LinearProgressIndicator(value: value, minHeight: 6),
                ),
                const SizedBox(height: 20),
              ],
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.04, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: _buildPageContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
