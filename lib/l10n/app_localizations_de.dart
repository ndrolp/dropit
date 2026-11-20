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
  String get home => 'Start';

  @override
  String get plan => 'Plan';

  @override
  String get add => 'Hinzufügen';

  @override
  String get records => 'Verlauf';

  @override
  String get more => 'Mehr';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get regeneratePlan => 'Plan neu erstellen';

  @override
  String get regeneratePlanDescription =>
      'Nur ausstehende Zigaretten werden ersetzt. Erfasste und übersprungene Zigaretten bleiben unverändert.';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get save => 'Speichern';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get previous => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get finish => 'Fertig';

  @override
  String get today => 'Heute';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get notes => 'Notizen';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get tapToChange => 'Zum Ändern tippen';

  @override
  String get onboardingPlan => 'Dein Plan';

  @override
  String stepOf(int current, int total) {
    return '$current von $total';
  }

  @override
  String get welcomeTitle => 'Rauchfrei werden,\nTag für Tag.';

  @override
  String get welcomeDescription =>
      'Wir erstellen einen Plan, der sich an deine Gewohnheiten, Mahlzeiten und dein Verlangen anpasst.';

  @override
  String get welcomeDuration => 'Das dauert weniger als 3 Minuten.';

  @override
  String get welcomeCta => 'Meinen Plan erstellen';

  @override
  String get welcomeSupport => 'Ohne Urteil. In deinem Tempo.';

  @override
  String get loadingProgress => 'Dein Fortschritt wird vorbereitet';

  @override
  String get loadingDescription => 'Wir prüfen deinen Plan und deinen Verlauf.';

  @override
  String get profileTitle => 'Wir erstellen dein Profil';

  @override
  String get profileDescription =>
      'Wir nutzen diese Angaben, um deinen Plan anzupassen und deine Ersparnis zu berechnen.';

  @override
  String get cigarettesPerDay => 'Zigaretten pro Tag';

  @override
  String get pricePerPack => 'Preis pro Packung';

  @override
  String get cigarettesPerPack => 'Zigaretten pro Packung';

  @override
  String get firstCigaretteTime => 'Erste Zigarette';

  @override
  String get lastCigaretteTime => 'Letzte Zigarette';

  @override
  String get smokingWindowDescription =>
      'Geplante Zigaretten werden nur zwischen diesen Uhrzeiten eingeplant.';

  @override
  String get smokingWindowInvalid =>
      'Die letzte Zigarette muss am selben Tag nach der ersten kommen.';

  @override
  String smokingWindowTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zigaretten',
      one: '1 Zigarette',
    );
    return 'Dein Raucherfenster ist zu kurz für $_temp0';
  }

  @override
  String get enterValidValues => 'Gib gültige Werte ein';

  @override
  String get saveProfileError => 'Das Profil konnte nicht gespeichert werden.';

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
  String get mealsTitle => 'Wann isst du normalerweise?';

  @override
  String get mealsDescription =>
      'Gib ungefähr an, um wie viel Uhr du jede Mahlzeit isst.';

  @override
  String get breakfast => 'Frühstück';

  @override
  String get midMorning => 'Vormittag';

  @override
  String get lunch => 'Mittagessen';

  @override
  String get afternoonSnack => 'Nachmittagssnack';

  @override
  String get dinner => 'Abendessen';

  @override
  String questionNumber(int number) {
    return 'Frage $number';
  }

  @override
  String ofTotal(int total) {
    return 'von $total';
  }

  @override
  String get testCompleted => 'Test abgeschlossen';

  @override
  String get pointsOutOfTen => 'von 10 Punkten';

  @override
  String get dependencyVeryLow => 'Sehr gering';

  @override
  String get dependencyLow => 'Gering';

  @override
  String get dependencyModerate => 'Mittel';

  @override
  String get dependencyHigh => 'Hoch';

  @override
  String get dependencyVeryHigh => 'Sehr hoch';

  @override
  String dependencyDescription(String level) {
    return 'Deine Nikotinabhängigkeit ist $level.';
  }

  @override
  String get todaySummaryError =>
      'Die heutige Übersicht konnte nicht geladen werden.';

  @override
  String get todaySubtitle =>
      'Dein Plan, Fortschritt und deine Ersparnis an einem Ort.';

  @override
  String get todayPlanProgress => 'Fortschritt des heutigen Plans';

  @override
  String resolvedCigarettes(int handled, int planned) {
    return '$handled von $planned Zigaretten erledigt';
  }

  @override
  String get smoked => 'Geraucht';

  @override
  String get skipped => 'Ausgelassen';

  @override
  String get extras => 'Zusätzlich';

  @override
  String get pending => 'Offen';

  @override
  String get cumulativeSavings => 'Bestätigte Gesamtersparnis';

  @override
  String get timeSaved => 'gewonnene Zeit';

  @override
  String get estimatedSavings => 'geschätzte Ersparnis';

  @override
  String savingsBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zigaretten vermieden',
      one: '1 Zigarette vermieden',
      zero: 'noch keine Zigarette vermieden',
    );
    return 'Im Vergleich zu deinem Ausgangswert: $_temp0 an abgeschlossenen Tagen.';
  }

  @override
  String get moreDataToday => 'Mehr zu heute';

  @override
  String pendingSince(String time) {
    return 'Zigarette offen seit $time';
  }

  @override
  String nextCigaretteAt(String time) {
    return 'Nächste Zigarette um $time';
  }

  @override
  String get mostFrequentTrigger => 'Häufigster Auslöser';

  @override
  String unplannedCigarettes(int count) {
    return '$count ungeplante Zigaretten';
  }

  @override
  String get recordedTotal => 'Insgesamt erfasst';

  @override
  String get targetToday => 'Dein Zieldatum ist heute';

  @override
  String daysUntilTarget(int days) {
    return 'Noch $days Tage bis zu deinem Ziel';
  }

  @override
  String get keepProgress => 'Bau deinen Fortschritt weiter aus.';

  @override
  String get reviewPastDays => 'Vorherige Tage prüfen';

  @override
  String get reviewDescription =>
      'Diese Zigaretten wurden nicht erfasst. Bestätige sie, damit deine Daten stimmen.';

  @override
  String reviewCigarettes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zigaretten',
      one: '1 Zigarette',
    );
    return '$_temp0 prüfen';
  }

  @override
  String get completeHistory => 'Vervollständige deinen Verlauf';

  @override
  String get completeHistoryDescription =>
      'Bestätige, was mit den nicht erfassten Zigaretten passiert ist. Bis dahin zählen sie weder zu deiner Ersparnis noch zu deiner Planeinhaltung.';

  @override
  String get noneToReview => 'Es gibt keine Zigaretten mehr zu prüfen.';

  @override
  String get markAllSmoked => 'Alle als geraucht markieren';

  @override
  String get markAllSkipped => 'Alle als ausgelassen markieren';

  @override
  String get smokedIt => 'Geraucht';

  @override
  String get didNotSmoke => 'Nicht geraucht';

  @override
  String get confirmAll => 'Alle bestätigen';

  @override
  String bulkConfirm(int count, String action) {
    return 'Du markierst $count Zigaretten als $action. Deine Statistiken werden aktualisiert.';
  }

  @override
  String get reviewSaveError => 'Die Prüfung konnte nicht gespeichert werden.';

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
    return 'Erfasst um $time';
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
  String get registerCigarette => 'Zigarette erfassen';

  @override
  String get registerCigaretteHeading => 'Erfasse, was du geraucht hast';

  @override
  String get registerCigaretteDescription =>
      'Dein Verlauf hilft, den nächsten Plan anzupassen.';

  @override
  String get whenDidYouSmoke => 'Wann hast du geraucht?';

  @override
  String get wasPlanned => 'War sie geplant?';

  @override
  String get whichPlannedCigarette =>
      'Welche geplante Zigarette hast du geraucht?';

  @override
  String get onlyTodayAssociation =>
      'Du kannst nur eine geplante Zigarette von heute verknüpfen.';

  @override
  String get noPendingToday =>
      'Im heutigen Plan gibt es keine offenen Zigaretten.';

  @override
  String get selectPlanned => 'Wähle die geplante Zigarette';

  @override
  String get selectTrigger => 'Wähle einen Auslöser';

  @override
  String get whatTriggeredIt => 'Was hat es ausgelöst?';

  @override
  String get howDidYouFeel => 'Wie hast du dich gefühlt? Was ist passiert?';

  @override
  String get saveCigarette => 'Zigarette speichern';

  @override
  String get futureCigaretteError =>
      'Du kannst keine Zigarette in der Zukunft erfassen.';

  @override
  String get selectPlannedFirst => 'Wähle zuerst eine geplante Zigarette.';

  @override
  String get saveCigaretteError =>
      'Die Zigarette konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String todayAt(String time) {
    return 'Heute, $time';
  }

  @override
  String get registerCraving => 'Verlangen erfassen';

  @override
  String get registerCravingDescription =>
      'Es zu erkennen hilft, deinen nächsten Plan vorzubereiten.';

  @override
  String get whenDidYouFeelIt => 'Wann hast du es gespürt?';

  @override
  String intensity(int value) {
    return 'Intensität: $value/10';
  }

  @override
  String get resistedCraving => 'Hast du widerstanden?';

  @override
  String get resistedCravingDescription =>
      'Aktiviere dies, wenn das Verlangen ohne Rauchen vorbeiging.';

  @override
  String get cravingPause => 'Verlangenspause einlegen';

  @override
  String get cravingPauseDescription =>
      'Zwei Minuten langsames Atmen, damit das Verlangen vorbeizieht.';

  @override
  String get cravingPauseTitle => 'Verlangenspause';

  @override
  String get breatheIn => 'Einatmen';

  @override
  String get breatheOut => 'Ausatmen';

  @override
  String get cravingPauseTip =>
      'Verlangen steigt und fällt wie eine Welle: Meist lässt es nach wenigen Minuten nach. Trink einen Schluck Wasser und atme weiter langsam.';

  @override
  String get endPause => 'Pause beenden';

  @override
  String get cravingResistedQuestion => 'Hast du dem Verlangen widerstanden?';

  @override
  String get cravingResistedYes => 'Ja, widerstanden';

  @override
  String get cravingResistedNo => 'Nein, ich habe geraucht';

  @override
  String get cravingNotResistedTitle => 'Zigarette erfassen?';

  @override
  String get cravingNotResistedDescription =>
      'Ehrliche Einträge halten deinen Plan richtig. Wir übernehmen Zeit und Auslöser des Verlangens.';

  @override
  String get recordCigaretteNow => 'Zigarette erfassen';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get saveCraving => 'Verlangen speichern';

  @override
  String get futureCravingError =>
      'Du kannst kein Verlangen in der Zukunft erfassen.';

  @override
  String get saveCravingError =>
      'Das Verlangen konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get settingsExperience => 'Richte dein Erlebnis ein';

  @override
  String get yourPlan => 'Dein Plan';

  @override
  String get profile => 'Profil';

  @override
  String get profileMenuDescription => 'Konsum, Preis und Gewohnheiten';

  @override
  String get goals => 'Ziele';

  @override
  String get goalsDescription => 'Dein Zieldatum';

  @override
  String get preferences => 'Einstellungen';

  @override
  String get remindersNotifications => 'Erinnerungen und Benachrichtigungen';

  @override
  String get remindersDescription => 'Wähle, wann du Hinweise erhältst';

  @override
  String get appearanceDescriptionShort => 'Heller oder dunkler Modus';

  @override
  String get supportInformation => 'Hilfe und Informationen';

  @override
  String get security => 'Sicherheit';

  @override
  String get securityDescription => 'Schutz deiner Daten';

  @override
  String get helpSupport => 'Hilfe und Support';

  @override
  String get helpDescription => 'Antworten auf deine Fragen';

  @override
  String get about => 'Über';

  @override
  String get aboutDescription => 'Informationen zu DropIt';

  @override
  String get profileSettingsDescription =>
      'Aktualisiere die Angaben, die dein Plan und die Ersparnisberechnung nutzen.';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get goalsSettingsDescription =>
      'Lege das Datum fest, auf das du hinarbeiten möchtest.';

  @override
  String get noTargetDate => 'Kein Zieldatum';

  @override
  String get saveGoal => 'Ziel speichern';

  @override
  String get remindersSettingsDescription =>
      'Speichere deine Einstellungen. Systembenachrichtigungen werden später eingerichtet.';

  @override
  String get remindersEnabled => 'Erinnerungen aktiviert';

  @override
  String get notificationsEnabled => 'Benachrichtigungen aktiviert';

  @override
  String timeLabel(String time) {
    return 'Uhrzeit: $time';
  }

  @override
  String get securityText1 =>
      'Deine Daten werden lokal auf diesem Gerät gespeichert.';

  @override
  String get securityText2 => 'Die App sendet deinen Verlauf an keinen Server.';

  @override
  String get helpText1 =>
      'Erfasse Zigaretten und Verlangen über die Schaltfläche Hinzufügen.';

  @override
  String get helpText2 =>
      'Öffne den Plan, um jede Zigarette als geraucht oder ausgelassen zu markieren.';

  @override
  String get helpText3 =>
      'Nutze den Verlauf, um deinen Fortschritt zu verfolgen.';

  @override
  String get aboutText1 =>
      'DropIt hilft dir, den Tabakkonsum Schritt für Schritt zu reduzieren.';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get recordsLoadError => 'Dein Verlauf konnte nicht geladen werden.';

  @override
  String get yourRecords => 'Dein Verlauf';

  @override
  String get recordsDescription =>
      'Vergleiche deinen Plan mit dem, was du tatsächlich geraucht hast.';

  @override
  String get lastSevenDays => 'Letzte 7 Tage';

  @override
  String get adherence => 'Planeinhaltung';

  @override
  String get unplanned => 'Ungeplant';

  @override
  String get usefulData => 'Nützliche Hinweise';

  @override
  String bestAdherence(int percent, String date) {
    return 'Beste Planeinhaltung: $percent % am $date.';
  }

  @override
  String frequentUnplannedTrigger(String trigger) {
    return 'Häufigster ungeplanter Auslöser: $trigger.';
  }

  @override
  String skippedInsight(int count) {
    return 'Ausgelassene Zigaretten: $count. Jede zählt.';
  }

  @override
  String get addActionTitle => 'Hinzufügen';

  @override
  String get addCigarette => 'Zigarette';

  @override
  String get addCigaretteSubtitle => 'Erfasse eine gerauchte Zigarette';

  @override
  String get addCraving => 'Verlangen';

  @override
  String get addCravingSubtitle => 'Erfasse ein Verlangen';

  @override
  String get afterMeal => 'Nach dem Essen';

  @override
  String get stress => 'Stress';

  @override
  String get boredom => 'Langeweile';

  @override
  String get socialSituation => 'Soziale Situation';

  @override
  String get coffee => 'Kaffee';

  @override
  String get alcohol => 'Alkohol';

  @override
  String get work => 'Arbeit';

  @override
  String get habit => 'Gewohnheit';

  @override
  String get craving => 'Verlangen';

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
  String get recoveryAllowanceTitle => 'Erholungskontingent';

  @override
  String get recoveryAllowanceDescription =>
      'Ein paar Zigaretten, um heute wieder Tritt zu fassen. Dein Ziel bleibt bei null.';

  @override
  String get selectDate => 'Datum auswählen';

  @override
  String get selectTime => 'Uhrzeit auswählen';

  @override
  String get tourTodayTitle => 'Dein Tag auf einen Blick';

  @override
  String get tourTodayBody =>
      'Deine nächste Zigarette, der heutige Fortschritt und deine Ersparnis auf einem Bildschirm.';

  @override
  String get tourPlanTitle => 'Dein Tagesplan';

  @override
  String get tourPlanBody =>
      'Geplante Zigaretten liegen in deinem Rauchfenster, und das Ziel sinkt jeden Tag ein wenig. Tippe auf eine, um sie als geraucht zu markieren, auszulassen oder zu verschieben, und lies ihren Tipp.';

  @override
  String get tourAddTitle => 'Sofort erfassen';

  @override
  String get tourAddBody =>
      'Mit + erfasst du eine Zigarette oder ein Verlangen. Ungeplante Zigaretten zählen auch: Ehrlichkeit hält deinen Plan richtig.';

  @override
  String get tourRecordsTitle => 'Sieh deinen Fortschritt';

  @override
  String get tourRecordsBody =>
      'Verfolge deinen Trend, deine rauchfreien Tage und das gesparte Geld.';

  @override
  String get tourMoreTitle => 'Mach es zu deinem';

  @override
  String get tourMoreBody =>
      'Hier änderst du dein Rauchfenster, deine Mahlzeiten und Erinnerungen. Du kannst diese Tour auch hier wiederholen.';

  @override
  String get tourSkip => 'Überspringen';

  @override
  String get tourStart => 'Los geht’s';

  @override
  String get takeTheTour => 'Tour starten';

  @override
  String get takeTheTourDescription => 'Ein kurzer Rundgang durch die App';

  @override
  String get markDaySmoked => 'Diesen Tag als geraucht markieren';

  @override
  String get markDaySkipped => 'Diesen Tag als ausgelassen markieren';

  @override
  String reviewDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zu prüfen',
      one: '1 zu prüfen',
    );
    return '$_temp0';
  }

  @override
  String get taperPace => 'Reduktionstempo';

  @override
  String get taperPaceDescription =>
      'Wie viele Tage in Folge im Ziel nötig sind, bevor dein Tagesziel sinkt. Ein Tag über dem Ziel startet die Zählung neu; nicht erledigte Tage pausieren sie.';

  @override
  String get taperPaceGentle => 'Sanft';

  @override
  String get taperPaceNormal => 'Normal';

  @override
  String get taperPaceFast => 'Schnell';

  @override
  String taperPaceStepsAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sinkt nach $count Tagen in Folge im Ziel',
      one: 'Sinkt nach jedem Tag im Ziel',
    );
    return '$_temp0';
  }

  @override
  String get widgetNextCigarette => 'Nächste Zigarette';

  @override
  String widgetLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count heute',
      one: 'Noch 1 heute',
    );
    return '$_temp0';
  }

  @override
  String get widgetDayDone => 'Tag geschafft';

  @override
  String get widgetDayDoneCaption => 'Heute sind keine Zigaretten mehr geplant';

  @override
  String get widgetZeroTarget => 'Heute sind keine Zigaretten geplant';

  @override
  String get widgetZeroTargetCaption => 'Dein Tagesziel ist null';

  @override
  String get widgetNoPlan => 'Dropit öffnen';

  @override
  String get widgetNoPlanCaption =>
      'Richte deinen Plan ein, um hier deine nächste Zigarette zu sehen';

  @override
  String get widgetSmoked => 'Geraucht';

  @override
  String get widgetCraving => 'Verlangen';

  @override
  String get goal => 'Dein Ziel';

  @override
  String get goalDescription =>
      'Wohin dein Tagesziel führt. Es sinkt nie unter dein Ziel, und eine Änderung erhöht nie ein Tagesziel.';

  @override
  String get goalQuit => 'Aufhören';

  @override
  String get goalQuitDescription => 'Bis auf null Zigaretten am Tag reduzieren';

  @override
  String get goalReduce => 'Reduzieren';

  @override
  String get goalReduceDescription =>
      'Bis auf eine selbst gewählte Zahl reduzieren und dort bleiben';

  @override
  String goalReduceTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf $count am Tag reduzieren',
      one: 'Auf 1 am Tag reduzieren',
    );
    return '$_temp0';
  }

  @override
  String get goalFewer => 'Weniger';

  @override
  String get goalMore => 'Mehr';

  @override
  String get daysAtGoal => 'Tage im Ziel';

  @override
  String daysAtGoalCount(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage mit höchstens $goal am Tag',
      one: '1 Tag mit höchstens $goal am Tag',
    );
    return '$_temp0';
  }

  @override
  String get daysAtGoalDescription =>
      'Vollständig erledigte Tage, an denen du nicht mehr als dein Ziel geraucht hast.';

  @override
  String get planRestart => 'Plan neu starten';

  @override
  String get planRestartSuggestionTitle => 'Rauchst du wieder fast jeden Tag?';

  @override
  String get planRestartSuggestion =>
      'Du hast an mehreren der letzten 7 Tage geraucht. Eine neue Reduktion nach dem, was du wirklich rauchst, ist vielleicht leichter durchzuhalten.';

  @override
  String planRestartTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zigaretten',
      one: '1 Zigarette',
      zero: 'null Zigaretten',
    );
    return 'Dein Plan startet morgen neu mit $_temp0 pro Tag.';
  }

  @override
  String planRestartDialogDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zigaretten',
      one: '1 Zigarette',
      zero: 'null Zigaretten',
    );
    return 'Ab morgen liegt dein Ziel bei $_temp0 pro Tag, deinem Durchschnitt der letzten 7 Tage. Der heutige Plan, dein Verlauf und dein Ziel bleiben unverändert.';
  }
}
