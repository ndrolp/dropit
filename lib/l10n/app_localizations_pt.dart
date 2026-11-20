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
  String get home => 'Início';

  @override
  String get plan => 'Plano';

  @override
  String get add => 'Adicionar';

  @override
  String get records => 'Registros';

  @override
  String get more => 'Mais';

  @override
  String get cancel => 'Cancelar';

  @override
  String get regeneratePlan => 'Regenerar plano';

  @override
  String get regeneratePlanDescription =>
      'Apenas os cigarros pendentes serão substituídos. Os cigarros registados e ignorados não serão alterados.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get save => 'Salvar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Próximo';

  @override
  String get finish => 'Concluir';

  @override
  String get today => 'Hoje';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get notes => 'Notas';

  @override
  String get saving => 'Salvando…';

  @override
  String get tapToChange => 'Toque para alterar';

  @override
  String get onboardingPlan => 'Seu plano';

  @override
  String stepOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get welcomeTitle => 'Pare de fumar,\num dia de cada vez.';

  @override
  String get welcomeDescription =>
      'Vamos criar um plano que se adapta aos seus hábitos, refeições e desejos.';

  @override
  String get welcomeDuration => 'Leva menos de 3 minutos.';

  @override
  String get welcomeCta => 'Criar meu plano';

  @override
  String get welcomeSupport => 'Sem julgamentos. No seu ritmo.';

  @override
  String get loadingProgress => 'Preparando seu progresso';

  @override
  String get loadingDescription =>
      'Estamos verificando seu plano e seus registros.';

  @override
  String get profileTitle => 'Vamos criar seu perfil';

  @override
  String get profileDescription =>
      'Usaremos essas informações para adaptar seu plano e calcular sua economia.';

  @override
  String get cigarettesPerDay => 'Cigarros por dia';

  @override
  String get pricePerPack => 'Preço por maço';

  @override
  String get cigarettesPerPack => 'Cigarros por maço';

  @override
  String get firstCigaretteTime => 'Primeiro cigarro';

  @override
  String get lastCigaretteTime => 'Último cigarro';

  @override
  String get smokingWindowDescription =>
      'Os cigarros planejados só são colocados entre estes horários.';

  @override
  String get smokingWindowInvalid =>
      'O último cigarro deve vir depois do primeiro, no mesmo dia.';

  @override
  String smokingWindowTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarros',
      one: '1 cigarro',
    );
    return 'Sua janela para fumar é curta demais para $_temp0';
  }

  @override
  String get enterValidValues => 'Insira valores válidos';

  @override
  String get saveProfileError => 'Não foi possível salvar o perfil.';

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
  String get mealsTitle => 'Quando você costuma comer?';

  @override
  String get mealsDescription =>
      'Indique aproximadamente o horário de cada refeição.';

  @override
  String get breakfast => 'Café da manhã';

  @override
  String get midMorning => 'Meio da manhã';

  @override
  String get lunch => 'Almoço';

  @override
  String get afternoonSnack => 'Lanche da tarde';

  @override
  String get dinner => 'Jantar';

  @override
  String questionNumber(int number) {
    return 'Pergunta $number';
  }

  @override
  String ofTotal(int total) {
    return 'de $total';
  }

  @override
  String get testCompleted => 'Teste concluído';

  @override
  String get pointsOutOfTen => 'de 10 pontos';

  @override
  String get dependencyVeryLow => 'Muito baixo';

  @override
  String get dependencyLow => 'Baixo';

  @override
  String get dependencyModerate => 'Moderado';

  @override
  String get dependencyHigh => 'Alto';

  @override
  String get dependencyVeryHigh => 'Muito alto';

  @override
  String dependencyDescription(String level) {
    return 'Seu nível de dependência de nicotina é $level.';
  }

  @override
  String get todaySummaryError => 'Não foi possível carregar o resumo de hoje.';

  @override
  String get todaySubtitle => 'Seu plano, progresso e economia em um só lugar.';

  @override
  String get todayPlanProgress => 'Progresso do plano de hoje';

  @override
  String resolvedCigarettes(int handled, int planned) {
    return '$handled de $planned cigarros resolvidos';
  }

  @override
  String get smoked => 'Fumados';

  @override
  String get skipped => 'Pulados';

  @override
  String get extras => 'Extras';

  @override
  String get pending => 'Pendentes';

  @override
  String get cumulativeSavings => 'Economia acumulada confirmada';

  @override
  String get timeSaved => 'tempo economizado';

  @override
  String get estimatedSavings => 'economia estimada';

  @override
  String savingsBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarros evitados',
      one: '1 cigarro evitado',
      zero: 'nenhum cigarro evitado ainda',
    );
    return 'Em relação à sua referência: $_temp0 em dias concluídos.';
  }

  @override
  String get moreDataToday => 'Mais sobre hoje';

  @override
  String pendingSince(String time) {
    return 'Cigarro pendente desde $time';
  }

  @override
  String nextCigaretteAt(String time) {
    return 'Próximo cigarro às $time';
  }

  @override
  String get mostFrequentTrigger => 'Gatilho mais frequente';

  @override
  String unplannedCigarettes(int count) {
    return '$count cigarros não planejados';
  }

  @override
  String get recordedTotal => 'Registrados no total';

  @override
  String get targetToday => 'Sua data-alvo é hoje';

  @override
  String daysUntilTarget(int days) {
    return '$days dias até sua meta';
  }

  @override
  String get keepProgress => 'Continue construindo seu progresso.';

  @override
  String get reviewPastDays => 'Revise dias anteriores';

  @override
  String get reviewDescription =>
      'Estes cigarros não foram registrados. Confirme-os para manter seus dados precisos.';

  @override
  String reviewCigarettes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarros',
      one: '1 cigarro',
    );
    return 'Revisar $_temp0';
  }

  @override
  String get completeHistory => 'Complete seu histórico';

  @override
  String get completeHistoryDescription =>
      'Confirme o que aconteceu com os cigarros que você não registrou. Até lá, eles não afetam sua economia nem sua adesão.';

  @override
  String get noneToReview => 'Não há mais cigarros para revisar.';

  @override
  String get markAllSmoked => 'Marcar todos como fumados';

  @override
  String get markAllSkipped => 'Marcar todos como pulados';

  @override
  String get smokedIt => 'Fumei';

  @override
  String get didNotSmoke => 'Não fumei';

  @override
  String get confirmAll => 'Confirmar todos';

  @override
  String bulkConfirm(int count, String action) {
    return 'Você vai marcar $count cigarros como $action. Isso atualizará suas métricas.';
  }

  @override
  String get reviewSaveError => 'Não foi possível salvar a revisão.';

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
    return 'Registrado às $time';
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
  String get registerCigarette => 'Registrar cigarro';

  @override
  String get registerCigaretteHeading => 'Registre o que você fumou';

  @override
  String get registerCigaretteDescription =>
      'Seus registros ajudam a ajustar o próximo plano.';

  @override
  String get whenDidYouSmoke => 'Quando você fumou?';

  @override
  String get wasPlanned => 'Estava planejado?';

  @override
  String get whichPlannedCigarette => 'Qual cigarro planejado você fumou?';

  @override
  String get onlyTodayAssociation =>
      'Você só pode vincular um cigarro planejado de hoje.';

  @override
  String get noPendingToday => 'Não há cigarros pendentes no plano de hoje.';

  @override
  String get selectPlanned => 'Selecione o cigarro planejado';

  @override
  String get selectTrigger => 'Selecione um gatilho';

  @override
  String get whatTriggeredIt => 'O que provocou?';

  @override
  String get howDidYouFeel => 'Como você se sentiu? O que aconteceu?';

  @override
  String get saveCigarette => 'Salvar cigarro';

  @override
  String get futureCigaretteError =>
      'Você não pode registrar um cigarro no futuro.';

  @override
  String get selectPlannedFirst => 'Selecione primeiro um cigarro planejado.';

  @override
  String get saveCigaretteError =>
      'Não foi possível salvar o cigarro. Tente novamente.';

  @override
  String todayAt(String time) {
    return 'Hoje, $time';
  }

  @override
  String get registerCraving => 'Registrar desejo';

  @override
  String get registerCravingDescription =>
      'Identificá-lo ajuda a preparar seu próximo plano.';

  @override
  String get whenDidYouFeelIt => 'Quando você sentiu?';

  @override
  String intensity(int value) {
    return 'Intensidade: $value/10';
  }

  @override
  String get resistedCraving => 'Você resistiu?';

  @override
  String get resistedCravingDescription =>
      'Ative se o desejo passou sem fumar.';

  @override
  String get cravingPause => 'Fazer uma pausa para o desejo';

  @override
  String get cravingPauseDescription =>
      'Dois minutos de respiração lenta para deixar a vontade passar.';

  @override
  String get cravingPauseTitle => 'Pausa para o desejo';

  @override
  String get breatheIn => 'Inspire';

  @override
  String get breatheOut => 'Expire';

  @override
  String get cravingPauseTip =>
      'O desejo sobe e desce como uma onda: a vontade costuma passar em poucos minutos. Tome um gole de água e continue respirando devagar.';

  @override
  String get endPause => 'Encerrar pausa';

  @override
  String get cravingResistedQuestion => 'Você resistiu ao desejo?';

  @override
  String get cravingResistedYes => 'Sim, resisti';

  @override
  String get cravingResistedNo => 'Não, fumei';

  @override
  String get cravingNotResistedTitle => 'Registrar o cigarro?';

  @override
  String get cravingNotResistedDescription =>
      'Um registro honesto mantém seu plano certo. Usaremos o horário e o gatilho do desejo.';

  @override
  String get recordCigaretteNow => 'Registrar cigarro';

  @override
  String get notNow => 'Agora não';

  @override
  String get saveCraving => 'Salvar desejo';

  @override
  String get futureCravingError =>
      'Você não pode registrar um desejo no futuro.';

  @override
  String get saveCravingError =>
      'Não foi possível salvar o desejo. Tente novamente.';

  @override
  String get settingsExperience => 'Configure sua experiência';

  @override
  String get yourPlan => 'Seu plano';

  @override
  String get profile => 'Perfil';

  @override
  String get profileMenuDescription => 'Consumo, preço e hábitos';

  @override
  String get goals => 'Metas';

  @override
  String get goalsDescription => 'Sua data-alvo';

  @override
  String get preferences => 'Preferências';

  @override
  String get remindersNotifications => 'Lembretes e notificações';

  @override
  String get remindersDescription => 'Escolha quando receber alertas';

  @override
  String get appearanceDescriptionShort => 'Modo claro ou escuro';

  @override
  String get supportInformation => 'Suporte e informações';

  @override
  String get security => 'Segurança';

  @override
  String get securityDescription => 'Proteção dos seus dados';

  @override
  String get helpSupport => 'Ajuda e suporte';

  @override
  String get helpDescription => 'Tire suas dúvidas';

  @override
  String get about => 'Sobre';

  @override
  String get aboutDescription => 'Informações do DropIt';

  @override
  String get profileSettingsDescription =>
      'Atualize as informações usadas pelo seu plano e pelo cálculo de economia.';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get goalsSettingsDescription =>
      'Defina a data pela qual você quer se esforçar.';

  @override
  String get noTargetDate => 'Sem data-alvo';

  @override
  String get saveGoal => 'Salvar meta';

  @override
  String get remindersSettingsDescription =>
      'Salve suas preferências. As notificações do sistema serão configuradas depois.';

  @override
  String get remindersEnabled => 'Lembretes ativados';

  @override
  String get notificationsEnabled => 'Notificações ativadas';

  @override
  String timeLabel(String time) {
    return 'Horário: $time';
  }

  @override
  String get securityText1 =>
      'Seus dados são armazenados localmente neste dispositivo.';

  @override
  String get securityText2 =>
      'O app não envia seus registros para nenhum servidor.';

  @override
  String get helpText1 => 'Registre cigarros e desejos pelo botão Adicionar.';

  @override
  String get helpText2 =>
      'Abra o plano para marcar cada cigarro como fumado ou pulado.';

  @override
  String get helpText3 => 'Use Registros para acompanhar seu progresso.';

  @override
  String get aboutText1 =>
      'O DropIt ajuda você a reduzir o tabaco passo a passo.';

  @override
  String get version => 'Versão 1.0.0';

  @override
  String get recordsLoadError => 'Não foi possível carregar seus registros.';

  @override
  String get yourRecords => 'Seus registros';

  @override
  String get recordsDescription =>
      'Compare seu plano com o que você realmente fumou.';

  @override
  String get lastSevenDays => 'Últimos 7 dias';

  @override
  String get adherence => 'Adesão';

  @override
  String get unplanned => 'Não planejados';

  @override
  String get usefulData => 'Dados úteis';

  @override
  String bestAdherence(int percent, String date) {
    return 'Melhor adesão: $percent% em $date.';
  }

  @override
  String frequentUnplannedTrigger(String trigger) {
    return 'Gatilho não planejado mais frequente: $trigger.';
  }

  @override
  String skippedInsight(int count) {
    return 'Cigarros pulados: $count. Cada um conta.';
  }

  @override
  String get addActionTitle => 'Adicionar';

  @override
  String get addCigarette => 'Cigarro';

  @override
  String get addCigaretteSubtitle => 'Registre um cigarro que você fumou';

  @override
  String get addCraving => 'Desejo';

  @override
  String get addCravingSubtitle => 'Registre um desejo';

  @override
  String get afterMeal => 'Depois de comer';

  @override
  String get stress => 'Estresse';

  @override
  String get boredom => 'Tédio';

  @override
  String get socialSituation => 'Situação social';

  @override
  String get coffee => 'Café';

  @override
  String get alcohol => 'Álcool';

  @override
  String get work => 'Trabalho';

  @override
  String get habit => 'Hábito';

  @override
  String get craving => 'Desejo';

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
  String get recoveryAllowanceTitle => 'Margem de recuperação';

  @override
  String get recoveryAllowanceDescription =>
      'Alguns cigarros para ajudar você a retomar hoje. Sua meta continua em zero.';

  @override
  String get selectDate => 'Selecione uma data';

  @override
  String get selectTime => 'Selecione uma hora';

  @override
  String get tourTodayTitle => 'Seu dia num relance';

  @override
  String get tourTodayBody =>
      'Seu próximo cigarro, o progresso de hoje e o que você economizou, tudo numa tela.';

  @override
  String get tourPlanTitle => 'Seu plano diário';

  @override
  String get tourPlanBody =>
      'Os cigarros planejados ficam dentro do seu horário de fumar, e a meta cai um pouco a cada dia. Toque em um para marcá-lo como fumado, pulá-lo ou adiá-lo, e leia o conselho dele.';

  @override
  String get tourAddTitle => 'Registre na hora';

  @override
  String get tourAddBody =>
      'Use + para registrar um cigarro ou uma vontade. Cigarros não planejados também contam: ser honesto mantém seu plano certo.';

  @override
  String get tourRecordsTitle => 'Veja seu progresso';

  @override
  String get tourRecordsBody =>
      'Acompanhe sua tendência, seus dias sem fumar e o dinheiro economizado.';

  @override
  String get tourMoreTitle => 'Deixe do seu jeito';

  @override
  String get tourMoreBody =>
      'Aqui você muda seu horário de fumar, refeições e lembretes. Também pode repetir este tour daqui.';

  @override
  String get tourSkip => 'Pular';

  @override
  String get tourStart => 'Vamos lá';

  @override
  String get takeTheTour => 'Fazer o tour';

  @override
  String get takeTheTourDescription => 'Um passeio rápido pelo app';

  @override
  String get markDaySmoked => 'Marcar este dia como fumado';

  @override
  String get markDaySkipped => 'Marcar este dia como pulado';

  @override
  String reviewDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count para revisar',
      one: '1 para revisar',
    );
    return '$_temp0';
  }

  @override
  String get taperPace => 'Ritmo de redução';

  @override
  String get taperPaceDescription =>
      'Quantos dias seguidos dentro da meta antes que sua meta diária diminua. Um dia acima da meta reinicia a contagem; dias não resolvidos a pausam.';

  @override
  String get taperPaceGentle => 'Suave';

  @override
  String get taperPaceNormal => 'Normal';

  @override
  String get taperPaceFast => 'Rápido';

  @override
  String taperPaceStepsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diminui após $count dias seguidos dentro da meta',
      one: 'Diminui após cada dia dentro da meta',
    );
    return '$_temp0';
  }

  @override
  String get widgetNextCigarette => 'Próximo cigarro';

  @override
  String widgetLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count hoje',
      one: 'Falta 1 hoje',
    );
    return '$_temp0';
  }

  @override
  String get widgetDayDone => 'Dia concluído';

  @override
  String get widgetDayDoneCaption => 'Não há mais cigarros planeados hoje';

  @override
  String get widgetZeroTarget => 'Nenhum cigarro planeado hoje';

  @override
  String get widgetZeroTargetCaption => 'A meta de hoje é zero';

  @override
  String get widgetNoPlan => 'Abre o Dropit';

  @override
  String get widgetNoPlanCaption =>
      'Configura o teu plano para ver aqui o próximo cigarro';

  @override
  String get widgetSmoked => 'Fumei';

  @override
  String get widgetCraving => 'Desejo';

  @override
  String get goal => 'Sua meta';

  @override
  String get goalDescription =>
      'Para onde vai seu objetivo diário. Ele nunca desce abaixo da sua meta, e mudá-la nunca aumenta um objetivo.';

  @override
  String get goalQuit => 'Parar';

  @override
  String get goalQuitDescription => 'Diminuir até zero cigarros por dia';

  @override
  String get goalReduce => 'Reduzir';

  @override
  String get goalReduceDescription =>
      'Diminuir até o número que você escolher e se manter nele';

  @override
  String goalReduceTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reduzir para $count por dia',
      one: 'Reduzir para 1 por dia',
    );
    return '$_temp0';
  }

  @override
  String get goalFewer => 'Menos';

  @override
  String get goalMore => 'Mais';

  @override
  String get daysAtGoal => 'Dias na meta';

  @override
  String daysAtGoalCount(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias com $goal ou menos por dia',
      one: '1 dia com $goal ou menos por dia',
    );
    return '$_temp0';
  }

  @override
  String get daysAtGoalDescription =>
      'Dias totalmente resolvidos em que você não fumou mais do que sua meta.';

  @override
  String get planRestart => 'Reiniciar plano';

  @override
  String get planRestartSuggestionTitle =>
      'Voltou a fumar quase todos os dias?';

  @override
  String get planRestartSuggestion =>
      'Fumou em vários dos últimos 7 dias. Uma nova redução baseada no que fuma de verdade pode ser mais fácil de seguir.';

  @override
  String planRestartTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarros',
      one: '1 cigarro',
      zero: 'zero cigarros',
    );
    return 'O seu plano recomeça amanhã com $_temp0 por dia.';
  }

  @override
  String planRestartDialogDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarros',
      one: '1 cigarro',
      zero: 'zero cigarros',
    );
    return 'A partir de amanhã o seu objetivo será de $_temp0 por dia, a sua média dos últimos 7 dias. O plano de hoje, o seu histórico e a sua meta não mudam.';
  }
}
