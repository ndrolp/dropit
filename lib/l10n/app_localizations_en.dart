// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DropIt';

  @override
  String get plannedVsSmoked => 'Planned vs. smoked';

  @override
  String get plannedVsSmokedDescription =>
      'Green: planned · Coral: actually smoked';

  @override
  String get currency => 'Currency';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceDescription =>
      'Choose how DropIt looks and the language it uses.';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'Use device language';

  @override
  String get lightMode => 'Light mode';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get spanish => 'Spanish';

  @override
  String get english => 'English';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get french => 'French';

  @override
  String get german => 'German';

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
  String get regeneratePlan => 'Regenerate plan';

  @override
  String get regeneratePlanDescription =>
      'This will replace only your pending cigarettes. Logged and skipped cigarettes will stay unchanged.';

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
  String get firstCigaretteTime => 'First cigarette';

  @override
  String get lastCigaretteTime => 'Last cigarette';

  @override
  String get smokingWindowDescription =>
      'Planned cigarettes are only placed between these times.';

  @override
  String get smokingWindowInvalid =>
      'The last cigarette must come after the first one on the same day.';

  @override
  String smokingWindowTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
    );
    return 'Your Smoking window is too short for $_temp0';
  }

  @override
  String get enterValidValues => 'Enter valid values';

  @override
  String get saveProfileError => 'Could not save the profile.';

  @override
  String get fagerstromQuestionFirstCigarette =>
      'How soon after waking do you smoke your first cigarette?';

  @override
  String get fagerstromWithinFiveMinutes => 'Within 5 minutes';

  @override
  String get fagerstromSixToThirtyMinutes => '6–30 minutes';

  @override
  String get fagerstromThirtyOneToSixtyMinutes => '31–60 minutes';

  @override
  String get fagerstromAfterSixtyMinutes => 'After 60 minutes';

  @override
  String get fagerstromQuestionForbidden =>
      'Is it difficult not to smoke where smoking is forbidden?';

  @override
  String get fagerstromQuestionHardestToGiveUp =>
      'Which cigarette would be hardest to give up?';

  @override
  String get fagerstromFirstInMorning => 'The first one in the morning';

  @override
  String get fagerstromAnyOther => 'Any other';

  @override
  String get fagerstromQuestionCigarettesPerDay =>
      'How many cigarettes do you smoke a day?';

  @override
  String get fagerstromTenOrFewer => '10 or fewer';

  @override
  String get fagerstromElevenToTwenty => '11–20';

  @override
  String get fagerstromTwentyOneToThirty => '21–30';

  @override
  String get fagerstromThirtyOneOrMore => '31 or more';

  @override
  String get fagerstromQuestionMorningMore =>
      'Do you smoke more often in the first hours after waking than during the rest of the day?';

  @override
  String get fagerstromQuestionSmokeWhenIll =>
      'Do you smoke even when you are so ill that you stay in bed?';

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
      other: '$count cigarettes avoided',
      one: '1 cigarette avoided',
      zero: 'no cigarettes avoided yet',
    );
    return 'Compared to your baseline: $_temp0 on finished days.';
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
  String get cigaretteSmoked => 'Cigarette smoked';

  @override
  String get cigaretteSkipped => 'Cigarette skipped';

  @override
  String get unconfirmed => 'Unconfirmed';

  @override
  String cigaretteNumber(int number) {
    return 'Cigarette $number';
  }

  @override
  String get youSmokedIt => 'You smoked it';

  @override
  String get youDidNotSmoke => 'You did not smoke it';

  @override
  String get reviewPastCigarette => 'Review this past cigarette';

  @override
  String scheduledFor(String time) {
    return 'Scheduled for $time';
  }

  @override
  String actualAt(String time) {
    return 'Recorded at $time';
  }

  @override
  String get whatHappened => 'What happened to this cigarette?';

  @override
  String get suggestion => 'Suggestion';

  @override
  String get smokedThisCigarette => 'I smoked this cigarette';

  @override
  String get choseNotToSmoke => 'I decided not to smoke it';

  @override
  String get unplannedCigarette => 'Unplanned cigarette';

  @override
  String triggerLabel(String trigger) {
    return 'Trigger: $trigger';
  }

  @override
  String get recordedOutsidePlan => 'Recorded outside the plan';

  @override
  String get noPlanAvailable => 'No plan available';

  @override
  String get dayPlan => 'Day plan';

  @override
  String get planned => 'Planned';

  @override
  String get notSmoked => 'Not smoked';

  @override
  String get completed => 'completed';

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
  String get resistedCraving => 'Did you resist it?';

  @override
  String get resistedCravingDescription =>
      'Turn this on if the craving passed without smoking.';

  @override
  String get cravingPause => 'Take a craving pause';

  @override
  String get cravingPauseDescription =>
      'Two minutes of slow breathing to let the urge pass.';

  @override
  String get cravingPauseTitle => 'Craving pause';

  @override
  String get breatheIn => 'Breathe in';

  @override
  String get breatheOut => 'Breathe out';

  @override
  String get cravingPauseTip =>
      'A craving rises and falls like a wave: the urge usually fades within a few minutes. Sip some water and keep breathing slowly.';

  @override
  String get endPause => 'End pause';

  @override
  String get cravingResistedQuestion => 'Did you resist the craving?';

  @override
  String get cravingResistedYes => 'Yes, I resisted';

  @override
  String get cravingResistedNo => 'No, I smoked';

  @override
  String get cravingNotResistedTitle => 'Record the cigarette?';

  @override
  String get cravingNotResistedDescription =>
      'An honest record keeps your plan right. We will use the craving’s time and trigger.';

  @override
  String get recordCigaretteNow => 'Record cigarette';

  @override
  String get notNow => 'Not now';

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
  String get other => 'Other';

  @override
  String get delay15Minutes => 'Delay 15 minutes';

  @override
  String get delay30Minutes => 'Delay 30 minutes';

  @override
  String get chooseNewTime => 'Choose a new time';

  @override
  String get delayPlanItemDescription => 'Keep it in your plan for later.';

  @override
  String get reschedulePlanItemDescription => 'Choose when it fits your day.';

  @override
  String get whyChangePlanItem => 'Why are you changing this?';

  @override
  String get reasonOptional => 'Optional. This helps improve your next plans.';

  @override
  String get continueWithoutReason => 'Continue without a reason';

  @override
  String get planReasonBusy => 'I am busy';

  @override
  String get planReasonCraving => 'The craving is strong';

  @override
  String get planReasonSocial => 'I am in a social situation';

  @override
  String get planReasonRoutine => 'It does not fit my routine';

  @override
  String get smokeFreePlanTitle => 'Today\'s plan is smoke-free';

  @override
  String get smokeFreePlanDescription =>
      'Keep supporting your progress. If a craving appears, pause and choose a helpful action.';

  @override
  String get smokeFreeDashboardDescription =>
      'No cigarettes are planned today. Keep building your smoke-free progress.';

  @override
  String get smokeFreeHydrate => 'Drink water';

  @override
  String get smokeFreeBreathe => 'Breathe slowly';

  @override
  String get smokeFreeWalk => 'Take a short walk';

  @override
  String get achievements => 'Achievements';

  @override
  String get achievementsDescription => 'Celebrate each step of your progress.';

  @override
  String get achievementSkippedCigarettes => 'Cigarettes not smoked';

  @override
  String achievementNextLevel(int count) {
    return 'Next level: $count skips';
  }

  @override
  String get achievementTopLevel =>
      'Every skip is progress. You have reached the top level.';

  @override
  String get achievementOtherProgress => 'Other progress';

  @override
  String get achievementConsistency => 'Consistency';

  @override
  String get achievementAwareness => 'Self-awareness';

  @override
  String achievementPlanActions(int count) {
    return '$count plan actions';
  }

  @override
  String achievementNoExtrasStreak(int days) {
    return '$days-day streak without extras';
  }

  @override
  String get achievementFirstLog => 'First log';

  @override
  String get achievementFirstPlanResolution => 'Plan action';

  @override
  String get achievementFirstSkip => 'First skip';

  @override
  String get achievementNoExtrasDay => 'Day without extras';

  @override
  String achievementSkips(int count) {
    return '$count skips';
  }

  @override
  String achievementSmokeFree(int days) {
    return '$days-day smoke-free streak';
  }

  @override
  String get achievementFirstCraving => 'First craving logged';

  @override
  String achievementCravings(int count) {
    return '$count cravings logged';
  }

  @override
  String get plannerHighCraving =>
      'A strong craving is usual at this time: wait 10 minutes, drink water, and breathe slowly for 2 minutes.';

  @override
  String get plannerUsualSmokingTime =>
      'This is a usual smoking time: change activity for 10 minutes before deciding.';

  @override
  String get plannerAfterMeal =>
      'After eating, brush your teeth or take a short walk.';

  @override
  String get smokeFreeLapseTitle => 'A lapse does not erase your progress';

  @override
  String get smokeFreeLapseDescription =>
      'Would you like to stay smoke-free with support, or create a short recovery plan for the rest of today?';

  @override
  String get remainSmokeFree => 'Stay smoke-free';

  @override
  String get createRecoveryPlan => 'Create recovery plan';

  @override
  String get notificationPlanTitle => 'Your planned cigarette';

  @override
  String get notificationPlanBody =>
      'Take a moment before deciding whether to smoke.';

  @override
  String get notificationPlanChannel => 'Daily plan reminders';

  @override
  String get notificationLogCraving => 'Log craving';

  @override
  String get notificationSmoked => 'Smoked';

  @override
  String get notificationSkipped => 'Skipped';

  @override
  String get dataManagement => 'Data and privacy';

  @override
  String get dataManagementDescription =>
      'Your information stays on this device. You can export or restore it as a JSON file.';

  @override
  String get exportData => 'Export data';

  @override
  String get exportDataDescription => 'Save all local records to a JSON file.';

  @override
  String get importData => 'Import data';

  @override
  String get importDataDescription =>
      'Replace local data with a validated JSON backup.';

  @override
  String get deleteAllData => 'Delete all data';

  @override
  String get deleteAllDataDescription =>
      'This permanently removes your profile, plans, records and preferences from this device.';

  @override
  String get exportComplete => 'Data exported.';

  @override
  String get importComplete => 'Data imported.';

  @override
  String get invalidBackup => 'This file is not a valid DropIt backup.';

  @override
  String get dataOperationError => 'Could not complete the data operation.';

  @override
  String get weeklyReview => 'Weekly review';

  @override
  String weeklyReduction(Object count) {
    return '$count fewer cigarettes than your baseline';
  }

  @override
  String smokeFreeStreak(Object count) {
    return '$count-day smoke-free streak';
  }

  @override
  String hardestTrigger(Object trigger) {
    return 'Hardest trigger: $trigger';
  }

  @override
  String hardestTime(Object time) {
    return 'Hardest time: $time';
  }

  @override
  String achievementsEarned(Object count) {
    return '$count achievements earned';
  }

  @override
  String get weeklyRecommendationCelebrate =>
      'Keep protecting the routines that are working for you.';

  @override
  String get weeklyRecommendationTrigger =>
      'Prepare a short alternative for this trigger before it appears.';

  @override
  String get weeklyRecommendationTime =>
      'Plan a five-minute pause before this time of day.';

  @override
  String get healthProgress => 'Health progress';

  @override
  String smokeFreeDays(int days) {
    return '$days smoke-free days';
  }

  @override
  String get healthProgressStart =>
      'Each reduction is a step toward better health.';

  @override
  String get healthMilestoneFirstDay =>
      'The first day smoke-free is an important start for your body.';

  @override
  String get healthMilestoneWeeks =>
      'Over the coming weeks, cough and shortness of breath can decrease.';

  @override
  String get healthMilestoneYear =>
      'Over time, quitting substantially reduces cardiovascular risk.';

  @override
  String get healthProgressLongTerm =>
      'Keeping smoke-free supports lasting heart and lung health.';

  @override
  String get healthInspirationStart =>
      'Every smoke-free decision supports your health. One moment at a time.';

  @override
  String get healthInspirationToday =>
      'You are giving your body time to recover with every smoke-free day.';

  @override
  String get healthInspirationWeeks =>
      'Your smoke-free routine is building. Keep protecting what is working.';

  @override
  String get healthInspirationReduction =>
      'Every cigarette not smoked is a meaningful step toward better health.';

  @override
  String get planPageDescription => 'Follow your day at your own pace.';

  @override
  String get planTimeline => 'Today\'s timeline';

  @override
  String get planTimelineDescription => 'Tap a pending cigarette to update it.';

  @override
  String get planProgressDescription =>
      'A quick view of how your plan is going.';

  @override
  String get recoveryAllowanceTitle => 'Recovery allowance';

  @override
  String get recoveryAllowanceDescription =>
      'A few cigarettes to ease you back today. Your target stays at zero.';

  @override
  String get selectDate => 'Select a date';

  @override
  String get selectTime => 'Select a time';

  @override
  String get tourTodayTitle => 'Today at a glance';

  @override
  String get tourTodayBody =>
      'Your Next cigarette, today\'s progress and what you\'ve saved, all on one screen.';

  @override
  String get tourPlanTitle => 'Your Daily plan';

  @override
  String get tourPlanBody =>
      'Planned cigarettes sit inside your Smoking window, and the target drops a little each day. Tap one to mark it smoked, skip it or delay it, and read its Advice.';

  @override
  String get tourAddTitle => 'Record it as it happens';

  @override
  String get tourAddBody =>
      'Use + to record a cigarette or a craving. Unplanned cigarettes count too: being honest keeps your plan right.';

  @override
  String get tourRecordsTitle => 'See your progress';

  @override
  String get tourRecordsBody =>
      'Follow your trend, your smoke-free days and the money you\'ve saved.';

  @override
  String get tourMoreTitle => 'Make it yours';

  @override
  String get tourMoreBody =>
      'Change your Smoking window, meals and reminders here. You can replay this tour from here too.';

  @override
  String get tourSkip => 'Skip';

  @override
  String get tourStart => 'Let\'s go';

  @override
  String get takeTheTour => 'Take the tour';

  @override
  String get takeTheTourDescription => 'A quick walk through the app';

  @override
  String get markDaySmoked => 'Mark this day as smoked';

  @override
  String get markDaySkipped => 'Mark this day as skipped';

  @override
  String reviewDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count to review',
      one: '1 to review',
    );
    return '$_temp0';
  }

  @override
  String get taperPace => 'Taper pace';

  @override
  String get taperPaceDescription =>
      'How many on-target days in a row before your daily target steps down. A day over target starts the count again; unresolved days pause it.';

  @override
  String get taperPaceGentle => 'Gentle';

  @override
  String get taperPaceNormal => 'Normal';

  @override
  String get taperPaceFast => 'Fast';

  @override
  String taperPaceStepsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Steps down after $count on-target days in a row',
      one: 'Steps down after every on-target day',
    );
    return '$_temp0';
  }

  @override
  String get widgetNextCigarette => 'Next cigarette';

  @override
  String widgetLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count left today',
      one: '1 left today',
    );
    return '$_temp0';
  }

  @override
  String get widgetDayDone => 'Day done';

  @override
  String get widgetDayDoneCaption => 'No more cigarettes planned today';

  @override
  String get widgetZeroTarget => 'No cigarettes planned today';

  @override
  String get widgetZeroTargetCaption => 'Today\'s target is zero';

  @override
  String get widgetNoPlan => 'Open Dropit';

  @override
  String get widgetNoPlanCaption =>
      'Set up your plan to see your Next cigarette here';

  @override
  String get widgetSmoked => 'Smoked';

  @override
  String get widgetCraving => 'Craving';

  @override
  String get goal => 'Your goal';

  @override
  String get goalDescription =>
      'Where your daily target is heading. It never steps down below your goal, and changing it never raises a target.';

  @override
  String get goalQuit => 'Quit';

  @override
  String get goalQuitDescription => 'Taper down to zero cigarettes a day';

  @override
  String get goalReduce => 'Reduce';

  @override
  String get goalReduceDescription =>
      'Taper down to a number you choose, then hold there';

  @override
  String goalReduceTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reduce to $count a day',
      one: 'Reduce to 1 a day',
    );
    return '$_temp0';
  }

  @override
  String get goalFewer => 'Fewer';

  @override
  String get goalMore => 'More';

  @override
  String get daysAtGoal => 'Days at goal';

  @override
  String daysAtGoalCount(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days at or under $goal a day',
      one: '1 day at or under $goal a day',
    );
    return '$_temp0';
  }

  @override
  String get daysAtGoalDescription =>
      'Fully resolved days on which you smoked no more than your goal.';

  @override
  String get planRestart => 'Restart plan';

  @override
  String get planRestartSuggestionTitle => 'Smoking again most days?';

  @override
  String get planRestartSuggestion =>
      'You smoked on several of the last 7 days. A fresh taper built from what you really smoke may be easier to follow.';

  @override
  String planRestartTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
      zero: 'zero cigarettes',
    );
    return 'Your plan restarts tomorrow at $_temp0 a day.';
  }

  @override
  String planRestartDialogDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
      zero: 'zero cigarettes',
    );
    return 'From tomorrow your target will be $_temp0 a day, your average over the last 7 days. Today\'s plan, your history and your goal stay as they are.';
  }
}
