// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Mindflow';

  @override
  String get homeTitle => 'O que você quer aprender hoje?';

  @override
  String homeGreeting(String period, String username) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'morning': 'Bom dia, $username',
      'afternoon': 'Boa tarde, $username',
      'other': 'Boa noite, $username',
    });
    return '$_temp0';
  }

  @override
  String get messageLabel => 'Mensagem';

  @override
  String get messageHint => 'Sobre o que você quer conversar?';

  @override
  String get startConversation => 'Iniciar conversa';

  @override
  String get answerLoadingTitle => 'Pensando…';

  @override
  String get answerTitle => 'Aqui está a resposta';

  @override
  String get errorNetwork =>
      'Não foi possível conectar ao servidor. Verifique sua conexão e tente novamente.';

  @override
  String get errorInvalidApiKey =>
      'O serviço de IA recusou a chave de API. Verifique GEMINI_API_KEY no seu arquivo .env.';

  @override
  String get errorQuotaExceeded =>
      'Muitas solicitações no momento. Aguarde um pouco e tente novamente.';

  @override
  String get errorUnavailable =>
      'O serviço de IA está ocupado. Tente novamente em alguns segundos.';

  @override
  String get errorBlocked =>
      'Não é possível responder a esta mensagem porque ela foi sinalizada pelos filtros de segurança.';

  @override
  String get errorEmptyAnswer =>
      'Nenhuma resposta recebida. Tente reformular sua mensagem.';

  @override
  String get errorUnknown => 'Algo deu errado. Tente novamente.';

  @override
  String get onboardingTitle => 'Vamos começar';

  @override
  String get onboardingUsernamePrompt => 'Qual é o seu nome?';

  @override
  String get onboardingUsernameHint => 'João Silva';

  @override
  String get onboardingUsernameError => 'Digite seu nome para continuar';

  @override
  String get onboardingInterestsError => 'Selecione pelo menos um interesse';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get interestTechnology => 'Tecnologia';

  @override
  String get interestHealth => 'Saúde';

  @override
  String get interestFitness => 'Fitness';

  @override
  String get interestMovies => 'Filmes';

  @override
  String get interestMusic => 'Música';

  @override
  String get interestGaming => 'Games';

  @override
  String get interestFood => 'Comida';

  @override
  String onboardingInterestsSelectedCount(int selected, int total) {
    return '$selected de $total selecionados';
  }

  @override
  String get onboardingSelectAll => 'Selecionar tudo';

  @override
  String get onboardingSaveError =>
      'Não foi possível salvar seu perfil. Tente novamente.';

  @override
  String get homeClearFilters => 'Limpar filtros';

  @override
  String get homeRecentConversations => 'Conversas recentes';

  @override
  String homeStartConversation(String interest) {
    return 'Inicie uma conversa sobre: $interest';
  }

  @override
  String get homeNoConversations =>
      'Nenhuma conversa ainda. Comece a primeira.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get conversationDeleted => 'Conversa excluída';

  @override
  String get lessonDeleted => 'Lição excluída';

  @override
  String get undo => 'Desfazer';

  @override
  String get conversationDeleteAction => 'Excluir';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileOpen => 'Abrir perfil';

  @override
  String get profileSave => 'Salvar';

  @override
  String get profileSaveError =>
      'Não foi possível salvar as alterações. Tente novamente.';

  @override
  String get continueConversation => 'Continuar conversa';

  @override
  String get threadMessageHint => 'Escreva uma mensagem';

  @override
  String get threadSend => 'Enviar';

  @override
  String get threadNotFound => 'Esta conversa foi excluída.';

  @override
  String answerFollowUpCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perguntas de acompanhamento',
      one: '1 pergunta de acompanhamento',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Início';

  @override
  String get navHistory => 'Histórico';

  @override
  String get historyTitle => 'Histórico';

  @override
  String historyConversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversas',
      one: '1 conversa',
      zero: 'Nenhuma conversa',
    );
    return '$_temp0';
  }

  @override
  String get historyToday => 'Hoje';

  @override
  String get historyYesterday => 'Ontem';

  @override
  String get historyNoConversations => 'Suas conversas aparecerão aqui.';

  @override
  String get historySeeAll => 'Ver tudo';

  @override
  String get interestGeneral => 'Geral';

  @override
  String get profileUsername => 'Nome de usuário';

  @override
  String get profileInterests => 'Interesses';

  @override
  String get profileAccount => 'Conta';

  @override
  String get profileAccountSubtitle => 'Saia e gerencie seus dados';

  @override
  String get accountStorageTitle => 'Salvo neste dispositivo';

  @override
  String get accountStorageMessage =>
      'Seu perfil e suas conversas ficam salvos apenas neste dispositivo.';

  @override
  String get accountClearHistory => 'Limpar histórico de conversas';

  @override
  String get accountClearHistorySubtitle =>
      'Exclui todas as conversas e mantém seu perfil';

  @override
  String get accountClearHistoryTitle => 'Limpar o histórico de conversas?';

  @override
  String get accountClearHistoryMessage =>
      'Todas as conversas serão excluídas permanentemente. Seu perfil será mantido.';

  @override
  String get accountClearHistoryAction => 'Limpar';

  @override
  String get accountHistoryCleared => 'Histórico de conversas limpo';

  @override
  String get accountClearHistoryError =>
      'Não foi possível limpar o histórico. Tente novamente.';

  @override
  String get accountLogout => 'Sair';

  @override
  String get accountLogoutSubtitle =>
      'Exclui seu perfil e suas conversas deste dispositivo';

  @override
  String get accountLogoutTitle => 'Sair?';

  @override
  String get accountLogoutMessage =>
      'Seu perfil e todas as suas conversas serão excluídos deste dispositivo, e você começará do zero.';

  @override
  String get accountLogoutError => 'Não foi possível sair. Tente novamente.';

  @override
  String get navLearn => 'Aprender';

  @override
  String get learnTitle => 'Aprenda algo novo';

  @override
  String get learnSubtitle => 'Lições guiadas no seu nível';

  @override
  String get learnInterestTitle => 'Tema';

  @override
  String get learnLevelTitle => 'Seu nível';

  @override
  String get levelBeginner => 'Iniciante';

  @override
  String get levelStudent => 'Estudante';

  @override
  String get levelExpert => 'Especialista';

  @override
  String get levelBeginnerDescription =>
      'Palavras simples, sem jargão e com muitos exemplos.';

  @override
  String get levelStudentDescription =>
      'Os termos corretos e o raciocínio por trás deles.';

  @override
  String get levelExpertDescription =>
      'Preciso e técnico, com as nuances e os prós e contras.';

  @override
  String get learnTopicLabel => 'O que você quer aprender?';

  @override
  String get learnTopicHint =>
      'ex.: Como as vacinas treinam o sistema imunológico?';

  @override
  String get learnStart => 'Começar lição';

  @override
  String get learnLessonsTitle => 'Suas lições';

  @override
  String get learnNoLessons => 'Suas lições aparecerão aqui.';

  @override
  String lessonLevel(String level) {
    return 'Lição · $level';
  }

  @override
  String get lessonRetry => 'Tentar novamente';

  @override
  String get insightsTakeaways => 'Pontos-chave';

  @override
  String get insightsKeepExploring => 'Continue explorando';

  @override
  String get insightsWriting => 'Preparando notas de estudo…';

  @override
  String get navReview => 'Revisar';

  @override
  String get quizAction => 'Me teste';

  @override
  String get quizTitle => 'Quiz';

  @override
  String get quizLoading => 'Preparando seu quiz…';

  @override
  String quizProgress(int current, int total) {
    return 'Pergunta $current de $total';
  }

  @override
  String get quizCorrect => 'Correto!';

  @override
  String get quizIncorrect => 'Não exatamente';

  @override
  String get quizNext => 'Próxima pergunta';

  @override
  String get quizFinish => 'Ver resultados';

  @override
  String quizScore(int correct, int total) {
    return '$correct de $total corretas';
  }

  @override
  String get quizResultGreat => 'Excelente! Você domina o assunto.';

  @override
  String get quizResultGood => 'Bom trabalho, com algumas ideias para revisar.';

  @override
  String get quizResultLow => 'Bom começo. Revise os cartões para fixar.';

  @override
  String quizCardsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartões adicionados a Revisar',
      one: '1 cartão adicionado a Revisar',
    );
    return '$_temp0';
  }

  @override
  String get quizRetake => 'Novo quiz';

  @override
  String get quizDone => 'Concluído';

  @override
  String get quizRetry => 'Tentar novamente';

  @override
  String get reviewTitle => 'Revisar';

  @override
  String reviewDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartões pendentes',
      one: '1 cartão pendente',
      zero: 'Nada pendente',
    );
    return '$_temp0';
  }

  @override
  String get reviewEmptyTitle => 'Nenhum cartão ainda';

  @override
  String get reviewEmptyMessage =>
      'Faça um quiz em qualquer conversa: as perguntas voltam aqui, espaçadas para você não esquecer.';

  @override
  String get reviewDoneTitle => 'Tudo em dia';

  @override
  String reviewNextDue(String date) {
    return 'O próximo cartão vence em $date.';
  }

  @override
  String reviewSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartões revisados',
      one: '1 cartão revisado',
    );
    return '$_temp0';
  }

  @override
  String get reviewShowAnswer => 'Mostrar resposta';

  @override
  String get reviewRecallPrompt => 'Tente lembrar a resposta primeiro.';

  @override
  String get reviewAgain => 'De novo';

  @override
  String get reviewHard => 'Difícil';

  @override
  String get reviewGood => 'Bom';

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
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String reviewRemaining(int count) {
    return 'Faltam $count';
  }

  @override
  String get profileProgress => 'Progresso';

  @override
  String get profileProgressSubtitle => 'Sua sequência, quizzes e cartões';

  @override
  String get progressTitle => 'Progresso';

  @override
  String progressStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias',
      one: 'Sequência de 1 dia',
      zero: 'Nenhuma sequência ainda',
    );
    return '$_temp0';
  }

  @override
  String get progressStreakMessage => 'Aprenda algo todo dia para mantê-la.';

  @override
  String get progressQuestions => 'Perguntas feitas';

  @override
  String get progressLessons => 'Lições';

  @override
  String get progressQuizzes => 'Quizzes';

  @override
  String get progressAccuracy => 'Precisão';

  @override
  String get progressCardsMastered => 'Cartões dominados';

  @override
  String get progressCardsDue => 'Cartões pendentes';

  @override
  String progressMasteredOf(int mastered, int total) {
    return '$mastered de $total';
  }

  @override
  String get progressByTopic => 'Por tema';

  @override
  String get progressNoTopics =>
      'Pergunte sobre um dos seus interesses para vê-lo aqui.';

  @override
  String get profileReminders => 'Lembretes';

  @override
  String get profileRemindersSubtitle =>
      'Receba um aviso quando houver cartões pendentes';

  @override
  String get remindersTitle => 'Lembretes';

  @override
  String get remindersEnabled => 'Lembretes de revisão';

  @override
  String get remindersEnabledSubtitle =>
      'Uma vez por dia, só se houver cartões pendentes';

  @override
  String get remindersTime => 'Horário';

  @override
  String get remindersPermissionDenied =>
      'As notificações do Mindflow estão desativadas. Ative-as nos ajustes do dispositivo para receber lembretes.';

  @override
  String get reminderNotificationTitle => 'Hora de revisar';

  @override
  String reminderNotificationBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Você tem $count cartões prontos. Uma revisão rápida os mantém frescos na memória.',
      one:
          'Você tem 1 cartão pronto. Uma revisão rápida o mantém fresco na memória.',
    );
    return '$_temp0';
  }

  @override
  String get diagramTitle => 'Diagrama';

  @override
  String get diagramExpand => 'Tela cheia';

  @override
  String get diagramTapHint => 'Toque em uma etapa para saber mais';

  @override
  String diagramExplainNode(String step) {
    return 'Explique “$step” com mais detalhes';
  }

  @override
  String diagramLeadsTo(String steps) {
    return 'Leva a $steps';
  }

  @override
  String get levelSuggestionTitle => 'Sugerido com base nos seus quizzes';

  @override
  String levelSuggestionStepUp(
    int percent,
    int count,
    String level,
    String next,
  ) {
    return '$percent% de acertos nos seus últimos $count quizzes de nível $level. Você já pode passar para $next.';
  }

  @override
  String levelSuggestionStepDown(
    int percent,
    int count,
    String level,
    String next,
  ) {
    return '$percent% de acertos nos seus últimos $count quizzes de nível $level. $next será mais confortável.';
  }

  @override
  String levelSuggestionKeep(int percent, int count, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$percent% de acertos nos seus últimos $count quizzes de nível $level. $level está bom para você.',
      one:
          '$percent% de acertos no seu último quiz de nível $level. $level está bom por enquanto.',
    );
    return '$_temp0';
  }

  @override
  String levelSuggestionReviewFirst(int percent, String level) {
    return '$percent% de acertos nos seus quizzes, mas alguns cartões continuam escapando. Fique em $level e revise-os primeiro.';
  }

  @override
  String levelSuggestionUse(String level) {
    return 'Usar $level';
  }

  @override
  String get learnPlanPath => 'Planejar uma trilha de aprendizado';

  @override
  String get learnPathsTitle => 'Suas trilhas';

  @override
  String learnPathNext(String step) {
    return 'Próximo: $step';
  }

  @override
  String pathStepsPassed(int passed, int total) {
    return '$passed de $total etapas concluídas';
  }

  @override
  String get pathComplete => 'Trilha concluída';

  @override
  String get pathCompleteMessage =>
      'Você passou em todas as etapas. Muito bem!';

  @override
  String get pathPlanning => 'Planejando sua trilha…';

  @override
  String get pathNotFound => 'Esta trilha de aprendizado não existe mais.';

  @override
  String get pathRetry => 'Tentar novamente';

  @override
  String pathStepLabel(int number) {
    return 'Etapa $number';
  }

  @override
  String get pathStartLesson => 'Começar lição';

  @override
  String get pathContinueLesson => 'Continuar lição';

  @override
  String get pathOpenLesson => 'Abrir lição';

  @override
  String get pathTakeQuiz => 'Fazer o quiz';

  @override
  String pathPassedWith(int percent) {
    return 'Concluída com $percent%';
  }

  @override
  String pathPassHint(int percent) {
    return 'Tire $percent% no quiz para desbloquear a próxima etapa.';
  }

  @override
  String pathBestScore(int best, int percent) {
    return 'Seu melhor resultado: $best%. Com $percent% você desbloqueia a próxima etapa.';
  }

  @override
  String get pathLocked => 'Conclua a etapa anterior para desbloqueá-la.';

  @override
  String get pathDelete => 'Excluir trilha';

  @override
  String get pathDeleteTitle => 'Excluir esta trilha?';

  @override
  String get pathDeleteMessage =>
      'As etapas e seu progresso serão excluídos. As lições continuam em Suas lições.';

  @override
  String get pathDeleteAction => 'Excluir';

  @override
  String quizPathStepPassed(String step) {
    return 'Etapa concluída. Próxima: $step';
  }

  @override
  String get quizPathStepPassedAlone => 'Etapa concluída.';

  @override
  String get quizPathComplete =>
      'Trilha concluída: você passou em todas as etapas.';

  @override
  String quizPathNotPassed(int percent) {
    return 'Com $percent% você conclui esta etapa. Revise a lição e tente novamente.';
  }

  @override
  String get goalReachedToday => 'Meta diária cumprida. Até amanhã!';

  @override
  String goalRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count ações para a meta de hoje.',
      one: 'Falta 1 ação para a meta de hoje.',
    );
    return '$_temp0';
  }

  @override
  String goalDescription(int count) {
    return 'Meta diária: $count ações. Cada pergunta, quiz e revisão de cartão conta.';
  }

  @override
  String get goalChange => 'Alterar';

  @override
  String get goalPickerTitle => 'Meta diária';

  @override
  String get goalCasual => 'Tranquila';

  @override
  String get goalRegular => 'Regular';

  @override
  String get goalSerious => 'Intensa';

  @override
  String goalActionsPerDay(int count) {
    return '$count ações por dia';
  }

  @override
  String get goalDayMet => 'Meta cumprida';

  @override
  String goalDayActions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ações',
      one: '1 ação',
      zero: 'Sem atividade',
    );
    return '$_temp0';
  }

  @override
  String goalTodayOf(int done, int goal) {
    return '$done de $goal ações hoje';
  }

  @override
  String get explainAction => 'Explicar';

  @override
  String get explainWriting => 'Explicando…';

  @override
  String get explainRetry => 'Tentar novamente';

  @override
  String get explainSaveCard => 'Salvar como cartão';

  @override
  String get explainCardSaved => 'Salvo em Revisar';

  @override
  String get explainCardFailed => 'Não foi possível salvar. Tentar novamente';

  @override
  String get explainAskInThread => 'Perguntar na conversa';

  @override
  String get exportAction => 'Compartilhar como PDF';

  @override
  String get exportFailed => 'Não foi possível criar o PDF. Tente novamente.';

  @override
  String exportFooter(String date) {
    return 'Exportado do Mindflow em $date';
  }

  @override
  String exportPage(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get exportConversation => 'Conversa';

  @override
  String get filterAll => 'Todos';

  @override
  String get homeAskLabel => 'Pergunte o que quiser';

  @override
  String get homeAsk => 'Perguntar';

  @override
  String get homeAskHelper =>
      'As respostas incluem notas de estudo para você se testar.';

  @override
  String get homeKeepLearning => 'Continue aprendendo';

  @override
  String get homeQuickLearn => 'Começar uma lição';

  @override
  String get learnStartHint => 'Escreva o que você quer aprender para começar.';

  @override
  String get quizOptionCorrect => 'Correta';

  @override
  String get quizOptionYours => 'Sua resposta';

  @override
  String quizReviewMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revisar $count cartões errados',
      one: 'Revisar o cartão errado',
    );
    return '$_temp0';
  }

  @override
  String get reviewLearnSomethingNew => 'Aprender algo novo';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Etapa $current de $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Boas-vindas ao Mindflow';

  @override
  String get onboardingWelcomeMessage =>
      'Pergunte o que quiser, aprenda no seu nível e fixe o conteúdo com quizzes e cartões de revisão.';

  @override
  String get onboardingInterestsTitle => 'O que desperta sua curiosidade?';

  @override
  String get onboardingInterestsMessage =>
      'Escolha alguns temas. As lições e sugestões se baseiam neles, e você pode mudá-los quando quiser.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get profileUsernameTitle => 'Como devemos chamar você?';

  @override
  String get profileUsernameMessage =>
      'O Mindflow cumprimenta você por este nome no Início.';

  @override
  String get goalPickerMessage =>
      'Cada pergunta, quiz e revisão de cartão conta.';

  @override
  String get onboardingInterestsHint => 'Escolha pelo menos um para continuar.';

  @override
  String get homeStarterTitle => 'Não sabe por onde começar?';

  @override
  String get homeStarterMessage =>
      'Toque em uma pergunta para fazê-la. As respostas incluem notas de estudo e um quiz.';

  @override
  String get starterTechnology1 =>
      'Como a internet realmente transporta dados?';

  @override
  String get starterTechnology2 => 'O que torna uma senha difícil de quebrar?';

  @override
  String get starterHealth1 => 'Como o sono afeta a memória?';

  @override
  String get starterHealth2 => 'Como uma vacina treina o sistema imunológico?';

  @override
  String get starterFitness1 => 'Por que os músculos doem depois do treino?';

  @override
  String get starterFitness2 => 'Devo alongar antes ou depois do exercício?';

  @override
  String get starterMovies1 => 'Como a trilha sonora de um filme cria tensão?';

  @override
  String get starterMovies2 => 'O que exatamente faz um montador de cinema?';

  @override
  String get starterMusic1 => 'Por que acordes menores soam tristes?';

  @override
  String get starterMusic2 => 'Como o andamento muda o clima de uma música?';

  @override
  String get starterGaming1 =>
      'O que faz a dificuldade de um jogo parecer justa?';

  @override
  String get starterGaming2 => 'Como os jogos geram mundos aleatórios?';

  @override
  String get starterFood1 => 'Por que o pão cresce?';

  @override
  String get starterFood2 => 'O que acontece quando um alimento carameliza?';

  @override
  String get reminderOfferTitle => 'Quer um aviso quando for hora de revisar?';

  @override
  String get reminderOfferMessage =>
      'Uma vez por dia, só quando houver cartões pendentes. Você pode mudar isso no seu perfil.';

  @override
  String get reminderOfferAccept => 'Me lembrar';

  @override
  String get reminderOfferDismiss => 'Agora não';

  @override
  String get reminderOfferOk => 'Entendi';

  @override
  String reminderOfferEnabled(String time) {
    return 'Lembretes ativados. Vamos avisar você às $time quando houver cartões pendentes.';
  }

  @override
  String get topicAdd => 'Adicionar tema';

  @override
  String get topicNewTitle => 'Novo tema';

  @override
  String get topicEditTitle => 'Editar tema';

  @override
  String get topicEditorMessage => 'Dê um nome e escolha um ícone e uma cor.';

  @override
  String get topicNameLabel => 'Nome';

  @override
  String get topicNameHint => 'ex.: Xadrez, História, Investimentos';

  @override
  String get topicNameTaken => 'Você já tem um tema com esse nome.';

  @override
  String get topicIconLabel => 'Ícone';

  @override
  String get topicColorLabel => 'Cor';

  @override
  String get topicCreate => 'Adicionar tema';

  @override
  String get topicSave => 'Salvar alterações';

  @override
  String get topicSaveError =>
      'Não foi possível salvar o tema. Tente novamente.';

  @override
  String get topicDelete => 'Excluir tema';

  @override
  String get topicDeleteTitle => 'Excluir este tema?';

  @override
  String get topicDeleteMessage =>
      'As conversas, cartões e trilhas dele continuam, sem tema.';

  @override
  String topicEdit(String topic) {
    return 'Editar $topic';
  }

  @override
  String topicLimitReached(int count) {
    return 'Você pode criar até $count temas.';
  }

  @override
  String get topicColorBlue => 'Azul';

  @override
  String get topicColorGreen => 'Verde';

  @override
  String get topicColorOrange => 'Laranja';

  @override
  String get topicColorRed => 'Vermelho';

  @override
  String get topicColorPink => 'Rosa';

  @override
  String get topicColorPurple => 'Roxo';

  @override
  String get topicColorAmber => 'Âmbar';

  @override
  String get topicColorTeal => 'Turquesa';

  @override
  String get speakingPracticeTitle => 'Prática de fala';

  @override
  String get speakingPracticeMessage =>
      'As novas lições marcam frases neste idioma: toque em uma para ouvir.';

  @override
  String get speakingPracticeOff => 'Desativada';

  @override
  String speakingPracticeChip(String language) {
    return 'Prática de fala · $language';
  }

  @override
  String speakPhrase(String phrase) {
    return 'Praticar: $phrase';
  }

  @override
  String speechVoiceMissing(String language) {
    return 'Este dispositivo não tem uma voz em $language. Adicione uma nas configurações de conversão de texto em fala do sistema.';
  }

  @override
  String get practiceHint =>
      'Ouça e depois fale você mesmo para saber o quanto chegou perto.';

  @override
  String get practiceListen => 'Ouvir';

  @override
  String get practiceRecord => 'Falar';

  @override
  String get practiceStop => 'Parar';

  @override
  String get practiceRecording => 'Ouvindo… toque em Parar ao terminar.';

  @override
  String get practiceChecking => 'Avaliando sua pronúncia…';

  @override
  String get practiceRatingGood => 'Soou bem!';

  @override
  String get practiceRatingClose => 'Quase lá';

  @override
  String get practiceRatingTryAgain => 'Tente de novo';

  @override
  String practiceHeard(String text) {
    return 'Ouvimos: “$text”';
  }

  @override
  String get practiceHeardNothing => 'Nenhuma fala foi ouvida.';

  @override
  String get practiceMicrophoneDenied =>
      'O Mindflow precisa do microfone para ouvir você. Permita nos Ajustes.';

  @override
  String get quizSayIt => 'Diga sua resposta em voz alta.';

  @override
  String get quizCantSpeak => 'Não posso falar agora';

  @override
  String get signInWithGoogle => 'Continuar com o Google';

  @override
  String get signInWithApple => 'Continuar com a Apple';

  @override
  String get onboardingAccountTitle =>
      'Leve seu aprendizado para qualquer lugar';

  @override
  String get onboardingAccountMessage =>
      'Entre para manter suas lições, trilhas e cartões de revisão sincronizados em todos os seus dispositivos.';

  @override
  String get onboardingAccountLater =>
      'Você pode entrar depois pela sua conta.';

  @override
  String get onboardingSkip => 'Pular por enquanto';

  @override
  String get signInFailed => 'Não foi possível entrar. Tente novamente.';

  @override
  String get signInFailedNetwork =>
      'Não foi possível conectar ao serviço de login. Verifique sua conexão e tente novamente.';

  @override
  String get signInUnavailable =>
      'Esta forma de entrar não está disponível agora.';

  @override
  String get accountSignInTitle => 'Entrar';

  @override
  String get accountSignInMessage =>
      'Faça backup das suas lições, trilhas e cartões de revisão na sua conta e restaure em qualquer dispositivo.';

  @override
  String get accountSignedIn => 'Conectado';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupNow => 'Fazer backup agora';

  @override
  String backupLast(String date) {
    return 'Último backup: $date';
  }

  @override
  String get backupNever => 'Nenhum backup ainda';

  @override
  String get backupChecking => 'Procurando seu backup…';

  @override
  String get backupCheckFailed =>
      'Não foi possível verificar seu último backup';

  @override
  String get backupRestore => 'Restaurar backup';

  @override
  String get backupRestoreSubtitle =>
      'Substitui o que está neste dispositivo pelo seu backup';

  @override
  String get backupRestoreTitle => 'Restaurar o backup?';

  @override
  String get backupRestoreMessage =>
      'Seu perfil, meta diária, horário do lembrete, conversas, trilhas, tópicos e cartões de revisão neste dispositivo serão substituídos pelos do seu backup.';

  @override
  String get backupRestoreAction => 'Restaurar';

  @override
  String get backupDone => 'Backup feito';

  @override
  String get backupRestored => 'Backup restaurado';

  @override
  String get backupFailed =>
      'Não foi possível fazer o backup. Tente novamente.';

  @override
  String get backupRestoreFailed =>
      'Não foi possível restaurar seu backup. Tente novamente.';

  @override
  String get backupFailedNetwork =>
      'Não foi possível conectar ao serviço de backup. Verifique sua conexão e tente novamente.';

  @override
  String get backupNoBackup => 'Esta conta ainda não tem backup.';

  @override
  String get backupNewerVersion =>
      'Este backup foi feito com uma versão mais nova do app. Atualize-o para restaurar.';

  @override
  String get backupUnreadable => 'Não é possível ler este backup.';

  @override
  String get backupUnavailable => 'Os backups não estão disponíveis agora.';

  @override
  String get backupStepPreparing => 'Preparando seu backup…';

  @override
  String get backupStepUploading => 'Enviando seu backup';

  @override
  String get backupStepDownloading => 'Baixando seu backup';

  @override
  String get backupStepRestoring => 'Restaurando seus dados…';

  @override
  String get backupKeepOpen => 'Mantenha esta página aberta até terminar.';

  @override
  String get backupWaitToLeave => 'Aguarde terminar para sair desta página.';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingHaveAccount => 'Já tem uma conta?';

  @override
  String onboardingSignedInAs(String name) {
    return 'Conectado como $name';
  }

  @override
  String get onboardingRestore => 'Restaurar seu backup';

  @override
  String get onboardingNameTitle => 'Como devemos te chamar?';

  @override
  String get onboardingNameMessage => 'É assim que o Mindflow te cumprimenta.';

  @override
  String get onboardingNoBackup =>
      'Você entrou, mas ainda não há backup. Vamos configurar seu perfil.';

  @override
  String get accountLogoutSubtitleBackedUp =>
      'Limpa este dispositivo e sai da conta. Seu backup fica na sua conta.';

  @override
  String accountLogoutMessageBackedUp(String date) {
    return 'Tudo neste dispositivo será excluído e você sairá da conta. Seu backup de $date fica na sua conta, então você pode restaurá-lo quando entrar de novo. As alterações feitas depois dele não estão nele.';
  }

  @override
  String get accountLogoutMessageNoBackup =>
      'Tudo neste dispositivo será excluído e você sairá da conta. Você ainda não fez backup, então isso será perdido para sempre. Faça um backup antes para manter.';

  @override
  String get accountDelete => 'Excluir conta';

  @override
  String get accountDeleteSubtitle =>
      'Exclui sua conta, o backup dela e tudo neste dispositivo';

  @override
  String get accountDeleteTitle => 'Excluir sua conta?';

  @override
  String get accountDeleteMessage =>
      'Sua conta, o backup dela e tudo neste dispositivo serão excluídos para sempre. Você vai entrar mais uma vez para confirmar que é você.';

  @override
  String get accountDeleteAction => 'Excluir';

  @override
  String get accountDeleted => 'Sua conta foi excluída';

  @override
  String get accountDeleteError =>
      'Não foi possível excluir sua conta. Tente novamente.';

  @override
  String get accountDeleteErrorNetwork =>
      'Não foi possível conectar ao serviço de contas. Verifique sua conexão e tente novamente.';

  @override
  String get accountDeleteWrongAccount =>
      'Para confirmar, entre com a conta que você está excluindo.';

  @override
  String get backupAuto => 'Fazer backup automaticamente';

  @override
  String get backupAutoSubtitle =>
      'Mantém seu backup em dia enquanto você aprende';

  @override
  String get learnLanguageTitle => 'Pratique um idioma';

  @override
  String get learnLanguageMessage =>
      'Uma trilha de lições que leem frases em voz alta e verificam como você as diz.';

  @override
  String get learnLanguagePickerMessage =>
      'Escolha o idioma que quer falar. O Mindflow planeja as lições, começando por frases do dia a dia.';

  @override
  String learnLanguageGoal(String language) {
    return 'Aprender a falar $language';
  }

  @override
  String get attachTooltip => 'Anexar uma foto ou um PDF';

  @override
  String get attachTitle => 'Adicionar uma foto ou um PDF';

  @override
  String get attachMessage =>
      'Uma página, um diagrama, suas anotações, algo que você viu: pergunte sobre isso, ou envie sozinho para receber uma explicação.';

  @override
  String get attachCamera => 'Tirar uma foto';

  @override
  String get attachPhoto => 'Escolher uma foto';

  @override
  String get attachPdf => 'Escolher um PDF';

  @override
  String get attachTooLarge =>
      'Esse arquivo é grande demais. Escolha um com menos de 10 MB.';

  @override
  String get attachError =>
      'Não foi possível abrir o arquivo. Tente novamente.';

  @override
  String get attachRemove => 'Remover anexo';

  @override
  String get attachedPhoto => 'Foto anexada';
}
