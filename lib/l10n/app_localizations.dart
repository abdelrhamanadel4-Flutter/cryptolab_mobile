import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'CryptoLab'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Learn cryptography by doing'**
  String get appTagline;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copied;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, please try again.'**
  String get genericError;

  /// No description provided for @noInternetError.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get noInternetError;

  /// No description provided for @timeoutError.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get timeoutError;

  /// No description provided for @connectionError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Please try again.'**
  String get connectionError;

  /// No description provided for @emptyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show yet.'**
  String get emptyGeneric;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// No description provided for @progressPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String progressPercent(int percent);

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your cryptography journey.'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email and we will send a reset link.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'A password reset link was sent to your email.'**
  String get resetLinkSent;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutConfirm;

  /// No description provided for @signOutBody.
  ///
  /// In en, this message translates to:
  /// **'You can sign back in at any time.'**
  String get signOutBody;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters with letters and numbers'**
  String get passwordHint;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'How should we call you?'**
  String get nameHint;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cryptography lab'**
  String get welcomeTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account to save progress, quizzes and chats.'**
  String get registerSubtitle;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to use this section.'**
  String get loginRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get passwordTooShort;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordMismatch;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get requiredField;

  /// No description provided for @firebaseNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Firebase is not configured for this build.'**
  String get firebaseNotConfigured;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Understand the algorithms'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Learn MD5, S-DES, RSA and Diffie-Hellman through short, beginner-friendly lessons.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Experiment safely'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Run real operations on the CryptoLab API, inspect every result and understand why it happens.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Practice and track'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Take quizzes, discuss in the forum and watch your learning progress grow.'**
  String get onboardingBody3;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Firebase'**
  String get setupTitle;

  /// No description provided for @setupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This build does not include Firebase configuration yet. The learning content and API playground still work, but accounts, chat, forum and quizzes need Firebase.'**
  String get setupSubtitle;

  /// No description provided for @setupStep1.
  ///
  /// In en, this message translates to:
  /// **'Create a Firebase project in the Firebase console.'**
  String get setupStep1;

  /// No description provided for @setupStep2.
  ///
  /// In en, this message translates to:
  /// **'Enable Email/Password authentication and create a Firestore database.'**
  String get setupStep2;

  /// No description provided for @setupStep3.
  ///
  /// In en, this message translates to:
  /// **'Run flutterfire configure, or rebuild with the Firebase values from your project.'**
  String get setupStep3;

  /// No description provided for @setupStep4.
  ///
  /// In en, this message translates to:
  /// **'Deploy firestore.rules and firestore.indexes.json from the project.'**
  String get setupStep4;

  /// No description provided for @setupNote.
  ///
  /// In en, this message translates to:
  /// **'The app never ships private keys. Only public client identifiers are used.'**
  String get setupNote;

  /// No description provided for @setupRunCommand.
  ///
  /// In en, this message translates to:
  /// **'flutter run --dart-define=FIREBASE_PROJECT_ID=... --dart-define=FIREBASE_API_KEY=... --dart-define=FIREBASE_APP_ID=... --dart-define=FIREBASE_MESSAGING_SENDER_ID=...'**
  String get setupRunCommand;

  /// No description provided for @setupOpenConsole.
  ///
  /// In en, this message translates to:
  /// **'Open Firebase console'**
  String get setupOpenConsole;

  /// No description provided for @setupCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get setupCheckAgain;

  /// No description provided for @setupNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Firebase is still not configured. Add the dart-defines and restart the app.'**
  String get setupNotConfigured;

  /// No description provided for @browseWithoutAccount.
  ///
  /// In en, this message translates to:
  /// **'Explore without an account'**
  String get browseWithoutAccount;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to break down another algorithm?'**
  String get homeSubtitle;

  /// No description provided for @backendOnline.
  ///
  /// In en, this message translates to:
  /// **'API online'**
  String get backendOnline;

  /// No description provided for @backendOffline.
  ///
  /// In en, this message translates to:
  /// **'API offline'**
  String get backendOffline;

  /// No description provided for @learningProgress.
  ///
  /// In en, this message translates to:
  /// **'Learning progress'**
  String get learningProgress;

  /// No description provided for @continueLearning.
  ///
  /// In en, this message translates to:
  /// **'Continue learning'**
  String get continueLearning;

  /// No description provided for @algorithmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Cryptographic algorithms'**
  String get algorithmsTitle;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get quickActions;

  /// No description provided for @noActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity yet. Open a lesson or run the playground to get started.'**
  String get noActivity;

  /// No description provided for @startLearning.
  ///
  /// In en, this message translates to:
  /// **'Start learning'**
  String get startLearning;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgress;

  /// No description provided for @notStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get notStarted;

  /// No description provided for @dailyTip.
  ///
  /// In en, this message translates to:
  /// **'Did you know?'**
  String get dailyTip;

  /// No description provided for @dailyTipBody.
  ///
  /// In en, this message translates to:
  /// **'MD5, SHA-1, and classical ciphers are teaching tools. Use modern authenticated cryptography for real data.'**
  String get dailyTipBody;

  /// No description provided for @exploreAlgorithms.
  ///
  /// In en, this message translates to:
  /// **'Explore algorithms'**
  String get exploreAlgorithms;

  /// No description provided for @viewProgress.
  ///
  /// In en, this message translates to:
  /// **'View progress'**
  String get viewProgress;

  /// No description provided for @learnTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learnTitle;

  /// No description provided for @learnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear explanations, real examples and hands-on practice.'**
  String get learnSubtitle;

  /// No description provided for @algorithmOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get algorithmOverview;

  /// No description provided for @theProblem.
  ///
  /// In en, this message translates to:
  /// **'What problem it solves'**
  String get theProblem;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorks;

  /// No description provided for @stepByStep.
  ///
  /// In en, this message translates to:
  /// **'Step by step'**
  String get stepByStep;

  /// No description provided for @inputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get inputs;

  /// No description provided for @outputs.
  ///
  /// In en, this message translates to:
  /// **'Outputs'**
  String get outputs;

  /// No description provided for @interactiveExample.
  ///
  /// In en, this message translates to:
  /// **'Interactive example'**
  String get interactiveExample;

  /// No description provided for @securityWarning.
  ///
  /// In en, this message translates to:
  /// **'Security warning'**
  String get securityWarning;

  /// No description provided for @tryPlayground.
  ///
  /// In en, this message translates to:
  /// **'Open playground'**
  String get tryPlayground;

  /// No description provided for @takeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Take the quiz'**
  String get takeQuiz;

  /// No description provided for @viewSimulation.
  ///
  /// In en, this message translates to:
  /// **'View simulation'**
  String get viewSimulation;

  /// No description provided for @previousLesson.
  ///
  /// In en, this message translates to:
  /// **'Previous lesson'**
  String get previousLesson;

  /// No description provided for @nextLesson.
  ///
  /// In en, this message translates to:
  /// **'Next lesson'**
  String get nextLesson;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as complete'**
  String get markComplete;

  /// No description provided for @completedLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedLabel;

  /// No description provided for @relatedQuiz.
  ///
  /// In en, this message translates to:
  /// **'Related quiz'**
  String get relatedQuiz;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @beginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get beginner;

  /// No description provided for @intermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get intermediate;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @allAlgorithms.
  ///
  /// In en, this message translates to:
  /// **'All algorithms'**
  String get allAlgorithms;

  /// No description provided for @lessonProgress.
  ///
  /// In en, this message translates to:
  /// **'Lesson progress'**
  String get lessonProgress;

  /// No description provided for @lessonCompleted.
  ///
  /// In en, this message translates to:
  /// **'Lesson completed'**
  String get lessonCompleted;

  /// No description provided for @lessonNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'Not completed yet'**
  String get lessonNotCompleted;

  /// No description provided for @selectAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Select an algorithm'**
  String get selectAlgorithm;

  /// No description provided for @readLesson.
  ///
  /// In en, this message translates to:
  /// **'Read lesson'**
  String get readLesson;

  /// No description provided for @practiceNow.
  ///
  /// In en, this message translates to:
  /// **'Practice now'**
  String get practiceNow;

  /// No description provided for @aboutAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'About this algorithm'**
  String get aboutAlgorithm;

  /// No description provided for @realWorld.
  ///
  /// In en, this message translates to:
  /// **'Real-world use'**
  String get realWorld;

  /// No description provided for @limitations.
  ///
  /// In en, this message translates to:
  /// **'Limitations'**
  String get limitations;

  /// No description provided for @playgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Playground'**
  String get playgroundTitle;

  /// No description provided for @playgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send real inputs to the CryptoLab API and inspect the result.'**
  String get playgroundSubtitle;

  /// No description provided for @operation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get operation;

  /// No description provided for @encrypt.
  ///
  /// In en, this message translates to:
  /// **'Encrypt'**
  String get encrypt;

  /// No description provided for @decrypt.
  ///
  /// In en, this message translates to:
  /// **'Decrypt'**
  String get decrypt;

  /// No description provided for @hash.
  ///
  /// In en, this message translates to:
  /// **'Hash'**
  String get hash;

  /// No description provided for @simulate.
  ///
  /// In en, this message translates to:
  /// **'Simulate'**
  String get simulate;

  /// No description provided for @plaintext.
  ///
  /// In en, this message translates to:
  /// **'Plaintext'**
  String get plaintext;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @key.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get key;

  /// No description provided for @inputLabel.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get inputLabel;

  /// No description provided for @publicKey.
  ///
  /// In en, this message translates to:
  /// **'Public key'**
  String get publicKey;

  /// No description provided for @privateKey.
  ///
  /// In en, this message translates to:
  /// **'Private key'**
  String get privateKey;

  /// No description provided for @run.
  ///
  /// In en, this message translates to:
  /// **'Run operation'**
  String get run;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @output.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get output;

  /// No description provided for @copyResult.
  ///
  /// In en, this message translates to:
  /// **'Copy result'**
  String get copyResult;

  /// No description provided for @resetForm.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetForm;

  /// No description provided for @validationBinary8.
  ///
  /// In en, this message translates to:
  /// **'Enter exactly 8 binary digits (0 or 1).'**
  String get validationBinary8;

  /// No description provided for @validationBinary10.
  ///
  /// In en, this message translates to:
  /// **'Enter exactly 10 binary digits (0 or 1).'**
  String get validationBinary10;

  /// No description provided for @validationInteger.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-negative whole number.'**
  String get validationInteger;

  /// No description provided for @validationPrime.
  ///
  /// In en, this message translates to:
  /// **'Enter a prime number greater than 2.'**
  String get validationPrime;

  /// No description provided for @validationBase.
  ///
  /// In en, this message translates to:
  /// **'Base must be greater than 1 and less than the prime.'**
  String get validationBase;

  /// No description provided for @validationPrivate.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number greater than 0.'**
  String get validationPrivate;

  /// No description provided for @pLabel.
  ///
  /// In en, this message translates to:
  /// **'Prime p'**
  String get pLabel;

  /// No description provided for @qLabel.
  ///
  /// In en, this message translates to:
  /// **'Prime q'**
  String get qLabel;

  /// No description provided for @eLabel.
  ///
  /// In en, this message translates to:
  /// **'Public exponent e'**
  String get eLabel;

  /// No description provided for @primeLabel.
  ///
  /// In en, this message translates to:
  /// **'Prime modulus'**
  String get primeLabel;

  /// No description provided for @baseLabel.
  ///
  /// In en, this message translates to:
  /// **'Generator base'**
  String get baseLabel;

  /// No description provided for @privateALabel.
  ///
  /// In en, this message translates to:
  /// **'Private key A'**
  String get privateALabel;

  /// No description provided for @privateBLabel.
  ///
  /// In en, this message translates to:
  /// **'Private key B'**
  String get privateBLabel;

  /// No description provided for @sharedKey.
  ///
  /// In en, this message translates to:
  /// **'Shared key'**
  String get sharedKey;

  /// No description provided for @publicA.
  ///
  /// In en, this message translates to:
  /// **'Public value A'**
  String get publicA;

  /// No description provided for @publicB.
  ///
  /// In en, this message translates to:
  /// **'Public value B'**
  String get publicB;

  /// No description provided for @keysMatch.
  ///
  /// In en, this message translates to:
  /// **'Both sides derived the same key.'**
  String get keysMatch;

  /// No description provided for @keysMismatch.
  ///
  /// In en, this message translates to:
  /// **'The derived keys do not match.'**
  String get keysMismatch;

  /// No description provided for @hashLength.
  ///
  /// In en, this message translates to:
  /// **'Hash length'**
  String get hashLength;

  /// No description provided for @backendResult.
  ///
  /// In en, this message translates to:
  /// **'Backend response'**
  String get backendResult;

  /// No description provided for @runHint.
  ///
  /// In en, this message translates to:
  /// **'Every result below comes from the FastAPI backend.'**
  String get runHint;

  /// No description provided for @sdesHint.
  ///
  /// In en, this message translates to:
  /// **'S-DES works on one 8-bit block with a 10-bit key.'**
  String get sdesHint;

  /// No description provided for @rsaHint.
  ///
  /// In en, this message translates to:
  /// **'This educational RSA encrypts whole numbers, not text.'**
  String get rsaHint;

  /// No description provided for @dhHint.
  ///
  /// In en, this message translates to:
  /// **'Diffie-Hellman agrees on a shared key. It does not encrypt messages.'**
  String get dhHint;

  /// No description provided for @md5Hint.
  ///
  /// In en, this message translates to:
  /// **'MD5 always produces a 128-bit hash, shown as 32 hex characters.'**
  String get md5Hint;

  /// No description provided for @integerNotice.
  ///
  /// In en, this message translates to:
  /// **'Message must be a number lower than the modulus n.'**
  String get integerNotice;

  /// No description provided for @selectAlgorithmFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose an algorithm to open its playground.'**
  String get selectAlgorithmFirst;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Result copied. Share it with your study group.'**
  String get shareResult;

  /// No description provided for @invalidKeyFormat.
  ///
  /// In en, this message translates to:
  /// **'The chat key must be exactly 10 binary digits.'**
  String get invalidKeyFormat;

  /// No description provided for @simulationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Simulations'**
  String get simulationsTitle;

  /// No description provided for @simulationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Walk through each algorithm one step at a time.'**
  String get simulationsSubtitle;

  /// No description provided for @dhSimulation.
  ///
  /// In en, this message translates to:
  /// **'Diffie-Hellman key exchange'**
  String get dhSimulation;

  /// No description provided for @rsaSimulation.
  ///
  /// In en, this message translates to:
  /// **'RSA key generation'**
  String get rsaSimulation;

  /// No description provided for @md5Simulation.
  ///
  /// In en, this message translates to:
  /// **'MD5 hashing pipeline'**
  String get md5Simulation;

  /// No description provided for @sdesSimulation.
  ///
  /// In en, this message translates to:
  /// **'S-DES block cipher'**
  String get sdesSimulation;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get nextStep;

  /// No description provided for @previousStep.
  ///
  /// In en, this message translates to:
  /// **'Previous step'**
  String get previousStep;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @realResultNote.
  ///
  /// In en, this message translates to:
  /// **'Values shown as results are returned by the backend. Conceptual steps are labelled and never invented.'**
  String get realResultNote;

  /// No description provided for @simulationIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose a simulation to begin.'**
  String get simulationIntro;

  /// No description provided for @step.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get step;

  /// No description provided for @finalResult.
  ///
  /// In en, this message translates to:
  /// **'Final result'**
  String get finalResult;

  /// No description provided for @simulationResult.
  ///
  /// In en, this message translates to:
  /// **'Simulation result'**
  String get simulationResult;

  /// No description provided for @startSimulation.
  ///
  /// In en, this message translates to:
  /// **'Start simulation'**
  String get startSimulation;

  /// No description provided for @pickSimulation.
  ///
  /// In en, this message translates to:
  /// **'Pick a simulation'**
  String get pickSimulation;

  /// No description provided for @keysMatchQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do both shared keys match?'**
  String get keysMatchQuestion;

  /// No description provided for @computedPublicA.
  ///
  /// In en, this message translates to:
  /// **'Alice computes A = g^a mod p'**
  String get computedPublicA;

  /// No description provided for @computedPublicB.
  ///
  /// In en, this message translates to:
  /// **'Bob computes B = g^b mod p'**
  String get computedPublicB;

  /// No description provided for @computedSharedA.
  ///
  /// In en, this message translates to:
  /// **'Alice computes K = B^a mod p'**
  String get computedSharedA;

  /// No description provided for @computedSharedB.
  ///
  /// In en, this message translates to:
  /// **'Bob computes K = A^b mod p'**
  String get computedSharedB;

  /// No description provided for @privateA.
  ///
  /// In en, this message translates to:
  /// **'Alice private value'**
  String get privateA;

  /// No description provided for @privateB.
  ///
  /// In en, this message translates to:
  /// **'Bob private value'**
  String get privateB;

  /// No description provided for @prime.
  ///
  /// In en, this message translates to:
  /// **'Prime p'**
  String get prime;

  /// No description provided for @base.
  ///
  /// In en, this message translates to:
  /// **'Base g'**
  String get base;

  /// No description provided for @modulus.
  ///
  /// In en, this message translates to:
  /// **'Modulus n = p × q'**
  String get modulus;

  /// No description provided for @totient.
  ///
  /// In en, this message translates to:
  /// **'Euler totient φ(n)'**
  String get totient;

  /// No description provided for @privateExponent.
  ///
  /// In en, this message translates to:
  /// **'Private exponent d'**
  String get privateExponent;

  /// No description provided for @ciphertext.
  ///
  /// In en, this message translates to:
  /// **'Ciphertext'**
  String get ciphertext;

  /// No description provided for @plaintextResult.
  ///
  /// In en, this message translates to:
  /// **'Recovered plaintext'**
  String get plaintextResult;

  /// No description provided for @hashOutput.
  ///
  /// In en, this message translates to:
  /// **'MD5 digest'**
  String get hashOutput;

  /// No description provided for @sdesBlocks.
  ///
  /// In en, this message translates to:
  /// **'Bit blocks'**
  String get sdesBlocks;

  /// No description provided for @chatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Encrypted chat'**
  String get chatsTitle;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get newChat;

  /// No description provided for @noChats.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noChats;

  /// No description provided for @noChatsBody.
  ///
  /// In en, this message translates to:
  /// **'Start a chat with another CryptoLab learner. Messages are encrypted with S-DES through the backend.'**
  String get noChatsBody;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @chatKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Set the chat key'**
  String get chatKeyTitle;

  /// No description provided for @chatKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Both people must enter the same 10-bit key. It stays on each device and is not stored in Firestore. Decrypting in the Playground sends the key to the learning backend.'**
  String get chatKeyBody;

  /// No description provided for @chatKeyHint.
  ///
  /// In en, this message translates to:
  /// **'10 binary digits, e.g. 1010101010'**
  String get chatKeyHint;

  /// No description provided for @saveKey.
  ///
  /// In en, this message translates to:
  /// **'Save key'**
  String get saveKey;

  /// No description provided for @keySaved.
  ///
  /// In en, this message translates to:
  /// **'Chat key saved on this device.'**
  String get keySaved;

  /// No description provided for @validationKey.
  ///
  /// In en, this message translates to:
  /// **'Enter exactly 10 binary digits.'**
  String get validationKey;

  /// No description provided for @typeMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get typeMessage;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessage;

  /// No description provided for @encryptionNotice.
  ///
  /// In en, this message translates to:
  /// **'The chat displays ciphertext. To read a message, open it in the Playground and decrypt it with S-DES. The Playground sends the ciphertext and key to the learning backend. This is educational, not secure for real messages.'**
  String get encryptionNotice;

  /// No description provided for @decryptFailed.
  ///
  /// In en, this message translates to:
  /// **'This message could not be decrypted. Check the chat key.'**
  String get decryptFailed;

  /// No description provided for @selectUser.
  ///
  /// In en, this message translates to:
  /// **'Select a learner'**
  String get selectUser;

  /// No description provided for @noUsers.
  ///
  /// In en, this message translates to:
  /// **'No other learners found yet.'**
  String get noUsers;

  /// No description provided for @chatWith.
  ///
  /// In en, this message translates to:
  /// **'Chat with'**
  String get chatWith;

  /// No description provided for @encryptedLabel.
  ///
  /// In en, this message translates to:
  /// **'Ciphertext'**
  String get encryptedLabel;

  /// No description provided for @decryptedLabel.
  ///
  /// In en, this message translates to:
  /// **'Decrypted'**
  String get decryptedLabel;

  /// No description provided for @decryptInPlayground.
  ///
  /// In en, this message translates to:
  /// **'Decrypt in Playground'**
  String get decryptInPlayground;

  /// No description provided for @chatKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'Add the shared chat key before reading messages.'**
  String get chatKeyMissing;

  /// No description provided for @enterChatKey.
  ///
  /// In en, this message translates to:
  /// **'Enter chat key'**
  String get enterChatKey;

  /// No description provided for @lastMessage.
  ///
  /// In en, this message translates to:
  /// **'Last message'**
  String get lastMessage;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @chatCreated.
  ///
  /// In en, this message translates to:
  /// **'Conversation created.'**
  String get chatCreated;

  /// No description provided for @openChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get openChat;

  /// No description provided for @chooseRecipient.
  ///
  /// In en, this message translates to:
  /// **'Choose someone to chat with'**
  String get chooseRecipient;

  /// No description provided for @chatKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Chat key'**
  String get chatKeyLabel;

  /// No description provided for @chatKeyHelp.
  ///
  /// In en, this message translates to:
  /// **'Share this 10-bit key with your partner in person.'**
  String get chatKeyHelp;

  /// No description provided for @revealPlaintext.
  ///
  /// In en, this message translates to:
  /// **'Decrypt'**
  String get revealPlaintext;

  /// No description provided for @hidePlaintext.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hidePlaintext;

  /// No description provided for @blockCount.
  ///
  /// In en, this message translates to:
  /// **'Blocks'**
  String get blockCount;

  /// No description provided for @encryptedBadge.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get encryptedBadge;

  /// No description provided for @forumTitle.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get forumTitle;

  /// No description provided for @forumSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask questions, share notes and help other learners.'**
  String get forumSubtitle;

  /// No description provided for @newPost.
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPost;

  /// No description provided for @postTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get postTitle;

  /// No description provided for @postBody.
  ///
  /// In en, this message translates to:
  /// **'What do you want to share?'**
  String get postBody;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @noPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get noPosts;

  /// No description provided for @noPostsBody.
  ///
  /// In en, this message translates to:
  /// **'Be the first to start a discussion in the community.'**
  String get noPostsBody;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @addComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment'**
  String get addComment;

  /// No description provided for @noComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Start the discussion.'**
  String get noComments;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @postPublished.
  ///
  /// In en, this message translates to:
  /// **'Post published.'**
  String get postPublished;

  /// No description provided for @commentAdded.
  ///
  /// In en, this message translates to:
  /// **'Comment added.'**
  String get commentAdded;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @deletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get deletePost;

  /// No description provided for @deletePostConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this post and its comments?'**
  String get deletePostConfirm;

  /// No description provided for @postDetails.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get postDetails;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'Write a helpful comment...'**
  String get commentHint;

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'A clear, specific title'**
  String get titleHint;

  /// No description provided for @bodyHint.
  ///
  /// In en, this message translates to:
  /// **'Explain your question or insight...'**
  String get bodyHint;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @algorithmTag.
  ///
  /// In en, this message translates to:
  /// **'Algorithm'**
  String get algorithmTag;

  /// No description provided for @quizzesTitle.
  ///
  /// In en, this message translates to:
  /// **'Quizzes'**
  String get quizzesTitle;

  /// No description provided for @quizzesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check your understanding and earn points.'**
  String get quizzesSubtitle;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get incorrect;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanation;

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get nextQuestion;

  /// No description provided for @seeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get seeResults;

  /// No description provided for @quizResults.
  ///
  /// In en, this message translates to:
  /// **'Quiz results'**
  String get quizResults;

  /// No description provided for @yourScore.
  ///
  /// In en, this message translates to:
  /// **'Your score'**
  String get yourScore;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @backToQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Back to quizzes'**
  String get backToQuizzes;

  /// No description provided for @noQuizzes.
  ///
  /// In en, this message translates to:
  /// **'No quizzes available'**
  String get noQuizzes;

  /// No description provided for @noQuizzesBody.
  ///
  /// In en, this message translates to:
  /// **'Quiz definitions are loaded from Firestore. Seed them with the provided script.'**
  String get noQuizzesBody;

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake quiz'**
  String get retake;

  /// No description provided for @quizCompleted.
  ///
  /// In en, this message translates to:
  /// **'Quiz completed'**
  String get quizCompleted;

  /// No description provided for @bestScore.
  ///
  /// In en, this message translates to:
  /// **'Best score'**
  String get bestScore;

  /// No description provided for @answerExplanation.
  ///
  /// In en, this message translates to:
  /// **'Why this answer is right'**
  String get answerExplanation;

  /// No description provided for @finishQuiz.
  ///
  /// In en, this message translates to:
  /// **'Finish quiz'**
  String get finishQuiz;

  /// No description provided for @quitQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quit quiz?'**
  String get quitQuiz;

  /// No description provided for @quitQuizBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers will be lost.'**
  String get quitQuizBody;

  /// No description provided for @questionsCount.
  ///
  /// In en, this message translates to:
  /// **'questions'**
  String get questionsCount;

  /// No description provided for @resultsSaved.
  ///
  /// In en, this message translates to:
  /// **'Your score was saved to your profile.'**
  String get resultsSaved;

  /// No description provided for @scorePercent.
  ///
  /// In en, this message translates to:
  /// **'Success rate'**
  String get scorePercent;

  /// No description provided for @excellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent work!'**
  String get excellent;

  /// No description provided for @keepLearning.
  ///
  /// In en, this message translates to:
  /// **'Keep going. Review the lesson and try again.'**
  String get keepLearning;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @learningStats.
  ///
  /// In en, this message translates to:
  /// **'Learning stats'**
  String get learningStats;

  /// No description provided for @totalScore.
  ///
  /// In en, this message translates to:
  /// **'Total score'**
  String get totalScore;

  /// No description provided for @quizzesTaken.
  ///
  /// In en, this message translates to:
  /// **'Quizzes taken'**
  String get quizzesTaken;

  /// No description provided for @algorithmsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Algorithms completed'**
  String get algorithmsCompleted;

  /// No description provided for @quizHistory.
  ///
  /// In en, this message translates to:
  /// **'Quiz history'**
  String get quizHistory;

  /// No description provided for @noQuizHistory.
  ///
  /// In en, this message translates to:
  /// **'No quiz attempts yet. Take a quiz to see your history.'**
  String get noQuizHistory;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get lightMode;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get editName;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileUpdated;

  /// No description provided for @averageScore.
  ///
  /// In en, this message translates to:
  /// **'Average score'**
  String get averageScore;

  /// No description provided for @recentScores.
  ///
  /// In en, this message translates to:
  /// **'Recent scores'**
  String get recentScores;

  /// No description provided for @changePhotoUrl.
  ///
  /// In en, this message translates to:
  /// **'Photo URL'**
  String get changePhotoUrl;

  /// No description provided for @photoUrl.
  ///
  /// In en, this message translates to:
  /// **'Photo URL'**
  String get photoUrl;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'That email address is not valid.'**
  String get errInvalidEmail;

  /// No description provided for @errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account exists for this email.'**
  String get errUserNotFound;

  /// No description provided for @errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is incorrect.'**
  String get errWrongPassword;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get errEmailInUse;

  /// No description provided for @errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a stronger password.'**
  String get errWeakPassword;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait and try again.'**
  String get errTooManyRequests;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection and try again.'**
  String get errNetwork;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error. Please try again.'**
  String get errUnknown;

  /// No description provided for @errFirebaseNotReady.
  ///
  /// In en, this message translates to:
  /// **'Firebase is not configured for this build.'**
  String get errFirebaseNotReady;

  /// No description provided for @errTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Please try again.'**
  String get errTimeout;

  /// No description provided for @errConnection.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server.'**
  String get errConnection;

  /// No description provided for @errServer.
  ///
  /// In en, this message translates to:
  /// **'The server could not complete the request.'**
  String get errServer;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'You are not authorized to do that.'**
  String get errUnauthorized;

  /// No description provided for @errForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get errForbidden;

  /// No description provided for @errNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested item was not found.'**
  String get errNotFound;

  /// No description provided for @errValidation.
  ///
  /// In en, this message translates to:
  /// **'Please check the values you entered.'**
  String get errValidation;

  /// No description provided for @errCryptoFailed.
  ///
  /// In en, this message translates to:
  /// **'The cryptographic operation failed.'**
  String get errCryptoFailed;

  /// No description provided for @errChatKey.
  ///
  /// In en, this message translates to:
  /// **'The chat key is missing or invalid.'**
  String get errChatKey;

  /// No description provided for @errEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message first.'**
  String get errEmptyMessage;

  /// No description provided for @errMessageTooLong.
  ///
  /// In en, this message translates to:
  /// **'This message is too long for the educational chat.'**
  String get errMessageTooLong;

  /// No description provided for @categoryHashing.
  ///
  /// In en, this message translates to:
  /// **'Hashing'**
  String get categoryHashing;

  /// No description provided for @categoryEncryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get categoryEncryption;

  /// No description provided for @categoryKeyExchange.
  ///
  /// In en, this message translates to:
  /// **'Key exchange'**
  String get categoryKeyExchange;

  /// No description provided for @lessonsCompleted.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} lessons completed'**
  String lessonsCompleted(int completed, int total);

  /// No description provided for @signInToSaveProgress.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your progress.'**
  String get signInToSaveProgress;

  /// No description provided for @progressSaved.
  ///
  /// In en, this message translates to:
  /// **'Progress updated.'**
  String get progressSaved;

  /// No description provided for @continueLesson.
  ///
  /// In en, this message translates to:
  /// **'Continue lesson'**
  String get continueLesson;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @signInToTrack.
  ///
  /// In en, this message translates to:
  /// **'Sign in to track your progress across devices.'**
  String get signInToTrack;

  /// No description provided for @notConfiguredShort.
  ///
  /// In en, this message translates to:
  /// **'Accounts need Firebase setup.'**
  String get notConfiguredShort;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get navLearn;

  /// No description provided for @navPlayground.
  ///
  /// In en, this message translates to:
  /// **'Playground'**
  String get navPlayground;

  /// No description provided for @navCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get navCommunity;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// No description provided for @completionRate.
  ///
  /// In en, this message translates to:
  /// **'Completion rate'**
  String get completionRate;

  /// No description provided for @lessonsLabel.
  ///
  /// In en, this message translates to:
  /// **'lessons'**
  String get lessonsLabel;

  /// No description provided for @algorithmLabel.
  ///
  /// In en, this message translates to:
  /// **'Algorithm'**
  String get algorithmLabel;

  /// No description provided for @topicLabel.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get topicLabel;

  /// No description provided for @stepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get stepLabel;

  /// No description provided for @lessonDefinition.
  ///
  /// In en, this message translates to:
  /// **'Introduction and definition'**
  String get lessonDefinition;

  /// No description provided for @lessonProblem.
  ///
  /// In en, this message translates to:
  /// **'Why it is used'**
  String get lessonProblem;

  /// No description provided for @lessonFormulas.
  ///
  /// In en, this message translates to:
  /// **'Mathematical formulas'**
  String get lessonFormulas;

  /// No description provided for @lessonSteps.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step explanation'**
  String get lessonSteps;

  /// No description provided for @lessonExample.
  ///
  /// In en, this message translates to:
  /// **'Practical example'**
  String get lessonExample;

  /// No description provided for @lessonAdvantages.
  ///
  /// In en, this message translates to:
  /// **'Advantages'**
  String get lessonAdvantages;

  /// No description provided for @lessonImportantNote.
  ///
  /// In en, this message translates to:
  /// **'Important note'**
  String get lessonImportantNote;

  /// No description provided for @lessonNoContent.
  ///
  /// In en, this message translates to:
  /// **'No lessons are available right now.'**
  String get lessonNoContent;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
