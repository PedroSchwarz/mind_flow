import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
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
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// Application title shown in the OS task switcher
  ///
  /// In en, this message translates to:
  /// **'Mindflow'**
  String get appTitle;

  /// App bar subtitle of the home page, below the greeting
  ///
  /// In en, this message translates to:
  /// **'What do you want to learn today?'**
  String get homeTitle;

  /// App bar title of the home page, greeting the user by the time of day
  ///
  /// In en, this message translates to:
  /// **'{period, select, morning{Good morning, {username}} afternoon{Good afternoon, {username}} other{Good evening, {username}}}'**
  String homeGreeting(String period, String username);

  /// Label of the text field where the user writes the message that starts a conversation
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageLabel;

  /// Hint shown inside the empty message text field
  ///
  /// In en, this message translates to:
  /// **'What do you want to talk about?'**
  String get messageHint;

  /// Button that sends the message and starts a conversation
  ///
  /// In en, this message translates to:
  /// **'Start conversation'**
  String get startConversation;

  /// Title above the skeleton shown while the answer is being generated
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get answerLoadingTitle;

  /// Title above the generated answer
  ///
  /// In en, this message translates to:
  /// **'Here\'\'s the answer'**
  String get answerTitle;

  /// Error shown when the device is offline or the request could not be sent
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t reach the server. Check your connection and try again.'**
  String get errorNetwork;

  /// Error shown when the Gemini API key is invalid or lacks permission
  ///
  /// In en, this message translates to:
  /// **'The AI service rejected the API key. Check GEMINI_API_KEY in your .env file.'**
  String get errorInvalidApiKey;

  /// Error shown when the Gemini rate limit or quota is exceeded
  ///
  /// In en, this message translates to:
  /// **'Too many requests right now. Please wait a moment and try again.'**
  String get errorQuotaExceeded;

  /// Error shown when Gemini is overloaded or failed internally
  ///
  /// In en, this message translates to:
  /// **'The AI service is busy. Please try again in a few seconds.'**
  String get errorUnavailable;

  /// Error shown when Gemini withholds the answer for safety reasons
  ///
  /// In en, this message translates to:
  /// **'This message can\'\'t be answered because it was flagged by the safety filters.'**
  String get errorBlocked;

  /// Error shown when Gemini returns an empty answer
  ///
  /// In en, this message translates to:
  /// **'No answer came back. Try rephrasing your message.'**
  String get errorEmptyAnswer;

  /// Generic error shown when the answer could not be generated
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnknown;

  /// App bar title of the onboarding page
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingTitle;

  /// Prompt above the username field during onboarding
  ///
  /// In en, this message translates to:
  /// **'What\'\'s your name?'**
  String get onboardingUsernamePrompt;

  /// Example name shown inside the empty username field
  ///
  /// In en, this message translates to:
  /// **'John Doe'**
  String get onboardingUsernameHint;

  /// Error shown when moving on with an empty username
  ///
  /// In en, this message translates to:
  /// **'Enter your name to continue'**
  String get onboardingUsernameError;

  /// Error shown when moving on without choosing an interest
  ///
  /// In en, this message translates to:
  /// **'Select at least one interest'**
  String get onboardingInterestsError;

  /// Button that goes to the previous onboarding step
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// Button that goes to the next onboarding step
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// Name of the technology interest
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get interestTechnology;

  /// Name of the health interest
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get interestHealth;

  /// Name of the fitness interest
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get interestFitness;

  /// Name of the movies interest
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get interestMovies;

  /// Name of the music interest
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get interestMusic;

  /// Name of the gaming interest
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get interestGaming;

  /// Name of the food interest
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get interestFood;

  /// How many interests are selected out of all available ones
  ///
  /// In en, this message translates to:
  /// **'You selected {selected} out of {total}'**
  String onboardingInterestsSelectedCount(int selected, int total);

  /// Button that selects every interest during onboarding
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get onboardingSelectAll;

  /// Error shown when the user profile could not be stored on the device
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t save your profile. Please try again.'**
  String get onboardingSaveError;

  /// Chip that unselects every interest filter on the home page
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get homeClearFilters;

  /// Header above the list of the most recent conversations on the home page
  ///
  /// In en, this message translates to:
  /// **'Recent conversations'**
  String get homeRecentConversations;

  /// Shown on the home page when the selected interest has no conversations yet
  ///
  /// In en, this message translates to:
  /// **'Start a conversation about: {interest}'**
  String homeStartConversation(String interest);

  /// Shown on the home page when no interest is selected and there are no conversations yet
  ///
  /// In en, this message translates to:
  /// **'No conversations yet. Start your first one.'**
  String get homeNoConversations;

  /// Generic cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Snackbar after a conversation is swiped away
  ///
  /// In en, this message translates to:
  /// **'Conversation deleted'**
  String get conversationDeleted;

  /// Snackbar after a lesson is swiped away
  ///
  /// In en, this message translates to:
  /// **'Lesson deleted'**
  String get lessonDeleted;

  /// Snackbar action that takes a deletion back
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Button and icon label that deletes a conversation
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get conversationDeleteAction;

  /// App bar title of the profile page
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// Tooltip of the avatar on the home page that opens the profile
  ///
  /// In en, this message translates to:
  /// **'Open profile'**
  String get profileOpen;

  /// Button that saves the profile changes
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSave;

  /// Shown when the profile changes could not be saved
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t save your changes. Please try again.'**
  String get profileSaveError;

  /// Button in the answer card that opens the conversation thread
  ///
  /// In en, this message translates to:
  /// **'Continue conversation'**
  String get continueConversation;

  /// Hint of the message field in a conversation thread
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get threadMessageHint;

  /// Tooltip of the button that sends a message in a conversation thread
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get threadSend;

  /// Shown when the opened conversation no longer exists
  ///
  /// In en, this message translates to:
  /// **'This conversation was deleted.'**
  String get threadNotFound;

  /// Above the latest answer of a past conversation: how many questions were asked after the first one
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 follow-up} other{{count} follow-ups}}'**
  String answerFollowUpCount(int count);

  /// Bottom navigation label of the home tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation label of the history tab
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// App bar title of the history page
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// Below the history title: how many conversations the list holds
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No conversations} =1{1 conversation} other{{count} conversations}}'**
  String historyConversationCount(int count);

  /// Header of the history conversations last active today
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get historyToday;

  /// Header of the history conversations last active yesterday
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get historyYesterday;

  /// Shown on the history page when no interest is selected and there are no conversations yet
  ///
  /// In en, this message translates to:
  /// **'Your conversations will show up here.'**
  String get historyNoConversations;

  /// Button next to the recent conversations header on the home page that opens the history tab
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get historySeeAll;

  /// Shown instead of an interest for conversations started without one
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get interestGeneral;

  /// Profile menu row and app bar title of the page that changes the username
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get profileUsername;

  /// Profile menu row and app bar title of the page that changes the interests
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get profileInterests;

  /// Profile menu row and app bar title of the page that manages the account and its data
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccount;

  /// Below the Account row in the profile menu
  ///
  /// In en, this message translates to:
  /// **'Log out and manage your data'**
  String get profileAccountSubtitle;

  /// Header of the account page section about the data kept on the device
  ///
  /// In en, this message translates to:
  /// **'Stored on this device'**
  String get accountStorageTitle;

  /// Explains where the user's data lives, on the account page
  ///
  /// In en, this message translates to:
  /// **'Your profile and conversations are only saved on this device.'**
  String get accountStorageMessage;

  /// Account page row that deletes every conversation
  ///
  /// In en, this message translates to:
  /// **'Clear conversation history'**
  String get accountClearHistory;

  /// Below the clear history row on the account page
  ///
  /// In en, this message translates to:
  /// **'Delete every conversation and keep your profile'**
  String get accountClearHistorySubtitle;

  /// Title of the dialog confirming that every conversation will be deleted
  ///
  /// In en, this message translates to:
  /// **'Clear conversation history?'**
  String get accountClearHistoryTitle;

  /// Body of the dialog confirming that every conversation will be deleted
  ///
  /// In en, this message translates to:
  /// **'Every conversation will be deleted permanently. Your profile stays.'**
  String get accountClearHistoryMessage;

  /// Dialog button that deletes every conversation
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get accountClearHistoryAction;

  /// Shown after every conversation was deleted
  ///
  /// In en, this message translates to:
  /// **'Conversation history cleared'**
  String get accountHistoryCleared;

  /// Shown when the conversations could not be deleted
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t clear the history. Please try again.'**
  String get accountClearHistoryError;

  /// Account page row and dialog button that logs the user out
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get accountLogout;

  /// Below the log out row on the account page
  ///
  /// In en, this message translates to:
  /// **'Remove your profile and conversations from this device'**
  String get accountLogoutSubtitle;

  /// Title of the dialog confirming the logout
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get accountLogoutTitle;

  /// Body of the dialog confirming the logout
  ///
  /// In en, this message translates to:
  /// **'Your profile and every conversation will be removed from this device, and you\'\'ll start over.'**
  String get accountLogoutMessage;

  /// Shown when the logout failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t log out. Please try again.'**
  String get accountLogoutError;

  /// Bottom navigation destination for guided lessons
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get navLearn;

  /// Title of the Learn tab
  ///
  /// In en, this message translates to:
  /// **'Learn something new'**
  String get learnTitle;

  /// Below the Learn tab title
  ///
  /// In en, this message translates to:
  /// **'Guided lessons at your level'**
  String get learnSubtitle;

  /// Header of the interest chips on the Learn tab
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get learnInterestTitle;

  /// Header of the level selector on the Learn tab
  ///
  /// In en, this message translates to:
  /// **'Your level'**
  String get learnLevelTitle;

  /// Learning level for someone new to a topic
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// Learning level for someone with some background
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get levelStudent;

  /// Learning level for an expert
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get levelExpert;

  /// Explains the beginner level below the level selector
  ///
  /// In en, this message translates to:
  /// **'Plain words, no jargon and plenty of examples.'**
  String get levelBeginnerDescription;

  /// Explains the student level below the level selector
  ///
  /// In en, this message translates to:
  /// **'The proper terms and the reasoning behind them.'**
  String get levelStudentDescription;

  /// Explains the expert level below the level selector
  ///
  /// In en, this message translates to:
  /// **'Precise and technical, with the nuances and trade-offs.'**
  String get levelExpertDescription;

  /// Label of the lesson topic field
  ///
  /// In en, this message translates to:
  /// **'What do you want to learn?'**
  String get learnTopicLabel;

  /// Hint of the lesson topic field
  ///
  /// In en, this message translates to:
  /// **'e.g. How do vaccines train the immune system?'**
  String get learnTopicHint;

  /// Button that starts a lesson
  ///
  /// In en, this message translates to:
  /// **'Start lesson'**
  String get learnStart;

  /// Header of the lesson list on the Learn tab
  ///
  /// In en, this message translates to:
  /// **'Your lessons'**
  String get learnLessonsTitle;

  /// Shown on the Learn tab when there are no lessons
  ///
  /// In en, this message translates to:
  /// **'Your lessons will show up here.'**
  String get learnNoLessons;

  /// Label of a lesson in lists, with its level
  ///
  /// In en, this message translates to:
  /// **'Lesson · {level}'**
  String lessonLevel(String level);

  /// Button that starts a lesson again after it failed
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get lessonRetry;

  /// Header of the key points under an answer
  ///
  /// In en, this message translates to:
  /// **'Key takeaways'**
  String get insightsTakeaways;

  /// Header of the suggested follow-up questions under an answer
  ///
  /// In en, this message translates to:
  /// **'Keep exploring'**
  String get insightsKeepExploring;

  /// Shown under an answer while its key takeaways are generated
  ///
  /// In en, this message translates to:
  /// **'Writing study notes…'**
  String get insightsWriting;

  /// Bottom navigation destination for reviewing cards
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get navReview;

  /// Thread page button that opens a quiz about the conversation
  ///
  /// In en, this message translates to:
  /// **'Quiz me'**
  String get quizAction;

  /// Title of the quiz page
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quizTitle;

  /// Shown while the quiz is generated
  ///
  /// In en, this message translates to:
  /// **'Writing your quiz…'**
  String get quizLoading;

  /// Which quiz question is shown
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String quizProgress(int current, int total);

  /// Shown after picking the right quiz answer
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get quizCorrect;

  /// Shown after picking a wrong quiz answer
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get quizIncorrect;

  /// Button that moves to the next quiz question
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get quizNext;

  /// Button after the last quiz question
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get quizFinish;

  /// Quiz score on the results
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} right'**
  String quizScore(int correct, int total);

  /// Results message for a perfect or near-perfect quiz
  ///
  /// In en, this message translates to:
  /// **'Excellent! You really know this.'**
  String get quizResultGreat;

  /// Results message for a good quiz
  ///
  /// In en, this message translates to:
  /// **'Nice work, with a few ideas to revisit.'**
  String get quizResultGood;

  /// Results message for a low quiz score
  ///
  /// In en, this message translates to:
  /// **'Good start. Review the cards to make it stick.'**
  String get quizResultLow;

  /// Results note: the quiz questions became review cards
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card added to Review} other{{count} cards added to Review}}'**
  String quizCardsAdded(int count);

  /// Button that generates another quiz
  ///
  /// In en, this message translates to:
  /// **'New quiz'**
  String get quizRetake;

  /// Button that closes the quiz results
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get quizDone;

  /// Button that generates the quiz again after it failed
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get quizRetry;

  /// Title of the Review tab
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewTitle;

  /// Below the Review title
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing due} =1{1 card due} other{{count} cards due}}'**
  String reviewDueCount(int count);

  /// Review tab title when there are no cards
  ///
  /// In en, this message translates to:
  /// **'No cards yet'**
  String get reviewEmptyTitle;

  /// Review tab message when there are no cards
  ///
  /// In en, this message translates to:
  /// **'Take a quiz from any conversation: its questions come back here, spaced out so they stick.'**
  String get reviewEmptyMessage;

  /// Review tab title when no card is due
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get reviewDoneTitle;

  /// When the next card is due, on the Review tab
  ///
  /// In en, this message translates to:
  /// **'The next card is due {date}.'**
  String reviewNextDue(String date);

  /// How many cards were reviewed since the tab was opened
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card reviewed} other{{count} cards reviewed}}'**
  String reviewSessionCount(int count);

  /// Button that reveals the back of a card
  ///
  /// In en, this message translates to:
  /// **'Show answer'**
  String get reviewShowAnswer;

  /// Below a card before its answer is shown
  ///
  /// In en, this message translates to:
  /// **'Try to recall the answer first.'**
  String get reviewRecallPrompt;

  /// Grade: the card was forgotten
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get reviewAgain;

  /// Grade: recalled with difficulty
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get reviewHard;

  /// Grade: recalled
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get reviewGood;

  /// Grade: recalled effortlessly
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get reviewEasy;

  /// When a card comes back, in minutes, under a grade button
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String reviewInMinutes(int count);

  /// When a card comes back, in days, under a grade button
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String reviewInDays(int count);

  /// Cards due still to review
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String reviewRemaining(int count);

  /// Profile menu row that opens the progress page
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get profileProgress;

  /// Below the Progress row in the profile menu
  ///
  /// In en, this message translates to:
  /// **'Your streak, quizzes and cards'**
  String get profileProgressSubtitle;

  /// Title of the progress page
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// Days in a row with some learning
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No streak yet} =1{1-day streak} other{{count}-day streak}}'**
  String progressStreak(int count);

  /// Below the streak
  ///
  /// In en, this message translates to:
  /// **'Learn something every day to keep it going.'**
  String get progressStreakMessage;

  /// Progress stat: every question asked
  ///
  /// In en, this message translates to:
  /// **'Questions asked'**
  String get progressQuestions;

  /// Progress stat: lessons started
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get progressLessons;

  /// Progress stat: quizzes finished
  ///
  /// In en, this message translates to:
  /// **'Quizzes taken'**
  String get progressQuizzes;

  /// Progress stat: share of right quiz answers
  ///
  /// In en, this message translates to:
  /// **'Quiz accuracy'**
  String get progressAccuracy;

  /// Progress stat: cards remembered for 3 weeks or more
  ///
  /// In en, this message translates to:
  /// **'Cards mastered'**
  String get progressCardsMastered;

  /// Progress stat: cards to review now
  ///
  /// In en, this message translates to:
  /// **'Cards due'**
  String get progressCardsDue;

  /// Mastered cards out of all of them
  ///
  /// In en, this message translates to:
  /// **'{mastered} of {total}'**
  String progressMasteredOf(int mastered, int total);

  /// Header of the conversations per interest
  ///
  /// In en, this message translates to:
  /// **'By topic'**
  String get progressByTopic;

  /// Shown when no conversation has an interest
  ///
  /// In en, this message translates to:
  /// **'Ask about one of your interests to see it here.'**
  String get progressNoTopics;

  /// Profile menu row and app bar title of the page that sets up review reminders
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get profileReminders;

  /// Below the Reminders row in the profile menu
  ///
  /// In en, this message translates to:
  /// **'Get a nudge when cards are due'**
  String get profileRemindersSubtitle;

  /// App bar title of the reminder settings page
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersTitle;

  /// Switch that turns the daily review reminder on or off
  ///
  /// In en, this message translates to:
  /// **'Review reminders'**
  String get remindersEnabled;

  /// Below the review reminders switch
  ///
  /// In en, this message translates to:
  /// **'Once a day, only when cards are due'**
  String get remindersEnabledSubtitle;

  /// Row that picks the time of day of the reminder
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get remindersTime;

  /// Shown when turning reminders on but notifications are not allowed
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Mindflow. Turn them on in your device settings to get reminders.'**
  String get remindersPermissionDenied;

  /// Title of the review reminder notification
  ///
  /// In en, this message translates to:
  /// **'Time to review'**
  String get reminderNotificationTitle;

  /// Body of the review reminder notification: how many cards are due
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card is ready. A quick review keeps it fresh.} other{{count} cards are ready. A quick review keeps them fresh.}}'**
  String reminderNotificationBody(int count);

  /// Header of an answer's diagram when it has no title of its own
  ///
  /// In en, this message translates to:
  /// **'Diagram'**
  String get diagramTitle;

  /// Tooltip of the button that opens a diagram full screen
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get diagramExpand;

  /// Below a diagram whose steps can be tapped
  ///
  /// In en, this message translates to:
  /// **'Tap a step to learn more about it'**
  String get diagramTapHint;

  /// Follow-up question sent when a diagram step is tapped
  ///
  /// In en, this message translates to:
  /// **'Explain “{step}” in more detail'**
  String diagramExplainNode(String step);

  /// Screen reader hint of a diagram step: the steps its arrows point to
  ///
  /// In en, this message translates to:
  /// **'Leads to {steps}'**
  String diagramLeadsTo(String steps);

  /// Header of the note under the level selector that suggests a level
  ///
  /// In en, this message translates to:
  /// **'Suggested from your quizzes'**
  String get levelSuggestionTitle;

  /// Level suggestion after doing well: the next level up
  ///
  /// In en, this message translates to:
  /// **'{percent}% right in your last {count} {level} quizzes. You\'\'re ready for {next}.'**
  String levelSuggestionStepUp(
    int percent,
    int count,
    String level,
    String next,
  );

  /// Level suggestion after struggling: the level below
  ///
  /// In en, this message translates to:
  /// **'{percent}% right in your last {count} {level} quizzes. {next} should feel better.'**
  String levelSuggestionStepDown(
    int percent,
    int count,
    String level,
    String next,
  );

  /// Level suggestion to stay at the same level
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{percent}% right in your last {level} quiz. {level} fits you for now.} other{{percent}% right in your last {count} {level} quizzes. {level} fits you.}}'**
  String levelSuggestionKeep(int percent, int count, String level);

  /// Level suggestion when quizzes go well but review cards are forgotten
  ///
  /// In en, this message translates to:
  /// **'{percent}% right in your quizzes, but some review cards keep slipping. Stay at {level} and review them first.'**
  String levelSuggestionReviewFirst(int percent, String level);

  /// Button that switches to the suggested level
  ///
  /// In en, this message translates to:
  /// **'Use {level}'**
  String levelSuggestionUse(String level);

  /// Button on the Learn tab that turns the topic into a learning path
  ///
  /// In en, this message translates to:
  /// **'Plan a learning path'**
  String get learnPlanPath;

  /// Header of the learning paths on the Learn tab
  ///
  /// In en, this message translates to:
  /// **'Your paths'**
  String get learnPathsTitle;

  /// On a learning path card: the step to take next
  ///
  /// In en, this message translates to:
  /// **'Next: {step}'**
  String learnPathNext(String step);

  /// Progress of a learning path
  ///
  /// In en, this message translates to:
  /// **'{passed} of {total} steps passed'**
  String pathStepsPassed(int passed, int total);

  /// Progress of a learning path with every step passed
  ///
  /// In en, this message translates to:
  /// **'Path complete'**
  String get pathComplete;

  /// Below the steps of a completed learning path
  ///
  /// In en, this message translates to:
  /// **'You passed every step. Nicely done.'**
  String get pathCompleteMessage;

  /// Shown while the model plans a learning path
  ///
  /// In en, this message translates to:
  /// **'Planning your path…'**
  String get pathPlanning;

  /// Shown when a learning path was deleted or can't be opened
  ///
  /// In en, this message translates to:
  /// **'This learning path no longer exists.'**
  String get pathNotFound;

  /// Button that plans the learning path again after a failure
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pathRetry;

  /// Screen reader label of a learning path step
  ///
  /// In en, this message translates to:
  /// **'Step {number}'**
  String pathStepLabel(int number);

  /// Button that starts the lesson of a learning path step
  ///
  /// In en, this message translates to:
  /// **'Start lesson'**
  String get pathStartLesson;

  /// Button that opens the started lesson of a learning path step
  ///
  /// In en, this message translates to:
  /// **'Continue lesson'**
  String get pathContinueLesson;

  /// Button that opens the lesson of a passed learning path step
  ///
  /// In en, this message translates to:
  /// **'Open lesson'**
  String get pathOpenLesson;

  /// Button that starts the quiz that can pass a learning path step
  ///
  /// In en, this message translates to:
  /// **'Take the quiz'**
  String get pathTakeQuiz;

  /// A passed learning path step and its best quiz score
  ///
  /// In en, this message translates to:
  /// **'Passed with {percent}%'**
  String pathPassedWith(int percent);

  /// How to pass a learning path step
  ///
  /// In en, this message translates to:
  /// **'Get {percent}% on its quiz to unlock the next step.'**
  String pathPassHint(int percent);

  /// A learning path step's best quiz score, below what passes
  ///
  /// In en, this message translates to:
  /// **'Best so far: {best}%. {percent}% unlocks the next step.'**
  String pathBestScore(int best, int percent);

  /// A locked learning path step
  ///
  /// In en, this message translates to:
  /// **'Pass the step above to unlock it.'**
  String get pathLocked;

  /// Tooltip of the button that deletes a learning path
  ///
  /// In en, this message translates to:
  /// **'Delete path'**
  String get pathDelete;

  /// Title of the dialog confirming a learning path deletion
  ///
  /// In en, this message translates to:
  /// **'Delete this path?'**
  String get pathDeleteTitle;

  /// Message of the dialog confirming a learning path deletion
  ///
  /// In en, this message translates to:
  /// **'Its steps and progress will be deleted. Its lessons stay in Your lessons.'**
  String get pathDeleteMessage;

  /// Confirms deleting a learning path
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pathDeleteAction;

  /// Quiz result on a learning path lesson that unlocked the next step
  ///
  /// In en, this message translates to:
  /// **'Step passed. Next up: {step}'**
  String quizPathStepPassed(String step);

  /// Quiz result on a learning path lesson that was passed, with no step left to unlock
  ///
  /// In en, this message translates to:
  /// **'Step passed.'**
  String get quizPathStepPassedAlone;

  /// Quiz result that completed a learning path
  ///
  /// In en, this message translates to:
  /// **'Path complete: you passed every step.'**
  String get quizPathComplete;

  /// Quiz result on a learning path lesson that didn't pass it
  ///
  /// In en, this message translates to:
  /// **'{percent}% passes this step. Review the lesson and try again.'**
  String quizPathNotPassed(int percent);

  /// Below the streak once today's goal is met
  ///
  /// In en, this message translates to:
  /// **'Daily goal reached. See you tomorrow!'**
  String get goalReachedToday;

  /// Below the streak: what's left of today's goal
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more action to reach today\'\'s goal.} other{{count} more actions to reach today\'\'s goal.}}'**
  String goalRemaining(int count);

  /// Explains the daily goal on the progress page
  ///
  /// In en, this message translates to:
  /// **'Daily goal: {count} actions. Each question, quiz and card review counts.'**
  String goalDescription(int count);

  /// Button that opens the daily goal picker
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get goalChange;

  /// Title of the daily goal picker
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get goalPickerTitle;

  /// Smallest daily goal
  ///
  /// In en, this message translates to:
  /// **'Casual'**
  String get goalCasual;

  /// Middle daily goal
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get goalRegular;

  /// Largest daily goal
  ///
  /// In en, this message translates to:
  /// **'Serious'**
  String get goalSerious;

  /// How many learning actions a daily goal asks for
  ///
  /// In en, this message translates to:
  /// **'{count} actions a day'**
  String goalActionsPerDay(int count);

  /// Screen reader value of a day that reached the daily goal
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get goalDayMet;

  /// Screen reader value of a day below the daily goal
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No learning} =1{1 action} other{{count} actions}}'**
  String goalDayActions(int count);

  /// Screen reader value of the streak chip on Home
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} actions today'**
  String goalTodayOf(int done, int goal);

  /// Selection menu item that explains the selected text
  ///
  /// In en, this message translates to:
  /// **'Explain'**
  String get explainAction;

  /// Shown while a selection's explanation is written
  ///
  /// In en, this message translates to:
  /// **'Explaining…'**
  String get explainWriting;

  /// Button that explains the selection again after a failure
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get explainRetry;

  /// Button that keeps the explained phrase as a review card
  ///
  /// In en, this message translates to:
  /// **'Save as card'**
  String get explainSaveCard;

  /// Shown once the explained phrase was saved as a review card
  ///
  /// In en, this message translates to:
  /// **'Saved to Review'**
  String get explainCardSaved;

  /// Shown when the review card could not be saved
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t save. Try again'**
  String get explainCardFailed;

  /// Button that asks about the selection in the conversation
  ///
  /// In en, this message translates to:
  /// **'Ask in the thread'**
  String get explainAskInThread;

  /// Tooltip of the button that shares the conversation as a PDF
  ///
  /// In en, this message translates to:
  /// **'Share as PDF'**
  String get exportAction;

  /// Shown when the conversation could not be exported
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t create the PDF. Please try again.'**
  String get exportFailed;

  /// Footer of every page of an exported PDF
  ///
  /// In en, this message translates to:
  /// **'Exported from Mindflow on {date}'**
  String exportFooter(String date);

  /// Page number in the footer of an exported PDF
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String exportPage(int page, int total);

  /// In an exported PDF: what a conversation that isn't a lesson is called
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get exportConversation;

  /// Filter chip that shows every interest
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// Label above the question field on Home
  ///
  /// In en, this message translates to:
  /// **'Ask anything'**
  String get homeAskLabel;

  /// Button that sends the question on Home
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get homeAsk;

  /// Next to the Ask button on Home
  ///
  /// In en, this message translates to:
  /// **'Answers come with study notes you can quiz yourself on.'**
  String get homeAskHelper;

  /// Home section with shortcuts to Review and Learn
  ///
  /// In en, this message translates to:
  /// **'Keep learning'**
  String get homeKeepLearning;

  /// Shortcut to the Learn tab
  ///
  /// In en, this message translates to:
  /// **'Start a lesson'**
  String get homeQuickLearn;

  /// Under the disabled lesson buttons while the topic is empty
  ///
  /// In en, this message translates to:
  /// **'Type what you want to learn to start.'**
  String get learnStartHint;

  /// Under the right option once a quiz answer is revealed
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get quizOptionCorrect;

  /// Under the wrong option the learner picked
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get quizOptionYours;

  /// Quiz results button that opens Review, where missed questions are due now
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Review the missed card} other{Review {count} missed cards}}'**
  String quizReviewMissed(int count);

  /// Review tab button when every card is done
  ///
  /// In en, this message translates to:
  /// **'Learn something new'**
  String get reviewLearnSomethingNew;

  /// Onboarding progress
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStepOf(int current, int total);

  /// Title of the first onboarding step
  ///
  /// In en, this message translates to:
  /// **'Welcome to Mindflow'**
  String get onboardingWelcomeTitle;

  /// Below the first onboarding title
  ///
  /// In en, this message translates to:
  /// **'Ask anything, learn at your level, then lock it in with quizzes and review cards.'**
  String get onboardingWelcomeMessage;

  /// Title of the interests onboarding step
  ///
  /// In en, this message translates to:
  /// **'What are you curious about?'**
  String get onboardingInterestsTitle;

  /// Below the interests onboarding title
  ///
  /// In en, this message translates to:
  /// **'Pick a few topics. Lessons and suggestions lean on them, and you can change them anytime.'**
  String get onboardingInterestsMessage;

  /// Button to the next onboarding step
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// Heading of the page that edits the username
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get profileUsernameTitle;

  /// Below the username page heading
  ///
  /// In en, this message translates to:
  /// **'Mindflow greets you by this name on Home.'**
  String get profileUsernameMessage;

  /// Below the daily goal picker title
  ///
  /// In en, this message translates to:
  /// **'Each question, quiz and card review counts toward it.'**
  String get goalPickerMessage;

  /// Under the interests on onboarding while none is picked
  ///
  /// In en, this message translates to:
  /// **'Pick at least one to continue.'**
  String get onboardingInterestsHint;

  /// Title of the starter questions card on an empty Home
  ///
  /// In en, this message translates to:
  /// **'Not sure where to start?'**
  String get homeStarterTitle;

  /// Below the starter questions title
  ///
  /// In en, this message translates to:
  /// **'Tap a question to ask it. Answers come with study notes and a quiz.'**
  String get homeStarterMessage;

  /// Starter question about technology
  ///
  /// In en, this message translates to:
  /// **'How does the internet actually move data?'**
  String get starterTechnology1;

  /// Starter question about technology
  ///
  /// In en, this message translates to:
  /// **'What makes a password hard to crack?'**
  String get starterTechnology2;

  /// Starter question about health
  ///
  /// In en, this message translates to:
  /// **'How does sleep affect memory?'**
  String get starterHealth1;

  /// Starter question about health
  ///
  /// In en, this message translates to:
  /// **'How does a vaccine train the immune system?'**
  String get starterHealth2;

  /// Starter question about fitness
  ///
  /// In en, this message translates to:
  /// **'Why do muscles get sore after a workout?'**
  String get starterFitness1;

  /// Starter question about fitness
  ///
  /// In en, this message translates to:
  /// **'Should I stretch before or after exercise?'**
  String get starterFitness2;

  /// Starter question about movies
  ///
  /// In en, this message translates to:
  /// **'How does film music build tension?'**
  String get starterMovies1;

  /// Starter question about movies
  ///
  /// In en, this message translates to:
  /// **'What does a film editor actually do?'**
  String get starterMovies2;

  /// Starter question about music
  ///
  /// In en, this message translates to:
  /// **'Why do minor chords sound sad?'**
  String get starterMusic1;

  /// Starter question about music
  ///
  /// In en, this message translates to:
  /// **'How does tempo change a song\'\'s mood?'**
  String get starterMusic2;

  /// Starter question about gaming
  ///
  /// In en, this message translates to:
  /// **'What makes a game\'\'s difficulty feel fair?'**
  String get starterGaming1;

  /// Starter question about gaming
  ///
  /// In en, this message translates to:
  /// **'How do games generate random worlds?'**
  String get starterGaming2;

  /// Starter question about food
  ///
  /// In en, this message translates to:
  /// **'Why does bread rise?'**
  String get starterFood1;

  /// Starter question about food
  ///
  /// In en, this message translates to:
  /// **'What happens when food caramelizes?'**
  String get starterFood2;

  /// Quiz results: title of the offer to turn on review reminders
  ///
  /// In en, this message translates to:
  /// **'Get a nudge when these are due?'**
  String get reminderOfferTitle;

  /// Quiz results: why to turn on review reminders
  ///
  /// In en, this message translates to:
  /// **'Once a day, only when cards are waiting. You can change it in Profile.'**
  String get reminderOfferMessage;

  /// Quiz results: button that turns on review reminders
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderOfferAccept;

  /// Quiz results: button that dismisses the reminder offer
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get reminderOfferDismiss;

  /// Quiz results: dismisses the reminder offer after the permission was denied
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get reminderOfferOk;

  /// Quiz results: confirms review reminders are on
  ///
  /// In en, this message translates to:
  /// **'Reminders on. We\'\'ll nudge you at {time} when cards are due.'**
  String reminderOfferEnabled(String time);

  /// Interests grid: last tile, opens the sheet to make a topic
  ///
  /// In en, this message translates to:
  /// **'Add topic'**
  String get topicAdd;

  /// Topic editor: title when making a topic
  ///
  /// In en, this message translates to:
  /// **'New topic'**
  String get topicNewTitle;

  /// Topic editor: title when changing a topic the learner made
  ///
  /// In en, this message translates to:
  /// **'Edit topic'**
  String get topicEditTitle;

  /// Topic editor: subtitle under the title
  ///
  /// In en, this message translates to:
  /// **'Name it, then pick an icon and a color.'**
  String get topicEditorMessage;

  /// Topic editor: label above the name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get topicNameLabel;

  /// Topic editor: placeholder in the name field
  ///
  /// In en, this message translates to:
  /// **'e.g. Chess, History, Investing'**
  String get topicNameHint;

  /// Topic editor: error when the name matches another topic
  ///
  /// In en, this message translates to:
  /// **'You already have a topic with this name.'**
  String get topicNameTaken;

  /// Topic editor: label above the icon picker
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get topicIconLabel;

  /// Topic editor: label above the color swatches
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get topicColorLabel;

  /// Topic editor: button that saves a new topic
  ///
  /// In en, this message translates to:
  /// **'Add topic'**
  String get topicCreate;

  /// Topic editor: button that saves changes to a topic
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get topicSave;

  /// Topic editor: error when the topic could not be stored
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t save the topic. Please try again.'**
  String get topicSaveError;

  /// Topic editor: button that deletes the topic being edited
  ///
  /// In en, this message translates to:
  /// **'Delete topic'**
  String get topicDelete;

  /// Dialog title before deleting a topic
  ///
  /// In en, this message translates to:
  /// **'Delete this topic?'**
  String get topicDeleteTitle;

  /// Dialog message before deleting a topic
  ///
  /// In en, this message translates to:
  /// **'Its conversations, cards and paths stay, without a topic.'**
  String get topicDeleteMessage;

  /// Interests grid: accessibility label of a custom topic's edit button
  ///
  /// In en, this message translates to:
  /// **'Edit {topic}'**
  String topicEdit(String topic);

  /// Interests grid: shown instead of the add tile once the limit is reached
  ///
  /// In en, this message translates to:
  /// **'You can make up to {count} topics.'**
  String topicLimitReached(int count);

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get topicColorBlue;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get topicColorGreen;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get topicColorOrange;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get topicColorRed;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get topicColorPink;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get topicColorPurple;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get topicColorAmber;

  /// Topic editor: name of a color swatch, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get topicColorTeal;

  /// Title of the sheet that picks the language a learning path practices speaking
  ///
  /// In en, this message translates to:
  /// **'Speaking practice'**
  String get speakingPracticeTitle;

  /// Explains speaking practice in the language picker
  ///
  /// In en, this message translates to:
  /// **'New lessons mark phrases in this language: tap one to hear it.'**
  String get speakingPracticeMessage;

  /// Language picker option that turns speaking practice off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get speakingPracticeOff;

  /// Chip on a learning path showing the language it practices speaking; tap to change
  ///
  /// In en, this message translates to:
  /// **'Speaking practice · {language}'**
  String speakingPracticeChip(String language);

  /// Screen reader label of a phrase in a lesson; tapping it opens practice for it
  ///
  /// In en, this message translates to:
  /// **'Practice: {phrase}'**
  String speakPhrase(String phrase);

  /// Shown when a phrase can't be read aloud because the device has no voice for its language
  ///
  /// In en, this message translates to:
  /// **'This device has no {language} voice. Add one in your text-to-speech settings.'**
  String speechVoiceMissing(String language);

  /// Practice sheet: explains what to do with the phrase
  ///
  /// In en, this message translates to:
  /// **'Listen, then say it yourself to hear how close you got.'**
  String get practiceHint;

  /// Practice sheet: button that reads the phrase aloud
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get practiceListen;

  /// Practice sheet: button that starts recording the learner saying the phrase
  ///
  /// In en, this message translates to:
  /// **'Say it'**
  String get practiceRecord;

  /// Practice sheet: button that stops recording and checks the pronunciation
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get practiceStop;

  /// Practice sheet: shown while recording
  ///
  /// In en, this message translates to:
  /// **'Listening… tap Stop when finished.'**
  String get practiceRecording;

  /// Practice sheet: shown while the recording is rated
  ///
  /// In en, this message translates to:
  /// **'Checking your pronunciation…'**
  String get practiceChecking;

  /// Practice sheet: rating when the phrase was said well
  ///
  /// In en, this message translates to:
  /// **'Sounds good!'**
  String get practiceRatingGood;

  /// Practice sheet: rating when the phrase was understandable with a sound or two off
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get practiceRatingClose;

  /// Practice sheet: rating when the phrase was hard to understand
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get practiceRatingTryAgain;

  /// Practice sheet: what the learner said, as it was heard
  ///
  /// In en, this message translates to:
  /// **'Heard: “{text}”'**
  String practiceHeard(String text);

  /// Practice sheet: the recording had no speech
  ///
  /// In en, this message translates to:
  /// **'No speech was heard.'**
  String get practiceHeardNothing;

  /// Practice sheet: microphone permission was denied
  ///
  /// In en, this message translates to:
  /// **'Mindflow needs the microphone to hear you. Allow it in Settings.'**
  String get practiceMicrophoneDenied;

  /// Quiz: shown under a question answered by speaking
  ///
  /// In en, this message translates to:
  /// **'Say your answer aloud.'**
  String get quizSayIt;

  /// Quiz: button that answers a spoken question by picking an option instead
  ///
  /// In en, this message translates to:
  /// **'Can\'\'t speak now'**
  String get quizCantSpeak;

  /// Sign-in button for a Google account
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInWithGoogle;

  /// Sign-in button for an Apple account
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get signInWithApple;

  /// Heading of the optional sign-in step of onboarding
  ///
  /// In en, this message translates to:
  /// **'Take your learning anywhere'**
  String get onboardingAccountTitle;

  /// Why to sign in, on the onboarding sign-in step
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your lessons, paths and review cards in sync on all your devices.'**
  String get onboardingAccountMessage;

  /// Under the sign-in buttons: skipping isn't final
  ///
  /// In en, this message translates to:
  /// **'You can sign in later from your account.'**
  String get onboardingAccountLater;

  /// Finishes onboarding without signing in
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get onboardingSkip;

  /// Signing in failed for an unknown reason
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t sign you in. Please try again.'**
  String get signInFailed;

  /// Signing in failed without a connection
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t reach the sign-in service. Check your connection and try again.'**
  String get signInFailedNetwork;

  /// The sign-in method isn't set up or was refused
  ///
  /// In en, this message translates to:
  /// **'This way of signing in isn\'\'t available right now.'**
  String get signInUnavailable;

  /// Account page card title when signed out
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get accountSignInTitle;

  /// Account page card message when signed out
  ///
  /// In en, this message translates to:
  /// **'Back up your lessons, paths and review cards to your account, and restore them on any device.'**
  String get accountSignInMessage;

  /// Label above the signed-in account's name or email
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get accountSignedIn;

  /// Account page heading above backing up and restoring
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupTitle;

  /// Account page row that uploads the device's data to the account
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get backupNow;

  /// Below Back up now: when the account's backup was made
  ///
  /// In en, this message translates to:
  /// **'Last backup: {date}'**
  String backupLast(String date);

  /// Below Back up now: the account has no backup
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get backupNever;

  /// Below Back up now: while the last backup is looked up
  ///
  /// In en, this message translates to:
  /// **'Looking for your backup…'**
  String get backupChecking;

  /// Below Back up now: the last backup couldn't be looked up
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t check your last backup'**
  String get backupCheckFailed;

  /// Account page row that replaces the device's data with the backup
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get backupRestore;

  /// Below Restore from backup
  ///
  /// In en, this message translates to:
  /// **'Replace what\'\'s on this device with your backup'**
  String get backupRestoreSubtitle;

  /// Title of the dialog confirming a restore
  ///
  /// In en, this message translates to:
  /// **'Restore from backup?'**
  String get backupRestoreTitle;

  /// Message of the dialog confirming a restore
  ///
  /// In en, this message translates to:
  /// **'Your profile, daily goal, reminder time, conversations, paths, topics and review cards on this device will be replaced with the ones in your backup.'**
  String get backupRestoreMessage;

  /// Confirm button of the restore dialog
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestoreAction;

  /// Snackbar after a backup
  ///
  /// In en, this message translates to:
  /// **'Backed up'**
  String get backupDone;

  /// Snackbar after a restore
  ///
  /// In en, this message translates to:
  /// **'Restored from your backup'**
  String get backupRestored;

  /// Snackbar when a backup fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t back up. Please try again.'**
  String get backupFailed;

  /// Snackbar when a restore fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t restore your backup. Please try again.'**
  String get backupRestoreFailed;

  /// Snackbar when a backup or restore can't connect
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t reach the backup service. Check your connection and try again.'**
  String get backupFailedNetwork;

  /// Snackbar when restoring an account without a backup
  ///
  /// In en, this message translates to:
  /// **'There\'\'s no backup on this account yet.'**
  String get backupNoBackup;

  /// Snackbar when the backup comes from a newer app version
  ///
  /// In en, this message translates to:
  /// **'This backup was made with a newer version of the app. Update it to restore.'**
  String get backupNewerVersion;

  /// Snackbar when the backup is damaged
  ///
  /// In en, this message translates to:
  /// **'This backup can\'\'t be read.'**
  String get backupUnreadable;

  /// Snackbar when backups can't be used
  ///
  /// In en, this message translates to:
  /// **'Backups aren\'\'t available right now.'**
  String get backupUnavailable;

  /// While a backup reads and compresses the data
  ///
  /// In en, this message translates to:
  /// **'Preparing your backup…'**
  String get backupStepPreparing;

  /// While a backup uploads; the percent is shown beside it
  ///
  /// In en, this message translates to:
  /// **'Uploading your backup'**
  String get backupStepUploading;

  /// While a restore downloads; the percent is shown beside it
  ///
  /// In en, this message translates to:
  /// **'Downloading your backup'**
  String get backupStepDownloading;

  /// While a restore writes the backup over the device's data
  ///
  /// In en, this message translates to:
  /// **'Restoring your data…'**
  String get backupStepRestoring;

  /// Below the backup or restore progress bar
  ///
  /// In en, this message translates to:
  /// **'Keep this page open until it\'\'s done.'**
  String get backupKeepOpen;

  /// Snackbar when trying to leave the page during a backup or restore
  ///
  /// In en, this message translates to:
  /// **'Wait until it\'\'s done to leave this page.'**
  String get backupWaitToLeave;

  /// Welcome screen button that starts setting up a new profile
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// Welcome screen label above the sign-in buttons
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get onboardingHaveAccount;

  /// Welcome screen, when already signed in, above the restore button
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String onboardingSignedInAs(String name);

  /// Welcome screen button that restores the signed-in account's backup
  ///
  /// In en, this message translates to:
  /// **'Restore your backup'**
  String get onboardingRestore;

  /// Name step title when the welcome screen came first
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onboardingNameTitle;

  /// Name step message when the welcome screen came first
  ///
  /// In en, this message translates to:
  /// **'It\'\'s how Mindflow greets you.'**
  String get onboardingNameMessage;

  /// Name step message after signing in to an account without a backup
  ///
  /// In en, this message translates to:
  /// **'You\'\'re signed in, but there\'\'s no backup yet. Let\'\'s set up your profile.'**
  String get onboardingNoBackup;

  /// Below Log out when the account has a backup
  ///
  /// In en, this message translates to:
  /// **'Clear this device and sign out. Your backup stays in your account.'**
  String get accountLogoutSubtitleBackedUp;

  /// Log out dialog when the account has a backup
  ///
  /// In en, this message translates to:
  /// **'Everything on this device will be removed and you\'\'ll be signed out. Your backup from {date} stays in your account, so you can restore it when you sign in again. Changes made after it aren\'\'t in it.'**
  String accountLogoutMessageBackedUp(String date);

  /// Log out dialog when signed in without a backup
  ///
  /// In en, this message translates to:
  /// **'Everything on this device will be removed and you\'\'ll be signed out. You haven\'\'t backed up yet, so it will be gone for good. Back up first to keep it.'**
  String get accountLogoutMessageNoBackup;

  /// Account page row that deletes the account
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDelete;

  /// Below Delete account
  ///
  /// In en, this message translates to:
  /// **'Delete your account, its backup and everything on this device'**
  String get accountDeleteSubtitle;

  /// Title of the dialog confirming account deletion
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get accountDeleteTitle;

  /// Message of the dialog confirming account deletion
  ///
  /// In en, this message translates to:
  /// **'Your account, its backup and everything on this device will be deleted for good. You\'\'ll sign in once more to confirm it\'\'s you.'**
  String get accountDeleteMessage;

  /// Confirm button of the account deletion dialog
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get accountDeleteAction;

  /// Snackbar after the account is deleted
  ///
  /// In en, this message translates to:
  /// **'Your account was deleted'**
  String get accountDeleted;

  /// Snackbar when deleting the account fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t delete your account. Please try again.'**
  String get accountDeleteError;

  /// Snackbar when deleting the account can't connect
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t reach the account service. Check your connection and try again.'**
  String get accountDeleteErrorNetwork;

  /// Snackbar when the learner confirmed with another account
  ///
  /// In en, this message translates to:
  /// **'To confirm, sign in with the account you\'\'re deleting.'**
  String get accountDeleteWrongAccount;

  /// Account page switch that backs up on its own after changes
  ///
  /// In en, this message translates to:
  /// **'Back up automatically'**
  String get backupAuto;

  /// Below Back up automatically
  ///
  /// In en, this message translates to:
  /// **'Keeps your backup up to date as you learn'**
  String get backupAutoSubtitle;

  /// Learn tab card, and the title of its language picker
  ///
  /// In en, this message translates to:
  /// **'Practice a language'**
  String get learnLanguageTitle;

  /// Learn tab card message below Practice a language
  ///
  /// In en, this message translates to:
  /// **'A path of lessons that read phrases aloud and check how you say them.'**
  String get learnLanguageMessage;

  /// Message of the language picker opened from the Learn tab card
  ///
  /// In en, this message translates to:
  /// **'Pick the language to speak. Mindflow plans the lessons, starting from everyday phrases.'**
  String get learnLanguagePickerMessage;

  /// Goal of a path started from the Practice a language card
  ///
  /// In en, this message translates to:
  /// **'Learn to speak {language}'**
  String learnLanguageGoal(String language);

  /// Tooltip of the paperclip next to a question field
  ///
  /// In en, this message translates to:
  /// **'Attach a photo or PDF'**
  String get attachTooltip;

  /// Title of the sheet that picks an attachment
  ///
  /// In en, this message translates to:
  /// **'Add a photo or PDF'**
  String get attachTitle;

  /// Message of the sheet that picks an attachment
  ///
  /// In en, this message translates to:
  /// **'A page, a diagram, your notes, something you saw: ask about it, or send it on its own to have it explained.'**
  String get attachMessage;

  /// Attachment sheet option that opens the camera
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get attachCamera;

  /// Attachment sheet option that opens the photo library
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get attachPhoto;

  /// Attachment sheet option that opens the files
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF'**
  String get attachPdf;

  /// Snackbar when the attachment is over the size limit
  ///
  /// In en, this message translates to:
  /// **'That file is too big. Pick one under 10 MB.'**
  String get attachTooLarge;

  /// Snackbar when the attachment can't be taken or read
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t open the file. Please try again.'**
  String get attachError;

  /// Tooltip of the button that takes the attachment off before sending
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get attachRemove;

  /// Screen reader label of an attached photo
  ///
  /// In en, this message translates to:
  /// **'Attached photo'**
  String get attachedPhoto;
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
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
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
