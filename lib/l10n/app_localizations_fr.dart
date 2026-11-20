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
  String get home => 'Accueil';

  @override
  String get plan => 'Plan';

  @override
  String get add => 'Ajouter';

  @override
  String get records => 'Historique';

  @override
  String get more => 'Plus';

  @override
  String get cancel => 'Annuler';

  @override
  String get regeneratePlan => 'Régénérer le plan';

  @override
  String get regeneratePlanDescription =>
      'Seules les cigarettes en attente seront remplacées. Les cigarettes enregistrées et ignorées resteront inchangées.';

  @override
  String get confirm => 'Confirmer';

  @override
  String get save => 'Enregistrer';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get previous => 'Précédent';

  @override
  String get next => 'Suivant';

  @override
  String get finish => 'Terminer';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get notes => 'Notes';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get tapToChange => 'Touchez pour modifier';

  @override
  String get onboardingPlan => 'Votre plan';

  @override
  String stepOf(int current, int total) {
    return '$current sur $total';
  }

  @override
  String get welcomeTitle => 'Arrêtez de fumer,\nun jour à la fois.';

  @override
  String get welcomeDescription =>
      'Nous allons créer un plan qui s’adapte à vos habitudes, vos repas et vos envies.';

  @override
  String get welcomeDuration => 'Cela prend moins de 3 minutes.';

  @override
  String get welcomeCta => 'Créer mon plan';

  @override
  String get welcomeSupport => 'Sans jugement. À votre rythme.';

  @override
  String get loadingProgress => 'Préparation de votre progression';

  @override
  String get loadingDescription =>
      'Nous vérifions votre plan et votre historique.';

  @override
  String get profileTitle => 'Créons votre profil';

  @override
  String get profileDescription =>
      'Nous utiliserons ces informations pour adapter votre plan et calculer vos économies.';

  @override
  String get cigarettesPerDay => 'Cigarettes par jour';

  @override
  String get pricePerPack => 'Prix du paquet';

  @override
  String get cigarettesPerPack => 'Cigarettes par paquet';

  @override
  String get firstCigaretteTime => 'Première cigarette';

  @override
  String get lastCigaretteTime => 'Dernière cigarette';

  @override
  String get smokingWindowDescription =>
      'Les cigarettes prévues sont placées uniquement entre ces heures.';

  @override
  String get smokingWindowInvalid =>
      'La dernière cigarette doit venir après la première, le même jour.';

  @override
  String smokingWindowTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
    );
    return 'Votre plage pour fumer est trop courte pour $_temp0';
  }

  @override
  String get enterValidValues => 'Saisissez des valeurs valides';

  @override
  String get saveProfileError => 'Impossible d’enregistrer le profil.';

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
  String get mealsTitle => 'Quand mangez-vous habituellement ?';

  @override
  String get mealsDescription =>
      'Indiquez à quelle heure environ vous prenez chaque repas.';

  @override
  String get breakfast => 'Petit-déjeuner';

  @override
  String get midMorning => 'Milieu de matinée';

  @override
  String get lunch => 'Déjeuner';

  @override
  String get afternoonSnack => 'Goûter';

  @override
  String get dinner => 'Dîner';

  @override
  String questionNumber(int number) {
    return 'Question $number';
  }

  @override
  String ofTotal(int total) {
    return 'sur $total';
  }

  @override
  String get testCompleted => 'Test terminé';

  @override
  String get pointsOutOfTen => 'points sur 10';

  @override
  String get dependencyVeryLow => 'Très faible';

  @override
  String get dependencyLow => 'Faible';

  @override
  String get dependencyModerate => 'Modérée';

  @override
  String get dependencyHigh => 'Forte';

  @override
  String get dependencyVeryHigh => 'Très forte';

  @override
  String dependencyDescription(String level) {
    return 'Votre niveau de dépendance à la nicotine est $level.';
  }

  @override
  String get todaySummaryError => 'Impossible de charger le résumé du jour.';

  @override
  String get todaySubtitle =>
      'Votre plan, votre progression et vos économies au même endroit.';

  @override
  String get todayPlanProgress => 'Progression du plan du jour';

  @override
  String resolvedCigarettes(int handled, int planned) {
    return '$handled cigarettes traitées sur $planned';
  }

  @override
  String get smoked => 'Fumées';

  @override
  String get skipped => 'Passées';

  @override
  String get extras => 'En plus';

  @override
  String get pending => 'En attente';

  @override
  String get cumulativeSavings => 'Économies cumulées confirmées';

  @override
  String get timeSaved => 'temps gagné';

  @override
  String get estimatedSavings => 'économies estimées';

  @override
  String savingsBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes évitées',
      one: '1 cigarette évitée',
      zero: 'aucune cigarette évitée pour l’instant',
    );
    return 'Par rapport à votre référence : $_temp0 sur les jours terminés.';
  }

  @override
  String get moreDataToday => 'Plus pour aujourd’hui';

  @override
  String pendingSince(String time) {
    return 'Cigarette en attente depuis $time';
  }

  @override
  String nextCigaretteAt(String time) {
    return 'Prochaine cigarette à $time';
  }

  @override
  String get mostFrequentTrigger => 'Déclencheur le plus fréquent';

  @override
  String unplannedCigarettes(int count) {
    return '$count cigarettes non prévues';
  }

  @override
  String get recordedTotal => 'Enregistrées au total';

  @override
  String get targetToday => 'Votre date cible est aujourd’hui';

  @override
  String daysUntilTarget(int days) {
    return '$days jours avant votre objectif';
  }

  @override
  String get keepProgress => 'Continuez à construire votre progression.';

  @override
  String get reviewPastDays => 'Vérifiez les jours précédents';

  @override
  String get reviewDescription =>
      'Ces cigarettes n’ont pas été enregistrées. Confirmez-les pour garder des données exactes.';

  @override
  String reviewCigarettes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
    );
    return 'Vérifier $_temp0';
  }

  @override
  String get completeHistory => 'Complétez votre historique';

  @override
  String get completeHistoryDescription =>
      'Confirmez ce qui s’est passé pour les cigarettes non enregistrées. D’ici là, elles n’affectent ni vos économies ni votre adhésion.';

  @override
  String get noneToReview => 'Il n’y a plus de cigarettes à vérifier.';

  @override
  String get markAllSmoked => 'Tout marquer comme fumé';

  @override
  String get markAllSkipped => 'Tout marquer comme passé';

  @override
  String get smokedIt => 'Je l’ai fumée';

  @override
  String get didNotSmoke => 'Je ne l’ai pas fumée';

  @override
  String get confirmAll => 'Tout confirmer';

  @override
  String bulkConfirm(int count, String action) {
    return 'Vous allez marquer $count cigarettes comme $action. Vos statistiques seront mises à jour.';
  }

  @override
  String get reviewSaveError => 'Impossible d’enregistrer la vérification.';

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
    return 'Enregistrée à $time';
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
  String get registerCigarette => 'Noter une cigarette';

  @override
  String get registerCigaretteHeading => 'Notez ce que vous avez fumé';

  @override
  String get registerCigaretteDescription =>
      'Votre historique aide à ajuster le prochain plan.';

  @override
  String get whenDidYouSmoke => 'Quand avez-vous fumé ?';

  @override
  String get wasPlanned => 'Était-elle prévue ?';

  @override
  String get whichPlannedCigarette =>
      'Quelle cigarette prévue avez-vous fumée ?';

  @override
  String get onlyTodayAssociation =>
      'Vous ne pouvez associer qu’une cigarette prévue aujourd’hui.';

  @override
  String get noPendingToday =>
      'Aucune cigarette en attente dans le plan du jour.';

  @override
  String get selectPlanned => 'Sélectionnez la cigarette prévue';

  @override
  String get selectTrigger => 'Sélectionnez un déclencheur';

  @override
  String get whatTriggeredIt => 'Qu’est-ce qui l’a déclenchée ?';

  @override
  String get howDidYouFeel =>
      'Comment vous sentiez-vous ? Que s’est-il passé ?';

  @override
  String get saveCigarette => 'Enregistrer la cigarette';

  @override
  String get futureCigaretteError =>
      'Vous ne pouvez pas noter une cigarette dans le futur.';

  @override
  String get selectPlannedFirst => 'Sélectionnez d’abord une cigarette prévue.';

  @override
  String get saveCigaretteError =>
      'Impossible d’enregistrer la cigarette. Réessayez.';

  @override
  String todayAt(String time) {
    return 'Aujourd’hui, $time';
  }

  @override
  String get registerCraving => 'Noter une envie';

  @override
  String get registerCravingDescription =>
      'L’identifier aide à préparer votre prochain plan.';

  @override
  String get whenDidYouFeelIt => 'Quand l’avez-vous ressentie ?';

  @override
  String intensity(int value) {
    return 'Intensité : $value/10';
  }

  @override
  String get resistedCraving => 'Avez-vous résisté ?';

  @override
  String get resistedCravingDescription =>
      'Activez cette option si l’envie est passée sans fumer.';

  @override
  String get cravingPause => 'Faire une pause envie';

  @override
  String get cravingPauseDescription =>
      'Deux minutes de respiration lente pour laisser passer l’envie.';

  @override
  String get cravingPauseTitle => 'Pause envie';

  @override
  String get breatheIn => 'Inspirez';

  @override
  String get breatheOut => 'Expirez';

  @override
  String get cravingPauseTip =>
      'Une envie monte et redescend comme une vague : elle passe souvent en quelques minutes. Buvez une gorgée d’eau et continuez à respirer lentement.';

  @override
  String get endPause => 'Terminer la pause';

  @override
  String get cravingResistedQuestion => 'Avez-vous résisté à l’envie ?';

  @override
  String get cravingResistedYes => 'Oui, j’ai résisté';

  @override
  String get cravingResistedNo => 'Non, j’ai fumé';

  @override
  String get cravingNotResistedTitle => 'Enregistrer la cigarette ?';

  @override
  String get cravingNotResistedDescription =>
      'Un suivi honnête garde votre plan juste. Nous utiliserons l’heure et le déclencheur de l’envie.';

  @override
  String get recordCigaretteNow => 'Enregistrer la cigarette';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get saveCraving => 'Enregistrer l’envie';

  @override
  String get futureCravingError =>
      'Vous ne pouvez pas noter une envie dans le futur.';

  @override
  String get saveCravingError => 'Impossible d’enregistrer l’envie. Réessayez.';

  @override
  String get settingsExperience => 'Configurez votre expérience';

  @override
  String get yourPlan => 'Votre plan';

  @override
  String get profile => 'Profil';

  @override
  String get profileMenuDescription => 'Consommation, prix et habitudes';

  @override
  String get goals => 'Objectifs';

  @override
  String get goalsDescription => 'Votre date cible';

  @override
  String get preferences => 'Préférences';

  @override
  String get remindersNotifications => 'Rappels et notifications';

  @override
  String get remindersDescription => 'Choisissez quand recevoir des alertes';

  @override
  String get appearanceDescriptionShort => 'Mode clair ou sombre';

  @override
  String get supportInformation => 'Aide et informations';

  @override
  String get security => 'Sécurité';

  @override
  String get securityDescription => 'Protection de vos données';

  @override
  String get helpSupport => 'Aide et assistance';

  @override
  String get helpDescription => 'Trouvez des réponses à vos questions';

  @override
  String get about => 'À propos';

  @override
  String get aboutDescription => 'Informations sur DropIt';

  @override
  String get profileSettingsDescription =>
      'Mettez à jour les informations utilisées par votre plan et le calcul des économies.';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get goalsSettingsDescription =>
      'Fixez la date vers laquelle vous voulez avancer.';

  @override
  String get noTargetDate => 'Aucune date cible';

  @override
  String get saveGoal => 'Enregistrer l’objectif';

  @override
  String get remindersSettingsDescription =>
      'Enregistrez vos préférences. Les notifications système seront configurées plus tard.';

  @override
  String get remindersEnabled => 'Rappels activés';

  @override
  String get notificationsEnabled => 'Notifications activées';

  @override
  String timeLabel(String time) {
    return 'Heure : $time';
  }

  @override
  String get securityText1 =>
      'Vos données sont stockées localement sur cet appareil.';

  @override
  String get securityText2 =>
      'L’application n’envoie pas votre historique à un serveur.';

  @override
  String get helpText1 => 'Notez cigarettes et envies avec le bouton Ajouter.';

  @override
  String get helpText2 =>
      'Ouvrez le plan pour marquer chaque cigarette comme fumée ou passée.';

  @override
  String get helpText3 => 'Utilisez Historique pour suivre votre progression.';

  @override
  String get aboutText1 => 'DropIt vous aide à réduire le tabac pas à pas.';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get recordsLoadError => 'Impossible de charger votre historique.';

  @override
  String get yourRecords => 'Votre historique';

  @override
  String get recordsDescription =>
      'Comparez votre plan avec ce que vous avez réellement fumé.';

  @override
  String get lastSevenDays => '7 derniers jours';

  @override
  String get adherence => 'Adhésion';

  @override
  String get unplanned => 'Non prévues';

  @override
  String get usefulData => 'Infos utiles';

  @override
  String bestAdherence(int percent, String date) {
    return 'Meilleure adhésion : $percent % le $date.';
  }

  @override
  String frequentUnplannedTrigger(String trigger) {
    return 'Déclencheur non prévu le plus fréquent : $trigger.';
  }

  @override
  String skippedInsight(int count) {
    return 'Cigarettes passées : $count. Chacune compte.';
  }

  @override
  String get addActionTitle => 'Ajouter';

  @override
  String get addCigarette => 'Cigarette';

  @override
  String get addCigaretteSubtitle => 'Notez une cigarette fumée';

  @override
  String get addCraving => 'Envie';

  @override
  String get addCravingSubtitle => 'Notez une envie';

  @override
  String get afterMeal => 'Après un repas';

  @override
  String get stress => 'Stress';

  @override
  String get boredom => 'Ennui';

  @override
  String get socialSituation => 'Situation sociale';

  @override
  String get coffee => 'Café';

  @override
  String get alcohol => 'Alcool';

  @override
  String get work => 'Travail';

  @override
  String get habit => 'Habitude';

  @override
  String get craving => 'Envie';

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
  String get recoveryAllowanceTitle => 'Marge de reprise';

  @override
  String get recoveryAllowanceDescription =>
      'Quelques cigarettes pour vous aider à reprendre pied aujourd’hui. Votre objectif reste à zéro.';

  @override
  String get selectDate => 'Sélectionnez une date';

  @override
  String get selectTime => 'Sélectionnez une heure';

  @override
  String get tourTodayTitle => 'Votre journée en un coup d’œil';

  @override
  String get tourTodayBody =>
      'Votre prochaine cigarette, la progression du jour et vos économies, sur un seul écran.';

  @override
  String get tourPlanTitle => 'Votre plan du jour';

  @override
  String get tourPlanBody =>
      'Les cigarettes prévues se placent dans votre plage horaire, et l’objectif baisse un peu chaque jour. Touchez-en une pour la marquer fumée, la sauter ou la retarder, et lisez son conseil.';

  @override
  String get tourAddTitle => 'Enregistrez sur le moment';

  @override
  String get tourAddBody =>
      'Utilisez + pour enregistrer une cigarette ou une envie. Les cigarettes non prévues comptent aussi : être honnête garde votre plan juste.';

  @override
  String get tourRecordsTitle => 'Suivez vos progrès';

  @override
  String get tourRecordsBody =>
      'Suivez votre tendance, vos jours sans tabac et l’argent économisé.';

  @override
  String get tourMoreTitle => 'Personnalisez';

  @override
  String get tourMoreBody =>
      'Modifiez ici votre plage horaire, vos repas et vos rappels. Vous pouvez aussi relancer cette visite d’ici.';

  @override
  String get tourSkip => 'Passer';

  @override
  String get tourStart => 'C’est parti';

  @override
  String get takeTheTour => 'Faire la visite';

  @override
  String get takeTheTourDescription => 'Un tour rapide de l’application';

  @override
  String get markDaySmoked => 'Marquer ce jour comme fumé';

  @override
  String get markDaySkipped => 'Marquer ce jour comme sauté';

  @override
  String reviewDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count à vérifier',
      one: '1 à vérifier',
    );
    return '$_temp0';
  }

  @override
  String get taperPace => 'Rythme de réduction';

  @override
  String get taperPaceDescription =>
      'Combien de jours d’affilée dans l’objectif avant que votre objectif quotidien baisse. Un jour au-dessus relance le compte ; les jours non traités le mettent en pause.';

  @override
  String get taperPaceGentle => 'Doux';

  @override
  String get taperPaceNormal => 'Normal';

  @override
  String get taperPaceFast => 'Rapide';

  @override
  String taperPaceStepsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Baisse après $count jours d’affilée dans l’objectif',
      one: 'Baisse après chaque jour dans l’objectif',
    );
    return '$_temp0';
  }

  @override
  String get widgetNextCigarette => 'Prochaine cigarette';

  @override
  String widgetLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count aujourd\'hui',
      one: 'Encore 1 aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get widgetDayDone => 'Journée terminée';

  @override
  String get widgetDayDoneCaption => 'Plus de cigarettes prévues aujourd\'hui';

  @override
  String get widgetZeroTarget => 'Aucune cigarette prévue aujourd\'hui';

  @override
  String get widgetZeroTargetCaption => 'L\'objectif du jour est zéro';

  @override
  String get widgetNoPlan => 'Ouvrez Dropit';

  @override
  String get widgetNoPlanCaption =>
      'Configurez votre plan pour voir ici votre prochaine cigarette';

  @override
  String get widgetSmoked => 'Fumée';

  @override
  String get widgetCraving => 'Envie';

  @override
  String get goal => 'Ton objectif';

  @override
  String get goalDescription =>
      'Là où va ton objectif quotidien. Il ne descend jamais sous ton objectif, et le changer n’augmente jamais un objectif.';

  @override
  String get goalQuit => 'Arrêter';

  @override
  String get goalQuitDescription => 'Descendre jusqu’à zéro cigarette par jour';

  @override
  String get goalReduce => 'Réduire';

  @override
  String get goalReduceDescription =>
      'Descendre jusqu’au nombre de ton choix, puis s’y tenir';

  @override
  String goalReduceTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réduire à $count par jour',
      one: 'Réduire à 1 par jour',
    );
    return '$_temp0';
  }

  @override
  String get goalFewer => 'Moins';

  @override
  String get goalMore => 'Plus';

  @override
  String get daysAtGoal => 'Jours dans l’objectif';

  @override
  String daysAtGoalCount(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours à $goal par jour ou moins',
      one: '1 jour à $goal par jour ou moins',
    );
    return '$_temp0';
  }

  @override
  String get daysAtGoalDescription =>
      'Jours entièrement traités où tu n’as pas fumé plus que ton objectif.';

  @override
  String get planRestart => 'Relancer le plan';

  @override
  String get planRestartSuggestionTitle =>
      'Vous refumez presque tous les jours ?';

  @override
  String get planRestartSuggestion =>
      'Vous avez fumé plusieurs des 7 derniers jours. Une nouvelle réduction basée sur ce que vous fumez vraiment peut être plus facile à suivre.';

  @override
  String planRestartTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
      zero: 'zéro cigarette',
    );
    return 'Votre plan redémarre demain à $_temp0 par jour.';
  }

  @override
  String planRestartDialogDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
      zero: 'zéro cigarette',
    );
    return 'À partir de demain, votre objectif sera de $_temp0 par jour, votre moyenne des 7 derniers jours. Le plan d\'aujourd\'hui, votre historique et votre objectif ne changent pas.';
  }
}
