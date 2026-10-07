// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'DropIt';

  @override
  String get appearance => 'Apariencia';

  @override
  String get appearanceDescription =>
      'Elige cómo se ve DropIt y el idioma que utiliza.';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Usar el idioma del dispositivo';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get spanish => 'Español';

  @override
  String get english => 'Inglés';

  @override
  String get portuguese => 'Portugués';

  @override
  String get french => 'Francés';

  @override
  String get german => 'Alemán';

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
  String get welcomeTitle => 'Dejar de fumar,\nun día a la vez.';

  @override
  String get welcomeDescription =>
      'Crearemos un plan que se adapta a tus hábitos, comidas y antojos.';

  @override
  String get welcomeDuration => 'Te llevará menos de 3 minutos.';

  @override
  String get welcomeCta => 'Crear mi plan';

  @override
  String get welcomeSupport => 'Sin juicios. A tu ritmo.';

  @override
  String get loadingProgress => 'Preparando tu progreso';

  @override
  String get loadingDescription =>
      'Estamos comprobando tu plan y tus registros.';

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
  String get todayPlanProgress => 'Progreso del plan de hoy';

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
  String get cumulativeSavings => 'Ahorro confirmado acumulado';

  @override
  String get timeSaved => 'tiempo ahorrado';

  @override
  String get estimatedSavings => 'ahorro estimado';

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
  String get moreDataToday => 'Más datos para hoy';

  @override
  String pendingSince(String time) {
    return 'Cigarrillo pendiente desde $time';
  }

  @override
  String nextCigaretteAt(String time) {
    return 'Próximo cigarrillo a las $time';
  }

  @override
  String get mostFrequentTrigger => 'Desencadenante más frecuente';

  @override
  String unplannedCigarettes(int count) {
    return '$count cigarrillos no planificados';
  }

  @override
  String get recordedTotal => 'Registrados en total';

  @override
  String get targetToday => 'Tu fecha objetivo es hoy';

  @override
  String daysUntilTarget(int days) {
    return 'Faltan $days días para tu objetivo';
  }

  @override
  String get keepProgress => 'Sigue construyendo tu progreso.';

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
  String get other => 'Otro';

  @override
  String get delay15Minutes => 'Retrasar 15 minutos';

  @override
  String get delay30Minutes => 'Retrasar 30 minutos';

  @override
  String get chooseNewTime => 'Elegir otra hora';

  @override
  String get delayPlanItemDescription =>
      'Mantenerlo en tu plan para más tarde.';

  @override
  String get reschedulePlanItemDescription =>
      'Elige cuándo encaja mejor en tu día.';

  @override
  String get whyChangePlanItem => '¿Por qué cambias esto?';

  @override
  String get reasonOptional =>
      'Es opcional. Ayuda a mejorar tus próximos planes.';

  @override
  String get continueWithoutReason => 'Continuar sin motivo';

  @override
  String get planReasonBusy => 'Estoy ocupado';

  @override
  String get planReasonCraving => 'El antojo es fuerte';

  @override
  String get planReasonSocial => 'Estoy en una situación social';

  @override
  String get planReasonRoutine => 'No encaja con mi rutina';

  @override
  String get smokeFreePlanTitle => 'El plan de hoy es sin fumar';

  @override
  String get smokeFreePlanDescription =>
      'Sigue apoyando tu progreso. Si aparece un antojo, haz una pausa y elige una acción útil.';

  @override
  String get smokeFreeDashboardDescription =>
      'No hay cigarrillos planificados hoy. Sigue construyendo tu progreso sin fumar.';

  @override
  String get smokeFreeHydrate => 'Toma agua';

  @override
  String get smokeFreeBreathe => 'Respira despacio';

  @override
  String get smokeFreeWalk => 'Da un paseo corto';

  @override
  String get achievements => 'Logros';

  @override
  String get achievementsDescription => 'Celebra cada paso de tu progreso.';

  @override
  String get achievementSkippedCigarettes => 'Cigarrillos no fumados';

  @override
  String achievementNextLevel(int count) {
    return 'Siguiente nivel: $count omitidos';
  }

  @override
  String get achievementTopLevel =>
      'Cada cigarrillo omitido es progreso. Has alcanzado el nivel máximo.';

  @override
  String get achievementOtherProgress => 'Otros progresos';

  @override
  String get achievementConsistency => 'Constancia';

  @override
  String get achievementAwareness => 'Autoconocimiento';

  @override
  String achievementPlanActions(int count) {
    return '$count acciones del plan';
  }

  @override
  String achievementNoExtrasStreak(int days) {
    return 'Racha de $days días sin extras';
  }

  @override
  String get achievementFirstLog => 'Primer registro';

  @override
  String get achievementFirstPlanResolution => 'Acción del plan';

  @override
  String get achievementFirstSkip => 'Primera omisión';

  @override
  String get achievementNoExtrasDay => 'Día sin extras';

  @override
  String achievementSkips(int count) {
    return '$count omisiones';
  }

  @override
  String achievementSmokeFree(int days) {
    return 'Racha de $days días sin fumar';
  }

  @override
  String get achievementFirstCraving => 'Primer antojo registrado';

  @override
  String achievementCravings(int count) {
    return '$count antojos registrados';
  }

  @override
  String get plannerHighCraving =>
      'A esta hora suele haber un antojo intenso: espera 10 minutos, toma agua y respira lentamente durante 2 minutos.';

  @override
  String get plannerUsualSmokingTime =>
      'Esta suele ser una hora de fumar: cambia de actividad durante 10 minutos antes de decidir.';

  @override
  String get plannerAfterMeal =>
      'Después de comer, cepíllate los dientes o da un paseo corto.';

  @override
  String get plannerBeforeMeal =>
      'Antes de comer, intenta retrasarlo hasta después de la comida.';

  @override
  String get plannerMealBuffer =>
      'La hora se ajustó para dejar margen antes de la comida.';

  @override
  String get smokeFreeLapseTitle => 'Un desliz no borra tu progreso';

  @override
  String get smokeFreeLapseDescription =>
      '¿Quieres mantenerte sin fumar con apoyo o crear un plan breve de recuperación para el resto de hoy?';

  @override
  String get remainSmokeFree => 'Seguir sin fumar';

  @override
  String get createRecoveryPlan => 'Crear plan de recuperación';

  @override
  String get notificationPlanTitle => 'Tu cigarrillo planificado';

  @override
  String get notificationPlanBody =>
      'Tómate un momento antes de decidir si fumar.';

  @override
  String get notificationPlanChannel => 'Recordatorios del plan diario';

  @override
  String get notificationLogCraving => 'Registrar antojo';

  @override
  String get notificationSmoked => 'Lo fumé';

  @override
  String get notificationSkipped => 'Lo omití';

  @override
  String get dataManagement => 'Datos y privacidad';

  @override
  String get dataManagementDescription =>
      'Tu información permanece en este dispositivo. Puedes exportarla o restaurarla como archivo JSON.';

  @override
  String get exportData => 'Exportar datos';

  @override
  String get exportDataDescription =>
      'Guarda todos los registros locales en un archivo JSON.';

  @override
  String get importData => 'Importar datos';

  @override
  String get importDataDescription =>
      'Reemplaza los datos locales con una copia JSON validada.';

  @override
  String get deleteAllData => 'Eliminar todos los datos';

  @override
  String get deleteAllDataDescription =>
      'Elimina permanentemente tu perfil, planes, registros y preferencias de este dispositivo.';

  @override
  String get exportComplete => 'Datos exportados.';

  @override
  String get importComplete => 'Datos importados.';

  @override
  String get invalidBackup =>
      'Este archivo no es una copia de seguridad válida de DropIt.';

  @override
  String get dataOperationError =>
      'No se pudo completar la operación de datos.';

  @override
  String get weeklyReview => 'Revisión semanal';

  @override
  String weeklyReduction(Object count) {
    return '$count cigarrillos menos que tu referencia';
  }

  @override
  String smokeFreeStreak(Object count) {
    return 'Racha de $count días sin fumar';
  }

  @override
  String hardestTrigger(Object trigger) {
    return 'Desencadenante más difícil: $trigger';
  }

  @override
  String hardestTime(Object time) {
    return 'Hora más difícil: $time';
  }

  @override
  String achievementsEarned(Object count) {
    return '$count logros conseguidos';
  }

  @override
  String get weeklyRecommendationCelebrate =>
      'Sigue protegiendo las rutinas que te están funcionando.';

  @override
  String get weeklyRecommendationTrigger =>
      'Prepara una alternativa breve para este desencadenante antes de que aparezca.';

  @override
  String get weeklyRecommendationTime =>
      'Planea una pausa de cinco minutos antes de esta hora.';

  @override
  String get healthProgress => 'Progreso de salud';

  @override
  String smokeFreeDays(int days) {
    return '$days días sin fumar';
  }

  @override
  String get healthProgressStart =>
      'Cada reducción es un paso hacia una mejor salud.';

  @override
  String get healthMilestoneFirstDay =>
      'El primer día sin fumar es un comienzo importante para tu cuerpo.';

  @override
  String get healthMilestoneWeeks =>
      'En las próximas semanas pueden disminuir la tos y la falta de aire.';

  @override
  String get healthMilestoneYear =>
      'Con el tiempo, dejar de fumar reduce de forma importante el riesgo cardiovascular.';

  @override
  String get healthProgressLongTerm =>
      'Mantenerte sin fumar favorece la salud del corazón y los pulmones a largo plazo.';

  @override
  String get healthInspirationStart =>
      'Cada decisión sin fumar apoya tu salud. Un momento a la vez.';

  @override
  String get healthInspirationToday =>
      'Con cada día sin fumar le das tiempo a tu cuerpo para recuperarse.';

  @override
  String get healthInspirationWeeks =>
      'Tu rutina sin fumar está creciendo. Protege lo que te está funcionando.';

  @override
  String get healthInspirationReduction =>
      'Cada cigarrillo que no fumas es un paso significativo hacia una mejor salud.';
}
