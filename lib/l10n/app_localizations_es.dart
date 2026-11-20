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
  String get plannedVsSmoked => 'Planificados frente a fumados';

  @override
  String get plannedVsSmokedDescription =>
      'Verde: planificados · Coral: fumados reales';

  @override
  String get currency => 'Moneda';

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
  String get home => 'Inicio';

  @override
  String get plan => 'Plan';

  @override
  String get add => 'Añadir';

  @override
  String get records => 'Registros';

  @override
  String get more => 'Más';

  @override
  String get cancel => 'Cancelar';

  @override
  String get regeneratePlan => 'Regenerar plan';

  @override
  String get regeneratePlanDescription =>
      'Solo se reemplazarán los cigarrillos pendientes. Los registrados y omitidos no cambiarán.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get save => 'Guardar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Siguiente';

  @override
  String get finish => 'Finalizar';

  @override
  String get today => 'Hoy';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get notes => 'Notas';

  @override
  String get saving => 'Guardando…';

  @override
  String get tapToChange => 'Toca para cambiar';

  @override
  String get onboardingPlan => 'Tu plan';

  @override
  String stepOf(int current, int total) {
    return '$current de $total';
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
  String get profileTitle => 'Crearemos tu perfil';

  @override
  String get profileDescription =>
      'Usaremos esta información para adaptar tu plan y calcular tu ahorro.';

  @override
  String get cigarettesPerDay => 'Cigarrillos al día';

  @override
  String get pricePerPack => 'Precio por paquete';

  @override
  String get cigarettesPerPack => 'Cigarrillos por paquete';

  @override
  String get firstCigaretteTime => 'Primer cigarrillo';

  @override
  String get lastCigaretteTime => 'Último cigarrillo';

  @override
  String get smokingWindowDescription =>
      'Los cigarrillos planificados solo se colocan entre estas horas.';

  @override
  String get smokingWindowInvalid =>
      'El último cigarrillo debe ser después del primero, el mismo día.';

  @override
  String smokingWindowTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarrillos',
      one: '1 cigarrillo',
    );
    return 'Tu ventana para fumar es demasiado corta para $_temp0';
  }

  @override
  String get enterValidValues => 'Introduce valores válidos';

  @override
  String get saveProfileError => 'No se pudo guardar el perfil.';

  @override
  String get fagerstromQuestionFirstCigarette =>
      '¿Cuánto tiempo después de despertarte fumas tu primer cigarrillo?';

  @override
  String get fagerstromWithinFiveMinutes => 'En menos de 5 minutos';

  @override
  String get fagerstromSixToThirtyMinutes => 'Entre 6 y 30 minutos';

  @override
  String get fagerstromThirtyOneToSixtyMinutes => 'Entre 31 y 60 minutos';

  @override
  String get fagerstromAfterSixtyMinutes => 'Después de 60 minutos';

  @override
  String get fagerstromQuestionForbidden =>
      '¿Te resulta difícil no fumar donde está prohibido?';

  @override
  String get fagerstromQuestionHardestToGiveUp =>
      '¿Qué cigarrillo te costaría más dejar?';

  @override
  String get fagerstromFirstInMorning => 'El primero de la mañana';

  @override
  String get fagerstromAnyOther => 'Cualquier otro';

  @override
  String get fagerstromQuestionCigarettesPerDay =>
      '¿Cuántos cigarrillos fumas al día?';

  @override
  String get fagerstromTenOrFewer => '10 o menos';

  @override
  String get fagerstromElevenToTwenty => '11–20';

  @override
  String get fagerstromTwentyOneToThirty => '21–30';

  @override
  String get fagerstromThirtyOneOrMore => '31 o más';

  @override
  String get fagerstromQuestionMorningMore =>
      '¿Fumas más durante las primeras horas después de despertarte que el resto del día?';

  @override
  String get fagerstromQuestionSmokeWhenIll =>
      '¿Fumas incluso cuando estás tan enfermo que debes guardar cama?';

  @override
  String get mealsTitle => '¿Cuándo comes normalmente?';

  @override
  String get mealsDescription =>
      'Indica aproximadamente a qué hora haces cada comida.';

  @override
  String get breakfast => 'Desayuno';

  @override
  String get midMorning => 'Media mañana';

  @override
  String get lunch => 'Almuerzo';

  @override
  String get afternoonSnack => 'Merienda';

  @override
  String get dinner => 'Cena';

  @override
  String questionNumber(int number) {
    return 'Pregunta $number';
  }

  @override
  String ofTotal(int total) {
    return 'de $total';
  }

  @override
  String get testCompleted => 'Test completado';

  @override
  String get pointsOutOfTen => 'de 10 puntos';

  @override
  String get dependencyVeryLow => 'Muy baja';

  @override
  String get dependencyLow => 'Baja';

  @override
  String get dependencyModerate => 'Moderada';

  @override
  String get dependencyHigh => 'Alta';

  @override
  String get dependencyVeryHigh => 'Muy alta';

  @override
  String dependencyDescription(String level) {
    return 'Tu nivel de dependencia de la nicotina es $level.';
  }

  @override
  String get todaySummaryError => 'No se pudo cargar el resumen de hoy.';

  @override
  String get todaySubtitle =>
      'Tu plan, tu progreso y tus ahorros en un solo lugar.';

  @override
  String get todayPlanProgress => 'Progreso del plan de hoy';

  @override
  String resolvedCigarettes(int handled, int planned) {
    return '$handled de $planned cigarrillos resueltos';
  }

  @override
  String get smoked => 'Fumados';

  @override
  String get skipped => 'Omitidos';

  @override
  String get extras => 'Extra';

  @override
  String get pending => 'Pendientes';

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
      other: '$count cigarrillos evitados',
      one: '1 cigarrillo evitado',
      zero: 'aún ningún cigarrillo evitado',
    );
    return 'Frente a tu referencia: $_temp0 en días terminados.';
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
  String get reviewPastDays => 'Revisa días anteriores';

  @override
  String get reviewDescription =>
      'Estos cigarrillos no se registraron. Confírmalos para mantener tus datos precisos.';

  @override
  String reviewCigarettes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarrillos',
      one: '1 cigarrillo',
    );
    return 'Revisar $_temp0';
  }

  @override
  String get completeHistory => 'Completa tu historial';

  @override
  String get completeHistoryDescription =>
      'Confirma qué ocurrió con los cigarrillos pendientes de días anteriores.';

  @override
  String get noneToReview => 'No hay cigarrillos para revisar.';

  @override
  String get markAllSmoked => 'Marcar todos fumados';

  @override
  String get markAllSkipped => 'Marcar todos omitidos';

  @override
  String get smokedIt => 'Lo fumé';

  @override
  String get didNotSmoke => 'No lo fumé';

  @override
  String get confirmAll => 'Confirmar todos';

  @override
  String bulkConfirm(int count, String action) {
    return 'Marcarás $count cigarrillos como $action. Esto actualizará tus métricas.';
  }

  @override
  String get reviewSaveError => 'No se pudo guardar la revisión.';

  @override
  String get cigaretteSmoked => 'Cigarrillo fumado';

  @override
  String get cigaretteSkipped => 'Cigarrillo omitido';

  @override
  String get unconfirmed => 'Sin confirmar';

  @override
  String cigaretteNumber(int number) {
    return 'Cigarrillo $number';
  }

  @override
  String get youSmokedIt => 'Lo fumaste';

  @override
  String get youDidNotSmoke => 'No lo fumaste';

  @override
  String get reviewPastCigarette => 'Revisa este cigarrillo anterior';

  @override
  String scheduledFor(String time) {
    return 'Programado para las $time';
  }

  @override
  String actualAt(String time) {
    return 'Registrado a las $time';
  }

  @override
  String get whatHappened => '¿Qué pasó con este cigarrillo?';

  @override
  String get suggestion => 'Sugerencia';

  @override
  String get smokedThisCigarette => 'Fumé este cigarrillo';

  @override
  String get choseNotToSmoke => 'Decidí no fumarlo';

  @override
  String get unplannedCigarette => 'Cigarrillo no planificado';

  @override
  String triggerLabel(String trigger) {
    return 'Desencadenante: $trigger';
  }

  @override
  String get recordedOutsidePlan => 'Registrado fuera del plan';

  @override
  String get noPlanAvailable => 'No hay un plan disponible';

  @override
  String get dayPlan => 'Plan del día';

  @override
  String get planned => 'Planificados';

  @override
  String get notSmoked => 'No fumado';

  @override
  String get completed => 'completado';

  @override
  String get registerCigarette => 'Registrar cigarrillo';

  @override
  String get registerCigaretteHeading => 'Registra lo que has fumado';

  @override
  String get registerCigaretteDescription =>
      'Tus registros ayudan a ajustar el próximo plan.';

  @override
  String get whenDidYouSmoke => '¿Cuándo fumaste?';

  @override
  String get wasPlanned => '¿Estaba planificado?';

  @override
  String get whichPlannedCigarette => '¿Qué cigarrillo planificado fumaste?';

  @override
  String get onlyTodayAssociation =>
      'Solo puedes vincular un cigarrillo planificado de hoy.';

  @override
  String get noPendingToday =>
      'No hay cigarrillos pendientes en el plan de hoy.';

  @override
  String get selectPlanned => 'Selecciona el cigarrillo planificado';

  @override
  String get selectTrigger => 'Selecciona un desencadenante';

  @override
  String get whatTriggeredIt => '¿Qué lo desencadenó?';

  @override
  String get howDidYouFeel => '¿Cómo te sentiste? ¿Qué ocurrió?';

  @override
  String get saveCigarette => 'Guardar cigarrillo';

  @override
  String get futureCigaretteError =>
      'No puedes registrar un cigarrillo en el futuro.';

  @override
  String get selectPlannedFirst =>
      'Primero selecciona un cigarrillo planificado.';

  @override
  String get saveCigaretteError =>
      'No se pudo guardar el cigarrillo. Inténtalo de nuevo.';

  @override
  String todayAt(String time) {
    return 'Hoy, $time';
  }

  @override
  String get registerCraving => 'Registrar antojo';

  @override
  String get registerCravingDescription =>
      'Identificarlo ayuda a preparar tu próximo plan.';

  @override
  String get whenDidYouFeelIt => '¿Cuándo lo sentiste?';

  @override
  String intensity(int value) {
    return 'Intensidad: $value/10';
  }

  @override
  String get resistedCraving => '¿Lo resististe?';

  @override
  String get resistedCravingDescription =>
      'Actívalo si el antojo pasó sin fumar.';

  @override
  String get cravingPause => 'Hacer una pausa para el antojo';

  @override
  String get cravingPauseDescription =>
      'Dos minutos de respiración lenta para dejar pasar las ganas.';

  @override
  String get cravingPauseTitle => 'Pausa para el antojo';

  @override
  String get breatheIn => 'Inhala';

  @override
  String get breatheOut => 'Exhala';

  @override
  String get cravingPauseTip =>
      'Un antojo sube y baja como una ola: las ganas suelen pasar en pocos minutos. Bebe un sorbo de agua y sigue respirando despacio.';

  @override
  String get endPause => 'Terminar pausa';

  @override
  String get cravingResistedQuestion => '¿Resististe el antojo?';

  @override
  String get cravingResistedYes => 'Sí, lo resistí';

  @override
  String get cravingResistedNo => 'No, fumé';

  @override
  String get cravingNotResistedTitle => '¿Registrar el cigarrillo?';

  @override
  String get cravingNotResistedDescription =>
      'Un registro honesto mantiene tu plan al día. Usaremos la hora y el desencadenante del antojo.';

  @override
  String get recordCigaretteNow => 'Registrar cigarrillo';

  @override
  String get notNow => 'Ahora no';

  @override
  String get saveCraving => 'Guardar antojo';

  @override
  String get futureCravingError =>
      'No puedes registrar un antojo en el futuro.';

  @override
  String get saveCravingError =>
      'No se pudo guardar el antojo. Inténtalo de nuevo.';

  @override
  String get settingsExperience => 'Configura tu experiencia';

  @override
  String get yourPlan => 'Tu plan';

  @override
  String get profile => 'Perfil';

  @override
  String get profileMenuDescription => 'Consumo, precio y hábitos';

  @override
  String get goals => 'Objetivos';

  @override
  String get goalsDescription => 'Tu fecha objetivo';

  @override
  String get preferences => 'Preferencias';

  @override
  String get remindersNotifications => 'Recordatorios y notificaciones';

  @override
  String get remindersDescription => 'Elige cuándo recibir alertas';

  @override
  String get appearanceDescriptionShort => 'Modo claro u oscuro';

  @override
  String get supportInformation => 'Ayuda e información';

  @override
  String get security => 'Seguridad';

  @override
  String get securityDescription => 'Protección para tus datos';

  @override
  String get helpSupport => 'Ayuda y soporte';

  @override
  String get helpDescription => 'Resuelve tus dudas';

  @override
  String get about => 'Acerca de';

  @override
  String get aboutDescription => 'Información sobre DropIt';

  @override
  String get profileSettingsDescription =>
      'Actualiza la información que usa tu plan y el cálculo de ahorro.';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get goalsSettingsDescription =>
      'Define la fecha objetivo que quieres alcanzar.';

  @override
  String get noTargetDate => 'Sin fecha objetivo';

  @override
  String get saveGoal => 'Guardar objetivo';

  @override
  String get remindersSettingsDescription =>
      'Guarda tus preferencias. Las notificaciones del sistema se configurarán más adelante.';

  @override
  String get remindersEnabled => 'Recordatorios activados';

  @override
  String get notificationsEnabled => 'Notificaciones activadas';

  @override
  String timeLabel(String time) {
    return 'Hora: $time';
  }

  @override
  String get securityText1 =>
      'Tus datos se almacenan localmente en este dispositivo.';

  @override
  String get securityText2 =>
      'La aplicación no envía tus registros a un servidor.';

  @override
  String get helpText1 =>
      'Registra cigarrillos y antojos desde el botón Añadir.';

  @override
  String get helpText2 =>
      'Abre el plan para marcar cada cigarrillo como fumado u omitido.';

  @override
  String get helpText3 => 'Usa Registros para revisar tu progreso.';

  @override
  String get aboutText1 =>
      'DropIt te ayuda a reducir el consumo de tabaco paso a paso.';

  @override
  String get version => 'Versión 1.0.0';

  @override
  String get recordsLoadError => 'No se pudieron cargar tus registros.';

  @override
  String get yourRecords => 'Tus registros';

  @override
  String get recordsDescription =>
      'Compara tu plan con lo que realmente has fumado.';

  @override
  String get lastSevenDays => 'Últimos 7 días';

  @override
  String get adherence => 'Adherencia';

  @override
  String get unplanned => 'No planificados';

  @override
  String get usefulData => 'Información útil';

  @override
  String bestAdherence(int percent, String date) {
    return 'Mejor adherencia: $percent% el $date.';
  }

  @override
  String frequentUnplannedTrigger(String trigger) {
    return 'Desencadenante no planificado más frecuente: $trigger.';
  }

  @override
  String skippedInsight(int count) {
    return 'Cigarrillos omitidos: $count. Cada omisión cuenta.';
  }

  @override
  String get addActionTitle => 'Añadir';

  @override
  String get addCigarette => 'Cigarrillo';

  @override
  String get addCigaretteSubtitle => 'Registra un cigarrillo que fumaste';

  @override
  String get addCraving => 'Antojo';

  @override
  String get addCravingSubtitle => 'Registra un antojo';

  @override
  String get afterMeal => 'Después de comer';

  @override
  String get stress => 'Estrés';

  @override
  String get boredom => 'Aburrimiento';

  @override
  String get socialSituation => 'Situación social';

  @override
  String get coffee => 'Café';

  @override
  String get alcohol => 'Alcohol';

  @override
  String get work => 'Trabajo';

  @override
  String get habit => 'Hábito';

  @override
  String get craving => 'Antojo';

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

  @override
  String get planPageDescription => 'Sigue tu día a tu propio ritmo.';

  @override
  String get planTimeline => 'Cronología de hoy';

  @override
  String get planTimelineDescription =>
      'Toca un cigarrillo pendiente para actualizarlo.';

  @override
  String get planProgressDescription => 'Una vista rápida de cómo va tu plan.';

  @override
  String get recoveryAllowanceTitle => 'Margen de recuperación';

  @override
  String get recoveryAllowanceDescription =>
      'Unos pocos cigarrillos para ayudarte a retomar hoy. Tu objetivo sigue en cero.';

  @override
  String get selectDate => 'Selecciona una fecha';

  @override
  String get selectTime => 'Selecciona una hora';

  @override
  String get tourTodayTitle => 'Tu día de un vistazo';

  @override
  String get tourTodayBody =>
      'Tu próximo cigarrillo, el progreso de hoy y lo que has ahorrado, todo en una pantalla.';

  @override
  String get tourPlanTitle => 'Tu plan diario';

  @override
  String get tourPlanBody =>
      'Los cigarrillos planificados están dentro de tu horario de fumar y la meta baja un poco cada día. Toca uno para marcarlo como fumado, saltarlo o retrasarlo, y lee su consejo.';

  @override
  String get tourAddTitle => 'Regístralo en el momento';

  @override
  String get tourAddBody =>
      'Usa + para registrar un cigarrillo o un antojo. Los cigarrillos no planificados también cuentan: ser honesto mantiene tu plan correcto.';

  @override
  String get tourRecordsTitle => 'Mira tu progreso';

  @override
  String get tourRecordsBody =>
      'Sigue tu tendencia, tus días sin fumar y el dinero que has ahorrado.';

  @override
  String get tourMoreTitle => 'Hazlo tuyo';

  @override
  String get tourMoreBody =>
      'Aquí cambias tu horario de fumar, tus comidas y recordatorios. También puedes repetir este recorrido desde aquí.';

  @override
  String get tourSkip => 'Omitir';

  @override
  String get tourStart => '¡Vamos!';

  @override
  String get takeTheTour => 'Ver el recorrido';

  @override
  String get takeTheTourDescription => 'Un paseo rápido por la app';

  @override
  String get markDaySmoked => 'Marcar este día como fumado';

  @override
  String get markDaySkipped => 'Marcar este día como omitido';

  @override
  String reviewDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count por revisar',
      one: '1 por revisar',
    );
    return '$_temp0';
  }

  @override
  String get taperPace => 'Ritmo de reducción';

  @override
  String get taperPaceDescription =>
      'Cuántos días seguidos dentro del objetivo necesitas antes de que baje tu objetivo diario. Un día por encima reinicia la cuenta; los días sin resolver la pausan.';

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
      other: 'Baja tras $count días seguidos dentro del objetivo',
      one: 'Baja tras cada día dentro del objetivo',
    );
    return '$_temp0';
  }

  @override
  String get widgetNextCigarette => 'Próximo cigarrillo';

  @override
  String widgetLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count hoy',
      one: 'Queda 1 hoy',
    );
    return '$_temp0';
  }

  @override
  String get widgetDayDone => 'Día completado';

  @override
  String get widgetDayDoneCaption => 'No quedan cigarrillos planificados hoy';

  @override
  String get widgetZeroTarget => 'Hoy no hay cigarrillos planificados';

  @override
  String get widgetZeroTargetCaption => 'El objetivo de hoy es cero';

  @override
  String get widgetNoPlan => 'Abre Dropit';

  @override
  String get widgetNoPlanCaption =>
      'Configura tu plan para ver aquí tu próximo cigarrillo';

  @override
  String get widgetSmoked => 'Lo fumé';

  @override
  String get widgetCraving => 'Antojo';

  @override
  String get goal => 'Tu meta';

  @override
  String get goalDescription =>
      'Hacia dónde va tu objetivo diario. Nunca baja de tu meta, y cambiarla nunca sube un objetivo.';

  @override
  String get goalQuit => 'Dejarlo';

  @override
  String get goalQuitDescription => 'Bajar hasta cero cigarrillos al día';

  @override
  String get goalReduce => 'Reducir';

  @override
  String get goalReduceDescription =>
      'Bajar hasta el número que elijas y mantenerte ahí';

  @override
  String goalReduceTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reducir a $count al día',
      one: 'Reducir a 1 al día',
    );
    return '$_temp0';
  }

  @override
  String get goalFewer => 'Menos';

  @override
  String get goalMore => 'Más';

  @override
  String get daysAtGoal => 'Días en tu meta';

  @override
  String daysAtGoalCount(int count, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días con $goal o menos al día',
      one: '1 día con $goal o menos al día',
    );
    return '$_temp0';
  }

  @override
  String get daysAtGoalDescription =>
      'Días totalmente resueltos en los que no fumaste más que tu meta.';

  @override
  String get planRestart => 'Reiniciar plan';

  @override
  String get planRestartSuggestionTitle => '¿Vuelves a fumar casi cada día?';

  @override
  String get planRestartSuggestion =>
      'Has fumado varios de los últimos 7 días. Una reducción nueva basada en lo que fumas de verdad puede ser más fácil de seguir.';

  @override
  String planRestartTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarrillos',
      one: '1 cigarrillo',
      zero: 'cero cigarrillos',
    );
    return 'Tu plan se reinicia mañana con $_temp0 al día.';
  }

  @override
  String planRestartDialogDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarrillos',
      one: '1 cigarrillo',
      zero: 'cero cigarrillos',
    );
    return 'Desde mañana tu objetivo será de $_temp0 al día, tu media de los últimos 7 días. El plan de hoy, tu historial y tu meta no cambian.';
  }
}
