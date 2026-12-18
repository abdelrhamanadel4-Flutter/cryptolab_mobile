// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'كرايتو لاب';

  @override
  String get appTagline => 'تعلّم التشفير بالتطبيق';

  @override
  String get ok => 'حسنًا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get save => 'حفظ';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'تم النسخ إلى الحافظة';

  @override
  String get reset => 'مسح';

  @override
  String get close => 'إغلاق';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get send => 'إرسال';

  @override
  String get search => 'بحث';

  @override
  String get back => 'رجوع';

  @override
  String get next => 'التالي';

  @override
  String get previous => 'السابق';

  @override
  String get skip => 'تخطي';

  @override
  String get getStarted => 'لنبدأ';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get done => 'تم';

  @override
  String get errorTitle => 'حدث خطأ ما';

  @override
  String get genericError => 'حدث خطأ ما، يرجى المحاولة مرة أخرى.';

  @override
  String get noInternetError =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة ثم أعد المحاولة.';

  @override
  String get timeoutError =>
      'استغرق الطلب وقتًا طويلًا. يرجى المحاولة مرة أخرى.';

  @override
  String get connectionError =>
      'تعذّر الوصول إلى الخادم. يرجى المحاولة مرة أخرى.';

  @override
  String get emptyGeneric => 'لا يوجد شيء لعرضه بعد.';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get live => 'مباشر';

  @override
  String get optional => 'اختياري';

  @override
  String get required => 'مطلوب';

  @override
  String stepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String questionOf(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String progressPercent(int percent) {
    return '$percent%';
  }

  @override
  String get welcomeBack => 'أهلًا بعودتك';

  @override
  String get loginSubtitle => 'سجّل الدخول لمتابعة رحلتك في عالم التشفير.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get forgotPasswordSubtitle =>
      'أدخل بريد حسابك وسنرسل لك رابط إعادة التعيين.';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get resetLinkSent =>
      'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك.';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get signOutConfirm => 'تسجيل الخروج؟';

  @override
  String get signOutBody => 'يمكنك تسجيل الدخول مرة أخرى في أي وقت.';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get memberSince => 'عضو منذ';

  @override
  String get passwordHint => '8 أحرف على الأقل وتحتوي على حروف وأرقام';

  @override
  String get nameHint => 'بماذا نناديك؟';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get welcomeTitle => 'مختبر التشفير الخاص بك';

  @override
  String get registerSubtitle => 'أنشئ حسابًا لحفظ تقدمك واختباراتك ومحادثاتك.';

  @override
  String get loginRequired => 'سجّل الدخول لاستخدام هذا القسم.';

  @override
  String get invalidEmail => 'أدخل بريدًا إلكترونيًا صحيحًا.';

  @override
  String get passwordTooShort => 'كلمة المرور يجب أن تكون 8 أحرف على الأقل.';

  @override
  String get passwordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get requiredField => 'هذا الحقل مطلوب.';

  @override
  String get firebaseNotConfigured => 'لم يتم إعداد Firebase في هذا الإصدار.';

  @override
  String get onboardingTitle1 => 'افهم الخوارزميات';

  @override
  String get onboardingBody1 =>
      'تعلّم MD5 وS-DES وRSA وDiffie-Hellman من خلال دروس قصيرة مناسبة للمبتدئين.';

  @override
  String get onboardingTitle2 => 'جرّب بأمان';

  @override
  String get onboardingBody2 =>
      'نفّذ عمليات حقيقية عبر واجهة CryptoLab وافهم كل نتيجة وسببها.';

  @override
  String get onboardingTitle3 => 'تدرّب وتابع تقدمك';

  @override
  String get onboardingBody3 =>
      'خُذ اختبارات، شارك في المنتدى، وشاهد تقدمك ينمو.';

  @override
  String get setupTitle => 'اربط Firebase';

  @override
  String get setupSubtitle =>
      'هذا الإصدار لا يحتوي على إعداد Firebase بعد. المحتوى التعليمي ومختبر الـAPI يعملان، لكن الحسابات والمحادثة والمنتدى والاختبارات تحتاج Firebase.';

  @override
  String get setupStep1 => 'أنشئ مشروع Firebase من لوحة تحكم Firebase.';

  @override
  String get setupStep2 =>
      'فعّل تسجيل الدخول بالبريد وكلمة المرور وأنشئ قاعدة بيانات Firestore.';

  @override
  String get setupStep3 =>
      'شغّل flutterfire configure أو أعد البناء بقيم مشروع Firebase.';

  @override
  String get setupStep4 =>
      'انشر ملفي firestore.rules وfirestore.indexes.json الموجودين في المشروع.';

  @override
  String get setupNote =>
      'التطبيق لا يحتوي أبدًا على مفاتيح خاصة. تُستخدم معرّفات العميل العامة فقط.';

  @override
  String get setupRunCommand =>
      'flutter run --dart-define=FIREBASE_PROJECT_ID=... --dart-define=FIREBASE_API_KEY=... --dart-define=FIREBASE_APP_ID=... --dart-define=FIREBASE_MESSAGING_SENDER_ID=...';

  @override
  String get setupOpenConsole => 'فتح لوحة تحكم Firebase';

  @override
  String get setupCheckAgain => 'تحقق مرة أخرى';

  @override
  String get setupNotConfigured =>
      'Firebase غير مُعد بعد. أضف القيم وأعد تشغيل التطبيق.';

  @override
  String get browseWithoutAccount => 'استكشف بدون حساب';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء الخير';

  @override
  String get homeSubtitle => 'جاهز لتفكيك خوارزمية أخرى؟';

  @override
  String get backendOnline => 'الـAPI يعمل';

  @override
  String get backendOffline => 'الـAPI غير متاح';

  @override
  String get learningProgress => 'تقدم التعلّم';

  @override
  String get continueLearning => 'أكمل التعلّم';

  @override
  String get algorithmsTitle => 'خوارزميات التشفير';

  @override
  String get recentActivity => 'آخر النشاطات';

  @override
  String get quickActions => 'إجراءات سريعة';

  @override
  String get noActivity =>
      'لا يوجد نشاط بعد. افتح درسًا أو جرّب المختبر للبدء.';

  @override
  String get startLearning => 'ابدأ التعلّم';

  @override
  String get completed => 'مكتمل';

  @override
  String get inProgress => 'قيد التقدم';

  @override
  String get notStarted => 'لم يبدأ';

  @override
  String get dailyTip => 'هل تعلم؟';

  @override
  String get dailyTipBody =>
      'MD5 وSHA-1 والتشفير الكلاسيكي أدوات تعليمية. استخدم تشفيرًا حديثًا موثقًا لحماية البيانات الحقيقية.';

  @override
  String get exploreAlgorithms => 'استكشف الخوارزميات';

  @override
  String get viewProgress => 'عرض التقدم';

  @override
  String get learnTitle => 'التعلّم';

  @override
  String get learnSubtitle => 'شرح واضح وأمثلة حقيقية وتطبيق عملي.';

  @override
  String get algorithmOverview => 'نظرة عامة';

  @override
  String get theProblem => 'المشكلة التي يحلها';

  @override
  String get howItWorks => 'كيف يعمل';

  @override
  String get stepByStep => 'خطوة بخطوة';

  @override
  String get inputs => 'المدخلات';

  @override
  String get outputs => 'المخرجات';

  @override
  String get interactiveExample => 'مثال تفاعلي';

  @override
  String get securityWarning => 'تحذير أمني';

  @override
  String get tryPlayground => 'افتح المختبر';

  @override
  String get takeQuiz => 'خُذ الاختبار';

  @override
  String get viewSimulation => 'شاهد المحاكاة';

  @override
  String get previousLesson => 'الدرس السابق';

  @override
  String get nextLesson => 'الدرس التالي';

  @override
  String get markComplete => 'علّم كمكتمل';

  @override
  String get completedLabel => 'مكتمل';

  @override
  String get relatedQuiz => 'اختبار مرتبط';

  @override
  String get difficulty => 'المستوى';

  @override
  String get beginner => 'مبتدئ';

  @override
  String get intermediate => 'متوسط';

  @override
  String get advanced => 'متقدم';

  @override
  String get allAlgorithms => 'كل الخوارزميات';

  @override
  String get lessonProgress => 'تقدم الدرس';

  @override
  String get lessonCompleted => 'تم إكمال الدرس';

  @override
  String get lessonNotCompleted => 'لم يكتمل بعد';

  @override
  String get selectAlgorithm => 'اختر خوارزمية';

  @override
  String get readLesson => 'اقرأ الدرس';

  @override
  String get practiceNow => 'تدرّب الآن';

  @override
  String get aboutAlgorithm => 'عن هذه الخوارزمية';

  @override
  String get realWorld => 'الاستخدام الواقعي';

  @override
  String get limitations => 'القيود';

  @override
  String get playgroundTitle => 'المختبر';

  @override
  String get playgroundSubtitle =>
      'أرسل مدخلات حقيقية إلى واجهة CryptoLab وافحص النتيجة.';

  @override
  String get operation => 'العملية';

  @override
  String get encrypt => 'تشفير';

  @override
  String get decrypt => 'فك التشفير';

  @override
  String get hash => 'تجزئة';

  @override
  String get simulate => 'محاكاة';

  @override
  String get plaintext => 'النص الأصلي';

  @override
  String get message => 'الرسالة';

  @override
  String get key => 'المفتاح';

  @override
  String get inputLabel => 'المدخل';

  @override
  String get publicKey => 'المفتاح العام';

  @override
  String get privateKey => 'المفتاح الخاص';

  @override
  String get run => 'تنفيذ العملية';

  @override
  String get result => 'النتيجة';

  @override
  String get output => 'الناتج';

  @override
  String get copyResult => 'نسخ النتيجة';

  @override
  String get resetForm => 'مسح';

  @override
  String get validationBinary8 => 'أدخل 8 بتات ثنائية بالضبط (0 أو 1).';

  @override
  String get validationBinary10 => 'أدخل 10 بتات ثنائية بالضبط (0 أو 1).';

  @override
  String get validationInteger => 'أدخل عددًا صحيحًا غير سالب.';

  @override
  String get validationPrime => 'أدخل عددًا أوليًا أكبر من 2.';

  @override
  String get validationBase =>
      'الأساس يجب أن يكون أكبر من 1 وأصغر من العدد الأولي.';

  @override
  String get validationPrivate => 'أدخل عددًا صحيحًا أكبر من 0.';

  @override
  String get pLabel => 'العدد الأولي p';

  @override
  String get qLabel => 'العدد الأولي q';

  @override
  String get eLabel => 'الأس العام e';

  @override
  String get primeLabel => 'العدد الأولي';

  @override
  String get baseLabel => 'أساس المولّد';

  @override
  String get privateALabel => 'المفتاح الخاص A';

  @override
  String get privateBLabel => 'المفتاح الخاص B';

  @override
  String get sharedKey => 'المفتاح المشترك';

  @override
  String get publicA => 'القيمة العامة A';

  @override
  String get publicB => 'القيمة العامة B';

  @override
  String get keysMatch => 'الطرفان وصلا إلى نفس المفتاح.';

  @override
  String get keysMismatch => 'المفتاحان الناتجان غير متطابقين.';

  @override
  String get hashLength => 'طول التجزئة';

  @override
  String get backendResult => 'استجابة الخادم';

  @override
  String get runHint => 'كل نتيجة أدناه تأتي من خادم FastAPI.';

  @override
  String get sdesHint =>
      'يعمل S-DES على كتلة واحدة من 8 بتات بمفتاح من 10 بتات.';

  @override
  String get rsaHint => 'هذا الـRSA التعليمي يشفّر أعدادًا صحيحة وليس نصوصًا.';

  @override
  String get dhHint =>
      'يتفق Diffie-Hellman على مفتاح مشترك، لكنه لا يشفّر الرسائل.';

  @override
  String get md5Hint =>
      'ينتج MD5 دائمًا تجزئة 128 بت، تظهر كـ32 حرفًا سادس عشريًا.';

  @override
  String get integerNotice => 'يجب أن تكون الرسالة رقمًا أصغر من المعامل n.';

  @override
  String get selectAlgorithmFirst => 'اختر خوارزمية لفتح مختبرها.';

  @override
  String get shareResult => 'تم نسخ النتيجة. شاركها مع مجموعة دراستك.';

  @override
  String get invalidKeyFormat =>
      'مفتاح المحادثة يجب أن يكون 10 بتات ثنائية بالضبط.';

  @override
  String get simulationsTitle => 'المحاكاة';

  @override
  String get simulationsSubtitle => 'تابع كل خوارزمية خطوة بخطوة.';

  @override
  String get dhSimulation => 'تبادل مفاتيح Diffie-Hellman';

  @override
  String get rsaSimulation => 'توليد مفاتيح RSA';

  @override
  String get md5Simulation => 'مسار تجزئة MD5';

  @override
  String get sdesSimulation => 'تشفير الكتل S-DES';

  @override
  String get nextStep => 'الخطوة التالية';

  @override
  String get previousStep => 'الخطوة السابقة';

  @override
  String get restart => 'إعادة';

  @override
  String get realResultNote =>
      'القيم المعروضة كنتائج تأتي من الخادم. الخطوات النظرية موضحة ولا يتم اختراع قيم لها.';

  @override
  String get simulationIntro => 'اختر محاكاة للبدء.';

  @override
  String get step => 'خطوة';

  @override
  String get finalResult => 'النتيجة النهائية';

  @override
  String get simulationResult => 'نتيجة المحاكاة';

  @override
  String get startSimulation => 'ابدأ المحاكاة';

  @override
  String get pickSimulation => 'اختر محاكاة';

  @override
  String get keysMatchQuestion => 'هل المفتاحان المشتركان متطابقان؟';

  @override
  String get computedPublicA => 'أليس تحسب A = g^a mod p';

  @override
  String get computedPublicB => 'بوب يحسب B = g^b mod p';

  @override
  String get computedSharedA => 'أليس تحسب K = B^a mod p';

  @override
  String get computedSharedB => 'بوب يحسب K = A^b mod p';

  @override
  String get privateA => 'قيمة أليس الخاصة';

  @override
  String get privateB => 'قيمة بوب الخاصة';

  @override
  String get prime => 'العدد الأولي p';

  @override
  String get base => 'الأساس g';

  @override
  String get modulus => 'المعامل n = p × q';

  @override
  String get totient => 'دالة أويلر φ(n)';

  @override
  String get privateExponent => 'الأس الخاص d';

  @override
  String get ciphertext => 'النص المشفر';

  @override
  String get plaintextResult => 'النص المستعاد';

  @override
  String get hashOutput => 'تجزئة MD5';

  @override
  String get sdesBlocks => 'كتل البتات';

  @override
  String get chatsTitle => 'محادثة مشفرة';

  @override
  String get newChat => 'محادثة جديدة';

  @override
  String get noChats => 'لا توجد محادثات بعد';

  @override
  String get noChatsBody =>
      'ابدأ محادثة مع متعلم آخر. تُشفّر الرسائل بـS-DES عبر الخادم.';

  @override
  String get noMessagesYet => 'لا توجد رسائل بعد';

  @override
  String get chatKeyTitle => 'عيّن مفتاح المحادثة';

  @override
  String get chatKeyBody =>
      'يجب أن يُدخل الطرفان المفتاح نفسه المكوّن من 10 بتات. يبقى على كل جهاز ولا يُخزّن في Firestore. فك التشفير من Playground يرسل المفتاح إلى الباك إند التعليمي.';

  @override
  String get chatKeyHint => '10 بتات ثنائية، مثال 1010101010';

  @override
  String get saveKey => 'حفظ المفتاح';

  @override
  String get keySaved => 'تم حفظ مفتاح المحادثة على هذا الجهاز.';

  @override
  String get validationKey => 'أدخل 10 بتات ثنائية بالضبط.';

  @override
  String get typeMessage => 'اكتب رسالة';

  @override
  String get sendMessage => 'إرسال الرسالة';

  @override
  String get encryptionNotice =>
      'المحادثة تعرض النص المشفّر. لقراءة الرسالة، افتحها في Playground وفكّها باستخدام S-DES. يرسل Playground النص المشفّر والمفتاح إلى الباك إند التعليمي. هذه ميزة تعليمية وليست آمنة للرسائل الحقيقية.';

  @override
  String get decryptFailed =>
      'تعذّر فك تشفير هذه الرسالة. تحقق من مفتاح المحادثة.';

  @override
  String get selectUser => 'اختر متعلمًا';

  @override
  String get noUsers => 'لا يوجد متعلمون آخرون بعد.';

  @override
  String get chatWith => 'محادثة مع';

  @override
  String get encryptedLabel => 'النص المشفر';

  @override
  String get decryptedLabel => 'المفكوك';

  @override
  String get decryptInPlayground => 'فك التشفير في Playground';

  @override
  String get chatKeyMissing => 'أضف مفتاح المحادثة المشترك قبل قراءة الرسائل.';

  @override
  String get enterChatKey => 'أدخل مفتاح المحادثة';

  @override
  String get lastMessage => 'آخر رسالة';

  @override
  String get you => 'أنت';

  @override
  String get chatCreated => 'تم إنشاء المحادثة.';

  @override
  String get openChat => 'فتح المحادثة';

  @override
  String get chooseRecipient => 'اختر من تريد محادثته';

  @override
  String get chatKeyLabel => 'مفتاح المحادثة';

  @override
  String get chatKeyHelp =>
      'شارك هذا المفتاح المكوّن من 10 بتات مع شريكك شخصيًا.';

  @override
  String get revealPlaintext => 'فك التشفير';

  @override
  String get hidePlaintext => 'إخفاء';

  @override
  String get blockCount => 'الكتل';

  @override
  String get encryptedBadge => 'مشفّر';

  @override
  String get forumTitle => 'المجتمع';

  @override
  String get forumSubtitle => 'اسأل، شارك ملاحظاتك، وساعد المتعلمين الآخرين.';

  @override
  String get newPost => 'منشور جديد';

  @override
  String get postTitle => 'العنوان';

  @override
  String get postBody => 'ماذا تريد أن تشارك؟';

  @override
  String get publish => 'نشر';

  @override
  String get noPosts => 'لا توجد منشورات بعد';

  @override
  String get noPostsBody => 'كن أول من يبدأ نقاشًا في المجتمع.';

  @override
  String get comments => 'التعليقات';

  @override
  String get addComment => 'أضف تعليقًا';

  @override
  String get noComments => 'لا توجد تعليقات بعد. ابدأ النقاش.';

  @override
  String get reply => 'رد';

  @override
  String get postPublished => 'تم نشر المنشور.';

  @override
  String get commentAdded => 'تم إضافة التعليق.';

  @override
  String get author => 'الكاتب';

  @override
  String get deletePost => 'حذف المنشور';

  @override
  String get deletePostConfirm => 'حذف هذا المنشور وتعليقاته؟';

  @override
  String get postDetails => 'منشور';

  @override
  String get commentHint => 'اكتب تعليقًا مفيدًا...';

  @override
  String get titleHint => 'عنوان واضح ومحدد';

  @override
  String get bodyHint => 'اشرح سؤالك أو فكرتك...';

  @override
  String get filterAll => 'الكل';

  @override
  String get algorithmTag => 'الخوارزمية';

  @override
  String get quizzesTitle => 'الاختبارات';

  @override
  String get quizzesSubtitle => 'تحقق من فهمك واجمع النقاط.';

  @override
  String get startQuiz => 'ابدأ الاختبار';

  @override
  String get score => 'النتيجة';

  @override
  String get correct => 'صحيح';

  @override
  String get incorrect => 'خطأ';

  @override
  String get correctAnswer => 'الإجابة الصحيحة';

  @override
  String get explanation => 'التفسير';

  @override
  String get nextQuestion => 'السؤال التالي';

  @override
  String get seeResults => 'عرض النتائج';

  @override
  String get quizResults => 'نتائج الاختبار';

  @override
  String get yourScore => 'نتيجتك';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get backToQuizzes => 'العودة للاختبارات';

  @override
  String get noQuizzes => 'لا توجد اختبارات متاحة';

  @override
  String get noQuizzesBody =>
      'تُحمّل الاختبارات من Firestore. أضفها باستخدام سكربت التهيئة المرفق.';

  @override
  String get retake => 'إعادة الاختبار';

  @override
  String get quizCompleted => 'تم إكمال الاختبار';

  @override
  String get bestScore => 'أفضل نتيجة';

  @override
  String get answerExplanation => 'لماذا هذه الإجابة صحيحة';

  @override
  String get finishQuiz => 'إنهاء الاختبار';

  @override
  String get quitQuiz => 'إنهاء الاختبار؟';

  @override
  String get quitQuizBody => 'ستفقد إجاباتك.';

  @override
  String get questionsCount => 'أسئلة';

  @override
  String get resultsSaved => 'تم حفظ نتيجتك في ملفك الشخصي.';

  @override
  String get scorePercent => 'نسبة النجاح';

  @override
  String get excellent => 'عمل ممتاز!';

  @override
  String get keepLearning => 'واصل. راجع الدرس وحاول مرة أخرى.';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get account => 'الحساب';

  @override
  String get learningStats => 'إحصاءات التعلّم';

  @override
  String get totalScore => 'إجمالي النقاط';

  @override
  String get quizzesTaken => 'الاختبارات المنجزة';

  @override
  String get algorithmsCompleted => 'الخوارزميات المكتملة';

  @override
  String get quizHistory => 'سجل الاختبارات';

  @override
  String get noQuizHistory => 'لا توجد محاولات بعد. خُذ اختبارًا لعرض سجلك.';

  @override
  String get progressTitle => 'التقدم';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get about => 'عن التطبيق';

  @override
  String get version => 'الإصدار';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get editName => 'اسم العرض';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي.';

  @override
  String get averageScore => 'متوسط النتيجة';

  @override
  String get recentScores => 'أحدث النتائج';

  @override
  String get changePhotoUrl => 'رابط الصورة';

  @override
  String get photoUrl => 'رابط الصورة';

  @override
  String get errInvalidEmail => 'عنوان البريد غير صحيح.';

  @override
  String get errUserNotFound => 'لا يوجد حساب بهذا البريد.';

  @override
  String get errWrongPassword => 'كلمة المرور غير صحيحة.';

  @override
  String get errEmailInUse => 'يوجد حساب بهذا البريد بالفعل.';

  @override
  String get errWeakPassword => 'اختر كلمة مرور أقوى.';

  @override
  String get errTooManyRequests => 'محاولات كثيرة. انتظر ثم حاول مرة أخرى.';

  @override
  String get errNetwork => 'خطأ في الشبكة. تحقق من اتصالك ثم أعد المحاولة.';

  @override
  String get errUnknown => 'خطأ غير متوقع. يرجى المحاولة مرة أخرى.';

  @override
  String get errFirebaseNotReady => 'لم يتم إعداد Firebase في هذا الإصدار.';

  @override
  String get errTimeout => 'انتهت مهلة الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get errConnection => 'تعذّر الاتصال بالخادم.';

  @override
  String get errServer => 'تعذّر على الخادم إكمال الطلب.';

  @override
  String get errUnauthorized => 'غير مصرح لك بهذا الإجراء.';

  @override
  String get errForbidden => 'ليس لديك صلاحية لهذا الإجراء.';

  @override
  String get errNotFound => 'العنصر المطلوب غير موجود.';

  @override
  String get errValidation => 'يرجى مراجعة القيم المدخلة.';

  @override
  String get errCryptoFailed => 'فشلت العملية التشفيرية.';

  @override
  String get errChatKey => 'مفتاح المحادثة مفقود أو غير صحيح.';

  @override
  String get errEmptyMessage => 'اكتب رسالة أولًا.';

  @override
  String get errMessageTooLong => 'هذه الرسالة طويلة جدًا للمحادثة التعليمية.';

  @override
  String get categoryHashing => 'التجزئة';

  @override
  String get categoryEncryption => 'التشفير';

  @override
  String get categoryKeyExchange => 'تبادل المفاتيح';

  @override
  String lessonsCompleted(int completed, int total) {
    return 'أكملت $completed من $total دروس';
  }

  @override
  String get signInToSaveProgress => 'سجّل الدخول لحفظ تقدمك.';

  @override
  String get progressSaved => 'تم تحديث التقدم.';

  @override
  String get continueLesson => 'متابعة الدرس';

  @override
  String get guest => 'زائر';

  @override
  String get signInToTrack => 'سجّل الدخول لتتبع تقدمك عبر الأجهزة.';

  @override
  String get notConfiguredShort => 'الحسابات تحتاج إعداد Firebase.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navLearn => 'التعلّم';

  @override
  String get navPlayground => 'المختبر';

  @override
  String get navCommunity => 'المجتمع';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get navChat => 'المحادثة';

  @override
  String get completionRate => 'نسبة الإكمال';

  @override
  String get lessonsLabel => 'دروس';

  @override
  String get algorithmLabel => 'الخوارزمية';

  @override
  String get topicLabel => 'الموضوع';

  @override
  String get stepLabel => 'خطوة';

  @override
  String get lessonDefinition => 'مقدمة وتعريف';

  @override
  String get lessonProblem => 'المشكلة التي يعالجها';

  @override
  String get lessonFormulas => 'الصيغ الرياضية';

  @override
  String get lessonSteps => 'الشرح خطوة بخطوة';

  @override
  String get lessonExample => 'مثال عملي';

  @override
  String get lessonAdvantages => 'المزايا';

  @override
  String get lessonImportantNote => 'ملاحظة مهمة';

  @override
  String get lessonNoContent => 'لا تتوفر دروس حاليًا.';
}
