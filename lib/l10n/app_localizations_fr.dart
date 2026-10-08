// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'DropIt';

  @override
  String get plannedVsSmoked => 'Prévues ou fumées';

  @override
  String get plannedVsSmokedDescription =>
      'Vert : prévues · Corail : réellement fumées';

  @override
  String get currency => 'Devise';

  @override
  String get appearance => 'Apparence';

  @override
  String get appearanceDescription =>
      'Choisissez l’apparence de DropIt et la langue utilisée.';

  @override
  String get language => 'Langue';

  @override
  String get systemLanguage => 'Utiliser la langue de l’appareil';

  @override
  String get lightMode => 'Mode clair';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get spanish => 'Espagnol';

  @override
  String get english => 'Anglais';

  @override
  String get portuguese => 'Portugais';

  @override
  String get french => 'Français';

  @override
  String get german => 'Allemand';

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
  String get regeneratePlan => 'Régénérer le plan';

  @override
  String get regeneratePlanDescription =>
      'Seules les cigarettes en attente seront remplacées. Les cigarettes enregistrées et ignorées resteront inchangées.';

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
      'Combien de temps après votre réveil fumez-vous votre première cigarette ?';

  @override
  String get fagerstromWithinFiveMinutes => 'Dans les 5 minutes';

  @override
  String get fagerstromSixToThirtyMinutes => 'Entre 6 et 30 minutes';

  @override
  String get fagerstromThirtyOneToSixtyMinutes => 'Entre 31 et 60 minutes';

  @override
  String get fagerstromAfterSixtyMinutes => 'Après 60 minutes';

  @override
  String get fagerstromQuestionForbidden =>
      'Vous est-il difficile de ne pas fumer là où c’est interdit ?';

  @override
  String get fagerstromQuestionHardestToGiveUp =>
      'Quelle cigarette serait la plus difficile à abandonner ?';

  @override
  String get fagerstromFirstInMorning => 'La première du matin';

  @override
  String get fagerstromAnyOther => 'N’importe quelle autre';

  @override
  String get fagerstromQuestionCigarettesPerDay =>
      'Combien de cigarettes fumez-vous par jour ?';

  @override
  String get fagerstromTenOrFewer => '10 ou moins';

  @override
  String get fagerstromElevenToTwenty => '11–20';

  @override
  String get fagerstromTwentyOneToThirty => '21–30';

  @override
  String get fagerstromThirtyOneOrMore => '31 ou plus';

  @override
  String get fagerstromQuestionMorningMore =>
      'Fumez-vous davantage dans les premières heures après le réveil que le reste de la journée ?';

  @override
  String get fagerstromQuestionSmokeWhenIll =>
      'Fumez-vous même lorsque vous êtes si malade que vous devez rester au lit ?';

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
  String get cigaretteSmoked => 'Cigarette fumée';

  @override
  String get cigaretteSkipped => 'Cigarette non fumée';

  @override
  String get unconfirmed => 'Non confirmée';

  @override
  String cigaretteNumber(int number) {
    return 'Cigarette $number';
  }

  @override
  String get youSmokedIt => 'Vous l’avez fumée';

  @override
  String get youDidNotSmoke => 'Vous ne l’avez pas fumée';

  @override
  String get reviewPastCigarette => 'Examinez cette cigarette passée';

  @override
  String scheduledFor(String time) {
    return 'Prévue à $time';
  }

  @override
  String actualAt(String time) {
    return 'Recorded at $time';
  }

  @override
  String get whatHappened => 'Qu’est-il arrivé à cette cigarette ?';

  @override
  String get suggestion => 'Suggestion';

  @override
  String get smokedThisCigarette => 'J’ai fumé cette cigarette';

  @override
  String get choseNotToSmoke => 'J’ai décidé de ne pas la fumer';

  @override
  String get unplannedCigarette => 'Cigarette non prévue';

  @override
  String triggerLabel(String trigger) {
    return 'Déclencheur : $trigger';
  }

  @override
  String get recordedOutsidePlan => 'Enregistrée hors du plan';

  @override
  String get noPlanAvailable => 'Aucun plan disponible';

  @override
  String get dayPlan => 'Plan du jour';

  @override
  String get planned => 'Prévues';

  @override
  String get notSmoked => 'Non fumée';

  @override
  String get completed => 'terminé';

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
  String get other => 'Autre';

  @override
  String get delay15Minutes => 'Reporter de 15 minutes';

  @override
  String get delay30Minutes => 'Reporter de 30 minutes';

  @override
  String get chooseNewTime => 'Choisir une autre heure';

  @override
  String get delayPlanItemDescription =>
      'Gardez-le dans votre plan pour plus tard.';

  @override
  String get reschedulePlanItemDescription =>
      'Choisissez le moment qui convient à votre journée.';

  @override
  String get whyChangePlanItem => 'Pourquoi modifiez-vous ceci ?';

  @override
  String get reasonOptional =>
      'Facultatif. Cela aide à améliorer vos prochains plans.';

  @override
  String get continueWithoutReason => 'Continuer sans raison';

  @override
  String get planReasonBusy => 'Je suis occupé';

  @override
  String get planReasonCraving => 'L’envie est forte';

  @override
  String get planReasonSocial => 'Je suis dans une situation sociale';

  @override
  String get planReasonRoutine => 'Cela ne convient pas à ma routine';

  @override
  String get smokeFreePlanTitle => 'Le plan d’aujourd’hui est sans tabac';

  @override
  String get smokeFreePlanDescription =>
      'Continuez à soutenir vos progrès. Si une envie apparaît, faites une pause et choisissez une action utile.';

  @override
  String get smokeFreeDashboardDescription =>
      'Aucune cigarette n’est prévue aujourd’hui. Continuez vos progrès sans tabac.';

  @override
  String get smokeFreeHydrate => 'Buvez de l’eau';

  @override
  String get smokeFreeBreathe => 'Respirez lentement';

  @override
  String get smokeFreeWalk => 'Faites une courte marche';

  @override
  String get achievements => 'Réussites';

  @override
  String get achievementsDescription => 'Célébrez chaque étape de vos progrès.';

  @override
  String get achievementSkippedCigarettes => 'Cigarettes non fumées';

  @override
  String achievementNextLevel(int count) {
    return 'Niveau suivant : $count cigarettes évitées';
  }

  @override
  String get achievementTopLevel =>
      'Chaque cigarette évitée est un progrès. Vous avez atteint le niveau maximal.';

  @override
  String get achievementOtherProgress => 'Autres progrès';

  @override
  String get achievementConsistency => 'Régularité';

  @override
  String get achievementAwareness => 'Connaissance de soi';

  @override
  String achievementPlanActions(int count) {
    return '$count actions du plan';
  }

  @override
  String achievementNoExtrasStreak(int days) {
    return 'Série de $days jours sans extras';
  }

  @override
  String get achievementFirstLog => 'Premier enregistrement';

  @override
  String get achievementFirstPlanResolution => 'Action du plan';

  @override
  String get achievementFirstSkip => 'Première omission';

  @override
  String get achievementNoExtrasDay => 'Journée sans extras';

  @override
  String achievementSkips(int count) {
    return '$count omissions';
  }

  @override
  String achievementSmokeFree(int days) {
    return 'Série de $days jours sans fumer';
  }

  @override
  String get achievementFirstCraving => 'Première envie enregistrée';

  @override
  String achievementCravings(int count) {
    return '$count envies enregistrées';
  }

  @override
  String get plannerHighCraving =>
      'Une forte envie est habituelle à cette heure : attendez 10 minutes, buvez de l’eau et respirez lentement pendant 2 minutes.';

  @override
  String get plannerUsualSmokingTime =>
      'C’est une heure habituelle pour fumer : changez d’activité pendant 10 minutes avant de décider.';

  @override
  String get plannerAfterMeal =>
      'Après le repas, brossez-vous les dents ou faites une courte promenade.';

  @override
  String get plannerBeforeMeal =>
      'Avant le repas, essayez de reporter cela après avoir mangé.';

  @override
  String get plannerMealBuffer =>
      'Cette heure a été ajustée pour laisser une marge avant le repas.';

  @override
  String get smokeFreeLapseTitle => 'Un écart n’efface pas vos progrès';

  @override
  String get smokeFreeLapseDescription =>
      'Voulez-vous rester sans fumer avec du soutien ou créer un court plan de reprise pour le reste de la journée ?';

  @override
  String get remainSmokeFree => 'Rester sans fumer';

  @override
  String get createRecoveryPlan => 'Créer un plan de reprise';

  @override
  String get notificationPlanTitle => 'Votre cigarette planifiée';

  @override
  String get notificationPlanBody =>
      'Prenez un moment avant de décider de fumer.';

  @override
  String get notificationPlanChannel => 'Rappels du plan quotidien';

  @override
  String get notificationLogCraving => 'Noter une envie';

  @override
  String get notificationSmoked => 'Fumée';

  @override
  String get notificationSkipped => 'Passée';

  @override
  String get dataManagement => 'Données et confidentialité';

  @override
  String get dataManagementDescription =>
      'Vos informations restent sur cet appareil. Exportez-les ou restaurez-les avec un fichier JSON.';

  @override
  String get exportData => 'Exporter les données';

  @override
  String get exportDataDescription =>
      'Enregistrez tous les dossiers locaux dans un fichier JSON.';

  @override
  String get importData => 'Importer les données';

  @override
  String get importDataDescription =>
      'Remplacez les données locales par une sauvegarde JSON validée.';

  @override
  String get deleteAllData => 'Supprimer toutes les données';

  @override
  String get deleteAllDataDescription =>
      'Supprime définitivement votre profil, plans, dossiers et préférences de cet appareil.';

  @override
  String get exportComplete => 'Données exportées.';

  @override
  String get importComplete => 'Données importées.';

  @override
  String get invalidBackup =>
      'Ce fichier n’est pas une sauvegarde DropIt valide.';

  @override
  String get dataOperationError => 'Impossible de terminer cette opération.';

  @override
  String get weeklyReview => 'Bilan hebdomadaire';

  @override
  String weeklyReduction(Object count) {
    return '$count cigarettes de moins que votre référence';
  }

  @override
  String smokeFreeStreak(Object count) {
    return 'Série de $count jours sans fumer';
  }

  @override
  String hardestTrigger(Object trigger) {
    return 'Déclencheur le plus difficile : $trigger';
  }

  @override
  String hardestTime(Object time) {
    return 'Moment le plus difficile : $time';
  }

  @override
  String achievementsEarned(Object count) {
    return '$count succès obtenus';
  }

  @override
  String get weeklyRecommendationCelebrate =>
      'Continuez à protéger les routines qui vous conviennent.';

  @override
  String get weeklyRecommendationTrigger =>
      'Préparez une courte alternative à ce déclencheur avant qu’il n’apparaisse.';

  @override
  String get weeklyRecommendationTime =>
      'Prévoyez une pause de cinq minutes avant ce moment.';

  @override
  String get healthProgress => 'Progrès de santé';

  @override
  String smokeFreeDays(int days) {
    return '$days jours sans fumer';
  }

  @override
  String get healthProgressStart =>
      'Chaque réduction est un pas vers une meilleure santé.';

  @override
  String get healthMilestoneFirstDay =>
      'Le premier jour sans fumer est un début important pour votre corps.';

  @override
  String get healthMilestoneWeeks =>
      'Au cours des prochaines semaines, la toux et l’essoufflement peuvent diminuer.';

  @override
  String get healthMilestoneYear =>
      'Avec le temps, arrêter de fumer réduit considérablement le risque cardiovasculaire.';

  @override
  String get healthProgressLongTerm =>
      'Rester sans fumer favorise durablement la santé du cœur et des poumons.';

  @override
  String get healthInspirationStart =>
      'Chaque décision de ne pas fumer soutient votre santé. Un instant à la fois.';

  @override
  String get healthInspirationToday =>
      'Chaque jour sans fumer donne à votre corps le temps de récupérer.';

  @override
  String get healthInspirationWeeks =>
      'Votre routine sans tabac se construit. Protégez ce qui fonctionne pour vous.';

  @override
  String get healthInspirationReduction =>
      'Chaque cigarette non fumée est un pas important vers une meilleure santé.';

  @override
  String get planPageDescription => 'Suivez votre journée à votre rythme.';

  @override
  String get planTimeline => 'Chronologie du jour';

  @override
  String get planTimelineDescription =>
      'Touchez une cigarette en attente pour la mettre à jour.';

  @override
  String get planProgressDescription =>
      'Un aperçu rapide de l’avancement de votre plan.';

  @override
  String get selectDate => 'Sélectionnez une date';

  @override
  String get selectTime => 'Sélectionnez une heure';
}
