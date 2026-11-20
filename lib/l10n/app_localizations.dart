import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'DropIt'**
  String get appTitle;

  /// No description provided for @plannedVsSmoked.
  ///
  /// In en, this message translates to:
  /// **'Planned vs. smoked'**
  String get plannedVsSmoked;

  /// No description provided for @plannedVsSmokedDescription.
  ///
  /// In en, this message translates to:
  /// **'Green: planned · Coral: actually smoked'**
  String get plannedVsSmokedDescription;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @appearanceDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose how DropIt looks and the language it uses.'**
  String get appearanceDescription;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get systemLanguage;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @portuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @plan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get plan;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @regeneratePlan.
  ///
  /// In en, this message translates to:
  /// **'Regenerate plan'**
  String get regeneratePlan;

  /// No description provided for @regeneratePlanDescription.
  ///
  /// In en, this message translates to:
  /// **'This will replace only your pending cigarettes. Logged and skipped cigarettes will stay unchanged.'**
  String get regeneratePlanDescription;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @tapToChange.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get tapToChange;

  /// No description provided for @onboardingPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get onboardingPlan;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Quit smoking,\none day at a time.'**
  String get welcomeTitle;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'We will create a plan that adapts to your habits, meals and cravings.'**
  String get welcomeDescription;

  /// No description provided for @welcomeDuration.
  ///
  /// In en, this message translates to:
  /// **'It will take less than 3 minutes.'**
  String get welcomeDuration;

  /// No description provided for @welcomeCta.
  ///
  /// In en, this message translates to:
  /// **'Create my plan'**
  String get welcomeCta;

  /// No description provided for @welcomeSupport.
  ///
  /// In en, this message translates to:
  /// **'No judgment. At your pace.'**
  String get welcomeSupport;

  /// No description provided for @loadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Preparing your progress'**
  String get loadingProgress;

  /// No description provided for @loadingDescription.
  ///
  /// In en, this message translates to:
  /// **'We are checking your plan and records.'**
  String get loadingDescription;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'We will create your profile'**
  String get profileTitle;

  /// No description provided for @profileDescription.
  ///
  /// In en, this message translates to:
  /// **'We will use this information to adapt your plan and calculate your savings.'**
  String get profileDescription;

  /// No description provided for @cigarettesPerDay.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes per day'**
  String get cigarettesPerDay;

  /// No description provided for @pricePerPack.
  ///
  /// In en, this message translates to:
  /// **'Price per pack'**
  String get pricePerPack;

  /// No description provided for @cigarettesPerPack.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes per pack'**
  String get cigarettesPerPack;

  /// No description provided for @firstCigaretteTime.
  ///
  /// In en, this message translates to:
  /// **'First cigarette'**
  String get firstCigaretteTime;

  /// No description provided for @lastCigaretteTime.
  ///
  /// In en, this message translates to:
  /// **'Last cigarette'**
  String get lastCigaretteTime;

  /// No description provided for @smokingWindowDescription.
  ///
  /// In en, this message translates to:
  /// **'Planned cigarettes are only placed between these times.'**
  String get smokingWindowDescription;

  /// No description provided for @smokingWindowInvalid.
  ///
  /// In en, this message translates to:
  /// **'The last cigarette must come after the first one on the same day.'**
  String get smokingWindowInvalid;

  /// No description provided for @smokingWindowTooShort.
  ///
  /// In en, this message translates to:
  /// **'Your Smoking window is too short for {count, plural, =1{1 cigarette} other{{count} cigarettes}}'**
  String smokingWindowTooShort(int count);

  /// No description provided for @enterValidValues.
  ///
  /// In en, this message translates to:
  /// **'Enter valid values'**
  String get enterValidValues;

  /// No description provided for @saveProfileError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the profile.'**
  String get saveProfileError;

  /// No description provided for @fagerstromQuestionFirstCigarette.
  ///
  /// In en, this message translates to:
  /// **'How soon after waking do you smoke your first cigarette?'**
  String get fagerstromQuestionFirstCigarette;

  /// No description provided for @fagerstromWithinFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'Within 5 minutes'**
  String get fagerstromWithinFiveMinutes;

  /// No description provided for @fagerstromSixToThirtyMinutes.
  ///
  /// In en, this message translates to:
  /// **'6–30 minutes'**
  String get fagerstromSixToThirtyMinutes;

  /// No description provided for @fagerstromThirtyOneToSixtyMinutes.
  ///
  /// In en, this message translates to:
  /// **'31–60 minutes'**
  String get fagerstromThirtyOneToSixtyMinutes;

  /// No description provided for @fagerstromAfterSixtyMinutes.
  ///
  /// In en, this message translates to:
  /// **'After 60 minutes'**
  String get fagerstromAfterSixtyMinutes;

  /// No description provided for @fagerstromQuestionForbidden.
  ///
  /// In en, this message translates to:
  /// **'Is it difficult not to smoke where smoking is forbidden?'**
  String get fagerstromQuestionForbidden;

  /// No description provided for @fagerstromQuestionHardestToGiveUp.
  ///
  /// In en, this message translates to:
  /// **'Which cigarette would be hardest to give up?'**
  String get fagerstromQuestionHardestToGiveUp;

  /// No description provided for @fagerstromFirstInMorning.
  ///
  /// In en, this message translates to:
  /// **'The first one in the morning'**
  String get fagerstromFirstInMorning;

  /// No description provided for @fagerstromAnyOther.
  ///
  /// In en, this message translates to:
  /// **'Any other'**
  String get fagerstromAnyOther;

  /// No description provided for @fagerstromQuestionCigarettesPerDay.
  ///
  /// In en, this message translates to:
  /// **'How many cigarettes do you smoke a day?'**
  String get fagerstromQuestionCigarettesPerDay;

  /// No description provided for @fagerstromTenOrFewer.
  ///
  /// In en, this message translates to:
  /// **'10 or fewer'**
  String get fagerstromTenOrFewer;

  /// No description provided for @fagerstromElevenToTwenty.
  ///
  /// In en, this message translates to:
  /// **'11–20'**
  String get fagerstromElevenToTwenty;

  /// No description provided for @fagerstromTwentyOneToThirty.
  ///
  /// In en, this message translates to:
  /// **'21–30'**
  String get fagerstromTwentyOneToThirty;

  /// No description provided for @fagerstromThirtyOneOrMore.
  ///
  /// In en, this message translates to:
  /// **'31 or more'**
  String get fagerstromThirtyOneOrMore;

  /// No description provided for @fagerstromQuestionMorningMore.
  ///
  /// In en, this message translates to:
  /// **'Do you smoke more often in the first hours after waking than during the rest of the day?'**
  String get fagerstromQuestionMorningMore;

  /// No description provided for @fagerstromQuestionSmokeWhenIll.
  ///
  /// In en, this message translates to:
  /// **'Do you smoke even when you are so ill that you stay in bed?'**
  String get fagerstromQuestionSmokeWhenIll;

  /// No description provided for @mealsTitle.
  ///
  /// In en, this message translates to:
  /// **'When do you usually eat?'**
  String get mealsTitle;

  /// No description provided for @mealsDescription.
  ///
  /// In en, this message translates to:
  /// **'Indicate approximately what time you have each meal.'**
  String get mealsDescription;

  /// No description provided for @breakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get breakfast;

  /// No description provided for @midMorning.
  ///
  /// In en, this message translates to:
  /// **'Mid-morning'**
  String get midMorning;

  /// No description provided for @lunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get lunch;

  /// No description provided for @afternoonSnack.
  ///
  /// In en, this message translates to:
  /// **'Afternoon snack'**
  String get afternoonSnack;

  /// No description provided for @dinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get dinner;

  /// No description provided for @questionNumber.
  ///
  /// In en, this message translates to:
  /// **'Question {number}'**
  String questionNumber(int number);

  /// No description provided for @ofTotal.
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String ofTotal(int total);

  /// No description provided for @testCompleted.
  ///
  /// In en, this message translates to:
  /// **'Test completed'**
  String get testCompleted;

  /// No description provided for @pointsOutOfTen.
  ///
  /// In en, this message translates to:
  /// **'out of 10 points'**
  String get pointsOutOfTen;

  /// No description provided for @dependencyVeryLow.
  ///
  /// In en, this message translates to:
  /// **'Very low'**
  String get dependencyVeryLow;

  /// No description provided for @dependencyLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get dependencyLow;

  /// No description provided for @dependencyModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get dependencyModerate;

  /// No description provided for @dependencyHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get dependencyHigh;

  /// No description provided for @dependencyVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get dependencyVeryHigh;

  /// No description provided for @dependencyDescription.
  ///
  /// In en, this message translates to:
  /// **'Your nicotine dependence level is {level}.'**
  String dependencyDescription(String level);

  /// No description provided for @todaySummaryError.
  ///
  /// In en, this message translates to:
  /// **'Could not load today\'s summary.'**
  String get todaySummaryError;

  /// No description provided for @todaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan, progress and savings in one place.'**
  String get todaySubtitle;

  /// No description provided for @todayPlanProgress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan progress'**
  String get todayPlanProgress;

  /// No description provided for @resolvedCigarettes.
  ///
  /// In en, this message translates to:
  /// **'{handled} of {planned} cigarettes resolved'**
  String resolvedCigarettes(int handled, int planned);

  /// No description provided for @smoked.
  ///
  /// In en, this message translates to:
  /// **'Smoked'**
  String get smoked;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @extras.
  ///
  /// In en, this message translates to:
  /// **'Extras'**
  String get extras;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @cumulativeSavings.
  ///
  /// In en, this message translates to:
  /// **'Confirmed cumulative savings'**
  String get cumulativeSavings;

  /// No description provided for @timeSaved.
  ///
  /// In en, this message translates to:
  /// **'time saved'**
  String get timeSaved;

  /// No description provided for @estimatedSavings.
  ///
  /// In en, this message translates to:
  /// **'estimated savings'**
  String get estimatedSavings;

  /// No description provided for @savingsBasedOn.
  ///
  /// In en, this message translates to:
  /// **'Compared to your baseline: {count, plural, =0{no cigarettes avoided yet} =1{1 cigarette avoided} other{{count} cigarettes avoided}} on finished days.'**
  String savingsBasedOn(int count);

  /// No description provided for @moreDataToday.
  ///
  /// In en, this message translates to:
  /// **'More for today'**
  String get moreDataToday;

  /// No description provided for @pendingSince.
  ///
  /// In en, this message translates to:
  /// **'Cigarette pending since {time}'**
  String pendingSince(String time);

  /// No description provided for @nextCigaretteAt.
  ///
  /// In en, this message translates to:
  /// **'Next cigarette at {time}'**
  String nextCigaretteAt(String time);

  /// No description provided for @mostFrequentTrigger.
  ///
  /// In en, this message translates to:
  /// **'Most frequent trigger'**
  String get mostFrequentTrigger;

  /// No description provided for @unplannedCigarettes.
  ///
  /// In en, this message translates to:
  /// **'{count} unplanned cigarettes'**
  String unplannedCigarettes(int count);

  /// No description provided for @recordedTotal.
  ///
  /// In en, this message translates to:
  /// **'Recorded in total'**
  String get recordedTotal;

  /// No description provided for @targetToday.
  ///
  /// In en, this message translates to:
  /// **'Your target date is today'**
  String get targetToday;

  /// No description provided for @daysUntilTarget.
  ///
  /// In en, this message translates to:
  /// **'{days} days until your target'**
  String daysUntilTarget(int days);

  /// No description provided for @keepProgress.
  ///
  /// In en, this message translates to:
  /// **'Keep building your progress.'**
  String get keepProgress;

  /// No description provided for @reviewPastDays.
  ///
  /// In en, this message translates to:
  /// **'Review previous days'**
  String get reviewPastDays;

  /// No description provided for @reviewDescription.
  ///
  /// In en, this message translates to:
  /// **'These cigarettes were not recorded. Confirm them to keep your data accurate.'**
  String get reviewDescription;

  /// No description provided for @reviewCigarettes.
  ///
  /// In en, this message translates to:
  /// **'Review {count, plural, =1{1 cigarette} other{{count} cigarettes}}'**
  String reviewCigarettes(int count);

  /// No description provided for @completeHistory.
  ///
  /// In en, this message translates to:
  /// **'Complete your history'**
  String get completeHistory;

  /// No description provided for @completeHistoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Confirm what happened to cigarettes you did not record. Until then, they do not affect your savings or adherence.'**
  String get completeHistoryDescription;

  /// No description provided for @noneToReview.
  ///
  /// In en, this message translates to:
  /// **'There are no cigarettes left to review.'**
  String get noneToReview;

  /// No description provided for @markAllSmoked.
  ///
  /// In en, this message translates to:
  /// **'Mark all as smoked'**
  String get markAllSmoked;

  /// No description provided for @markAllSkipped.
  ///
  /// In en, this message translates to:
  /// **'Mark all as skipped'**
  String get markAllSkipped;

  /// No description provided for @smokedIt.
  ///
  /// In en, this message translates to:
  /// **'I smoked it'**
  String get smokedIt;

  /// No description provided for @didNotSmoke.
  ///
  /// In en, this message translates to:
  /// **'I did not smoke it'**
  String get didNotSmoke;

  /// No description provided for @confirmAll.
  ///
  /// In en, this message translates to:
  /// **'Confirm all'**
  String get confirmAll;

  /// No description provided for @bulkConfirm.
  ///
  /// In en, this message translates to:
  /// **'You will mark {count} cigarettes as {action}. This will update your metrics.'**
  String bulkConfirm(int count, String action);

  /// No description provided for @reviewSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the review.'**
  String get reviewSaveError;

  /// No description provided for @cigaretteSmoked.
  ///
  /// In en, this message translates to:
  /// **'Cigarette smoked'**
  String get cigaretteSmoked;

  /// No description provided for @cigaretteSkipped.
  ///
  /// In en, this message translates to:
  /// **'Cigarette skipped'**
  String get cigaretteSkipped;

  /// No description provided for @unconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Unconfirmed'**
  String get unconfirmed;

  /// No description provided for @cigaretteNumber.
  ///
  /// In en, this message translates to:
  /// **'Cigarette {number}'**
  String cigaretteNumber(int number);

  /// No description provided for @youSmokedIt.
  ///
  /// In en, this message translates to:
  /// **'You smoked it'**
  String get youSmokedIt;

  /// No description provided for @youDidNotSmoke.
  ///
  /// In en, this message translates to:
  /// **'You did not smoke it'**
  String get youDidNotSmoke;

  /// No description provided for @reviewPastCigarette.
  ///
  /// In en, this message translates to:
  /// **'Review this past cigarette'**
  String get reviewPastCigarette;

  /// No description provided for @scheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for {time}'**
  String scheduledFor(String time);

  /// No description provided for @actualAt.
  ///
  /// In en, this message translates to:
  /// **'Recorded at {time}'**
  String actualAt(String time);

  /// No description provided for @whatHappened.
  ///
  /// In en, this message translates to:
  /// **'What happened to this cigarette?'**
  String get whatHappened;

  /// No description provided for @suggestion.
  ///
  /// In en, this message translates to:
  /// **'Suggestion'**
  String get suggestion;

  /// No description provided for @smokedThisCigarette.
  ///
  /// In en, this message translates to:
  /// **'I smoked this cigarette'**
  String get smokedThisCigarette;

  /// No description provided for @choseNotToSmoke.
  ///
  /// In en, this message translates to:
  /// **'I decided not to smoke it'**
  String get choseNotToSmoke;

  /// No description provided for @unplannedCigarette.
  ///
  /// In en, this message translates to:
  /// **'Unplanned cigarette'**
  String get unplannedCigarette;

  /// No description provided for @triggerLabel.
  ///
  /// In en, this message translates to:
  /// **'Trigger: {trigger}'**
  String triggerLabel(String trigger);

  /// No description provided for @recordedOutsidePlan.
  ///
  /// In en, this message translates to:
  /// **'Recorded outside the plan'**
  String get recordedOutsidePlan;

  /// No description provided for @noPlanAvailable.
  ///
  /// In en, this message translates to:
  /// **'No plan available'**
  String get noPlanAvailable;

  /// No description provided for @dayPlan.
  ///
  /// In en, this message translates to:
  /// **'Day plan'**
  String get dayPlan;

  /// No description provided for @planned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get planned;

  /// No description provided for @notSmoked.
  ///
  /// In en, this message translates to:
  /// **'Not smoked'**
  String get notSmoked;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get completed;

  /// No description provided for @registerCigarette.
  ///
  /// In en, this message translates to:
  /// **'Log cigarette'**
  String get registerCigarette;

  /// No description provided for @registerCigaretteHeading.
  ///
  /// In en, this message translates to:
  /// **'Log what you smoked'**
  String get registerCigaretteHeading;

  /// No description provided for @registerCigaretteDescription.
  ///
  /// In en, this message translates to:
  /// **'Your records help adjust the next plan.'**
  String get registerCigaretteDescription;

  /// No description provided for @whenDidYouSmoke.
  ///
  /// In en, this message translates to:
  /// **'When did you smoke?'**
  String get whenDidYouSmoke;

  /// No description provided for @wasPlanned.
  ///
  /// In en, this message translates to:
  /// **'Was it planned?'**
  String get wasPlanned;

  /// No description provided for @whichPlannedCigarette.
  ///
  /// In en, this message translates to:
  /// **'Which planned cigarette did you smoke?'**
  String get whichPlannedCigarette;

  /// No description provided for @onlyTodayAssociation.
  ///
  /// In en, this message translates to:
  /// **'You can only link a planned cigarette for today.'**
  String get onlyTodayAssociation;

  /// No description provided for @noPendingToday.
  ///
  /// In en, this message translates to:
  /// **'There are no pending cigarettes in today\'s plan.'**
  String get noPendingToday;

  /// No description provided for @selectPlanned.
  ///
  /// In en, this message translates to:
  /// **'Select the planned cigarette'**
  String get selectPlanned;

  /// No description provided for @selectTrigger.
  ///
  /// In en, this message translates to:
  /// **'Select a trigger'**
  String get selectTrigger;

  /// No description provided for @whatTriggeredIt.
  ///
  /// In en, this message translates to:
  /// **'What triggered it?'**
  String get whatTriggeredIt;

  /// No description provided for @howDidYouFeel.
  ///
  /// In en, this message translates to:
  /// **'How did you feel? What happened?'**
  String get howDidYouFeel;

  /// No description provided for @saveCigarette.
  ///
  /// In en, this message translates to:
  /// **'Save cigarette'**
  String get saveCigarette;

  /// No description provided for @futureCigaretteError.
  ///
  /// In en, this message translates to:
  /// **'You cannot log a cigarette in the future.'**
  String get futureCigaretteError;

  /// No description provided for @selectPlannedFirst.
  ///
  /// In en, this message translates to:
  /// **'Select a planned cigarette first.'**
  String get selectPlannedFirst;

  /// No description provided for @saveCigaretteError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the cigarette. Try again.'**
  String get saveCigaretteError;

  /// No description provided for @todayAt.
  ///
  /// In en, this message translates to:
  /// **'Today, {time}'**
  String todayAt(String time);

  /// No description provided for @registerCraving.
  ///
  /// In en, this message translates to:
  /// **'Log craving'**
  String get registerCraving;

  /// No description provided for @registerCravingDescription.
  ///
  /// In en, this message translates to:
  /// **'Identifying it helps prepare your next plan.'**
  String get registerCravingDescription;

  /// No description provided for @whenDidYouFeelIt.
  ///
  /// In en, this message translates to:
  /// **'When did you feel it?'**
  String get whenDidYouFeelIt;

  /// No description provided for @intensity.
  ///
  /// In en, this message translates to:
  /// **'Intensity: {value}/10'**
  String intensity(int value);

  /// No description provided for @resistedCraving.
  ///
  /// In en, this message translates to:
  /// **'Did you resist it?'**
  String get resistedCraving;

  /// No description provided for @resistedCravingDescription.
  ///
  /// In en, this message translates to:
  /// **'Turn this on if the craving passed without smoking.'**
  String get resistedCravingDescription;

  /// No description provided for @cravingPause.
  ///
  /// In en, this message translates to:
  /// **'Take a craving pause'**
  String get cravingPause;

  /// No description provided for @cravingPauseDescription.
  ///
  /// In en, this message translates to:
  /// **'Two minutes of slow breathing to let the urge pass.'**
  String get cravingPauseDescription;

  /// No description provided for @cravingPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Craving pause'**
  String get cravingPauseTitle;

  /// No description provided for @breatheIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe in'**
  String get breatheIn;

  /// No description provided for @breatheOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out'**
  String get breatheOut;

  /// No description provided for @cravingPauseTip.
  ///
  /// In en, this message translates to:
  /// **'A craving rises and falls like a wave: the urge usually fades within a few minutes. Sip some water and keep breathing slowly.'**
  String get cravingPauseTip;

  /// No description provided for @endPause.
  ///
  /// In en, this message translates to:
  /// **'End pause'**
  String get endPause;

  /// No description provided for @cravingResistedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did you resist the craving?'**
  String get cravingResistedQuestion;

  /// No description provided for @cravingResistedYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, I resisted'**
  String get cravingResistedYes;

  /// No description provided for @cravingResistedNo.
  ///
  /// In en, this message translates to:
  /// **'No, I smoked'**
  String get cravingResistedNo;

  /// No description provided for @cravingNotResistedTitle.
  ///
  /// In en, this message translates to:
  /// **'Record the cigarette?'**
  String get cravingNotResistedTitle;

  /// No description provided for @cravingNotResistedDescription.
  ///
  /// In en, this message translates to:
  /// **'An honest record keeps your plan right. We will use the craving’s time and trigger.'**
  String get cravingNotResistedDescription;

  /// No description provided for @recordCigaretteNow.
  ///
  /// In en, this message translates to:
  /// **'Record cigarette'**
  String get recordCigaretteNow;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @saveCraving.
  ///
  /// In en, this message translates to:
  /// **'Save craving'**
  String get saveCraving;

  /// No description provided for @futureCravingError.
  ///
  /// In en, this message translates to:
  /// **'You cannot log a craving in the future.'**
  String get futureCravingError;

  /// No description provided for @saveCravingError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the craving. Try again.'**
  String get saveCravingError;

  /// No description provided for @settingsExperience.
  ///
  /// In en, this message translates to:
  /// **'Set up your experience'**
  String get settingsExperience;

  /// No description provided for @yourPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get yourPlan;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @profileMenuDescription.
  ///
  /// In en, this message translates to:
  /// **'Consumption, price and habits'**
  String get profileMenuDescription;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// No description provided for @goalsDescription.
  ///
  /// In en, this message translates to:
  /// **'Your target date'**
  String get goalsDescription;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @remindersNotifications.
  ///
  /// In en, this message translates to:
  /// **'Reminders and notifications'**
  String get remindersNotifications;

  /// No description provided for @remindersDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose when to receive alerts'**
  String get remindersDescription;

  /// No description provided for @appearanceDescriptionShort.
  ///
  /// In en, this message translates to:
  /// **'Light or dark mode'**
  String get appearanceDescriptionShort;

  /// No description provided for @supportInformation.
  ///
  /// In en, this message translates to:
  /// **'Support and information'**
  String get supportInformation;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @securityDescription.
  ///
  /// In en, this message translates to:
  /// **'Protection for your data'**
  String get securityDescription;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get helpSupport;

  /// No description provided for @helpDescription.
  ///
  /// In en, this message translates to:
  /// **'Get your questions answered'**
  String get helpDescription;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'DropIt information'**
  String get aboutDescription;

  /// No description provided for @profileSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Update the information your plan and savings calculation use.'**
  String get profileSettingsDescription;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @goalsSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Set the date you want to work toward.'**
  String get goalsSettingsDescription;

  /// No description provided for @noTargetDate.
  ///
  /// In en, this message translates to:
  /// **'No target date'**
  String get noTargetDate;

  /// No description provided for @saveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save goal'**
  String get saveGoal;

  /// No description provided for @remindersSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Save your preferences. System notifications will be configured later.'**
  String get remindersSettingsDescription;

  /// No description provided for @remindersEnabled.
  ///
  /// In en, this message translates to:
  /// **'Reminders enabled'**
  String get remindersEnabled;

  /// No description provided for @notificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled'**
  String get notificationsEnabled;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time: {time}'**
  String timeLabel(String time);

  /// No description provided for @securityText1.
  ///
  /// In en, this message translates to:
  /// **'Your data is stored locally on this device.'**
  String get securityText1;

  /// No description provided for @securityText2.
  ///
  /// In en, this message translates to:
  /// **'The app does not send your records to a server.'**
  String get securityText2;

  /// No description provided for @helpText1.
  ///
  /// In en, this message translates to:
  /// **'Log cigarettes and cravings from the Add button.'**
  String get helpText1;

  /// No description provided for @helpText2.
  ///
  /// In en, this message translates to:
  /// **'Open the plan to mark each cigarette as smoked or skipped.'**
  String get helpText2;

  /// No description provided for @helpText3.
  ///
  /// In en, this message translates to:
  /// **'Use Records to review your progress.'**
  String get helpText3;

  /// No description provided for @aboutText1.
  ///
  /// In en, this message translates to:
  /// **'DropIt helps you reduce tobacco use step by step.'**
  String get aboutText1;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get version;

  /// No description provided for @recordsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your records.'**
  String get recordsLoadError;

  /// No description provided for @yourRecords.
  ///
  /// In en, this message translates to:
  /// **'Your records'**
  String get yourRecords;

  /// No description provided for @recordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Compare your plan with what you actually smoked.'**
  String get recordsDescription;

  /// No description provided for @lastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get lastSevenDays;

  /// No description provided for @adherence.
  ///
  /// In en, this message translates to:
  /// **'Adherence'**
  String get adherence;

  /// No description provided for @unplanned.
  ///
  /// In en, this message translates to:
  /// **'Unplanned'**
  String get unplanned;

  /// No description provided for @usefulData.
  ///
  /// In en, this message translates to:
  /// **'Useful insights'**
  String get usefulData;

  /// No description provided for @bestAdherence.
  ///
  /// In en, this message translates to:
  /// **'Best adherence: {percent}% on {date}.'**
  String bestAdherence(int percent, String date);

  /// No description provided for @frequentUnplannedTrigger.
  ///
  /// In en, this message translates to:
  /// **'Most frequent unplanned trigger: {trigger}.'**
  String frequentUnplannedTrigger(String trigger);

  /// No description provided for @skippedInsight.
  ///
  /// In en, this message translates to:
  /// **'Skipped cigarettes: {count}. Every skip counts.'**
  String skippedInsight(int count);

  /// No description provided for @addActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addActionTitle;

  /// No description provided for @addCigarette.
  ///
  /// In en, this message translates to:
  /// **'Cigarette'**
  String get addCigarette;

  /// No description provided for @addCigaretteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log a cigarette you smoked'**
  String get addCigaretteSubtitle;

  /// No description provided for @addCraving.
  ///
  /// In en, this message translates to:
  /// **'Craving'**
  String get addCraving;

  /// No description provided for @addCravingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record a craving'**
  String get addCravingSubtitle;

  /// No description provided for @afterMeal.
  ///
  /// In en, this message translates to:
  /// **'After a meal'**
  String get afterMeal;

  /// No description provided for @stress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get stress;

  /// No description provided for @boredom.
  ///
  /// In en, this message translates to:
  /// **'Boredom'**
  String get boredom;

  /// No description provided for @socialSituation.
  ///
  /// In en, this message translates to:
  /// **'Social situation'**
  String get socialSituation;

  /// No description provided for @coffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get coffee;

  /// No description provided for @alcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get alcohol;

  /// No description provided for @work.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get work;

  /// No description provided for @habit.
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get habit;

  /// No description provided for @craving.
  ///
  /// In en, this message translates to:
  /// **'Craving'**
  String get craving;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @delay15Minutes.
  ///
  /// In en, this message translates to:
  /// **'Delay 15 minutes'**
  String get delay15Minutes;

  /// No description provided for @delay30Minutes.
  ///
  /// In en, this message translates to:
  /// **'Delay 30 minutes'**
  String get delay30Minutes;

  /// No description provided for @chooseNewTime.
  ///
  /// In en, this message translates to:
  /// **'Choose a new time'**
  String get chooseNewTime;

  /// No description provided for @delayPlanItemDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep it in your plan for later.'**
  String get delayPlanItemDescription;

  /// No description provided for @reschedulePlanItemDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose when it fits your day.'**
  String get reschedulePlanItemDescription;

  /// No description provided for @whyChangePlanItem.
  ///
  /// In en, this message translates to:
  /// **'Why are you changing this?'**
  String get whyChangePlanItem;

  /// No description provided for @reasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional. This helps improve your next plans.'**
  String get reasonOptional;

  /// No description provided for @continueWithoutReason.
  ///
  /// In en, this message translates to:
  /// **'Continue without a reason'**
  String get continueWithoutReason;

  /// No description provided for @planReasonBusy.
  ///
  /// In en, this message translates to:
  /// **'I am busy'**
  String get planReasonBusy;

  /// No description provided for @planReasonCraving.
  ///
  /// In en, this message translates to:
  /// **'The craving is strong'**
  String get planReasonCraving;

  /// No description provided for @planReasonSocial.
  ///
  /// In en, this message translates to:
  /// **'I am in a social situation'**
  String get planReasonSocial;

  /// No description provided for @planReasonRoutine.
  ///
  /// In en, this message translates to:
  /// **'It does not fit my routine'**
  String get planReasonRoutine;

  /// No description provided for @smokeFreePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan is smoke-free'**
  String get smokeFreePlanTitle;

  /// No description provided for @smokeFreePlanDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep supporting your progress. If a craving appears, pause and choose a helpful action.'**
  String get smokeFreePlanDescription;

  /// No description provided for @smokeFreeDashboardDescription.
  ///
  /// In en, this message translates to:
  /// **'No cigarettes are planned today. Keep building your smoke-free progress.'**
  String get smokeFreeDashboardDescription;

  /// No description provided for @smokeFreeHydrate.
  ///
  /// In en, this message translates to:
  /// **'Drink water'**
  String get smokeFreeHydrate;

  /// No description provided for @smokeFreeBreathe.
  ///
  /// In en, this message translates to:
  /// **'Breathe slowly'**
  String get smokeFreeBreathe;

  /// No description provided for @smokeFreeWalk.
  ///
  /// In en, this message translates to:
  /// **'Take a short walk'**
  String get smokeFreeWalk;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @achievementsDescription.
  ///
  /// In en, this message translates to:
  /// **'Celebrate each step of your progress.'**
  String get achievementsDescription;

  /// No description provided for @achievementSkippedCigarettes.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes not smoked'**
  String get achievementSkippedCigarettes;

  /// No description provided for @achievementNextLevel.
  ///
  /// In en, this message translates to:
  /// **'Next level: {count} skips'**
  String achievementNextLevel(int count);

  /// No description provided for @achievementTopLevel.
  ///
  /// In en, this message translates to:
  /// **'Every skip is progress. You have reached the top level.'**
  String get achievementTopLevel;

  /// No description provided for @achievementOtherProgress.
  ///
  /// In en, this message translates to:
  /// **'Other progress'**
  String get achievementOtherProgress;

  /// No description provided for @achievementConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get achievementConsistency;

  /// No description provided for @achievementAwareness.
  ///
  /// In en, this message translates to:
  /// **'Self-awareness'**
  String get achievementAwareness;

  /// No description provided for @achievementPlanActions.
  ///
  /// In en, this message translates to:
  /// **'{count} plan actions'**
  String achievementPlanActions(int count);

  /// No description provided for @achievementNoExtrasStreak.
  ///
  /// In en, this message translates to:
  /// **'{days}-day streak without extras'**
  String achievementNoExtrasStreak(int days);

  /// No description provided for @achievementFirstLog.
  ///
  /// In en, this message translates to:
  /// **'First log'**
  String get achievementFirstLog;

  /// No description provided for @achievementFirstPlanResolution.
  ///
  /// In en, this message translates to:
  /// **'Plan action'**
  String get achievementFirstPlanResolution;

  /// No description provided for @achievementFirstSkip.
  ///
  /// In en, this message translates to:
  /// **'First skip'**
  String get achievementFirstSkip;

  /// No description provided for @achievementNoExtrasDay.
  ///
  /// In en, this message translates to:
  /// **'Day without extras'**
  String get achievementNoExtrasDay;

  /// No description provided for @achievementSkips.
  ///
  /// In en, this message translates to:
  /// **'{count} skips'**
  String achievementSkips(int count);

  /// No description provided for @achievementSmokeFree.
  ///
  /// In en, this message translates to:
  /// **'{days}-day smoke-free streak'**
  String achievementSmokeFree(int days);

  /// No description provided for @achievementFirstCraving.
  ///
  /// In en, this message translates to:
  /// **'First craving logged'**
  String get achievementFirstCraving;

  /// No description provided for @achievementCravings.
  ///
  /// In en, this message translates to:
  /// **'{count} cravings logged'**
  String achievementCravings(int count);

  /// No description provided for @plannerHighCraving.
  ///
  /// In en, this message translates to:
  /// **'A strong craving is usual at this time: wait 10 minutes, drink water, and breathe slowly for 2 minutes.'**
  String get plannerHighCraving;

  /// No description provided for @plannerUsualSmokingTime.
  ///
  /// In en, this message translates to:
  /// **'This is a usual smoking time: change activity for 10 minutes before deciding.'**
  String get plannerUsualSmokingTime;

  /// No description provided for @plannerAfterMeal.
  ///
  /// In en, this message translates to:
  /// **'After eating, brush your teeth or take a short walk.'**
  String get plannerAfterMeal;

  /// No description provided for @smokeFreeLapseTitle.
  ///
  /// In en, this message translates to:
  /// **'A lapse does not erase your progress'**
  String get smokeFreeLapseTitle;

  /// No description provided for @smokeFreeLapseDescription.
  ///
  /// In en, this message translates to:
  /// **'Would you like to stay smoke-free with support, or create a short recovery plan for the rest of today?'**
  String get smokeFreeLapseDescription;

  /// No description provided for @remainSmokeFree.
  ///
  /// In en, this message translates to:
  /// **'Stay smoke-free'**
  String get remainSmokeFree;

  /// No description provided for @createRecoveryPlan.
  ///
  /// In en, this message translates to:
  /// **'Create recovery plan'**
  String get createRecoveryPlan;

  /// No description provided for @notificationPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Your planned cigarette'**
  String get notificationPlanTitle;

  /// No description provided for @notificationPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Take a moment before deciding whether to smoke.'**
  String get notificationPlanBody;

  /// No description provided for @notificationPlanChannel.
  ///
  /// In en, this message translates to:
  /// **'Daily plan reminders'**
  String get notificationPlanChannel;

  /// No description provided for @notificationLogCraving.
  ///
  /// In en, this message translates to:
  /// **'Log craving'**
  String get notificationLogCraving;

  /// No description provided for @notificationSmoked.
  ///
  /// In en, this message translates to:
  /// **'Smoked'**
  String get notificationSmoked;

  /// No description provided for @notificationSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get notificationSkipped;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data and privacy'**
  String get dataManagement;

  /// No description provided for @dataManagementDescription.
  ///
  /// In en, this message translates to:
  /// **'Your information stays on this device. You can export or restore it as a JSON file.'**
  String get dataManagementDescription;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get exportData;

  /// No description provided for @exportDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Save all local records to a JSON file.'**
  String get exportDataDescription;

  /// No description provided for @importData.
  ///
  /// In en, this message translates to:
  /// **'Import data'**
  String get importData;

  /// No description provided for @importDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Replace local data with a validated JSON backup.'**
  String get importDataDescription;

  /// No description provided for @deleteAllData.
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get deleteAllData;

  /// No description provided for @deleteAllDataDescription.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes your profile, plans, records and preferences from this device.'**
  String get deleteAllDataDescription;

  /// No description provided for @exportComplete.
  ///
  /// In en, this message translates to:
  /// **'Data exported.'**
  String get exportComplete;

  /// No description provided for @importComplete.
  ///
  /// In en, this message translates to:
  /// **'Data imported.'**
  String get importComplete;

  /// No description provided for @invalidBackup.
  ///
  /// In en, this message translates to:
  /// **'This file is not a valid DropIt backup.'**
  String get invalidBackup;

  /// No description provided for @dataOperationError.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the data operation.'**
  String get dataOperationError;

  /// No description provided for @weeklyReview.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get weeklyReview;

  /// No description provided for @weeklyReduction.
  ///
  /// In en, this message translates to:
  /// **'{count} fewer cigarettes than your baseline'**
  String weeklyReduction(Object count);

  /// No description provided for @smokeFreeStreak.
  ///
  /// In en, this message translates to:
  /// **'{count}-day smoke-free streak'**
  String smokeFreeStreak(Object count);

  /// No description provided for @hardestTrigger.
  ///
  /// In en, this message translates to:
  /// **'Hardest trigger: {trigger}'**
  String hardestTrigger(Object trigger);

  /// No description provided for @hardestTime.
  ///
  /// In en, this message translates to:
  /// **'Hardest time: {time}'**
  String hardestTime(Object time);

  /// No description provided for @achievementsEarned.
  ///
  /// In en, this message translates to:
  /// **'{count} achievements earned'**
  String achievementsEarned(Object count);

  /// No description provided for @weeklyRecommendationCelebrate.
  ///
  /// In en, this message translates to:
  /// **'Keep protecting the routines that are working for you.'**
  String get weeklyRecommendationCelebrate;

  /// No description provided for @weeklyRecommendationTrigger.
  ///
  /// In en, this message translates to:
  /// **'Prepare a short alternative for this trigger before it appears.'**
  String get weeklyRecommendationTrigger;

  /// No description provided for @weeklyRecommendationTime.
  ///
  /// In en, this message translates to:
  /// **'Plan a five-minute pause before this time of day.'**
  String get weeklyRecommendationTime;

  /// No description provided for @healthProgress.
  ///
  /// In en, this message translates to:
  /// **'Health progress'**
  String get healthProgress;

  /// No description provided for @smokeFreeDays.
  ///
  /// In en, this message translates to:
  /// **'{days} smoke-free days'**
  String smokeFreeDays(int days);

  /// No description provided for @healthProgressStart.
  ///
  /// In en, this message translates to:
  /// **'Each reduction is a step toward better health.'**
  String get healthProgressStart;

  /// No description provided for @healthMilestoneFirstDay.
  ///
  /// In en, this message translates to:
  /// **'The first day smoke-free is an important start for your body.'**
  String get healthMilestoneFirstDay;

  /// No description provided for @healthMilestoneWeeks.
  ///
  /// In en, this message translates to:
  /// **'Over the coming weeks, cough and shortness of breath can decrease.'**
  String get healthMilestoneWeeks;

  /// No description provided for @healthMilestoneYear.
  ///
  /// In en, this message translates to:
  /// **'Over time, quitting substantially reduces cardiovascular risk.'**
  String get healthMilestoneYear;

  /// No description provided for @healthProgressLongTerm.
  ///
  /// In en, this message translates to:
  /// **'Keeping smoke-free supports lasting heart and lung health.'**
  String get healthProgressLongTerm;

  /// No description provided for @healthInspirationStart.
  ///
  /// In en, this message translates to:
  /// **'Every smoke-free decision supports your health. One moment at a time.'**
  String get healthInspirationStart;

  /// No description provided for @healthInspirationToday.
  ///
  /// In en, this message translates to:
  /// **'You are giving your body time to recover with every smoke-free day.'**
  String get healthInspirationToday;

  /// No description provided for @healthInspirationWeeks.
  ///
  /// In en, this message translates to:
  /// **'Your smoke-free routine is building. Keep protecting what is working.'**
  String get healthInspirationWeeks;

  /// No description provided for @healthInspirationReduction.
  ///
  /// In en, this message translates to:
  /// **'Every cigarette not smoked is a meaningful step toward better health.'**
  String get healthInspirationReduction;

  /// No description provided for @planPageDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow your day at your own pace.'**
  String get planPageDescription;

  /// No description provided for @planTimeline.
  ///
  /// In en, this message translates to:
  /// **'Today\'s timeline'**
  String get planTimeline;

  /// No description provided for @planTimelineDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap a pending cigarette to update it.'**
  String get planTimelineDescription;

  /// No description provided for @planProgressDescription.
  ///
  /// In en, this message translates to:
  /// **'A quick view of how your plan is going.'**
  String get planProgressDescription;

  /// The few Planned cigarettes added to a zero-target Daily plan after a lapse; see GLOSSARY.md
  ///
  /// In en, this message translates to:
  /// **'Recovery allowance'**
  String get recoveryAllowanceTitle;

  /// No description provided for @recoveryAllowanceDescription.
  ///
  /// In en, this message translates to:
  /// **'A few cigarettes to ease you back today. Your target stays at zero.'**
  String get recoveryAllowanceDescription;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select a time'**
  String get selectTime;

  /// No description provided for @tourTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today at a glance'**
  String get tourTodayTitle;

  /// No description provided for @tourTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Your Next cigarette, today\'s progress and what you\'ve saved, all on one screen.'**
  String get tourTodayBody;

  /// No description provided for @tourPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Daily plan'**
  String get tourPlanTitle;

  /// No description provided for @tourPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Planned cigarettes sit inside your Smoking window, and the target drops a little each day. Tap one to mark it smoked, skip it or delay it, and read its Advice.'**
  String get tourPlanBody;

  /// No description provided for @tourAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Record it as it happens'**
  String get tourAddTitle;

  /// No description provided for @tourAddBody.
  ///
  /// In en, this message translates to:
  /// **'Use + to record a cigarette or a craving. Unplanned cigarettes count too: being honest keeps your plan right.'**
  String get tourAddBody;

  /// No description provided for @tourRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'See your progress'**
  String get tourRecordsTitle;

  /// No description provided for @tourRecordsBody.
  ///
  /// In en, this message translates to:
  /// **'Follow your trend, your smoke-free days and the money you\'ve saved.'**
  String get tourRecordsBody;

  /// No description provided for @tourMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get tourMoreTitle;

  /// No description provided for @tourMoreBody.
  ///
  /// In en, this message translates to:
  /// **'Change your Smoking window, meals and reminders here. You can replay this tour from here too.'**
  String get tourMoreBody;

  /// No description provided for @tourSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tourSkip;

  /// No description provided for @tourStart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get tourStart;

  /// No description provided for @takeTheTour.
  ///
  /// In en, this message translates to:
  /// **'Take the tour'**
  String get takeTheTour;

  /// No description provided for @takeTheTourDescription.
  ///
  /// In en, this message translates to:
  /// **'A quick walk through the app'**
  String get takeTheTourDescription;

  /// No description provided for @markDaySmoked.
  ///
  /// In en, this message translates to:
  /// **'Mark this day as smoked'**
  String get markDaySmoked;

  /// No description provided for @markDaySkipped.
  ///
  /// In en, this message translates to:
  /// **'Mark this day as skipped'**
  String get markDaySkipped;

  /// No description provided for @reviewDayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 to review} other{{count} to review}}'**
  String reviewDayCount(int count);

  /// No description provided for @taperPace.
  ///
  /// In en, this message translates to:
  /// **'Taper pace'**
  String get taperPace;

  /// No description provided for @taperPaceDescription.
  ///
  /// In en, this message translates to:
  /// **'How many on-target days in a row before your daily target steps down. A day over target starts the count again; unresolved days pause it.'**
  String get taperPaceDescription;

  /// No description provided for @taperPaceGentle.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get taperPaceGentle;

  /// No description provided for @taperPaceNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get taperPaceNormal;

  /// No description provided for @taperPaceFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get taperPaceFast;

  /// No description provided for @taperPaceStepsAfter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Steps down after every on-target day} other{Steps down after {count} on-target days in a row}}'**
  String taperPaceStepsAfter(int count);

  /// No description provided for @widgetNextCigarette.
  ///
  /// In en, this message translates to:
  /// **'Next cigarette'**
  String get widgetNextCigarette;

  /// No description provided for @widgetLeftToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 left today} other{{count} left today}}'**
  String widgetLeftToday(int count);

  /// No description provided for @widgetDayDone.
  ///
  /// In en, this message translates to:
  /// **'Day done'**
  String get widgetDayDone;

  /// No description provided for @widgetDayDoneCaption.
  ///
  /// In en, this message translates to:
  /// **'No more cigarettes planned today'**
  String get widgetDayDoneCaption;

  /// No description provided for @widgetZeroTarget.
  ///
  /// In en, this message translates to:
  /// **'No cigarettes planned today'**
  String get widgetZeroTarget;

  /// No description provided for @widgetZeroTargetCaption.
  ///
  /// In en, this message translates to:
  /// **'Today\'s target is zero'**
  String get widgetZeroTargetCaption;

  /// No description provided for @widgetNoPlan.
  ///
  /// In en, this message translates to:
  /// **'Open Dropit'**
  String get widgetNoPlan;

  /// No description provided for @widgetNoPlanCaption.
  ///
  /// In en, this message translates to:
  /// **'Set up your plan to see your Next cigarette here'**
  String get widgetNoPlanCaption;

  /// No description provided for @widgetSmoked.
  ///
  /// In en, this message translates to:
  /// **'Smoked'**
  String get widgetSmoked;

  /// No description provided for @widgetCraving.
  ///
  /// In en, this message translates to:
  /// **'Craving'**
  String get widgetCraving;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get goal;

  /// No description provided for @goalDescription.
  ///
  /// In en, this message translates to:
  /// **'Where your daily target is heading. It never steps down below your goal, and changing it never raises a target.'**
  String get goalDescription;

  /// No description provided for @goalQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get goalQuit;

  /// No description provided for @goalQuitDescription.
  ///
  /// In en, this message translates to:
  /// **'Taper down to zero cigarettes a day'**
  String get goalQuitDescription;

  /// No description provided for @goalReduce.
  ///
  /// In en, this message translates to:
  /// **'Reduce'**
  String get goalReduce;

  /// No description provided for @goalReduceDescription.
  ///
  /// In en, this message translates to:
  /// **'Taper down to a number you choose, then hold there'**
  String get goalReduceDescription;

  /// No description provided for @goalReduceTo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Reduce to 1 a day} other{Reduce to {count} a day}}'**
  String goalReduceTo(int count);

  /// No description provided for @goalFewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer'**
  String get goalFewer;

  /// No description provided for @goalMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get goalMore;

  /// No description provided for @daysAtGoal.
  ///
  /// In en, this message translates to:
  /// **'Days at goal'**
  String get daysAtGoal;

  /// No description provided for @daysAtGoalCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day at or under {goal} a day} other{{count} days at or under {goal} a day}}'**
  String daysAtGoalCount(int count, int goal);

  /// No description provided for @daysAtGoalDescription.
  ///
  /// In en, this message translates to:
  /// **'Fully resolved days on which you smoked no more than your goal.'**
  String get daysAtGoalDescription;

  /// No description provided for @planRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart plan'**
  String get planRestart;

  /// No description provided for @planRestartSuggestionTitle.
  ///
  /// In en, this message translates to:
  /// **'Smoking again most days?'**
  String get planRestartSuggestionTitle;

  /// No description provided for @planRestartSuggestion.
  ///
  /// In en, this message translates to:
  /// **'You smoked on several of the last 7 days. A fresh taper built from what you really smoke may be easier to follow.'**
  String get planRestartSuggestion;

  /// No description provided for @planRestartTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Your plan restarts tomorrow at {count, plural, =0{zero cigarettes} =1{1 cigarette} other{{count} cigarettes}} a day.'**
  String planRestartTomorrow(int count);

  /// No description provided for @planRestartDialogDescription.
  ///
  /// In en, this message translates to:
  /// **'From tomorrow your target will be {count, plural, =0{zero cigarettes} =1{1 cigarette} other{{count} cigarettes}} a day, your average over the last 7 days. Today\'s plan, your history and your goal stay as they are.'**
  String planRestartDialogDescription(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
