// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Mindflow';

  @override
  String get homeTitle => 'What do you want to learn today?';

  @override
  String homeGreeting(String period, String username) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'morning': 'Good morning, $username',
      'afternoon': 'Good afternoon, $username',
      'other': 'Good evening, $username',
    });
    return '$_temp0';
  }

  @override
  String get messageLabel => 'Message';

  @override
  String get messageHint => 'What do you want to talk about?';

  @override
  String get startConversation => 'Start conversation';

  @override
  String get answerLoadingTitle => 'Thinking…';

  @override
  String get answerTitle => 'Here\'s the answer';

  @override
  String get errorNetwork =>
      'Couldn\'t reach the server. Check your connection and try again.';

  @override
  String get errorInvalidApiKey =>
      'The AI service rejected the API key. Check GEMINI_API_KEY in your .env file.';

  @override
  String get errorQuotaExceeded =>
      'Too many requests right now. Please wait a moment and try again.';

  @override
  String get errorUnavailable =>
      'The AI service is busy. Please try again in a few seconds.';

  @override
  String get errorBlocked =>
      'This message can\'t be answered because it was flagged by the safety filters.';

  @override
  String get errorEmptyAnswer =>
      'No answer came back. Try rephrasing your message.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get onboardingTitle => 'Get started';

  @override
  String get onboardingUsernamePrompt => 'What\'s your name?';

  @override
  String get onboardingUsernameHint => 'John Doe';

  @override
  String get onboardingUsernameError => 'Enter your name to continue';

  @override
  String get onboardingInterestsError => 'Select at least one interest';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingNext => 'Next';

  @override
  String get interestTechnology => 'Technology';

  @override
  String get interestHealth => 'Health';

  @override
  String get interestFitness => 'Fitness';

  @override
  String get interestMovies => 'Movies';

  @override
  String get interestMusic => 'Music';

  @override
  String get interestGaming => 'Gaming';

  @override
  String get interestFood => 'Food';

  @override
  String onboardingInterestsSelectedCount(int selected, int total) {
    return 'You selected $selected out of $total';
  }

  @override
  String get onboardingSelectAll => 'Select all';

  @override
  String get onboardingSaveError =>
      'Couldn\'t save your profile. Please try again.';

  @override
  String get homeClearFilters => 'Clear filters';

  @override
  String get homeRecentConversations => 'Recent conversations';

  @override
  String homeStartConversation(String interest) {
    return 'Start a conversation about: $interest';
  }

  @override
  String get homeNoConversations =>
      'No conversations yet. Start your first one.';

  @override
  String get cancel => 'Cancel';

  @override
  String get conversationDeleted => 'Conversation deleted';

  @override
  String get lessonDeleted => 'Lesson deleted';

  @override
  String get undo => 'Undo';

  @override
  String get conversationDeleteAction => 'Delete';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileOpen => 'Open profile';

  @override
  String get profileSave => 'Save';

  @override
  String get profileSaveError =>
      'Couldn\'t save your changes. Please try again.';

  @override
  String get continueConversation => 'Continue conversation';

  @override
  String get threadMessageHint => 'Write a message';

  @override
  String get threadSend => 'Send';

  @override
  String get threadNotFound => 'This conversation was deleted.';

  @override
  String answerFollowUpCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count follow-ups',
      one: '1 follow-up',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navHistory => 'History';

  @override
  String get historyTitle => 'History';

  @override
  String historyConversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversations',
      one: '1 conversation',
      zero: 'No conversations',
    );
    return '$_temp0';
  }

  @override
  String get historyToday => 'Today';

  @override
  String get historyYesterday => 'Yesterday';

  @override
  String get historyNoConversations => 'Your conversations will show up here.';

  @override
  String get historySeeAll => 'See all';

  @override
  String get interestGeneral => 'General';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileInterests => 'Interests';

  @override
  String get profileAccount => 'Account';

  @override
  String get profileAccountSubtitle => 'Log out and manage your data';

  @override
  String get accountStorageTitle => 'Stored on this device';

  @override
  String get accountStorageMessage =>
      'Your profile and conversations are only saved on this device.';

  @override
  String get accountClearHistory => 'Clear conversation history';

  @override
  String get accountClearHistorySubtitle =>
      'Delete every conversation and keep your profile';

  @override
  String get accountClearHistoryTitle => 'Clear conversation history?';

  @override
  String get accountClearHistoryMessage =>
      'Every conversation will be deleted permanently. Your profile stays.';

  @override
  String get accountClearHistoryAction => 'Clear';

  @override
  String get accountHistoryCleared => 'Conversation history cleared';

  @override
  String get accountClearHistoryError =>
      'Couldn\'t clear the history. Please try again.';

  @override
  String get accountLogout => 'Log out';

  @override
  String get accountLogoutSubtitle =>
      'Remove your profile and conversations from this device';

  @override
  String get accountLogoutTitle => 'Log out?';

  @override
  String get accountLogoutMessage =>
      'Your profile and every conversation will be removed from this device, and you\'ll start over.';

  @override
  String get accountLogoutError => 'Couldn\'t log out. Please try again.';

  @override
  String get navLearn => 'Learn';

  @override
  String get learnTitle => 'Learn something new';

  @override
  String get learnSubtitle => 'Guided lessons at your level';

  @override
  String get learnInterestTitle => 'Topic';

  @override
  String get learnLevelTitle => 'Your level';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelStudent => 'Student';

  @override
  String get levelExpert => 'Expert';

  @override
  String get levelBeginnerDescription =>
      'Plain words, no jargon and plenty of examples.';

  @override
  String get levelStudentDescription =>
      'The proper terms and the reasoning behind them.';

  @override
  String get levelExpertDescription =>
      'Precise and technical, with the nuances and trade-offs.';

  @override
  String get learnTopicLabel => 'What do you want to learn?';

  @override
  String get learnTopicHint => 'e.g. How do vaccines train the immune system?';

  @override
  String get learnStart => 'Start lesson';

  @override
  String get learnLessonsTitle => 'Your lessons';

  @override
  String get learnNoLessons => 'Your lessons will show up here.';

  @override
  String lessonLevel(String level) {
    return 'Lesson · $level';
  }

  @override
  String get lessonRetry => 'Try again';

  @override
  String get insightsTakeaways => 'Key takeaways';

  @override
  String get insightsKeepExploring => 'Keep exploring';

  @override
  String get insightsWriting => 'Writing study notes…';

  @override
  String get navReview => 'Review';

  @override
  String get quizAction => 'Quiz me';

  @override
  String get quizTitle => 'Quiz';

  @override
  String get quizLoading => 'Writing your quiz…';

  @override
  String quizProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get quizCorrect => 'Correct!';

  @override
  String get quizIncorrect => 'Not quite';

  @override
  String get quizNext => 'Next question';

  @override
  String get quizFinish => 'See results';

  @override
  String quizScore(int correct, int total) {
    return '$correct of $total right';
  }

  @override
  String get quizResultGreat => 'Excellent! You really know this.';

  @override
  String get quizResultGood => 'Nice work, with a few ideas to revisit.';

  @override
  String get quizResultLow => 'Good start. Review the cards to make it stick.';

  @override
  String quizCardsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards added to Review',
      one: '1 card added to Review',
    );
    return '$_temp0';
  }

  @override
  String get quizRetake => 'New quiz';

  @override
  String get quizDone => 'Done';

  @override
  String get quizRetry => 'Try again';

  @override
  String get reviewTitle => 'Review';

  @override
  String reviewDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards due',
      one: '1 card due',
      zero: 'Nothing due',
    );
    return '$_temp0';
  }

  @override
  String get reviewEmptyTitle => 'No cards yet';

  @override
  String get reviewEmptyMessage =>
      'Take a quiz from any conversation: its questions come back here, spaced out so they stick.';

  @override
  String get reviewDoneTitle => 'All caught up';

  @override
  String reviewNextDue(String date) {
    return 'The next card is due $date.';
  }

  @override
  String reviewSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards reviewed',
      one: '1 card reviewed',
    );
    return '$_temp0';
  }

  @override
  String get reviewShowAnswer => 'Show answer';

  @override
  String get reviewRecallPrompt => 'Try to recall the answer first.';

  @override
  String get reviewAgain => 'Again';

  @override
  String get reviewHard => 'Hard';

  @override
  String get reviewGood => 'Good';

  @override
  String get reviewEasy => 'Easy';

  @override
  String reviewInMinutes(int count) {
    return '$count min';
  }

  @override
  String reviewInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String reviewRemaining(int count) {
    return '$count left';
  }

  @override
  String get profileProgress => 'Progress';

  @override
  String get profileProgressSubtitle => 'Your streak, quizzes and cards';

  @override
  String get progressTitle => 'Progress';

  @override
  String progressStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
      one: '1-day streak',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String get progressStreakMessage =>
      'Learn something every day to keep it going.';

  @override
  String get progressQuestions => 'Questions asked';

  @override
  String get progressLessons => 'Lessons';

  @override
  String get progressQuizzes => 'Quizzes taken';

  @override
  String get progressAccuracy => 'Quiz accuracy';

  @override
  String get progressCardsMastered => 'Cards mastered';

  @override
  String get progressCardsDue => 'Cards due';

  @override
  String progressMasteredOf(int mastered, int total) {
    return '$mastered of $total';
  }

  @override
  String get progressByTopic => 'By topic';

  @override
  String get progressNoTopics =>
      'Ask about one of your interests to see it here.';

  @override
  String get profileReminders => 'Reminders';

  @override
  String get profileRemindersSubtitle => 'Get a nudge when cards are due';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get remindersEnabled => 'Review reminders';

  @override
  String get remindersEnabledSubtitle => 'Once a day, only when cards are due';

  @override
  String get remindersTime => 'Time';

  @override
  String get remindersPermissionDenied =>
      'Notifications are off for Mindflow. Turn them on in your device settings to get reminders.';

  @override
  String get reminderNotificationTitle => 'Time to review';

  @override
  String reminderNotificationBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards are ready. A quick review keeps them fresh.',
      one: '1 card is ready. A quick review keeps it fresh.',
    );
    return '$_temp0';
  }

  @override
  String get diagramTitle => 'Diagram';

  @override
  String get diagramExpand => 'Full screen';

  @override
  String get diagramTapHint => 'Tap a step to learn more about it';

  @override
  String diagramExplainNode(String step) {
    return 'Explain “$step” in more detail';
  }

  @override
  String diagramLeadsTo(String steps) {
    return 'Leads to $steps';
  }

  @override
  String get levelSuggestionTitle => 'Suggested from your quizzes';

  @override
  String levelSuggestionStepUp(
    int percent,
    int count,
    String level,
    String next,
  ) {
    return '$percent% right in your last $count $level quizzes. You\'re ready for $next.';
  }

  @override
  String levelSuggestionStepDown(
    int percent,
    int count,
    String level,
    String next,
  ) {
    return '$percent% right in your last $count $level quizzes. $next should feel better.';
  }

  @override
  String levelSuggestionKeep(int percent, int count, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$percent% right in your last $count $level quizzes. $level fits you.',
      one: '$percent% right in your last $level quiz. $level fits you for now.',
    );
    return '$_temp0';
  }

  @override
  String levelSuggestionReviewFirst(int percent, String level) {
    return '$percent% right in your quizzes, but some review cards keep slipping. Stay at $level and review them first.';
  }

  @override
  String levelSuggestionUse(String level) {
    return 'Use $level';
  }

  @override
  String get learnPlanPath => 'Plan a learning path';

  @override
  String get learnPathsTitle => 'Your paths';

  @override
  String learnPathNext(String step) {
    return 'Next: $step';
  }

  @override
  String pathStepsPassed(int passed, int total) {
    return '$passed of $total steps passed';
  }

  @override
  String get pathComplete => 'Path complete';

  @override
  String get pathCompleteMessage => 'You passed every step. Nicely done.';

  @override
  String get pathPlanning => 'Planning your path…';

  @override
  String get pathNotFound => 'This learning path no longer exists.';

  @override
  String get pathRetry => 'Try again';

  @override
  String pathStepLabel(int number) {
    return 'Step $number';
  }

  @override
  String get pathStartLesson => 'Start lesson';

  @override
  String get pathContinueLesson => 'Continue lesson';

  @override
  String get pathOpenLesson => 'Open lesson';

  @override
  String get pathTakeQuiz => 'Take the quiz';

  @override
  String pathPassedWith(int percent) {
    return 'Passed with $percent%';
  }

  @override
  String pathPassHint(int percent) {
    return 'Get $percent% on its quiz to unlock the next step.';
  }

  @override
  String pathBestScore(int best, int percent) {
    return 'Best so far: $best%. $percent% unlocks the next step.';
  }

  @override
  String get pathLocked => 'Pass the step above to unlock it.';

  @override
  String get pathDelete => 'Delete path';

  @override
  String get pathDeleteTitle => 'Delete this path?';

  @override
  String get pathDeleteMessage =>
      'Its steps and progress will be deleted. Its lessons stay in Your lessons.';

  @override
  String get pathDeleteAction => 'Delete';

  @override
  String quizPathStepPassed(String step) {
    return 'Step passed. Next up: $step';
  }

  @override
  String get quizPathStepPassedAlone => 'Step passed.';

  @override
  String get quizPathComplete => 'Path complete: you passed every step.';

  @override
  String quizPathNotPassed(int percent) {
    return '$percent% passes this step. Review the lesson and try again.';
  }

  @override
  String get goalReachedToday => 'Daily goal reached. See you tomorrow!';

  @override
  String goalRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more actions to reach today\'s goal.',
      one: '1 more action to reach today\'s goal.',
    );
    return '$_temp0';
  }

  @override
  String goalDescription(int count) {
    return 'Daily goal: $count actions. Each question, quiz and card review counts.';
  }

  @override
  String get goalChange => 'Change';

  @override
  String get goalPickerTitle => 'Daily goal';

  @override
  String get goalCasual => 'Casual';

  @override
  String get goalRegular => 'Regular';

  @override
  String get goalSerious => 'Serious';

  @override
  String goalActionsPerDay(int count) {
    return '$count actions a day';
  }

  @override
  String get goalDayMet => 'Goal reached';

  @override
  String goalDayActions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions',
      one: '1 action',
      zero: 'No learning',
    );
    return '$_temp0';
  }

  @override
  String goalTodayOf(int done, int goal) {
    return '$done of $goal actions today';
  }

  @override
  String get explainAction => 'Explain';

  @override
  String get explainWriting => 'Explaining…';

  @override
  String get explainRetry => 'Try again';

  @override
  String get explainSaveCard => 'Save as card';

  @override
  String get explainCardSaved => 'Saved to Review';

  @override
  String get explainCardFailed => 'Couldn\'t save. Try again';

  @override
  String get explainAskInThread => 'Ask in the thread';

  @override
  String get exportAction => 'Share as PDF';

  @override
  String get exportFailed => 'Couldn\'t create the PDF. Please try again.';

  @override
  String exportFooter(String date) {
    return 'Exported from Mindflow on $date';
  }

  @override
  String exportPage(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get exportConversation => 'Conversation';

  @override
  String get filterAll => 'All';

  @override
  String get homeAskLabel => 'Ask anything';

  @override
  String get homeAsk => 'Ask';

  @override
  String get homeAskHelper =>
      'Answers come with study notes you can quiz yourself on.';

  @override
  String get homeKeepLearning => 'Keep learning';

  @override
  String get homeQuickLearn => 'Start a lesson';

  @override
  String get learnStartHint => 'Type what you want to learn to start.';

  @override
  String get quizOptionCorrect => 'Correct';

  @override
  String get quizOptionYours => 'Your answer';

  @override
  String quizReviewMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review $count missed cards',
      one: 'Review the missed card',
    );
    return '$_temp0';
  }

  @override
  String get reviewLearnSomethingNew => 'Learn something new';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Welcome to Mindflow';

  @override
  String get onboardingWelcomeMessage =>
      'Ask anything, learn at your level, then lock it in with quizzes and review cards.';

  @override
  String get onboardingInterestsTitle => 'What are you curious about?';

  @override
  String get onboardingInterestsMessage =>
      'Pick a few topics. Lessons and suggestions lean on them, and you can change them anytime.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get profileUsernameTitle => 'What should we call you?';

  @override
  String get profileUsernameMessage =>
      'Mindflow greets you by this name on Home.';

  @override
  String get goalPickerMessage =>
      'Each question, quiz and card review counts toward it.';

  @override
  String get onboardingInterestsHint => 'Pick at least one to continue.';

  @override
  String get homeStarterTitle => 'Not sure where to start?';

  @override
  String get homeStarterMessage =>
      'Tap a question to ask it. Answers come with study notes and a quiz.';

  @override
  String get starterTechnology1 => 'How does the internet actually move data?';

  @override
  String get starterTechnology2 => 'What makes a password hard to crack?';

  @override
  String get starterHealth1 => 'How does sleep affect memory?';

  @override
  String get starterHealth2 => 'How does a vaccine train the immune system?';

  @override
  String get starterFitness1 => 'Why do muscles get sore after a workout?';

  @override
  String get starterFitness2 => 'Should I stretch before or after exercise?';

  @override
  String get starterMovies1 => 'How does film music build tension?';

  @override
  String get starterMovies2 => 'What does a film editor actually do?';

  @override
  String get starterMusic1 => 'Why do minor chords sound sad?';

  @override
  String get starterMusic2 => 'How does tempo change a song\'s mood?';

  @override
  String get starterGaming1 => 'What makes a game\'s difficulty feel fair?';

  @override
  String get starterGaming2 => 'How do games generate random worlds?';

  @override
  String get starterFood1 => 'Why does bread rise?';

  @override
  String get starterFood2 => 'What happens when food caramelizes?';

  @override
  String get reminderOfferTitle => 'Get a nudge when these are due?';

  @override
  String get reminderOfferMessage =>
      'Once a day, only when cards are waiting. You can change it in Profile.';

  @override
  String get reminderOfferAccept => 'Remind me';

  @override
  String get reminderOfferDismiss => 'Not now';

  @override
  String get reminderOfferOk => 'OK';

  @override
  String reminderOfferEnabled(String time) {
    return 'Reminders on. We\'ll nudge you at $time when cards are due.';
  }

  @override
  String get topicAdd => 'Add topic';

  @override
  String get topicNewTitle => 'New topic';

  @override
  String get topicEditTitle => 'Edit topic';

  @override
  String get topicEditorMessage => 'Name it, then pick an icon and a color.';

  @override
  String get topicNameLabel => 'Name';

  @override
  String get topicNameHint => 'e.g. Chess, History, Investing';

  @override
  String get topicNameTaken => 'You already have a topic with this name.';

  @override
  String get topicIconLabel => 'Icon';

  @override
  String get topicColorLabel => 'Color';

  @override
  String get topicCreate => 'Add topic';

  @override
  String get topicSave => 'Save changes';

  @override
  String get topicSaveError => 'Couldn\'t save the topic. Please try again.';

  @override
  String get topicDelete => 'Delete topic';

  @override
  String get topicDeleteTitle => 'Delete this topic?';

  @override
  String get topicDeleteMessage =>
      'Its conversations, cards and paths stay, without a topic.';

  @override
  String topicEdit(String topic) {
    return 'Edit $topic';
  }

  @override
  String topicLimitReached(int count) {
    return 'You can make up to $count topics.';
  }

  @override
  String get topicColorBlue => 'Blue';

  @override
  String get topicColorGreen => 'Green';

  @override
  String get topicColorOrange => 'Orange';

  @override
  String get topicColorRed => 'Red';

  @override
  String get topicColorPink => 'Pink';

  @override
  String get topicColorPurple => 'Purple';

  @override
  String get topicColorAmber => 'Amber';

  @override
  String get topicColorTeal => 'Teal';

  @override
  String get speakingPracticeTitle => 'Speaking practice';

  @override
  String get speakingPracticeMessage =>
      'New lessons mark phrases in this language: tap one to hear it.';

  @override
  String get speakingPracticeOff => 'Off';

  @override
  String speakingPracticeChip(String language) {
    return 'Speaking practice · $language';
  }

  @override
  String speakPhrase(String phrase) {
    return 'Practice: $phrase';
  }

  @override
  String speechVoiceMissing(String language) {
    return 'This device has no $language voice. Add one in your text-to-speech settings.';
  }

  @override
  String get practiceHint =>
      'Listen, then say it yourself to hear how close you got.';

  @override
  String get practiceListen => 'Listen';

  @override
  String get practiceRecord => 'Say it';

  @override
  String get practiceStop => 'Stop';

  @override
  String get practiceRecording => 'Listening… tap Stop when finished.';

  @override
  String get practiceChecking => 'Checking your pronunciation…';

  @override
  String get practiceRatingGood => 'Sounds good!';

  @override
  String get practiceRatingClose => 'Almost there';

  @override
  String get practiceRatingTryAgain => 'Try again';

  @override
  String practiceHeard(String text) {
    return 'Heard: “$text”';
  }

  @override
  String get practiceHeardNothing => 'No speech was heard.';

  @override
  String get practiceMicrophoneDenied =>
      'Mindflow needs the microphone to hear you. Allow it in Settings.';

  @override
  String get quizSayIt => 'Say your answer aloud.';

  @override
  String get quizCantSpeak => 'Can\'t speak now';

  @override
  String get signInWithGoogle => 'Continue with Google';

  @override
  String get signInWithApple => 'Continue with Apple';

  @override
  String get onboardingAccountTitle => 'Take your learning anywhere';

  @override
  String get onboardingAccountMessage =>
      'Sign in to keep your lessons, paths and review cards in sync on all your devices.';

  @override
  String get onboardingAccountLater =>
      'You can sign in later from your account.';

  @override
  String get onboardingSkip => 'Skip for now';

  @override
  String get signInFailed => 'Couldn\'t sign you in. Please try again.';

  @override
  String get signInFailedNetwork =>
      'Couldn\'t reach the sign-in service. Check your connection and try again.';

  @override
  String get signInUnavailable =>
      'This way of signing in isn\'t available right now.';

  @override
  String get accountSignInTitle => 'Sign in';

  @override
  String get accountSignInMessage =>
      'Back up your lessons, paths and review cards to your account, and restore them on any device.';

  @override
  String get accountSignedIn => 'Signed in';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupNow => 'Back up now';

  @override
  String backupLast(String date) {
    return 'Last backup: $date';
  }

  @override
  String get backupNever => 'No backup yet';

  @override
  String get backupChecking => 'Looking for your backup…';

  @override
  String get backupCheckFailed => 'Couldn\'t check your last backup';

  @override
  String get backupRestore => 'Restore from backup';

  @override
  String get backupRestoreSubtitle =>
      'Replace what\'s on this device with your backup';

  @override
  String get backupRestoreTitle => 'Restore from backup?';

  @override
  String get backupRestoreMessage =>
      'Your profile, daily goal, reminder time, conversations, paths, topics and review cards on this device will be replaced with the ones in your backup.';

  @override
  String get backupRestoreAction => 'Restore';

  @override
  String get backupDone => 'Backed up';

  @override
  String get backupRestored => 'Restored from your backup';

  @override
  String get backupFailed => 'Couldn\'t back up. Please try again.';

  @override
  String get backupRestoreFailed =>
      'Couldn\'t restore your backup. Please try again.';

  @override
  String get backupFailedNetwork =>
      'Couldn\'t reach the backup service. Check your connection and try again.';

  @override
  String get backupNoBackup => 'There\'s no backup on this account yet.';

  @override
  String get backupNewerVersion =>
      'This backup was made with a newer version of the app. Update it to restore.';

  @override
  String get backupUnreadable => 'This backup can\'t be read.';

  @override
  String get backupUnavailable => 'Backups aren\'t available right now.';

  @override
  String get backupStepPreparing => 'Preparing your backup…';

  @override
  String get backupStepUploading => 'Uploading your backup';

  @override
  String get backupStepDownloading => 'Downloading your backup';

  @override
  String get backupStepRestoring => 'Restoring your data…';

  @override
  String get backupKeepOpen => 'Keep this page open until it\'s done.';

  @override
  String get backupWaitToLeave => 'Wait until it\'s done to leave this page.';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingHaveAccount => 'Already have an account?';

  @override
  String onboardingSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get onboardingRestore => 'Restore your backup';

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameMessage => 'It\'s how Mindflow greets you.';

  @override
  String get onboardingNoBackup =>
      'You\'re signed in, but there\'s no backup yet. Let\'s set up your profile.';

  @override
  String get accountLogoutSubtitleBackedUp =>
      'Clear this device and sign out. Your backup stays in your account.';

  @override
  String accountLogoutMessageBackedUp(String date) {
    return 'Everything on this device will be removed and you\'ll be signed out. Your backup from $date stays in your account, so you can restore it when you sign in again. Changes made after it aren\'t in it.';
  }

  @override
  String get accountLogoutMessageNoBackup =>
      'Everything on this device will be removed and you\'ll be signed out. You haven\'t backed up yet, so it will be gone for good. Back up first to keep it.';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteSubtitle =>
      'Delete your account, its backup and everything on this device';

  @override
  String get accountDeleteTitle => 'Delete your account?';

  @override
  String get accountDeleteMessage =>
      'Your account, its backup and everything on this device will be deleted for good. You\'ll sign in once more to confirm it\'s you.';

  @override
  String get accountDeleteAction => 'Delete';

  @override
  String get accountDeleted => 'Your account was deleted';

  @override
  String get accountDeleteError =>
      'Couldn\'t delete your account. Please try again.';

  @override
  String get accountDeleteErrorNetwork =>
      'Couldn\'t reach the account service. Check your connection and try again.';

  @override
  String get accountDeleteWrongAccount =>
      'To confirm, sign in with the account you\'re deleting.';

  @override
  String get backupAuto => 'Back up automatically';

  @override
  String get backupAutoSubtitle => 'Keeps your backup up to date as you learn';

  @override
  String get learnLanguageTitle => 'Practice a language';

  @override
  String get learnLanguageMessage =>
      'A path of lessons that read phrases aloud and check how you say them.';

  @override
  String get learnLanguagePickerMessage =>
      'Pick the language to speak. Mindflow plans the lessons, starting from everyday phrases.';

  @override
  String learnLanguageGoal(String language) {
    return 'Learn to speak $language';
  }

  @override
  String get attachTooltip => 'Attach a photo or PDF';

  @override
  String get attachTitle => 'Add a photo or PDF';

  @override
  String get attachMessage =>
      'A page, a diagram, your notes, something you saw: ask about it, or send it on its own to have it explained.';

  @override
  String get attachCamera => 'Take a photo';

  @override
  String get attachPhoto => 'Choose a photo';

  @override
  String get attachPdf => 'Choose a PDF';

  @override
  String get attachTooLarge => 'That file is too big. Pick one under 10 MB.';

  @override
  String get attachError => 'Couldn\'t open the file. Please try again.';

  @override
  String get attachRemove => 'Remove attachment';

  @override
  String get attachedPhoto => 'Attached photo';
}
