// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'CryptoLab';

  @override
  String get appTagline => 'Learn cryptography by doing';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get save => 'Save';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied to clipboard';

  @override
  String get reset => 'Reset';

  @override
  String get close => 'Close';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get send => 'Send';

  @override
  String get search => 'Search';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get started';

  @override
  String get continueLabel => 'Continue';

  @override
  String get done => 'Done';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get genericError => 'Something went wrong, please try again.';

  @override
  String get noInternetError =>
      'No internet connection. Check your network and try again.';

  @override
  String get timeoutError => 'The request took too long. Please try again.';

  @override
  String get connectionError => 'Could not reach the server. Please try again.';

  @override
  String get emptyGeneric => 'Nothing to show yet.';

  @override
  String get seeAll => 'See all';

  @override
  String get live => 'Live';

  @override
  String get optional => 'Optional';

  @override
  String get required => 'Required';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String questionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String progressPercent(int percent) {
    return '$percent%';
  }

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue your cryptography journey.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get fullName => 'Full name';

  @override
  String get login => 'Sign in';

  @override
  String get register => 'Create account';

  @override
  String get createAccount => 'Create account';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your account email and we will send a reset link.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetLinkSent => 'A password reset link was sent to your email.';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirm => 'Sign out?';

  @override
  String get signOutBody => 'You can sign back in at any time.';

  @override
  String get profile => 'Profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get memberSince => 'Member since';

  @override
  String get passwordHint => 'At least 8 characters with letters and numbers';

  @override
  String get nameHint => 'How should we call you?';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get welcomeTitle => 'Your cryptography lab';

  @override
  String get registerSubtitle =>
      'Create an account to save progress, quizzes and chats.';

  @override
  String get loginRequired => 'Sign in to use this section.';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get requiredField => 'This field is required.';

  @override
  String get firebaseNotConfigured =>
      'Firebase is not configured for this build.';

  @override
  String get onboardingTitle1 => 'Understand the algorithms';

  @override
  String get onboardingBody1 =>
      'Learn MD5, S-DES, RSA and Diffie-Hellman through short, beginner-friendly lessons.';

  @override
  String get onboardingTitle2 => 'Experiment safely';

  @override
  String get onboardingBody2 =>
      'Run real operations on the CryptoLab API, inspect every result and understand why it happens.';

  @override
  String get onboardingTitle3 => 'Practice and track';

  @override
  String get onboardingBody3 =>
      'Take quizzes, discuss in the forum and watch your learning progress grow.';

  @override
  String get setupTitle => 'Connect Firebase';

  @override
  String get setupSubtitle =>
      'This build does not include Firebase configuration yet. The learning content and API playground still work, but accounts, chat, forum and quizzes need Firebase.';

  @override
  String get setupStep1 => 'Create a Firebase project in the Firebase console.';

  @override
  String get setupStep2 =>
      'Enable Email/Password authentication and create a Firestore database.';

  @override
  String get setupStep3 =>
      'Run flutterfire configure, or rebuild with the Firebase values from your project.';

  @override
  String get setupStep4 =>
      'Deploy firestore.rules and firestore.indexes.json from the project.';

  @override
  String get setupNote =>
      'The app never ships private keys. Only public client identifiers are used.';

  @override
  String get setupRunCommand =>
      'flutter run --dart-define=FIREBASE_PROJECT_ID=... --dart-define=FIREBASE_API_KEY=... --dart-define=FIREBASE_APP_ID=... --dart-define=FIREBASE_MESSAGING_SENDER_ID=...';

  @override
  String get setupOpenConsole => 'Open Firebase console';

  @override
  String get setupCheckAgain => 'Check again';

  @override
  String get setupNotConfigured =>
      'Firebase is still not configured. Add the dart-defines and restart the app.';

  @override
  String get browseWithoutAccount => 'Explore without an account';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get homeSubtitle => 'Ready to break down another algorithm?';

  @override
  String get backendOnline => 'API online';

  @override
  String get backendOffline => 'API offline';

  @override
  String get learningProgress => 'Learning progress';

  @override
  String get continueLearning => 'Continue learning';

  @override
  String get algorithmsTitle => 'Cryptographic algorithms';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get quickActions => 'Quick actions';

  @override
  String get noActivity =>
      'No activity yet. Open a lesson or run the playground to get started.';

  @override
  String get startLearning => 'Start learning';

  @override
  String get completed => 'Completed';

  @override
  String get inProgress => 'In progress';

  @override
  String get notStarted => 'Not started';

  @override
  String get dailyTip => 'Did you know?';

  @override
  String get dailyTipBody =>
      'MD5, SHA-1, and classical ciphers are teaching tools. Use modern authenticated cryptography for real data.';

  @override
  String get exploreAlgorithms => 'Explore algorithms';

  @override
  String get viewProgress => 'View progress';

  @override
  String get learnTitle => 'Learn';

  @override
  String get learnSubtitle =>
      'Clear explanations, real examples and hands-on practice.';

  @override
  String get algorithmOverview => 'Overview';

  @override
  String get theProblem => 'What problem it solves';

  @override
  String get howItWorks => 'How it works';

  @override
  String get stepByStep => 'Step by step';

  @override
  String get inputs => 'Inputs';

  @override
  String get outputs => 'Outputs';

  @override
  String get interactiveExample => 'Interactive example';

  @override
  String get securityWarning => 'Security warning';

  @override
  String get tryPlayground => 'Open playground';

  @override
  String get takeQuiz => 'Take the quiz';

  @override
  String get viewSimulation => 'View simulation';

  @override
  String get previousLesson => 'Previous lesson';

  @override
  String get nextLesson => 'Next lesson';

  @override
  String get markComplete => 'Mark as complete';

  @override
  String get completedLabel => 'Completed';

  @override
  String get relatedQuiz => 'Related quiz';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get beginner => 'Beginner';

  @override
  String get intermediate => 'Intermediate';

  @override
  String get advanced => 'Advanced';

  @override
  String get allAlgorithms => 'All algorithms';

  @override
  String get lessonProgress => 'Lesson progress';

  @override
  String get lessonCompleted => 'Lesson completed';

  @override
  String get lessonNotCompleted => 'Not completed yet';

  @override
  String get selectAlgorithm => 'Select an algorithm';

  @override
  String get readLesson => 'Read lesson';

  @override
  String get practiceNow => 'Practice now';

  @override
  String get aboutAlgorithm => 'About this algorithm';

  @override
  String get realWorld => 'Real-world use';

  @override
  String get limitations => 'Limitations';

  @override
  String get playgroundTitle => 'Playground';

  @override
  String get playgroundSubtitle =>
      'Send real inputs to the CryptoLab API and inspect the result.';

  @override
  String get operation => 'Operation';

  @override
  String get encrypt => 'Encrypt';

  @override
  String get decrypt => 'Decrypt';

  @override
  String get hash => 'Hash';

  @override
  String get simulate => 'Simulate';

  @override
  String get plaintext => 'Plaintext';

  @override
  String get message => 'Message';

  @override
  String get key => 'Key';

  @override
  String get inputLabel => 'Input';

  @override
  String get publicKey => 'Public key';

  @override
  String get privateKey => 'Private key';

  @override
  String get run => 'Run operation';

  @override
  String get result => 'Result';

  @override
  String get output => 'Output';

  @override
  String get copyResult => 'Copy result';

  @override
  String get resetForm => 'Reset';

  @override
  String get validationBinary8 => 'Enter exactly 8 binary digits (0 or 1).';

  @override
  String get validationBinary10 => 'Enter exactly 10 binary digits (0 or 1).';

  @override
  String get validationInteger => 'Enter a non-negative whole number.';

  @override
  String get validationPrime => 'Enter a prime number greater than 2.';

  @override
  String get validationBase =>
      'Base must be greater than 1 and less than the prime.';

  @override
  String get validationPrivate => 'Enter a whole number greater than 0.';

  @override
  String get pLabel => 'Prime p';

  @override
  String get qLabel => 'Prime q';

  @override
  String get eLabel => 'Public exponent e';

  @override
  String get primeLabel => 'Prime modulus';

  @override
  String get baseLabel => 'Generator base';

  @override
  String get privateALabel => 'Private key A';

  @override
  String get privateBLabel => 'Private key B';

  @override
  String get sharedKey => 'Shared key';

  @override
  String get publicA => 'Public value A';

  @override
  String get publicB => 'Public value B';

  @override
  String get keysMatch => 'Both sides derived the same key.';

  @override
  String get keysMismatch => 'The derived keys do not match.';

  @override
  String get hashLength => 'Hash length';

  @override
  String get backendResult => 'Backend response';

  @override
  String get runHint => 'Every result below comes from the FastAPI backend.';

  @override
  String get sdesHint => 'S-DES works on one 8-bit block with a 10-bit key.';

  @override
  String get rsaHint =>
      'This educational RSA encrypts whole numbers, not text.';

  @override
  String get dhHint =>
      'Diffie-Hellman agrees on a shared key. It does not encrypt messages.';

  @override
  String get md5Hint =>
      'MD5 always produces a 128-bit hash, shown as 32 hex characters.';

  @override
  String get integerNotice =>
      'Message must be a number lower than the modulus n.';

  @override
  String get selectAlgorithmFirst =>
      'Choose an algorithm to open its playground.';

  @override
  String get shareResult => 'Result copied. Share it with your study group.';

  @override
  String get invalidKeyFormat =>
      'The chat key must be exactly 10 binary digits.';

  @override
  String get simulationsTitle => 'Simulations';

  @override
  String get simulationsSubtitle =>
      'Walk through each algorithm one step at a time.';

  @override
  String get dhSimulation => 'Diffie-Hellman key exchange';

  @override
  String get rsaSimulation => 'RSA key generation';

  @override
  String get md5Simulation => 'MD5 hashing pipeline';

  @override
  String get sdesSimulation => 'S-DES block cipher';

  @override
  String get nextStep => 'Next step';

  @override
  String get previousStep => 'Previous step';

  @override
  String get restart => 'Restart';

  @override
  String get realResultNote =>
      'Values shown as results are returned by the backend. Conceptual steps are labelled and never invented.';

  @override
  String get simulationIntro => 'Choose a simulation to begin.';

  @override
  String get step => 'Step';

  @override
  String get finalResult => 'Final result';

  @override
  String get simulationResult => 'Simulation result';

  @override
  String get startSimulation => 'Start simulation';

  @override
  String get pickSimulation => 'Pick a simulation';

  @override
  String get keysMatchQuestion => 'Do both shared keys match?';

  @override
  String get computedPublicA => 'Alice computes A = g^a mod p';

  @override
  String get computedPublicB => 'Bob computes B = g^b mod p';

  @override
  String get computedSharedA => 'Alice computes K = B^a mod p';

  @override
  String get computedSharedB => 'Bob computes K = A^b mod p';

  @override
  String get privateA => 'Alice private value';

  @override
  String get privateB => 'Bob private value';

  @override
  String get prime => 'Prime p';

  @override
  String get base => 'Base g';

  @override
  String get modulus => 'Modulus n = p × q';

  @override
  String get totient => 'Euler totient φ(n)';

  @override
  String get privateExponent => 'Private exponent d';

  @override
  String get ciphertext => 'Ciphertext';

  @override
  String get plaintextResult => 'Recovered plaintext';

  @override
  String get hashOutput => 'MD5 digest';

  @override
  String get sdesBlocks => 'Bit blocks';

  @override
  String get chatsTitle => 'Encrypted chat';

  @override
  String get newChat => 'New chat';

  @override
  String get noChats => 'No conversations yet';

  @override
  String get noChatsBody =>
      'Start a chat with another CryptoLab learner. Messages are encrypted with S-DES through the backend.';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get chatKeyTitle => 'Set the chat key';

  @override
  String get chatKeyBody =>
      'Both people must enter the same 10-bit key. It stays on each device and is not stored in Firestore. Decrypting in the Playground sends the key to the learning backend.';

  @override
  String get chatKeyHint => '10 binary digits, e.g. 1010101010';

  @override
  String get saveKey => 'Save key';

  @override
  String get keySaved => 'Chat key saved on this device.';

  @override
  String get validationKey => 'Enter exactly 10 binary digits.';

  @override
  String get typeMessage => 'Type a message';

  @override
  String get sendMessage => 'Send message';

  @override
  String get encryptionNotice =>
      'The chat displays ciphertext. To read a message, open it in the Playground and decrypt it with S-DES. The Playground sends the ciphertext and key to the learning backend. This is educational, not secure for real messages.';

  @override
  String get decryptFailed =>
      'This message could not be decrypted. Check the chat key.';

  @override
  String get selectUser => 'Select a learner';

  @override
  String get noUsers => 'No other learners found yet.';

  @override
  String get chatWith => 'Chat with';

  @override
  String get encryptedLabel => 'Ciphertext';

  @override
  String get decryptedLabel => 'Decrypted';

  @override
  String get decryptInPlayground => 'Decrypt in Playground';

  @override
  String get chatKeyMissing =>
      'Add the shared chat key before reading messages.';

  @override
  String get enterChatKey => 'Enter chat key';

  @override
  String get lastMessage => 'Last message';

  @override
  String get you => 'You';

  @override
  String get chatCreated => 'Conversation created.';

  @override
  String get openChat => 'Open chat';

  @override
  String get chooseRecipient => 'Choose someone to chat with';

  @override
  String get chatKeyLabel => 'Chat key';

  @override
  String get chatKeyHelp =>
      'Share this 10-bit key with your partner in person.';

  @override
  String get revealPlaintext => 'Decrypt';

  @override
  String get hidePlaintext => 'Hide';

  @override
  String get blockCount => 'Blocks';

  @override
  String get encryptedBadge => 'Encrypted';

  @override
  String get forumTitle => 'Community';

  @override
  String get forumSubtitle =>
      'Ask questions, share notes and help other learners.';

  @override
  String get newPost => 'New post';

  @override
  String get postTitle => 'Title';

  @override
  String get postBody => 'What do you want to share?';

  @override
  String get publish => 'Publish';

  @override
  String get noPosts => 'No posts yet';

  @override
  String get noPostsBody =>
      'Be the first to start a discussion in the community.';

  @override
  String get comments => 'Comments';

  @override
  String get addComment => 'Add a comment';

  @override
  String get noComments => 'No comments yet. Start the discussion.';

  @override
  String get reply => 'Reply';

  @override
  String get postPublished => 'Post published.';

  @override
  String get commentAdded => 'Comment added.';

  @override
  String get author => 'Author';

  @override
  String get deletePost => 'Delete post';

  @override
  String get deletePostConfirm => 'Delete this post and its comments?';

  @override
  String get postDetails => 'Post';

  @override
  String get commentHint => 'Write a helpful comment...';

  @override
  String get titleHint => 'A clear, specific title';

  @override
  String get bodyHint => 'Explain your question or insight...';

  @override
  String get filterAll => 'All';

  @override
  String get algorithmTag => 'Algorithm';

  @override
  String get quizzesTitle => 'Quizzes';

  @override
  String get quizzesSubtitle => 'Check your understanding and earn points.';

  @override
  String get startQuiz => 'Start quiz';

  @override
  String get score => 'Score';

  @override
  String get correct => 'Correct';

  @override
  String get incorrect => 'Incorrect';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get explanation => 'Explanation';

  @override
  String get nextQuestion => 'Next question';

  @override
  String get seeResults => 'See results';

  @override
  String get quizResults => 'Quiz results';

  @override
  String get yourScore => 'Your score';

  @override
  String get tryAgain => 'Try again';

  @override
  String get backToQuizzes => 'Back to quizzes';

  @override
  String get noQuizzes => 'No quizzes available';

  @override
  String get noQuizzesBody =>
      'Quiz definitions are loaded from Firestore. Seed them with the provided script.';

  @override
  String get retake => 'Retake quiz';

  @override
  String get quizCompleted => 'Quiz completed';

  @override
  String get bestScore => 'Best score';

  @override
  String get answerExplanation => 'Why this answer is right';

  @override
  String get finishQuiz => 'Finish quiz';

  @override
  String get quitQuiz => 'Quit quiz?';

  @override
  String get quitQuizBody => 'Your answers will be lost.';

  @override
  String get questionsCount => 'questions';

  @override
  String get resultsSaved => 'Your score was saved to your profile.';

  @override
  String get scorePercent => 'Success rate';

  @override
  String get excellent => 'Excellent work!';

  @override
  String get keepLearning => 'Keep going. Review the lesson and try again.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get account => 'Account';

  @override
  String get learningStats => 'Learning stats';

  @override
  String get totalScore => 'Total score';

  @override
  String get quizzesTaken => 'Quizzes taken';

  @override
  String get algorithmsCompleted => 'Algorithms completed';

  @override
  String get quizHistory => 'Quiz history';

  @override
  String get noQuizHistory =>
      'No quiz attempts yet. Take a quiz to see your history.';

  @override
  String get progressTitle => 'Progress';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get lightMode => 'Light mode';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get editName => 'Display name';

  @override
  String get profileUpdated => 'Profile updated.';

  @override
  String get averageScore => 'Average score';

  @override
  String get recentScores => 'Recent scores';

  @override
  String get changePhotoUrl => 'Photo URL';

  @override
  String get photoUrl => 'Photo URL';

  @override
  String get errInvalidEmail => 'That email address is not valid.';

  @override
  String get errUserNotFound => 'No account exists for this email.';

  @override
  String get errWrongPassword => 'The password is incorrect.';

  @override
  String get errEmailInUse => 'An account with this email already exists.';

  @override
  String get errWeakPassword => 'Choose a stronger password.';

  @override
  String get errTooManyRequests =>
      'Too many attempts. Please wait and try again.';

  @override
  String get errNetwork =>
      'Network error. Check your connection and try again.';

  @override
  String get errUnknown => 'Unexpected error. Please try again.';

  @override
  String get errFirebaseNotReady =>
      'Firebase is not configured for this build.';

  @override
  String get errTimeout => 'The request timed out. Please try again.';

  @override
  String get errConnection => 'Could not connect to the server.';

  @override
  String get errServer => 'The server could not complete the request.';

  @override
  String get errUnauthorized => 'You are not authorized to do that.';

  @override
  String get errForbidden => 'You do not have permission to do that.';

  @override
  String get errNotFound => 'The requested item was not found.';

  @override
  String get errValidation => 'Please check the values you entered.';

  @override
  String get errCryptoFailed => 'The cryptographic operation failed.';

  @override
  String get errChatKey => 'The chat key is missing or invalid.';

  @override
  String get errEmptyMessage => 'Write a message first.';

  @override
  String get errMessageTooLong =>
      'This message is too long for the educational chat.';

  @override
  String get categoryHashing => 'Hashing';

  @override
  String get categoryEncryption => 'Encryption';

  @override
  String get categoryKeyExchange => 'Key exchange';

  @override
  String lessonsCompleted(int completed, int total) {
    return '$completed of $total lessons completed';
  }

  @override
  String get signInToSaveProgress => 'Sign in to save your progress.';

  @override
  String get progressSaved => 'Progress updated.';

  @override
  String get continueLesson => 'Continue lesson';

  @override
  String get guest => 'Guest';

  @override
  String get signInToTrack => 'Sign in to track your progress across devices.';

  @override
  String get notConfiguredShort => 'Accounts need Firebase setup.';

  @override
  String get navHome => 'Home';

  @override
  String get navLearn => 'Learn';

  @override
  String get navPlayground => 'Playground';

  @override
  String get navCommunity => 'Community';

  @override
  String get navProfile => 'Profile';

  @override
  String get navChat => 'Chat';

  @override
  String get completionRate => 'Completion rate';

  @override
  String get lessonsLabel => 'lessons';

  @override
  String get algorithmLabel => 'Algorithm';

  @override
  String get topicLabel => 'Topic';

  @override
  String get stepLabel => 'Step';

  @override
  String get lessonDefinition => 'Introduction and definition';

  @override
  String get lessonProblem => 'Why it is used';

  @override
  String get lessonFormulas => 'Mathematical formulas';

  @override
  String get lessonSteps => 'Step-by-step explanation';

  @override
  String get lessonExample => 'Practical example';

  @override
  String get lessonAdvantages => 'Advantages';

  @override
  String get lessonImportantNote => 'Important note';

  @override
  String get lessonNoContent => 'No lessons are available right now.';
}
