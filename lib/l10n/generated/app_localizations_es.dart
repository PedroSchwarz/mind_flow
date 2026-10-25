// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Mindflow';

  @override
  String get homeTitle => '¿Qué quieres aprender hoy?';

  @override
  String homeGreeting(String period, String username) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'morning': 'Buenos días, $username',
      'afternoon': 'Buenas tardes, $username',
      'other': 'Buenas noches, $username',
    });
    return '$_temp0';
  }

  @override
  String get messageLabel => 'Mensaje';

  @override
  String get messageHint => '¿De qué quieres hablar?';

  @override
  String get startConversation => 'Iniciar conversación';

  @override
  String get answerLoadingTitle => 'Pensando…';

  @override
  String get answerTitle => 'Esta es la respuesta';

  @override
  String get errorNetwork =>
      'No se pudo conectar con el servidor. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get errorInvalidApiKey =>
      'El servicio de IA rechazó la clave de API. Revisa GEMINI_API_KEY en tu archivo .env.';

  @override
  String get errorQuotaExceeded =>
      'Demasiadas solicitudes en este momento. Espera un momento e inténtalo de nuevo.';

  @override
  String get errorUnavailable =>
      'El servicio de IA está ocupado. Inténtalo de nuevo en unos segundos.';

  @override
  String get errorBlocked =>
      'No se puede responder a este mensaje porque fue marcado por los filtros de seguridad.';

  @override
  String get errorEmptyAnswer =>
      'No se recibió ninguna respuesta. Intenta reformular tu mensaje.';

  @override
  String get errorUnknown => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get onboardingTitle => 'Comencemos';

  @override
  String get onboardingUsernamePrompt => '¿Cómo te llamas?';

  @override
  String get onboardingUsernameHint => 'Juan Pérez';

  @override
  String get onboardingUsernameError => 'Ingresa tu nombre para continuar';

  @override
  String get onboardingInterestsError => 'Selecciona al menos un interés';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get interestTechnology => 'Tecnología';

  @override
  String get interestHealth => 'Salud';

  @override
  String get interestFitness => 'Fitness';

  @override
  String get interestMovies => 'Películas';

  @override
  String get interestMusic => 'Música';

  @override
  String get interestGaming => 'Videojuegos';

  @override
  String get interestFood => 'Comida';

  @override
  String onboardingInterestsSelectedCount(int selected, int total) {
    return 'Seleccionaste $selected de $total';
  }

  @override
  String get onboardingSelectAll => 'Seleccionar todo';

  @override
  String get onboardingSaveError =>
      'No se pudo guardar tu perfil. Inténtalo de nuevo.';

  @override
  String get homeClearFilters => 'Borrar filtros';

  @override
  String get homeRecentConversations => 'Conversaciones recientes';

  @override
  String homeStartConversation(String interest) {
    return 'Inicia una conversación sobre: $interest';
  }

  @override
  String get homeNoConversations =>
      'Aún no hay conversaciones. Inicia la primera.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get conversationDeleted => 'Conversación eliminada';

  @override
  String get lessonDeleted => 'Lección eliminada';

  @override
  String get undo => 'Deshacer';

  @override
  String get conversationDeleteAction => 'Eliminar';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileOpen => 'Abrir perfil';

  @override
  String get profileSave => 'Guardar';

  @override
  String get profileSaveError =>
      'No se pudieron guardar los cambios. Inténtalo de nuevo.';

  @override
  String get continueConversation => 'Continuar conversación';

  @override
  String get threadMessageHint => 'Escribe un mensaje';

  @override
  String get threadSend => 'Enviar';

  @override
  String get threadNotFound => 'Esta conversación fue eliminada.';

  @override
  String answerFollowUpCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seguimientos',
      one: '1 seguimiento',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Inicio';

  @override
  String get navHistory => 'Historial';

  @override
  String get historyTitle => 'Historial';

  @override
  String historyConversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversaciones',
      one: '1 conversación',
      zero: 'Sin conversaciones',
    );
    return '$_temp0';
  }

  @override
  String get historyToday => 'Hoy';

  @override
  String get historyYesterday => 'Ayer';

  @override
  String get historyNoConversations => 'Tus conversaciones aparecerán aquí.';

  @override
  String get historySeeAll => 'Ver todo';

  @override
  String get interestGeneral => 'General';

  @override
  String get profileUsername => 'Nombre de usuario';

  @override
  String get profileInterests => 'Intereses';

  @override
  String get profileAccount => 'Cuenta';

  @override
  String get profileAccountSubtitle => 'Cierra sesión y gestiona tus datos';

  @override
  String get accountStorageTitle => 'Guardado en este dispositivo';

  @override
  String get accountStorageMessage =>
      'Tu perfil y tus conversaciones solo se guardan en este dispositivo.';

  @override
  String get accountClearHistory => 'Borrar historial de conversaciones';

  @override
  String get accountClearHistorySubtitle =>
      'Elimina todas las conversaciones y conserva tu perfil';

  @override
  String get accountClearHistoryTitle =>
      '¿Borrar el historial de conversaciones?';

  @override
  String get accountClearHistoryMessage =>
      'Todas las conversaciones se eliminarán de forma permanente. Tu perfil se conserva.';

  @override
  String get accountClearHistoryAction => 'Borrar';

  @override
  String get accountHistoryCleared => 'Historial de conversaciones borrado';

  @override
  String get accountClearHistoryError =>
      'No se pudo borrar el historial. Inténtalo de nuevo.';

  @override
  String get accountLogout => 'Cerrar sesión';

  @override
  String get accountLogoutSubtitle =>
      'Elimina tu perfil y tus conversaciones de este dispositivo';

  @override
  String get accountLogoutTitle => '¿Cerrar sesión?';

  @override
  String get accountLogoutMessage =>
      'Tu perfil y todas tus conversaciones se eliminarán de este dispositivo y empezarás de nuevo.';

  @override
  String get accountLogoutError =>
      'No se pudo cerrar sesión. Inténtalo de nuevo.';

  @override
  String get navLearn => 'Aprender';

  @override
  String get learnTitle => 'Aprende algo nuevo';

  @override
  String get learnSubtitle => 'Lecciones guiadas a tu nivel';

  @override
  String get learnInterestTitle => 'Tema';

  @override
  String get learnLevelTitle => 'Tu nivel';

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelStudent => 'Estudiante';

  @override
  String get levelExpert => 'Experto';

  @override
  String get levelBeginnerDescription =>
      'Palabras sencillas, sin jerga y con muchos ejemplos.';

  @override
  String get levelStudentDescription =>
      'Los términos correctos y el razonamiento detrás de ellos.';

  @override
  String get levelExpertDescription =>
      'Preciso y técnico, con los matices y sus compromisos.';

  @override
  String get learnTopicLabel => '¿Qué quieres aprender?';

  @override
  String get learnTopicHint =>
      'p. ej., ¿Cómo entrenan las vacunas al sistema inmunitario?';

  @override
  String get learnStart => 'Empezar lección';

  @override
  String get learnLessonsTitle => 'Tus lecciones';

  @override
  String get learnNoLessons => 'Tus lecciones aparecerán aquí.';

  @override
  String lessonLevel(String level) {
    return 'Lección · $level';
  }

  @override
  String get lessonRetry => 'Reintentar';

  @override
  String get insightsTakeaways => 'Ideas clave';

  @override
  String get insightsKeepExploring => 'Sigue explorando';

  @override
  String get insightsWriting => 'Preparando notas de estudio…';

  @override
  String get navReview => 'Repasar';

  @override
  String get quizAction => 'Ponme a prueba';

  @override
  String get quizTitle => 'Cuestionario';

  @override
  String get quizLoading => 'Preparando tu cuestionario…';

  @override
  String quizProgress(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String get quizCorrect => '¡Correcto!';

  @override
  String get quizIncorrect => 'No exactamente';

  @override
  String get quizNext => 'Siguiente pregunta';

  @override
  String get quizFinish => 'Ver resultados';

  @override
  String quizScore(int correct, int total) {
    return '$correct de $total correctas';
  }

  @override
  String get quizResultGreat => '¡Excelente! Lo dominas.';

  @override
  String get quizResultGood => 'Buen trabajo, con algunas ideas que repasar.';

  @override
  String get quizResultLow =>
      'Buen comienzo. Repasa las tarjetas para afianzarlo.';

  @override
  String quizCardsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas añadidas a Repasar',
      one: '1 tarjeta añadida a Repasar',
    );
    return '$_temp0';
  }

  @override
  String get quizRetake => 'Nuevo cuestionario';

  @override
  String get quizDone => 'Listo';

  @override
  String get quizRetry => 'Reintentar';

  @override
  String get reviewTitle => 'Repasar';

  @override
  String reviewDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas pendientes',
      one: '1 tarjeta pendiente',
      zero: 'Nada pendiente',
    );
    return '$_temp0';
  }

  @override
  String get reviewEmptyTitle => 'Aún no hay tarjetas';

  @override
  String get reviewEmptyMessage =>
      'Haz un cuestionario desde cualquier conversación: sus preguntas volverán aquí, espaciadas para que se te queden.';

  @override
  String get reviewDoneTitle => 'Todo al día';

  @override
  String reviewNextDue(String date) {
    return 'La próxima tarjeta toca el $date.';
  }

  @override
  String reviewSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas repasadas',
      one: '1 tarjeta repasada',
    );
    return '$_temp0';
  }

  @override
  String get reviewShowAnswer => 'Mostrar respuesta';

  @override
  String get reviewRecallPrompt => 'Intenta recordar la respuesta primero.';

  @override
  String get reviewAgain => 'Otra vez';

  @override
  String get reviewHard => 'Difícil';

  @override
  String get reviewGood => 'Bien';

  @override
  String get reviewEasy => 'Fácil';

  @override
  String reviewInMinutes(int count) {
    return '$count min';
  }

  @override
  String reviewInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String reviewRemaining(int count) {
    return 'Quedan $count';
  }

  @override
  String get profileProgress => 'Progreso';

  @override
  String get profileProgressSubtitle => 'Tu racha, cuestionarios y tarjetas';

  @override
  String get progressTitle => 'Progreso';

  @override
  String progressStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
      zero: 'Aún sin racha',
    );
    return '$_temp0';
  }

  @override
  String get progressStreakMessage => 'Aprende algo cada día para mantenerla.';

  @override
  String get progressQuestions => 'Preguntas hechas';

  @override
  String get progressLessons => 'Lecciones';

  @override
  String get progressQuizzes => 'Cuestionarios';

  @override
  String get progressAccuracy => 'Precisión';

  @override
  String get progressCardsMastered => 'Tarjetas dominadas';

  @override
  String get progressCardsDue => 'Tarjetas pendientes';

  @override
  String progressMasteredOf(int mastered, int total) {
    return '$mastered de $total';
  }

  @override
  String get progressByTopic => 'Por tema';

  @override
  String get progressNoTopics =>
      'Pregunta sobre uno de tus intereses para verlo aquí.';

  @override
  String get profileReminders => 'Recordatorios';

  @override
  String get profileRemindersSubtitle =>
      'Recibe un aviso cuando tengas tarjetas pendientes';

  @override
  String get remindersTitle => 'Recordatorios';

  @override
  String get remindersEnabled => 'Recordatorios de repaso';

  @override
  String get remindersEnabledSubtitle =>
      'Una vez al día, solo si hay tarjetas pendientes';

  @override
  String get remindersTime => 'Hora';

  @override
  String get remindersPermissionDenied =>
      'Las notificaciones de Mindflow están desactivadas. Actívalas en los ajustes del dispositivo para recibir recordatorios.';

  @override
  String get reminderNotificationTitle => 'Hora de repasar';

  @override
  String reminderNotificationBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tienes $count tarjetas listas. Un repaso rápido las mantiene frescas.',
      one: 'Tienes 1 tarjeta lista. Un repaso rápido la mantiene fresca.',
    );
    return '$_temp0';
  }

  @override
  String get diagramTitle => 'Diagrama';

  @override
  String get diagramExpand => 'Pantalla completa';

  @override
  String get diagramTapHint => 'Toca un paso para saber más';

  @override
  String diagramExplainNode(String step) {
    return 'Explica «$step» con más detalle';
  }

  @override
  String diagramLeadsTo(String steps) {
    return 'Lleva a $steps';
  }

  @override
  String get levelSuggestionTitle => 'Sugerido según tus cuestionarios';

  @override
  String levelSuggestionStepUp(
    int percent,
    int count,
    String level,
    String next,
  ) {
    return '$percent % de aciertos en tus últimos $count cuestionarios de nivel $level. Ya puedes pasar a $next.';
  }

  @override
  String levelSuggestionStepDown(
    int percent,
    int count,
    String level,
    String next,
  ) {
    return '$percent % de aciertos en tus últimos $count cuestionarios de nivel $level. $next te resultará más cómodo.';
  }

  @override
  String levelSuggestionKeep(int percent, int count, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$percent % de aciertos en tus últimos $count cuestionarios de nivel $level. $level te va bien.',
      one:
          '$percent % de aciertos en tu último cuestionario de nivel $level. $level te va bien por ahora.',
    );
    return '$_temp0';
  }

  @override
  String levelSuggestionReviewFirst(int percent, String level) {
    return '$percent % de aciertos en tus cuestionarios, pero algunas tarjetas se te siguen olvidando. Quédate en $level y repásalas primero.';
  }

  @override
  String levelSuggestionUse(String level) {
    return 'Usar $level';
  }

  @override
  String get learnPlanPath => 'Planificar una ruta de aprendizaje';

  @override
  String get learnPathsTitle => 'Tus rutas';

  @override
  String learnPathNext(String step) {
    return 'Siguiente: $step';
  }

  @override
  String pathStepsPassed(int passed, int total) {
    return '$passed de $total pasos superados';
  }

  @override
  String get pathComplete => 'Ruta completada';

  @override
  String get pathCompleteMessage => 'Superaste todos los pasos. ¡Bien hecho!';

  @override
  String get pathPlanning => 'Planificando tu ruta…';

  @override
  String get pathNotFound => 'Esta ruta de aprendizaje ya no existe.';

  @override
  String get pathRetry => 'Reintentar';

  @override
  String pathStepLabel(int number) {
    return 'Paso $number';
  }

  @override
  String get pathStartLesson => 'Empezar lección';

  @override
  String get pathContinueLesson => 'Seguir con la lección';

  @override
  String get pathOpenLesson => 'Abrir lección';

  @override
  String get pathTakeQuiz => 'Hacer el cuestionario';

  @override
  String pathPassedWith(int percent) {
    return 'Superado con $percent %';
  }

  @override
  String pathPassHint(int percent) {
    return 'Consigue un $percent % en su cuestionario para desbloquear el siguiente paso.';
  }

  @override
  String pathBestScore(int best, int percent) {
    return 'Tu mejor resultado: $best %. Con un $percent % desbloqueas el siguiente paso.';
  }

  @override
  String get pathLocked => 'Supera el paso anterior para desbloquearlo.';

  @override
  String get pathDelete => 'Eliminar ruta';

  @override
  String get pathDeleteTitle => '¿Eliminar esta ruta?';

  @override
  String get pathDeleteMessage =>
      'Se eliminarán sus pasos y tu progreso. Sus lecciones se quedan en Tus lecciones.';

  @override
  String get pathDeleteAction => 'Eliminar';

  @override
  String quizPathStepPassed(String step) {
    return 'Paso superado. Siguiente: $step';
  }

  @override
  String get quizPathStepPassedAlone => 'Paso superado.';

  @override
  String get quizPathComplete => 'Ruta completada: superaste todos los pasos.';

  @override
  String quizPathNotPassed(int percent) {
    return 'Con un $percent % superas este paso. Repasa la lección y vuelve a intentarlo.';
  }

  @override
  String get goalReachedToday => 'Meta diaria cumplida. ¡Hasta mañana!';

  @override
  String goalRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te faltan $count acciones para la meta de hoy.',
      one: 'Te falta 1 acción para la meta de hoy.',
    );
    return '$_temp0';
  }

  @override
  String goalDescription(int count) {
    return 'Meta diaria: $count acciones. Cuenta cada pregunta, cuestionario y repaso de tarjeta.';
  }

  @override
  String get goalChange => 'Cambiar';

  @override
  String get goalPickerTitle => 'Meta diaria';

  @override
  String get goalCasual => 'Tranquila';

  @override
  String get goalRegular => 'Constante';

  @override
  String get goalSerious => 'Intensa';

  @override
  String goalActionsPerDay(int count) {
    return '$count acciones al día';
  }

  @override
  String get goalDayMet => 'Meta cumplida';

  @override
  String goalDayActions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acciones',
      one: '1 acción',
      zero: 'Sin actividad',
    );
    return '$_temp0';
  }

  @override
  String goalTodayOf(int done, int goal) {
    return '$done de $goal acciones hoy';
  }

  @override
  String get explainAction => 'Explicar';

  @override
  String get explainWriting => 'Explicando…';

  @override
  String get explainRetry => 'Reintentar';

  @override
  String get explainSaveCard => 'Guardar como tarjeta';

  @override
  String get explainCardSaved => 'Guardada en Repasar';

  @override
  String get explainCardFailed => 'No se pudo guardar. Reintentar';

  @override
  String get explainAskInThread => 'Preguntar en la conversación';

  @override
  String get exportAction => 'Compartir como PDF';

  @override
  String get exportFailed => 'No se pudo crear el PDF. Inténtalo de nuevo.';

  @override
  String exportFooter(String date) {
    return 'Exportado desde Mindflow el $date';
  }

  @override
  String exportPage(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get exportConversation => 'Conversación';

  @override
  String get filterAll => 'Todos';

  @override
  String get homeAskLabel => 'Pregunta lo que quieras';

  @override
  String get homeAsk => 'Preguntar';

  @override
  String get homeAskHelper =>
      'Las respuestas incluyen notas de estudio para ponerte a prueba.';

  @override
  String get homeKeepLearning => 'Sigue aprendiendo';

  @override
  String get homeQuickLearn => 'Empezar una lección';

  @override
  String get learnStartHint => 'Escribe lo que quieres aprender para empezar.';

  @override
  String get quizOptionCorrect => 'Correcta';

  @override
  String get quizOptionYours => 'Tu respuesta';

  @override
  String quizReviewMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Repasar $count tarjetas falladas',
      one: 'Repasar la tarjeta fallada',
    );
    return '$_temp0';
  }

  @override
  String get reviewLearnSomethingNew => 'Aprender algo nuevo';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Te damos la bienvenida a Mindflow';

  @override
  String get onboardingWelcomeMessage =>
      'Pregunta lo que quieras, aprende a tu nivel y afiánzalo con cuestionarios y tarjetas de repaso.';

  @override
  String get onboardingInterestsTitle => '¿Qué te da curiosidad?';

  @override
  String get onboardingInterestsMessage =>
      'Elige algunos temas. Las lecciones y sugerencias se basan en ellos, y puedes cambiarlos cuando quieras.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get profileUsernameTitle => '¿Cómo quieres que te llamemos?';

  @override
  String get profileUsernameMessage =>
      'Mindflow te saluda con este nombre en Inicio.';

  @override
  String get goalPickerMessage =>
      'Cada pregunta, cuestionario y repaso de tarjetas cuenta.';

  @override
  String get onboardingInterestsHint => 'Elige al menos uno para continuar.';

  @override
  String get homeStarterTitle => '¿No sabes por dónde empezar?';

  @override
  String get homeStarterMessage =>
      'Toca una pregunta para hacerla. Las respuestas incluyen notas de estudio y un cuestionario.';

  @override
  String get starterTechnology1 => '¿Cómo transporta datos realmente internet?';

  @override
  String get starterTechnology2 =>
      '¿Qué hace que una contraseña sea difícil de descifrar?';

  @override
  String get starterHealth1 => '¿Cómo afecta el sueño a la memoria?';

  @override
  String get starterHealth2 =>
      '¿Cómo entrena una vacuna al sistema inmunitario?';

  @override
  String get starterFitness1 =>
      '¿Por qué duelen los músculos después de entrenar?';

  @override
  String get starterFitness2 =>
      '¿Debo estirar antes o después de hacer ejercicio?';

  @override
  String get starterMovies1 => '¿Cómo crea tensión la música de una película?';

  @override
  String get starterMovies2 => '¿Qué hace exactamente un montador de cine?';

  @override
  String get starterMusic1 => '¿Por qué los acordes menores suenan tristes?';

  @override
  String get starterMusic2 => '¿Cómo cambia el tempo el ánimo de una canción?';

  @override
  String get starterGaming1 =>
      '¿Qué hace que la dificultad de un juego se sienta justa?';

  @override
  String get starterGaming2 => '¿Cómo generan los juegos mundos aleatorios?';

  @override
  String get starterFood1 => '¿Por qué sube el pan?';

  @override
  String get starterFood2 => '¿Qué pasa cuando un alimento se carameliza?';

  @override
  String get reminderOfferTitle => '¿Te avisamos cuando toque repasarlas?';

  @override
  String get reminderOfferMessage =>
      'Una vez al día, solo cuando haya tarjetas pendientes. Puedes cambiarlo en tu perfil.';

  @override
  String get reminderOfferAccept => 'Recordarme';

  @override
  String get reminderOfferDismiss => 'Ahora no';

  @override
  String get reminderOfferOk => 'Entendido';

  @override
  String reminderOfferEnabled(String time) {
    return 'Recordatorios activados. Te avisaremos a las $time cuando haya tarjetas pendientes.';
  }

  @override
  String get topicAdd => 'Añadir tema';

  @override
  String get topicNewTitle => 'Nuevo tema';

  @override
  String get topicEditTitle => 'Editar tema';

  @override
  String get topicEditorMessage =>
      'Ponle un nombre y elige un icono y un color.';

  @override
  String get topicNameLabel => 'Nombre';

  @override
  String get topicNameHint => 'p. ej. Ajedrez, Historia, Inversión';

  @override
  String get topicNameTaken => 'Ya tienes un tema con este nombre.';

  @override
  String get topicIconLabel => 'Icono';

  @override
  String get topicColorLabel => 'Color';

  @override
  String get topicCreate => 'Añadir tema';

  @override
  String get topicSave => 'Guardar cambios';

  @override
  String get topicSaveError =>
      'No se pudo guardar el tema. Inténtalo de nuevo.';

  @override
  String get topicDelete => 'Eliminar tema';

  @override
  String get topicDeleteTitle => '¿Eliminar este tema?';

  @override
  String get topicDeleteMessage =>
      'Sus conversaciones, tarjetas y rutas se quedan, sin tema.';

  @override
  String topicEdit(String topic) {
    return 'Editar $topic';
  }

  @override
  String topicLimitReached(int count) {
    return 'Puedes crear hasta $count temas.';
  }

  @override
  String get topicColorBlue => 'Azul';

  @override
  String get topicColorGreen => 'Verde';

  @override
  String get topicColorOrange => 'Naranja';

  @override
  String get topicColorRed => 'Rojo';

  @override
  String get topicColorPink => 'Rosa';

  @override
  String get topicColorPurple => 'Morado';

  @override
  String get topicColorAmber => 'Ámbar';

  @override
  String get topicColorTeal => 'Turquesa';

  @override
  String get speakingPracticeTitle => 'Práctica oral';

  @override
  String get speakingPracticeMessage =>
      'Las nuevas lecciones marcan frases en este idioma: toca una para escucharla.';

  @override
  String get speakingPracticeOff => 'Desactivada';

  @override
  String speakingPracticeChip(String language) {
    return 'Práctica oral · $language';
  }

  @override
  String speakPhrase(String phrase) {
    return 'Practicar: $phrase';
  }

  @override
  String speechVoiceMissing(String language) {
    return 'Este dispositivo no tiene una voz en $language. Añade una en los ajustes de texto a voz del sistema.';
  }

  @override
  String get practiceHint =>
      'Escucha y luego dilo tú para saber qué tan cerca estuviste.';

  @override
  String get practiceListen => 'Escuchar';

  @override
  String get practiceRecord => 'Dilo';

  @override
  String get practiceStop => 'Detener';

  @override
  String get practiceRecording => 'Escuchando… toca Detener al terminar.';

  @override
  String get practiceChecking => 'Revisando tu pronunciación…';

  @override
  String get practiceRatingGood => '¡Suena bien!';

  @override
  String get practiceRatingClose => 'Casi lo tienes';

  @override
  String get practiceRatingTryAgain => 'Inténtalo de nuevo';

  @override
  String practiceHeard(String text) {
    return 'Se escuchó: “$text”';
  }

  @override
  String get practiceHeardNothing => 'No se escuchó ninguna voz.';

  @override
  String get practiceMicrophoneDenied =>
      'Mindflow necesita el micrófono para oírte. Permítelo en Ajustes.';

  @override
  String get quizSayIt => 'Di tu respuesta en voz alta.';

  @override
  String get quizCantSpeak => 'No puedo hablar ahora';

  @override
  String get signInWithGoogle => 'Continuar con Google';

  @override
  String get signInWithApple => 'Continuar con Apple';

  @override
  String get onboardingAccountTitle => 'Lleva tu aprendizaje a todas partes';

  @override
  String get onboardingAccountMessage =>
      'Inicia sesión para mantener tus lecciones, rutas y tarjetas de repaso sincronizadas en todos tus dispositivos.';

  @override
  String get onboardingAccountLater =>
      'Puedes iniciar sesión más tarde desde tu cuenta.';

  @override
  String get onboardingSkip => 'Omitir por ahora';

  @override
  String get signInFailed => 'No se pudo iniciar sesión. Inténtalo de nuevo.';

  @override
  String get signInFailedNetwork =>
      'No se pudo conectar con el servicio de inicio de sesión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get signInUnavailable =>
      'Esta forma de iniciar sesión no está disponible ahora.';

  @override
  String get accountSignInTitle => 'Iniciar sesión';

  @override
  String get accountSignInMessage =>
      'Guarda una copia de tus lecciones, rutas y tarjetas de repaso en tu cuenta y restáurala en cualquier dispositivo.';

  @override
  String get accountSignedIn => 'Sesión iniciada';

  @override
  String get backupTitle => 'Copia de seguridad';

  @override
  String get backupNow => 'Hacer copia ahora';

  @override
  String backupLast(String date) {
    return 'Última copia: $date';
  }

  @override
  String get backupNever => 'Aún no hay copia';

  @override
  String get backupChecking => 'Buscando tu copia…';

  @override
  String get backupCheckFailed => 'No se pudo comprobar tu última copia';

  @override
  String get backupRestore => 'Restaurar copia';

  @override
  String get backupRestoreSubtitle =>
      'Reemplaza lo que hay en este dispositivo con tu copia';

  @override
  String get backupRestoreTitle => '¿Restaurar la copia?';

  @override
  String get backupRestoreMessage =>
      'Tu perfil, meta diaria, hora de recordatorio, conversaciones, rutas, temas y tarjetas de repaso de este dispositivo se reemplazarán con los de tu copia.';

  @override
  String get backupRestoreAction => 'Restaurar';

  @override
  String get backupDone => 'Copia hecha';

  @override
  String get backupRestored => 'Copia restaurada';

  @override
  String get backupFailed => 'No se pudo hacer la copia. Inténtalo de nuevo.';

  @override
  String get backupRestoreFailed =>
      'No se pudo restaurar tu copia. Inténtalo de nuevo.';

  @override
  String get backupFailedNetwork =>
      'No se pudo conectar con el servicio de copias. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get backupNoBackup => 'Esta cuenta aún no tiene copia.';

  @override
  String get backupNewerVersion =>
      'Esta copia se hizo con una versión más nueva de la app. Actualízala para restaurarla.';

  @override
  String get backupUnreadable => 'No se puede leer esta copia.';

  @override
  String get backupUnavailable => 'Las copias no están disponibles ahora.';

  @override
  String get backupStepPreparing => 'Preparando tu copia…';

  @override
  String get backupStepUploading => 'Subiendo tu copia';

  @override
  String get backupStepDownloading => 'Descargando tu copia';

  @override
  String get backupStepRestoring => 'Restaurando tus datos…';

  @override
  String get backupKeepOpen => 'Mantén esta página abierta hasta que termine.';

  @override
  String get backupWaitToLeave =>
      'Espera a que termine para salir de esta página.';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingHaveAccount => '¿Ya tienes una cuenta?';

  @override
  String onboardingSignedInAs(String name) {
    return 'Sesión iniciada como $name';
  }

  @override
  String get onboardingRestore => 'Restaurar tu copia';

  @override
  String get onboardingNameTitle => '¿Cómo te llamamos?';

  @override
  String get onboardingNameMessage => 'Así es como Mindflow te saluda.';

  @override
  String get onboardingNoBackup =>
      'Iniciaste sesión, pero aún no hay copia. Configuremos tu perfil.';

  @override
  String get accountLogoutSubtitleBackedUp =>
      'Borra este dispositivo y cierra sesión. Tu copia se queda en tu cuenta.';

  @override
  String accountLogoutMessageBackedUp(String date) {
    return 'Todo lo que hay en este dispositivo se eliminará y se cerrará tu sesión. Tu copia del $date se queda en tu cuenta, así que puedes restaurarla al volver a iniciar sesión. Los cambios posteriores no están en ella.';
  }

  @override
  String get accountLogoutMessageNoBackup =>
      'Todo lo que hay en este dispositivo se eliminará y se cerrará tu sesión. Aún no hiciste una copia, así que se perderá para siempre. Haz una copia antes para conservarlo.';

  @override
  String get accountDelete => 'Eliminar cuenta';

  @override
  String get accountDeleteSubtitle =>
      'Elimina tu cuenta, su copia y todo lo que hay en este dispositivo';

  @override
  String get accountDeleteTitle => '¿Eliminar tu cuenta?';

  @override
  String get accountDeleteMessage =>
      'Tu cuenta, su copia y todo lo que hay en este dispositivo se eliminarán para siempre. Iniciarás sesión una vez más para confirmar que eres tú.';

  @override
  String get accountDeleteAction => 'Eliminar';

  @override
  String get accountDeleted => 'Tu cuenta se eliminó';

  @override
  String get accountDeleteError =>
      'No se pudo eliminar tu cuenta. Inténtalo de nuevo.';

  @override
  String get accountDeleteErrorNetwork =>
      'No se pudo conectar con el servicio de cuentas. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get accountDeleteWrongAccount =>
      'Para confirmar, inicia sesión con la cuenta que vas a eliminar.';

  @override
  String get backupAuto => 'Hacer copia automáticamente';

  @override
  String get backupAutoSubtitle => 'Mantiene tu copia al día mientras aprendes';

  @override
  String get learnLanguageTitle => 'Practica un idioma';

  @override
  String get learnLanguageMessage =>
      'Una ruta de lecciones que leen frases en voz alta y revisan cómo las dices.';

  @override
  String get learnLanguagePickerMessage =>
      'Elige el idioma que quieres hablar. Mindflow planifica las lecciones, empezando por frases cotidianas.';

  @override
  String learnLanguageGoal(String language) {
    return 'Aprender a hablar $language';
  }

  @override
  String get attachTooltip => 'Adjuntar una foto o un PDF';

  @override
  String get attachTitle => 'Añadir una foto o un PDF';

  @override
  String get attachMessage =>
      'Una página, un diagrama, tus apuntes, algo que viste: pregunta sobre ello, o envíalo solo para que te lo expliquen.';

  @override
  String get attachCamera => 'Tomar una foto';

  @override
  String get attachPhoto => 'Elegir una foto';

  @override
  String get attachPdf => 'Elegir un PDF';

  @override
  String get attachTooLarge =>
      'Ese archivo es demasiado grande. Elige uno de menos de 10 MB.';

  @override
  String get attachError => 'No se pudo abrir el archivo. Inténtalo de nuevo.';

  @override
  String get attachRemove => 'Quitar adjunto';

  @override
  String get attachedPhoto => 'Foto adjunta';
}
