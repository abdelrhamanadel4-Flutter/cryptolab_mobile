import '../../learning/domain/entities/localized_text.dart';
import '../domain/entities/quiz_definition.dart';
import '../domain/entities/quiz_question.dart';

class QuizCatalog {
  QuizCatalog._();

  static const List<QuizDefinition> all = [
    QuizDefinition(
      id: 'md5-basics',
      algorithmId: 'md5',
      title: 'MD5',
      subtitle: 'One-way hashing and message digests',
      questions: [
        QuizQuestion(
          id: 'md5-1',
          prompt: LocalizedText(
            en: 'What is MD5 designed to produce?',
            ar: 'ما الناتج الذي صُممت MD5 لإنتاجه؟',
          ),
          choices: [
            LocalizedText(
              en: 'A fixed-length message digest',
              ar: 'بصمة رسالة بطول ثابت',
            ),
            LocalizedText(
              en: 'A reversible ciphertext',
              ar: 'نص مشفر قابل للعكس',
            ),
            LocalizedText(
              en: 'A public and private key pair',
              ar: 'زوج من مفتاح عام وخاص',
            ),
            LocalizedText(
              en: 'A shared network session',
              ar: 'جلسة شبكة مشتركة',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'MD5 maps input data to a 128-bit digest; it does not encrypt data.',
            ar: 'تحول MD5 البيانات إلى بصمة من 128 بت، ولا تُشفّرها.',
          ),
        ),
        QuizQuestion(
          id: 'md5-2',
          prompt: LocalizedText(
            en: 'Can an MD5 digest be decrypted to recover the original message?',
            ar: 'هل يمكن فك بصمة MD5 لاستعادة الرسالة الأصلية؟',
          ),
          choices: [
            LocalizedText(
              en: 'No. Hashing is designed to be one-way.',
              ar: 'لا، فالتجزئة مصممة لتكون أحادية الاتجاه.',
            ),
            LocalizedText(
              en: 'Yes, with the public key.',
              ar: 'نعم، باستخدام المفتاح العام.',
            ),
            LocalizedText(
              en: 'Yes, if the digest is 128 bits.',
              ar: 'نعم، إذا كانت البصمة 128 بت.',
            ),
            LocalizedText(
              en: 'Only after padding is removed.',
              ar: 'فقط بعد إزالة الحشو.',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Hashing has no decryption operation. Guessing candidate inputs is not decryption.',
            ar: 'لا توجد عملية فك تجزئة؛ تجربة مدخلات محتملة ليست فك تشفير.',
          ),
        ),
        QuizQuestion(
          id: 'md5-3',
          prompt: LocalizedText(
            en: 'What is a collision in a hash function?',
            ar: 'ما المقصود بالتصادم في دالة التجزئة؟',
          ),
          choices: [
            LocalizedText(
              en: 'Two different inputs produce the same digest',
              ar: 'مدخلان مختلفان ينتجان البصمة نفسها',
            ),
            LocalizedText(
              en: 'A digest changes length for each input',
              ar: 'يتغير طول البصمة مع كل مدخل',
            ),
            LocalizedText(
              en: 'The input is encrypted twice',
              ar: 'يُشفّر المدخل مرتين',
            ),
            LocalizedText(
              en: 'A key cannot be generated',
              ar: 'تعذر إنشاء مفتاح',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'A collision is a pair of distinct messages with the same hash output.',
            ar: 'التصادم هو وجود رسالتين مختلفتين لهما ناتج التجزئة نفسه.',
          ),
        ),
        QuizQuestion(
          id: 'md5-4',
          prompt: LocalizedText(
            en: 'Why should MD5 not protect passwords or digital signatures today?',
            ar: 'لماذا لا ينبغي استخدام MD5 لحماية كلمات المرور أو التوقيعات الرقمية حاليًا؟',
          ),
          choices: [
            LocalizedText(
              en: 'Practical collision attacks make it unsuitable for security',
              ar: 'هجمات التصادم العملية تجعلها غير مناسبة للأمان',
            ),
            LocalizedText(
              en: 'It only accepts numbers',
              ar: 'لأنها تقبل الأرقام فقط',
            ),
            LocalizedText(
              en: 'It requires a private key',
              ar: 'لأنها تحتاج إلى مفتاح خاص',
            ),
            LocalizedText(
              en: 'Its digest is variable-length',
              ar: 'لأن طول بصمتها متغير',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'MD5 is cryptographically broken for collision resistance; use modern password hashing or secure hash algorithms.',
            ar: 'أمان مقاومة التصادم في MD5 مكسور؛ استخدم تجزئة كلمات مرور حديثة أو دوال تجزئة آمنة.',
          ),
        ),
      ],
    ),
    QuizDefinition(
      id: 'sdes-basics',
      algorithmId: 's-des',
      title: 'S-DES',
      subtitle: 'Educational block cipher fundamentals',
      questions: [
        QuizQuestion(
          id: 'sdes-1',
          prompt: LocalizedText(
            en: 'What is the block size in the educational S-DES algorithm used here?',
            ar: 'ما حجم الكتلة في خوارزمية S-DES التعليمية المستخدمة هنا؟',
          ),
          choices: [
            LocalizedText(en: '8 bits', ar: '8 بت'),
            LocalizedText(en: '10 bits', ar: '10 بت'),
            LocalizedText(en: '64 bits', ar: '64 بت'),
            LocalizedText(en: '128 bits', ar: '128 بت'),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'The classic simplified DES teaching example encrypts 8-bit blocks.',
            ar: 'مثال DES المبسط التعليمي يشفر كتلًا من 8 بت.',
          ),
        ),
        QuizQuestion(
          id: 'sdes-2',
          prompt: LocalizedText(
            en: 'How long is the S-DES input key in this implementation?',
            ar: 'ما طول مفتاح الإدخال في تنفيذ S-DES هذا؟',
          ),
          choices: [
            LocalizedText(en: '10 bits', ar: '10 بت'),
            LocalizedText(en: '8 bits', ar: '8 بت'),
            LocalizedText(en: '56 bits', ar: '56 بت'),
            LocalizedText(en: '128 bits', ar: '128 بت'),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'The teaching version takes a 10-bit key and derives round subkeys from it.',
            ar: 'يستخدم الإصدار التعليمي مفتاحًا من 10 بت ويشتق منه مفاتيح الجولات.',
          ),
        ),
        QuizQuestion(
          id: 'sdes-3',
          prompt: LocalizedText(
            en: 'Which pair of operations describes a basic block cipher structure?',
            ar: 'أي زوج من العمليات يصف البنية الأساسية للتشفير الكتلي؟',
          ),
          choices: [
            LocalizedText(
              en: 'Permutation and substitution',
              ar: 'التبديل والاستبدال',
            ),
            LocalizedText(
              en: 'Hashing and compression only',
              ar: 'التجزئة والضغط فقط',
            ),
            LocalizedText(
              en: 'Key agreement and signing',
              ar: 'اتفاق المفاتيح والتوقيع',
            ),
            LocalizedText(
              en: 'Encoding and networking',
              ar: 'الترميز والشبكات',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'S-DES illustrates repeated permutation/substitution operations controlled by round keys.',
            ar: 'توضح S-DES عمليات تبديل واستبدال متكررة تتحكم بها مفاتيح الجولات.',
          ),
        ),
        QuizQuestion(
          id: 'sdes-4',
          prompt: LocalizedText(
            en: 'Is S-DES suitable for protecting real messages?',
            ar: 'هل تصلح S-DES لحماية الرسائل الحقيقية؟',
          ),
          choices: [
            LocalizedText(
              en: 'No. It is a small educational cipher.',
              ar: 'لا، إنها خوارزمية تعليمية صغيرة.',
            ),
            LocalizedText(
              en: 'Yes, because its key is 10 bits.',
              ar: 'نعم، لأن مفتاحها 10 بت.',
            ),
            LocalizedText(
              en: 'Yes, if the message is short.',
              ar: 'نعم، إذا كانت الرسالة قصيرة.',
            ),
            LocalizedText(
              en: 'Only for public-key encryption.',
              ar: 'فقط للتشفير بالمفتاح العام.',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Its tiny key and block sizes make brute-force attacks trivial; use modern vetted encryption for real security.',
            ar: 'صغر المفتاح والكتلة يجعل تجربة المفاتيح سهلة جدًا؛ استخدم تشفيرًا حديثًا معتمدًا للأمان الحقيقي.',
          ),
        ),
      ],
    ),
    QuizDefinition(
      id: 'rsa-basics',
      algorithmId: 'rsa',
      title: 'RSA',
      subtitle: 'Public-key encryption and key generation',
      questions: [
        QuizQuestion(
          id: 'rsa-1',
          prompt: LocalizedText(
            en: 'Which values form the RSA modulus n?',
            ar: 'ما القيمتان اللتان تكوّنان معامل RSA المسمى n؟',
          ),
          choices: [
            LocalizedText(
              en: 'The product of two primes p and q',
              ar: 'حاصل ضرب عددين أوليين p وq',
            ),
            LocalizedText(
              en: 'The sum of the public and private exponents',
              ar: 'مجموع الأس العام والخاص',
            ),
            LocalizedText(
              en: 'The hash of the plaintext',
              ar: 'تجزئة النص الصريح',
            ),
            LocalizedText(
              en: 'The shared Diffie-Hellman secret',
              ar: 'سر Diffie-Hellman المشترك',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'RSA computes n = p × q and uses n in both public and private keys.',
            ar: 'تحسب RSA القيمة n = p × q وتستخدم n في المفتاحين العام والخاص.',
          ),
        ),
        QuizQuestion(
          id: 'rsa-2',
          prompt: LocalizedText(
            en: 'Which key should a sender use to encrypt data for an RSA recipient?',
            ar: 'أي مفتاح يستخدمه المرسل لتشفير بيانات موجهة إلى مستلم RSA؟',
          ),
          choices: [
            LocalizedText(
              en: 'The recipient’s public key',
              ar: 'المفتاح العام للمستلم',
            ),
            LocalizedText(
              en: 'The sender’s private key',
              ar: 'المفتاح الخاص للمرسل',
            ),
            LocalizedText(
              en: 'The recipient’s private key',
              ar: 'المفتاح الخاص للمستلم',
            ),
            LocalizedText(en: 'A hash digest', ar: 'بصمة تجزئة'),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Anyone may encrypt with the recipient’s public key; only the matching private key decrypts.',
            ar: 'يمكن للجميع التشفير بالمفتاح العام للمستلم، بينما يفك التشفير المفتاح الخاص المطابق فقط.',
          ),
        ),
        QuizQuestion(
          id: 'rsa-3',
          prompt: LocalizedText(
            en: 'What is required of the public exponent e relative to φ(n)?',
            ar: 'ما الشرط المطلوب للأس العام e بالنسبة إلى φ(n)؟',
          ),
          choices: [
            LocalizedText(en: 'gcd(e, φ(n)) = 1', ar: 'gcd(e, φ(n)) = 1'),
            LocalizedText(
              en: 'e must equal φ(n)',
              ar: 'يجب أن يساوي e القيمة φ(n)',
            ),
            LocalizedText(en: 'e must be zero', ar: 'يجب أن يساوي e صفرًا'),
            LocalizedText(
              en: 'e must divide both p and q',
              ar: 'يجب أن يقسم e العددين p وq',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'The exponent must be coprime to φ(n) so its modular inverse d can be found.',
            ar: 'يجب أن يكون الأس أوليًا نسبيًا مع φ(n) حتى يوجد معكوسه الضربي d.',
          ),
        ),
        QuizQuestion(
          id: 'rsa-4',
          prompt: LocalizedText(
            en: 'What does the private exponent d provide?',
            ar: 'ماذا يتيح الأس الخاص d؟',
          ),
          choices: [
            LocalizedText(
              en: 'The inverse of e modulo φ(n)',
              ar: 'معكوس e بترديد φ(n)',
            ),
            LocalizedText(en: 'The sum of p and q', ar: 'مجموع p وq'),
            LocalizedText(en: 'A hash collision', ar: 'تصادم تجزئة'),
            LocalizedText(en: 'A second public modulus', ar: 'معامل عام ثانٍ'),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'RSA chooses d so that e·d ≡ 1 (mod φ(n)); d is kept private.',
            ar: 'تختار RSA قيمة d بحيث e·d ≡ 1 (mod φ(n)) وتبقي d سرية.',
          ),
        ),
      ],
    ),
    QuizDefinition(
      id: 'dh-basics',
      algorithmId: 'diffie-hellman',
      title: 'Diffie-Hellman',
      subtitle: 'Agreeing on a shared secret over a public channel',
      questions: [
        QuizQuestion(
          id: 'dh-1',
          prompt: LocalizedText(
            en: 'What is the main purpose of Diffie-Hellman?',
            ar: 'ما الغرض الأساسي من Diffie-Hellman؟',
          ),
          choices: [
            LocalizedText(
              en: 'Agree on a shared secret over a public channel',
              ar: 'الاتفاق على سر مشترك عبر قناة عامة',
            ),
            LocalizedText(
              en: 'Hash a message to a fixed length',
              ar: 'تجزئة رسالة إلى طول ثابت',
            ),
            LocalizedText(
              en: 'Encrypt with one shared block key only',
              ar: 'التشفير بمفتاح كتلي مشترك فقط',
            ),
            LocalizedText(
              en: 'Create a digital certificate',
              ar: 'إنشاء شهادة رقمية',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Diffie-Hellman establishes common secret material; it does not itself encrypt application data.',
            ar: 'تنشئ Diffie-Hellman مادة سرية مشتركة، لكنها لا تشفر بيانات التطبيق بنفسها.',
          ),
        ),
        QuizQuestion(
          id: 'dh-2',
          prompt: LocalizedText(
            en: 'Which information is normally public in a basic Diffie-Hellman exchange?',
            ar: 'ما المعلومات التي تكون عامة عادةً في تبادل Diffie-Hellman الأساسي؟',
          ),
          choices: [
            LocalizedText(
              en: 'The prime p, generator g, and exchanged public values',
              ar: 'العدد الأولي p والمولد g والقيم العامة المتبادلة',
            ),
            LocalizedText(
              en: 'Alice’s and Bob’s private exponents',
              ar: 'الأسّان الخاصان بأليس وبوب',
            ),
            LocalizedText(
              en: 'The final private exponent',
              ar: 'الأس الخاص النهائي',
            ),
            LocalizedText(
              en: 'Every password used by both parties',
              ar: 'كل كلمات المرور التي يستخدمها الطرفان',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Private exponents stay secret; public parameters and public values can be sent openly.',
            ar: 'تبقى الأسس الخاصة سرية، ويمكن نشر المعاملات والقيم العامة.',
          ),
        ),
        QuizQuestion(
          id: 'dh-3',
          prompt: LocalizedText(
            en: 'Why can both parties derive the same shared value?',
            ar: 'لماذا يستطيع الطرفان اشتقاق القيمة المشتركة نفسها؟',
          ),
          choices: [
            LocalizedText(
              en: '(gᵃ)ᵇ mod p equals (gᵇ)ᵃ mod p',
              ar: 'القيمة (gᵃ)ᵇ mod p تساوي (gᵇ)ᵃ mod p',
            ),
            LocalizedText(
              en: 'They exchange their private exponents',
              ar: 'لأنهما يتبادلان الأسس الخاصة',
            ),
            LocalizedText(
              en: 'Both hash the public prime',
              ar: 'لأنهما يجزّئان العدد الأولي العام',
            ),
            LocalizedText(
              en: 'The generator is always the secret',
              ar: 'لأن المولد هو السر دائمًا',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Modular exponentiation gives g^(ab) mod p to both parties without revealing a or b.',
            ar: 'يعطي رفع الأس بترديد p القيمة g^(ab) للطرفين دون كشف a أو b.',
          ),
        ),
        QuizQuestion(
          id: 'dh-4',
          prompt: LocalizedText(
            en: 'What security problem remains if basic Diffie-Hellman is unauthenticated?',
            ar: 'ما المشكلة الأمنية التي تبقى إذا لم تتم مصادقة Diffie-Hellman الأساسي؟',
          ),
          choices: [
            LocalizedText(
              en: 'A man-in-the-middle can establish separate secrets with each party',
              ar: 'يمكن لهجوم الرجل في الوسط إنشاء سر منفصل مع كل طرف',
            ),
            LocalizedText(
              en: 'The shared secret is always public',
              ar: 'يكون السر المشترك عامًا دائمًا',
            ),
            LocalizedText(
              en: 'The prime becomes a password',
              ar: 'يتحول العدد الأولي إلى كلمة مرور',
            ),
            LocalizedText(
              en: 'The algorithm cannot use modular arithmetic',
              ar: 'لا تستطيع الخوارزمية استخدام الحساب بترديد عدد',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Authentication (for example, certificates or signatures) is needed to prevent key-substitution attacks.',
            ar: 'تلزم المصادقة، مثل الشهادات أو التوقيعات، لمنع استبدال المفاتيح.',
          ),
        ),
      ],
    ),
  ];

  static QuizDefinition? byId(String id) {
    for (final quiz in all) {
      if (quiz.id == id) return quiz;
    }
    return null;
  }
}
