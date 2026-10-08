// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'DropIt';

  @override
  String get plannedVsSmoked => 'Geplant oder geraucht';

  @override
  String get plannedVsSmokedDescription =>
      'Grün: geplant · Koralle: tatsächlich geraucht';

  @override
  String get currency => 'Währung';

  @override
  String get appearance => 'Darstellung';

  @override
  String get appearanceDescription =>
      'Wähle das Erscheinungsbild und die Sprache von DropIt.';

  @override
  String get language => 'Sprache';

  @override
  String get systemLanguage => 'Gerätesprache verwenden';

  @override
  String get lightMode => 'Heller Modus';

  @override
  String get darkMode => 'Dunkler Modus';

  @override
  String get spanish => 'Spanisch';

  @override
  String get english => 'Englisch';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get french => 'Französisch';

  @override
  String get german => 'Deutsch';

  @override
  String get home => 'Home';

  @override
  String get plan => 'Plan';

  @override
  String get add => 'Add';

  @override
  String get records => 'Records';

  @override
  String get more => 'More';

  @override
  String get cancel => 'Cancel';

  @override
  String get regeneratePlan => 'Plan neu erstellen';

  @override
  String get regeneratePlanDescription =>
      'Nur ausstehende Zigaretten werden ersetzt. Erfasste und übersprungene Zigaretten bleiben unverändert.';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get continueLabel => 'Continue';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get finish => 'Finish';

  @override
  String get today => 'Today';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get notes => 'Notes';

  @override
  String get saving => 'Saving…';

  @override
  String get tapToChange => 'Tap to change';

  @override
  String get onboardingPlan => 'Your plan';

  @override
  String stepOf(int current, int total) {
    return '$current of $total';
  }

  @override
  String get welcomeTitle => 'Quit smoking,\none day at a time.';

  @override
  String get welcomeDescription =>
      'We will create a plan that adapts to your habits, meals and cravings.';

  @override
  String get welcomeDuration => 'It will take less than 3 minutes.';

  @override
  String get welcomeCta => 'Create my plan';

  @override
  String get welcomeSupport => 'No judgment. At your pace.';

  @override
  String get loadingProgress => 'Preparing your progress';

  @override
  String get loadingDescription => 'We are checking your plan and records.';

  @override
  String get profileTitle => 'We will create your profile';

  @override
  String get profileDescription =>
      'We will use this information to adapt your plan and calculate your savings.';

  @override
  String get cigarettesPerDay => 'Cigarettes per day';

  @override
  String get pricePerPack => 'Price per pack';

  @override
  String get cigarettesPerPack => 'Cigarettes per pack';

  @override
  String get minutesToFirstCigarette => 'Minutes until the first cigarette';

  @override
  String get enterValidValues => 'Enter valid values';

  @override
  String get saveProfileError => 'Could not save the profile.';

  @override
  String get fagerstromQuestionFirstCigarette =>
      'Wie bald nach dem Aufwachen rauchen Sie Ihre erste Zigarette?';

  @override
  String get fagerstromWithinFiveMinutes => 'Innerhalb von 5 Minuten';

  @override
  String get fagerstromSixToThirtyMinutes => '6–30 Minuten';

  @override
  String get fagerstromThirtyOneToSixtyMinutes => '31–60 Minuten';

  @override
  String get fagerstromAfterSixtyMinutes => 'Nach 60 Minuten';

  @override
  String get fagerstromQuestionForbidden =>
      'Fällt es Ihnen schwer, dort nicht zu rauchen, wo Rauchen verboten ist?';

  @override
  String get fagerstromQuestionHardestToGiveUp =>
      'Auf welche Zigarette wäre es am schwersten zu verzichten?';

  @override
  String get fagerstromFirstInMorning => 'Die erste am Morgen';

  @override
  String get fagerstromAnyOther => 'Jede andere';

  @override
  String get fagerstromQuestionCigarettesPerDay =>
      'Wie viele Zigaretten rauchen Sie täglich?';

  @override
  String get fagerstromTenOrFewer => '10 oder weniger';

  @override
  String get fagerstromElevenToTwenty => '11–20';

  @override
  String get fagerstromTwentyOneToThirty => '21–30';

  @override
  String get fagerstromThirtyOneOrMore => '31 oder mehr';

  @override
  String get fagerstromQuestionMorningMore =>
      'Rauchen Sie in den ersten Stunden nach dem Aufwachen häufiger als im restlichen Tagesverlauf?';

  @override
  String get fagerstromQuestionSmokeWhenIll =>
      'Rauchen Sie auch, wenn Sie so krank sind, dass Sie im Bett bleiben müssen?';

  @override
  String get mealsTitle => 'When do you usually eat?';

  @override
  String get mealsDescription =>
      'Indicate approximately what time you have each meal.';

  @override
  String get breakfast => 'Breakfast';

  @override
  String get midMorning => 'Mid-morning';

  @override
  String get lunch => 'Lunch';

  @override
  String get afternoonSnack => 'Afternoon snack';

  @override
  String get dinner => 'Dinner';

  @override
  String questionNumber(int number) {
    return 'Question $number';
  }

  @override
  String ofTotal(int total) {
    return 'of $total';
  }

  @override
  String get testCompleted => 'Test completed';

  @override
  String get pointsOutOfTen => 'out of 10 points';

  @override
  String get dependencyVeryLow => 'Very low';

  @override
  String get dependencyLow => 'Low';

  @override
  String get dependencyModerate => 'Moderate';

  @override
  String get dependencyHigh => 'High';

  @override
  String get dependencyVeryHigh => 'Very high';

  @override
  String dependencyDescription(String level) {
    return 'Your nicotine dependence level is $level.';
  }

  @override
  String get todaySummaryError => 'Could not load today\'s summary.';

  @override
  String get todaySubtitle => 'Your plan, progress and savings in one place.';

  @override
  String get todayPlanProgress => 'Today\'s plan progress';

  @override
  String resolvedCigarettes(int handled, int planned) {
    return '$handled of $planned cigarettes resolved';
  }

  @override
  String get smoked => 'Smoked';

  @override
  String get skipped => 'Skipped';

  @override
  String get extras => 'Extras';

  @override
  String get pending => 'Pending';

  @override
  String get cumulativeSavings => 'Confirmed cumulative savings';

  @override
  String get timeSaved => 'time saved';

  @override
  String get estimatedSavings => 'estimated savings';

  @override
  String savingsBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skipped cigarettes',
      one: '1 skipped cigarette',
      zero: 'no skipped cigarettes',
    );
    return 'Based on $_temp0 not replaced.';
  }

  @override
  String get moreDataToday => 'More for today';

  @override
  String pendingSince(String time) {
    return 'Cigarette pending since $time';
  }

  @override
  String nextCigaretteAt(String time) {
    return 'Next cigarette at $time';
  }

  @override
  String get mostFrequentTrigger => 'Most frequent trigger';

  @override
  String unplannedCigarettes(int count) {
    return '$count unplanned cigarettes';
  }

  @override
  String get recordedTotal => 'Recorded in total';

  @override
  String get targetToday => 'Your target date is today';

  @override
  String daysUntilTarget(int days) {
    return '$days days until your target';
  }

  @override
  String get keepProgress => 'Keep building your progress.';

  @override
  String get reviewPastDays => 'Review previous days';

  @override
  String get reviewDescription =>
      'These cigarettes were not recorded. Confirm them to keep your data accurate.';

  @override
  String reviewCigarettes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
    );
    return 'Review $_temp0';
  }

  @override
  String get completeHistory => 'Complete your history';

  @override
  String get completeHistoryDescription =>
      'Confirm what happened to cigarettes you did not record. Until then, they do not affect your savings or adherence.';

  @override
  String get noneToReview => 'There are no cigarettes left to review.';

  @override
  String get markAllSmoked => 'Mark all as smoked';

  @override
  String get markAllSkipped => 'Mark all as skipped';

  @override
  String get smokedIt => 'I smoked it';

  @override
  String get didNotSmoke => 'I did not smoke it';

  @override
  String get confirmAll => 'Confirm all';

  @override
  String bulkConfirm(int count, String action) {
    return 'You will mark $count cigarettes as $action. This will update your metrics.';
  }

  @override
  String get reviewSaveError => 'Could not save the review.';

  @override
  String get cigaretteSmoked => 'Zigarette geraucht';

  @override
  String get cigaretteSkipped => 'Zigarette ausgelassen';

  @override
  String get unconfirmed => 'Unbestätigt';

  @override
  String cigaretteNumber(int number) {
    return 'Zigarette $number';
  }

  @override
  String get youSmokedIt => 'Du hast sie geraucht';

  @override
  String get youDidNotSmoke => 'Du hast sie nicht geraucht';

  @override
  String get reviewPastCigarette => 'Überprüfe diese frühere Zigarette';

  @override
  String scheduledFor(String time) {
    return 'Geplant für $time';
  }

  @override
  String actualAt(String time) {
    return 'Recorded at $time';
  }

  @override
  String get whatHappened => 'Was ist mit dieser Zigarette passiert?';

  @override
  String get suggestion => 'Vorschlag';

  @override
  String get smokedThisCigarette => 'Ich habe diese Zigarette geraucht';

  @override
  String get choseNotToSmoke =>
      'Ich habe mich entschieden, sie nicht zu rauchen';

  @override
  String get unplannedCigarette => 'Ungeplante Zigarette';

  @override
  String triggerLabel(String trigger) {
    return 'Auslöser: $trigger';
  }

  @override
  String get recordedOutsidePlan => 'Außerhalb des Plans erfasst';

  @override
  String get noPlanAvailable => 'Kein Plan verfügbar';

  @override
  String get dayPlan => 'Tagesplan';

  @override
  String get planned => 'Geplant';

  @override
  String get notSmoked => 'Nicht geraucht';

  @override
  String get completed => 'abgeschlossen';

  @override
  String get registerCigarette => 'Log cigarette';

  @override
  String get registerCigaretteHeading => 'Log what you smoked';

  @override
  String get registerCigaretteDescription =>
      'Your records help adjust the next plan.';

  @override
  String get whenDidYouSmoke => 'When did you smoke?';

  @override
  String get wasPlanned => 'Was it planned?';

  @override
  String get whichPlannedCigarette => 'Which planned cigarette did you smoke?';

  @override
  String get onlyTodayAssociation =>
      'You can only link a planned cigarette for today.';

  @override
  String get noPendingToday =>
      'There are no pending cigarettes in today\'s plan.';

  @override
  String get selectPlanned => 'Select the planned cigarette';

  @override
  String get selectTrigger => 'Select a trigger';

  @override
  String get whatTriggeredIt => 'What triggered it?';

  @override
  String get howDidYouFeel => 'How did you feel? What happened?';

  @override
  String get saveCigarette => 'Save cigarette';

  @override
  String get futureCigaretteError =>
      'You cannot log a cigarette in the future.';

  @override
  String get selectPlannedFirst => 'Select a planned cigarette first.';

  @override
  String get saveCigaretteError => 'Could not save the cigarette. Try again.';

  @override
  String todayAt(String time) {
    return 'Today, $time';
  }

  @override
  String get registerCraving => 'Log craving';

  @override
  String get registerCravingDescription =>
      'Identifying it helps prepare your next plan.';

  @override
  String get whenDidYouFeelIt => 'When did you feel it?';

  @override
  String intensity(int value) {
    return 'Intensity: $value/10';
  }

  @override
  String get resolvedCraving => 'Could you resolve it?';

  @override
  String get resolvedCravingDescription =>
      'Turn this on if the craving passed without smoking.';

  @override
  String get saveCraving => 'Save craving';

  @override
  String get futureCravingError => 'You cannot log a craving in the future.';

  @override
  String get saveCravingError => 'Could not save the craving. Try again.';

  @override
  String get settingsExperience => 'Set up your experience';

  @override
  String get yourPlan => 'Your plan';

  @override
  String get profile => 'Profile';

  @override
  String get profileMenuDescription => 'Consumption, price and habits';

  @override
  String get goals => 'Goals';

  @override
  String get goalsDescription => 'Your target date';

  @override
  String get preferences => 'Preferences';

  @override
  String get remindersNotifications => 'Reminders and notifications';

  @override
  String get remindersDescription => 'Choose when to receive alerts';

  @override
  String get appearanceDescriptionShort => 'Light or dark mode';

  @override
  String get supportInformation => 'Support and information';

  @override
  String get security => 'Security';

  @override
  String get securityDescription => 'Protection for your data';

  @override
  String get helpSupport => 'Help and support';

  @override
  String get helpDescription => 'Get your questions answered';

  @override
  String get about => 'About';

  @override
  String get aboutDescription => 'DropIt information';

  @override
  String get profileSettingsDescription =>
      'Update the information your plan and savings calculation use.';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get goalsSettingsDescription =>
      'Set the date you want to work toward.';

  @override
  String get noTargetDate => 'No target date';

  @override
  String get saveGoal => 'Save goal';

  @override
  String get remindersSettingsDescription =>
      'Save your preferences. System notifications will be configured later.';

  @override
  String get remindersEnabled => 'Reminders enabled';

  @override
  String get notificationsEnabled => 'Notifications enabled';

  @override
  String timeLabel(String time) {
    return 'Time: $time';
  }

  @override
  String get securityText1 => 'Your data is stored locally on this device.';

  @override
  String get securityText2 => 'The app does not send your records to a server.';

  @override
  String get helpText1 => 'Log cigarettes and cravings from the Add button.';

  @override
  String get helpText2 =>
      'Open the plan to mark each cigarette as smoked or skipped.';

  @override
  String get helpText3 => 'Use Records to review your progress.';

  @override
  String get aboutText1 => 'DropIt helps you reduce tobacco use step by step.';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get recordsLoadError => 'Could not load your records.';

  @override
  String get yourRecords => 'Your records';

  @override
  String get recordsDescription =>
      'Compare your plan with what you actually smoked.';

  @override
  String get lastSevenDays => 'Last 7 days';

  @override
  String get adherence => 'Adherence';

  @override
  String get unplanned => 'Unplanned';

  @override
  String get usefulData => 'Useful insights';

  @override
  String bestAdherence(int percent, String date) {
    return 'Best adherence: $percent% on $date.';
  }

  @override
  String frequentUnplannedTrigger(String trigger) {
    return 'Most frequent unplanned trigger: $trigger.';
  }

  @override
  String skippedInsight(int count) {
    return 'Skipped cigarettes: $count. Every skip counts.';
  }

  @override
  String get addActionTitle => 'Add';

  @override
  String get addCigarette => 'Cigarette';

  @override
  String get addCigaretteSubtitle => 'Log a cigarette you smoked';

  @override
  String get addCraving => 'Craving';

  @override
  String get addCravingSubtitle => 'Record a craving';

  @override
  String get afterMeal => 'After a meal';

  @override
  String get stress => 'Stress';

  @override
  String get boredom => 'Boredom';

  @override
  String get socialSituation => 'Social situation';

  @override
  String get coffee => 'Coffee';

  @override
  String get alcohol => 'Alcohol';

  @override
  String get work => 'Work';

  @override
  String get habit => 'Habit';

  @override
  String get craving => 'Craving';

  @override
  String get other => 'Andere';

  @override
  String get delay15Minutes => '15 Minuten verschieben';

  @override
  String get delay30Minutes => '30 Minuten verschieben';

  @override
  String get chooseNewTime => 'Neue Uhrzeit wählen';

  @override
  String get delayPlanItemDescription =>
      'Behalte es für später in deinem Plan.';

  @override
  String get reschedulePlanItemDescription =>
      'Wähle eine Zeit, die zu deinem Tag passt.';

  @override
  String get whyChangePlanItem => 'Warum änderst du das?';

  @override
  String get reasonOptional =>
      'Optional. Das hilft, deine nächsten Pläne zu verbessern.';

  @override
  String get continueWithoutReason => 'Ohne Grund fortfahren';

  @override
  String get planReasonBusy => 'Ich bin beschäftigt';

  @override
  String get planReasonCraving => 'Das Verlangen ist stark';

  @override
  String get planReasonSocial => 'Ich bin in einer sozialen Situation';

  @override
  String get planReasonRoutine => 'Es passt nicht zu meiner Routine';

  @override
  String get smokeFreePlanTitle => 'Der heutige Plan ist rauchfrei';

  @override
  String get smokeFreePlanDescription =>
      'Unterstütze deinen Fortschritt weiter. Wenn Verlangen aufkommt, halte inne und wähle eine hilfreiche Aktion.';

  @override
  String get smokeFreeDashboardDescription =>
      'Heute sind keine Zigaretten geplant. Baue deinen rauchfreien Fortschritt weiter aus.';

  @override
  String get smokeFreeHydrate => 'Trink Wasser';

  @override
  String get smokeFreeBreathe => 'Atme langsam';

  @override
  String get smokeFreeWalk => 'Mach einen kurzen Spaziergang';

  @override
  String get achievements => 'Erfolge';

  @override
  String get achievementsDescription =>
      'Feiere jeden Schritt deines Fortschritts.';

  @override
  String get achievementSkippedCigarettes => 'Nicht gerauchte Zigaretten';

  @override
  String achievementNextLevel(int count) {
    return 'Nächstes Level: $count ausgelassene Zigaretten';
  }

  @override
  String get achievementTopLevel =>
      'Jede ausgelassene Zigarette ist ein Fortschritt. Du hast das höchste Level erreicht.';

  @override
  String get achievementOtherProgress => 'Weitere Fortschritte';

  @override
  String get achievementConsistency => 'Beständigkeit';

  @override
  String get achievementAwareness => 'Selbstwahrnehmung';

  @override
  String achievementPlanActions(int count) {
    return '$count Planaktionen';
  }

  @override
  String achievementNoExtrasStreak(int days) {
    return '$days Tage ohne Extras';
  }

  @override
  String get achievementFirstLog => 'Erster Eintrag';

  @override
  String get achievementFirstPlanResolution => 'Planaktion';

  @override
  String get achievementFirstSkip => 'Erste Auslassung';

  @override
  String get achievementNoExtrasDay => 'Tag ohne Extras';

  @override
  String achievementSkips(int count) {
    return '$count Auslassungen';
  }

  @override
  String achievementSmokeFree(int days) {
    return '$days-Tage rauchfrei';
  }

  @override
  String get achievementFirstCraving => 'Erstes Verlangen erfasst';

  @override
  String achievementCravings(int count) {
    return '$count Verlangen erfasst';
  }

  @override
  String get plannerHighCraving =>
      'Zu dieser Zeit ist ein starkes Verlangen üblich: Warte 10 Minuten, trinke Wasser und atme 2 Minuten langsam.';

  @override
  String get plannerUsualSmokingTime =>
      'Dies ist eine übliche Rauchzeit: Wechsle 10 Minuten lang die Aktivität, bevor du entscheidest.';

  @override
  String get plannerAfterMeal =>
      'Putze dir nach dem Essen die Zähne oder mache einen kurzen Spaziergang.';

  @override
  String get plannerBeforeMeal =>
      'Versuche es vor dem Essen bis nach der Mahlzeit aufzuschieben.';

  @override
  String get plannerMealBuffer =>
      'Diese Zeit wurde angepasst, damit vor der Mahlzeit genügend Abstand bleibt.';

  @override
  String get smokeFreeLapseTitle =>
      'Ein Ausrutscher löscht deinen Fortschritt nicht';

  @override
  String get smokeFreeLapseDescription =>
      'Möchtest du mit Unterstützung rauchfrei bleiben oder einen kurzen Erholungsplan für den Rest des Tages erstellen?';

  @override
  String get remainSmokeFree => 'Rauchfrei bleiben';

  @override
  String get createRecoveryPlan => 'Erholungsplan erstellen';

  @override
  String get notificationPlanTitle => 'Deine geplante Zigarette';

  @override
  String get notificationPlanBody =>
      'Halte kurz inne, bevor du dich fürs Rauchen entscheidest.';

  @override
  String get notificationPlanChannel => 'Erinnerungen für den Tagesplan';

  @override
  String get notificationLogCraving => 'Verlangen erfassen';

  @override
  String get notificationSmoked => 'Geraucht';

  @override
  String get notificationSkipped => 'Übersprungen';

  @override
  String get dataManagement => 'Daten und Datenschutz';

  @override
  String get dataManagementDescription =>
      'Deine Daten bleiben auf diesem Gerät. Du kannst sie als JSON-Datei exportieren oder wiederherstellen.';

  @override
  String get exportData => 'Daten exportieren';

  @override
  String get exportDataDescription =>
      'Alle lokalen Einträge in einer JSON-Datei speichern.';

  @override
  String get importData => 'Daten importieren';

  @override
  String get importDataDescription =>
      'Lokale Daten durch eine geprüfte JSON-Sicherung ersetzen.';

  @override
  String get deleteAllData => 'Alle Daten löschen';

  @override
  String get deleteAllDataDescription =>
      'Löscht Profil, Pläne, Einträge und Einstellungen dauerhaft von diesem Gerät.';

  @override
  String get exportComplete => 'Daten exportiert.';

  @override
  String get importComplete => 'Daten importiert.';

  @override
  String get invalidBackup => 'Diese Datei ist keine gültige DropIt-Sicherung.';

  @override
  String get dataOperationError =>
      'Datenvorgang konnte nicht abgeschlossen werden.';

  @override
  String get weeklyReview => 'Wochenrückblick';

  @override
  String weeklyReduction(Object count) {
    return '$count Zigaretten weniger als dein Ausgangswert';
  }

  @override
  String smokeFreeStreak(Object count) {
    return '$count Tage rauchfreie Serie';
  }

  @override
  String hardestTrigger(Object trigger) {
    return 'Schwierigster Auslöser: $trigger';
  }

  @override
  String hardestTime(Object time) {
    return 'Schwierigste Zeit: $time';
  }

  @override
  String achievementsEarned(Object count) {
    return '$count Erfolge erreicht';
  }

  @override
  String get weeklyRecommendationCelebrate =>
      'Schütze weiterhin die Routinen, die für dich funktionieren.';

  @override
  String get weeklyRecommendationTrigger =>
      'Bereite vor diesem Auslöser eine kurze Alternative vor.';

  @override
  String get weeklyRecommendationTime =>
      'Plane vor dieser Tageszeit eine fünfminütige Pause.';

  @override
  String get healthProgress => 'Gesundheitsfortschritt';

  @override
  String smokeFreeDays(int days) {
    return '$days rauchfreie Tage';
  }

  @override
  String get healthProgressStart =>
      'Jede Reduktion ist ein Schritt zu besserer Gesundheit.';

  @override
  String get healthMilestoneFirstDay =>
      'Der erste rauchfreie Tag ist ein wichtiger Anfang für deinen Körper.';

  @override
  String get healthMilestoneWeeks =>
      'In den kommenden Wochen können Husten und Kurzatmigkeit abnehmen.';

  @override
  String get healthMilestoneYear =>
      'Mit der Zeit senkt ein Rauchstopp das Herz-Kreislauf-Risiko deutlich.';

  @override
  String get healthProgressLongTerm =>
      'Rauchfrei zu bleiben unterstützt langfristig die Herz- und Lungengesundheit.';

  @override
  String get healthInspirationStart =>
      'Jede Entscheidung gegen das Rauchen unterstützt deine Gesundheit. Ein Moment nach dem anderen.';

  @override
  String get healthInspirationToday =>
      'Mit jedem rauchfreien Tag gibst du deinem Körper Zeit zur Erholung.';

  @override
  String get healthInspirationWeeks =>
      'Deine rauchfreie Routine wächst. Schütze, was für dich funktioniert.';

  @override
  String get healthInspirationReduction =>
      'Jede nicht gerauchte Zigarette ist ein wichtiger Schritt zu besserer Gesundheit.';

  @override
  String get planPageDescription =>
      'Begleite deinen Tag in deinem eigenen Tempo.';

  @override
  String get planTimeline => 'Heutiger Zeitplan';

  @override
  String get planTimelineDescription =>
      'Tippe auf eine ausstehende Zigarette, um sie zu aktualisieren.';

  @override
  String get planProgressDescription =>
      'Ein schneller Überblick über deinen Plan.';

  @override
  String get selectDate => 'Datum auswählen';

  @override
  String get selectTime => 'Uhrzeit auswählen';
}
