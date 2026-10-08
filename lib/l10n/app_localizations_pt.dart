// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'DropIt';

  @override
  String get plannedVsSmoked => 'Planejados versus fumados';

  @override
  String get plannedVsSmokedDescription =>
      'Verde: planejados · Coral: fumados de fato';

  @override
  String get currency => 'Moeda';

  @override
  String get appearance => 'Aparência';

  @override
  String get appearanceDescription =>
      'Escolha a aparência do DropIt e o idioma que ele usa.';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Usar o idioma do dispositivo';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get spanish => 'Espanhol';

  @override
  String get english => 'Inglês';

  @override
  String get portuguese => 'Português';

  @override
  String get french => 'Francês';

  @override
  String get german => 'Alemão';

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
  String get regeneratePlan => 'Regenerar plano';

  @override
  String get regeneratePlanDescription =>
      'Apenas os cigarros pendentes serão substituídos. Os cigarros registados e ignorados não serão alterados.';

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
      'Quanto tempo depois de acordar você fuma o primeiro cigarro?';

  @override
  String get fagerstromWithinFiveMinutes => 'Em até 5 minutos';

  @override
  String get fagerstromSixToThirtyMinutes => 'De 6 a 30 minutos';

  @override
  String get fagerstromThirtyOneToSixtyMinutes => 'De 31 a 60 minutos';

  @override
  String get fagerstromAfterSixtyMinutes => 'Após 60 minutos';

  @override
  String get fagerstromQuestionForbidden =>
      'É difícil não fumar onde é proibido fumar?';

  @override
  String get fagerstromQuestionHardestToGiveUp =>
      'Qual cigarro seria mais difícil deixar?';

  @override
  String get fagerstromFirstInMorning => 'O primeiro da manhã';

  @override
  String get fagerstromAnyOther => 'Qualquer outro';

  @override
  String get fagerstromQuestionCigarettesPerDay =>
      'Quantos cigarros você fuma por dia?';

  @override
  String get fagerstromTenOrFewer => '10 ou menos';

  @override
  String get fagerstromElevenToTwenty => '11–20';

  @override
  String get fagerstromTwentyOneToThirty => '21–30';

  @override
  String get fagerstromThirtyOneOrMore => '31 ou mais';

  @override
  String get fagerstromQuestionMorningMore =>
      'Você fuma mais nas primeiras horas depois de acordar do que no resto do dia?';

  @override
  String get fagerstromQuestionSmokeWhenIll =>
      'Você fuma mesmo quando está tão doente que precisa ficar na cama?';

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
  String get cigaretteSmoked => 'Cigarro fumado';

  @override
  String get cigaretteSkipped => 'Cigarro não fumado';

  @override
  String get unconfirmed => 'Não confirmado';

  @override
  String cigaretteNumber(int number) {
    return 'Cigarro $number';
  }

  @override
  String get youSmokedIt => 'Você fumou';

  @override
  String get youDidNotSmoke => 'Você não fumou';

  @override
  String get reviewPastCigarette => 'Revise este cigarro anterior';

  @override
  String scheduledFor(String time) {
    return 'Programado para $time';
  }

  @override
  String actualAt(String time) {
    return 'Recorded at $time';
  }

  @override
  String get whatHappened => 'O que aconteceu com este cigarro?';

  @override
  String get suggestion => 'Sugestão';

  @override
  String get smokedThisCigarette => 'Fumei este cigarro';

  @override
  String get choseNotToSmoke => 'Decidi não fumá-lo';

  @override
  String get unplannedCigarette => 'Cigarro não planejado';

  @override
  String triggerLabel(String trigger) {
    return 'Gatilho: $trigger';
  }

  @override
  String get recordedOutsidePlan => 'Registrado fora do plano';

  @override
  String get noPlanAvailable => 'Nenhum plano disponível';

  @override
  String get dayPlan => 'Plano do dia';

  @override
  String get planned => 'Planejados';

  @override
  String get notSmoked => 'Não fumado';

  @override
  String get completed => 'concluído';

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
  String get other => 'Outro';

  @override
  String get delay15Minutes => 'Adiar 15 minutos';

  @override
  String get delay30Minutes => 'Adiar 30 minutos';

  @override
  String get chooseNewTime => 'Escolher outro horário';

  @override
  String get delayPlanItemDescription =>
      'Mantenha-o no seu plano para mais tarde.';

  @override
  String get reschedulePlanItemDescription =>
      'Escolha quando ele se encaixa no seu dia.';

  @override
  String get whyChangePlanItem => 'Por que você está alterando isto?';

  @override
  String get reasonOptional =>
      'Opcional. Isso ajuda a melhorar seus próximos planos.';

  @override
  String get continueWithoutReason => 'Continuar sem motivo';

  @override
  String get planReasonBusy => 'Estou ocupado';

  @override
  String get planReasonCraving => 'A vontade está forte';

  @override
  String get planReasonSocial => 'Estou em uma situação social';

  @override
  String get planReasonRoutine => 'Não se encaixa na minha rotina';

  @override
  String get smokeFreePlanTitle => 'O plano de hoje é sem fumar';

  @override
  String get smokeFreePlanDescription =>
      'Continue apoiando seu progresso. Se surgir uma vontade, faça uma pausa e escolha uma ação útil.';

  @override
  String get smokeFreeDashboardDescription =>
      'Não há cigarros planejados hoje. Continue construindo seu progresso sem fumar.';

  @override
  String get smokeFreeHydrate => 'Beba água';

  @override
  String get smokeFreeBreathe => 'Respire devagar';

  @override
  String get smokeFreeWalk => 'Faça uma caminhada curta';

  @override
  String get achievements => 'Conquistas';

  @override
  String get achievementsDescription => 'Celebre cada passo do seu progresso.';

  @override
  String get achievementSkippedCigarettes => 'Cigarros não fumados';

  @override
  String achievementNextLevel(int count) {
    return 'Próximo nível: $count cigarros evitados';
  }

  @override
  String get achievementTopLevel =>
      'Cada cigarro evitado é progresso. Você atingiu o nível máximo.';

  @override
  String get achievementOtherProgress => 'Outros progressos';

  @override
  String get achievementConsistency => 'Consistência';

  @override
  String get achievementAwareness => 'Autoconhecimento';

  @override
  String achievementPlanActions(int count) {
    return '$count ações do plano';
  }

  @override
  String achievementNoExtrasStreak(int days) {
    return 'Sequência de $days dias sem extras';
  }

  @override
  String get achievementFirstLog => 'Primeiro registro';

  @override
  String get achievementFirstPlanResolution => 'Ação do plano';

  @override
  String get achievementFirstSkip => 'Primeira omissão';

  @override
  String get achievementNoExtrasDay => 'Dia sem extras';

  @override
  String achievementSkips(int count) {
    return '$count omissões';
  }

  @override
  String achievementSmokeFree(int days) {
    return 'Sequência de $days dias sem fumar';
  }

  @override
  String get achievementFirstCraving => 'Primeiro desejo registrado';

  @override
  String achievementCravings(int count) {
    return '$count desejos registrados';
  }

  @override
  String get plannerHighCraving =>
      'É comum ter uma vontade forte neste horário: espere 10 minutos, beba água e respire lentamente por 2 minutos.';

  @override
  String get plannerUsualSmokingTime =>
      'Este é um horário habitual para fumar: mude de atividade por 10 minutos antes de decidir.';

  @override
  String get plannerAfterMeal =>
      'Depois de comer, escove os dentes ou faça uma caminhada curta.';

  @override
  String get plannerBeforeMeal =>
      'Antes de comer, tente adiar até depois da refeição.';

  @override
  String get plannerMealBuffer =>
      'Este horário foi ajustado para deixar espaço antes da refeição.';

  @override
  String get smokeFreeLapseTitle => 'Um deslize não apaga seu progresso';

  @override
  String get smokeFreeLapseDescription =>
      'Quer continuar sem fumar com apoio ou criar um plano curto de recuperação para o resto de hoje?';

  @override
  String get remainSmokeFree => 'Continuar sem fumar';

  @override
  String get createRecoveryPlan => 'Criar plano de recuperação';

  @override
  String get notificationPlanTitle => 'Seu cigarro planejado';

  @override
  String get notificationPlanBody => 'Pare um momento antes de decidir fumar.';

  @override
  String get notificationPlanChannel => 'Lembretes do plano diário';

  @override
  String get notificationLogCraving => 'Registrar desejo';

  @override
  String get notificationSmoked => 'Fumei';

  @override
  String get notificationSkipped => 'Pulei';

  @override
  String get dataManagement => 'Dados e privacidade';

  @override
  String get dataManagementDescription =>
      'Suas informações ficam neste dispositivo. Exporte ou restaure em um arquivo JSON.';

  @override
  String get exportData => 'Exportar dados';

  @override
  String get exportDataDescription =>
      'Salve todos os registros locais em um arquivo JSON.';

  @override
  String get importData => 'Importar dados';

  @override
  String get importDataDescription =>
      'Substitua dados locais por um backup JSON validado.';

  @override
  String get deleteAllData => 'Excluir todos os dados';

  @override
  String get deleteAllDataDescription =>
      'Remove permanentemente perfil, planos, registros e preferências deste dispositivo.';

  @override
  String get exportComplete => 'Dados exportados.';

  @override
  String get importComplete => 'Dados importados.';

  @override
  String get invalidBackup => 'Este arquivo não é um backup DropIt válido.';

  @override
  String get dataOperationError => 'Não foi possível concluir a operação.';

  @override
  String get weeklyReview => 'Revisão semanal';

  @override
  String weeklyReduction(Object count) {
    return '$count cigarros a menos que sua referência';
  }

  @override
  String smokeFreeStreak(Object count) {
    return 'Sequência de $count dias sem fumar';
  }

  @override
  String hardestTrigger(Object trigger) {
    return 'Gatilho mais difícil: $trigger';
  }

  @override
  String hardestTime(Object time) {
    return 'Horário mais difícil: $time';
  }

  @override
  String achievementsEarned(Object count) {
    return '$count conquistas obtidas';
  }

  @override
  String get weeklyRecommendationCelebrate =>
      'Continue protegendo as rotinas que funcionam para você.';

  @override
  String get weeklyRecommendationTrigger =>
      'Prepare uma alternativa breve para este gatilho antes que apareça.';

  @override
  String get weeklyRecommendationTime =>
      'Planeje uma pausa de cinco minutos antes deste horário.';

  @override
  String get healthProgress => 'Progresso de saúde';

  @override
  String smokeFreeDays(int days) {
    return '$days dias sem fumar';
  }

  @override
  String get healthProgressStart =>
      'Cada redução é um passo para uma saúde melhor.';

  @override
  String get healthMilestoneFirstDay =>
      'O primeiro dia sem fumar é um começo importante para o seu corpo.';

  @override
  String get healthMilestoneWeeks =>
      'Nas próximas semanas, a tosse e a falta de ar podem diminuir.';

  @override
  String get healthMilestoneYear =>
      'Com o tempo, parar de fumar reduz significativamente o risco cardiovascular.';

  @override
  String get healthProgressLongTerm =>
      'Manter-se sem fumar favorece a saúde do coração e dos pulmões a longo prazo.';

  @override
  String get healthInspirationStart =>
      'Cada decisão de não fumar apoia sua saúde. Um momento de cada vez.';

  @override
  String get healthInspirationToday =>
      'A cada dia sem fumar, você dá tempo para o seu corpo se recuperar.';

  @override
  String get healthInspirationWeeks =>
      'Sua rotina sem fumar está crescendo. Proteja o que está funcionando.';

  @override
  String get healthInspirationReduction =>
      'Cada cigarro não fumado é um passo significativo para uma saúde melhor.';

  @override
  String get planPageDescription => 'Acompanhe seu dia no seu próprio ritmo.';

  @override
  String get planTimeline => 'Linha do tempo de hoje';

  @override
  String get planTimelineDescription =>
      'Toque em um cigarro pendente para atualizá-lo.';

  @override
  String get planProgressDescription =>
      'Uma visão rápida de como seu plano está indo.';

  @override
  String get selectDate => 'Selecione uma data';

  @override
  String get selectTime => 'Selecione uma hora';
}
