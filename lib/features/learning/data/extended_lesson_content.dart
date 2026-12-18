import '../domain/entities/lesson.dart';
import '../domain/entities/localized_text.dart';

LocalizedText _t(String en, String ar) => LocalizedText(en: en, ar: ar);

Lesson _lesson({
  required String id,
  required String name,
  required String category,
  required String taglineEn,
  required String taglineAr,
  required String overviewEn,
  required String overviewAr,
  required String problemEn,
  required String problemAr,
  required String howEn,
  required String howAr,
  required List<(String, String)> steps,
  required List<(String, String)> formulas,
  required List<(String, String)> advantages,
  required List<(String, String)> inputs,
  required List<(String, String)> outputs,
  required String exampleEn,
  required String exampleAr,
  required String warningEn,
  required String warningAr,
  required String useEn,
  required String useAr,
  required String limitsEn,
  required String limitsAr,
}) => Lesson(
  id: id,
  name: name,
  category: category,
  difficulty: 'beginner',
  quizId: id == 'pipeline' ? '' : '$id-basics',
  tagline: _t(taglineEn, taglineAr),
  overview: _t(overviewEn, overviewAr),
  problem: _t(problemEn, problemAr),
  howItWorks: _t(howEn, howAr),
  steps: [
    for (var i = 0; i < steps.length; i++)
      LessonStep(
        title: _t('${i + 1}. ${steps[i].$1}', '${i + 1}. ${steps[i].$2}'),
        body: _t(steps[i].$1, steps[i].$2),
      ),
  ],
  formulas: formulas.map((e) => _t(e.$1, e.$2)).toList(),
  advantages: advantages.map((e) => _t(e.$1, e.$2)).toList(),
  inputs: inputs.map((e) => _t(e.$1, e.$2)).toList(),
  outputs: outputs.map((e) => _t(e.$1, e.$2)).toList(),
  example: _t(exampleEn, exampleAr),
  warning: _t(warningEn, warningAr),
  realWorld: _t(useEn, useAr),
  limitations: _t(limitsEn, limitsAr),
);

final extendedLessons = <Lesson>[
  Lesson(
    id: 'des',
    name: 'DES',
    category: 'symmetric encryption',
    difficulty: 'beginner',
    quizId: 'des-basics',
    tagline: LocalizedText(
      en: 'A classic 16-round block cipher.',
      ar: 'ØªØ´ÙÙŠØ± ÙƒØªÙ„ÙŠ ÙƒÙ„Ø§Ø³ÙŠÙƒÙŠ ÙŠØªÙƒÙˆÙ‘Ù† Ù…Ù† 16 Ø¬ÙˆÙ„Ø©.',
    ),
    overview: LocalizedText(
      en: 'DES encrypts 64-bit blocks with a 56-bit effective key. It is useful for studying Feistel networks and round-key schedules.',
      ar: 'ÙŠØ´ÙÙ‘Ø± DES ÙƒØªÙ„Ù‹Ø§ Ø¨Ø·ÙˆÙ„ 64 Ø¨Øª Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… Ù…ÙØªØ§Ø­ ÙØ¹Ù„ÙŠ Ø·ÙˆÙ„Ù‡ 56 Ø¨Øª. ÙŠÙÙŠØ¯ ÙÙŠ Ø¯Ø±Ø§Ø³Ø© Ø´Ø¨ÙƒØ© Feistel ÙˆØ¬Ø¯ÙˆÙ„Ø© Ù…ÙØ§ØªÙŠØ­ Ø§Ù„Ø¬ÙˆÙ„Ø§Øª.',
    ),
    problem: LocalizedText(
      en: 'How can the same secret key transform readable data into reversible ciphertext?',
      ar: 'ÙƒÙŠÙ ÙŠØ­ÙˆÙ‘Ù„ Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø³Ø±ÙŠ Ù†ÙØ³Ù‡ Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª Ø§Ù„Ù…Ù‚Ø±ÙˆØ¡Ø© Ø¥Ù„Ù‰ Ù†Øµ Ù…Ø´ÙÙ‘Ø± Ù‚Ø§Ø¨Ù„ Ù„Ù„Ø¹ÙƒØ³ØŸ',
    ),
    howItWorks: LocalizedText(
      en: 'DES applies an initial permutation, splits each block, runs 16 Feistel rounds with derived subkeys, then applies a final permutation.',
      ar: 'ÙŠØ·Ø¨Ù‘Ù‚ DES ØªØ¨Ø¯ÙŠÙ„Ù‹Ø§ Ø£ÙˆÙ„ÙŠÙ‹Ø§ØŒ ÙˆÙŠÙ‚Ø³Ù… Ø§Ù„ÙƒØªÙ„Ø©ØŒ Ø«Ù… ÙŠÙ†ÙØ° 16 Ø¬ÙˆÙ„Ø© Feistel Ø¨Ù…ÙØ§ØªÙŠØ­ ÙØ±Ø¹ÙŠØ© Ù…Ø´ØªÙ‚Ø©ØŒ ÙˆÙŠÙ†Ù‡ÙŠ Ø¨ØªØ¨Ø¯ÙŠÙ„ Ø£Ø®ÙŠØ±.',
    ),
    steps: [
      LessonStep(
        title: LocalizedText(
          en: '1. Create round keys',
          ar: '1. Ø¥Ù†Ø´Ø§Ø¡ Ù…ÙØ§ØªÙŠØ­ Ø§Ù„Ø¬ÙˆÙ„Ø§Øª',
        ),
        body: LocalizedText(
          en: 'PC-1 selects and permutes key bits; rotations and PC-2 produce sixteen 48-bit round keys.',
          ar: 'ÙŠØ®ØªØ§Ø± PC-1 Ø¨ØªØ§Øª Ø§Ù„Ù…ÙØªØ§Ø­ ÙˆÙŠØ¨Ø¯Ù„Ù‡Ø§Ø› Ø«Ù… ØªÙ†ØªØ¬ Ø§Ù„Ø¥Ø²Ø§Ø­Ø§Øª ÙˆPC-2 Ø³ØªØ© Ø¹Ø´Ø± Ù…ÙØªØ§Ø­Ù‹Ø§ ÙØ±Ø¹ÙŠÙ‹Ø§ Ø¨Ø·ÙˆÙ„ 48 Ø¨Øª.',
        ),
      ),
      LessonStep(
        title: LocalizedText(
          en: '2. Run Feistel rounds',
          ar: '2. ØªÙ†ÙÙŠØ° Ø¬ÙˆÙ„Ø§Øª Feistel',
        ),
        body: LocalizedText(
          en: 'Each round expands, mixes with a subkey, substitutes, permutes, and combines the two halves.',
          ar: 'ØªÙˆØ³Ù‘Ø¹ ÙƒÙ„ Ø¬ÙˆÙ„Ø© Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª ÙˆØªØ®Ù„Ø·Ù‡Ø§ Ø¨Ù…ÙØªØ§Ø­ ÙØ±Ø¹ÙŠ Ø«Ù… ØªØ³ØªØ¨Ø¯Ù„ Ø§Ù„Ø¨ØªØ§Øª ÙˆØªØ¨Ø¯Ù„Ù‡Ø§ ÙˆØªØ¯Ù…Ø¬ Ù†ØµÙÙŠ Ø§Ù„ÙƒØªÙ„Ø©.',
        ),
      ),
      LessonStep(
        title: LocalizedText(
          en: '3. Reverse the key order',
          ar: '3. Ø¹ÙƒØ³ ØªØ±ØªÙŠØ¨ Ø§Ù„Ù…ÙØ§ØªÙŠØ­',
        ),
        body: LocalizedText(
          en: 'Decryption uses the same round structure but applies the round keys in reverse order.',
          ar: 'ÙŠØ³ØªØ®Ø¯Ù… ÙÙƒ Ø§Ù„ØªØ´ÙÙŠØ± Ø¨Ù†ÙŠØ© Ø§Ù„Ø¬ÙˆÙ„Ø§Øª Ù†ÙØ³Ù‡Ø§ Ù„ÙƒÙ† Ø¨ØªØ±ØªÙŠØ¨ Ù…ÙØ§ØªÙŠØ­ Ù…Ø¹ÙƒÙˆØ³.',
        ),
      ),
    ],
    formulas: [
      LocalizedText(
        en: '16 rounds; 64-bit block; 56 effective key bits',
        ar: '16 Ø¬ÙˆÙ„Ø©Ø› ÙƒØªÙ„Ø© 64 Ø¨ØªØ› 56 Ø¨Øª ÙØ¹Ù„ÙŠÙ‹Ø§ Ù„Ù„Ù…ÙØªØ§Ø­',
      ),
    ],
    advantages: [
      LocalizedText(
        en: 'A clear example of a Feistel block cipher and key scheduling.',
        ar: 'Ù…Ø«Ø§Ù„ ÙˆØ§Ø¶Ø­ Ø¹Ù„Ù‰ ØªØ´ÙÙŠØ± Feistel ÙˆØ¬Ø¯ÙˆÙ„Ø© Ø§Ù„Ù…ÙØ§ØªÙŠØ­.',
      ),
    ],
    inputs: [
      LocalizedText(
        en: 'Plaintext or ciphertext, an 8-byte key, and a mode such as CBC.',
        ar: 'Ù†Øµ ØµØ±ÙŠØ­ Ø£Ùˆ Ù…Ø´ÙÙ‘Ø±ØŒ ÙˆÙ…ÙØªØ§Ø­ 8 Ø¨Ø§ÙŠØªØŒ ÙˆÙ†Ù…Ø· Ù…Ø«Ù„ CBC.',
      ),
    ],
    outputs: [
      LocalizedText(
        en: 'Ciphertext or plaintext, IV for CBC, and optionally all 16 round keys.',
        ar: 'Ù†Øµ Ù…Ø´ÙÙ‘Ø± Ø£Ùˆ ØµØ±ÙŠØ­ØŒ ÙˆIV Ø¹Ù†Ø¯ CBCØŒ ÙˆÙŠÙ…ÙƒÙ† Ø¹Ø±Ø¶ Ù…ÙØ§ØªÙŠØ­ Ø§Ù„Ø¬ÙˆÙ„Ø§Øª Ø§Ù„Ù€16.',
      ),
    ],
    example: LocalizedText(
      en: 'In Secure Data Lab, encrypt â€œHello Labâ€ with DES-CBC, then inspect the ciphertext, IV, and round keys.',
      ar: 'ÙÙŠ Ù…Ø®ØªØ¨Ø± Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª Ø§Ù„Ø¢Ù…Ù†ØŒ Ø´ÙÙ‘Ø± â€œHello Labâ€ Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… DES-CBC Ø«Ù… Ø§ÙØ­Øµ Ø§Ù„Ù†Øµ Ø§Ù„Ù…Ø´ÙÙ‘Ø± ÙˆIV ÙˆÙ…ÙØ§ØªÙŠØ­ Ø§Ù„Ø¬ÙˆÙ„Ø§Øª.',
    ),
    warning: LocalizedText(
      en: 'DES is obsolete because its key is too short. Use it only for learning.',
      ar: 'Ø£ØµØ¨Ø­ DES Ù‚Ø¯ÙŠÙ…Ù‹Ø§ Ù„Ø£Ù† Ù…ÙØªØ§Ø­Ù‡ Ù‚ØµÙŠØ± Ø¬Ø¯Ù‹Ø§. Ø§Ø³ØªØ®Ø¯Ù…Ù‡ Ù„Ù„ØªØ¹Ù„Ù… ÙÙ‚Ø·.',
    ),
    realWorld: LocalizedText(
      en: 'DES is historically important, but it is obsolete and unsuitable for protecting real data.',
      ar: 'لـDES أهمية تاريخية، لكنه قديم وغير مناسب لحماية البيانات الحقيقية.',
    ),
    limitations: LocalizedText(
      en: 'Its 56-bit effective key can be brute-forced with modern resources.',
      ar: 'ÙŠÙ…ÙƒÙ† ØªØ¬Ø±Ø¨Ø© ÙƒÙ„ Ù…ÙØ§ØªÙŠØ­Ù‡ Ø°Ø§Øª 56 Ø¨Øª Ø¨Ù…ÙˆØ§Ø±Ø¯ Ø§Ù„Ø­ÙˆØ³Ø¨Ø© Ø§Ù„Ø­Ø¯ÙŠØ«Ø©.',
    ),
  ),
  _lesson(
    id: 'sha-1',
    name: 'SHA-1',
    category: 'hashing',
    taglineEn: 'A 160-bit message digest.',
    taglineAr: 'Ø¨ØµÙ…Ø© Ø±Ø³Ø§Ù„Ø© Ø¨Ø·ÙˆÙ„ 160 Ø¨Øª.',
    overviewEn:
        'SHA-1 maps input data to a fixed 160-bit digest. Hashing is one-way and is not encryption.',
    overviewAr:
        'ØªØ­ÙˆÙ‘Ù„ SHA-1 Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª Ø¥Ù„Ù‰ Ø¨ØµÙ…Ø© Ø«Ø§Ø¨ØªØ© Ø¨Ø·ÙˆÙ„ 160 Ø¨Øª. Ø§Ù„ØªØ¬Ø²Ø¦Ø© Ø£Ø­Ø§Ø¯ÙŠØ© Ø§Ù„Ø§ØªØ¬Ø§Ù‡ ÙˆÙ„ÙŠØ³Øª ØªØ´ÙÙŠØ±Ù‹Ø§.',
    problemEn:
        'How can two copies of data be compared using short fingerprints?',
    problemAr:
        'ÙƒÙŠÙ Ù†Ù‚Ø§Ø±Ù† Ù†Ø³Ø®ØªÙŠÙ† Ù…Ù† Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… Ø¨ØµÙ…Ø§Øª Ù‚ØµÙŠØ±Ø©ØŸ',
    howEn:
        'The message is padded and processed in 512-bit blocks; each block updates a five-word state that becomes the digest.',
    howAr:
        'ØªØ­Ø´Ù‰ Ø§Ù„Ø±Ø³Ø§Ù„Ø© ÙˆØªØ¹Ø§Ù„Ø¬ ÙÙŠ ÙƒØªÙ„ 512 Ø¨ØªØ› ÙˆØªØ­Ø¯Ù‘Ø« ÙƒÙ„ ÙƒØªÙ„Ø© Ø­Ø§Ù„Ø© Ù…Ù† Ø®Ù…Ø³ ÙƒÙ„Ù…Ø§Øª Ù„ØªÙƒÙˆÙŠÙ† Ø§Ù„Ø¨ØµÙ…Ø©.',
    steps: [
      ('Encode and pad the message', 'ØªØ±Ù…ÙŠØ² Ø§Ù„Ø±Ø³Ø§Ù„Ø© ÙˆØ­Ø´ÙˆÙ‡Ø§'),
      ('Process each 512-bit block', 'Ù…Ø¹Ø§Ù„Ø¬Ø© ÙƒÙ„ ÙƒØªÙ„Ø© 512 Ø¨Øª'),
      ('Read the 160-bit digest', 'Ù‚Ø±Ø§Ø¡Ø© Ø§Ù„Ø¨ØµÙ…Ø© Ø°Ø§Øª 160 Ø¨Øª'),
    ],
    formulas: [
      (
        '160-bit digest; 40 hexadecimal characters',
        'Ø¨ØµÙ…Ø© 160 Ø¨ØªØ› 40 Ø®Ø§Ù†Ø© Ø³Ø¯Ø§Ø³ÙŠØ© Ø¹Ø´Ø±ÙŠØ©',
      ),
    ],
    advantages: [
      (
        'Useful for understanding fixed-size digests and integrity checks.',
        'Ù…ÙÙŠØ¯Ø© Ù„ÙÙ‡Ù… Ø§Ù„Ø¨ØµÙ…Ø§Øª Ø§Ù„Ø«Ø§Ø¨ØªØ© ÙˆØ§Ù„ØªØ­Ù‚Ù‚ Ù…Ù† Ø³Ù„Ø§Ù…Ø© Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª.',
      ),
    ],
    inputs: [
      ('Any byte sequence or text.', 'Ø£ÙŠ Ø³Ù„Ø³Ù„Ø© Ø¨Ø§ÙŠØªØ§Øª Ø£Ùˆ Ù†Øµ.'),
    ],
    outputs: [
      (
        'A 160-bit digest; no decryption key exists.',
        'Ø¨ØµÙ…Ø© 160 Ø¨ØªØ› Ù„Ø§ ÙŠÙˆØ¬Ø¯ Ù…ÙØªØ§Ø­ Ù„ÙÙƒÙ‡Ø§.',
      ),
    ],
    exampleEn:
        'Hash â€œHello Labâ€ with SHA-1, then change one character and compare the digests.',
    exampleAr:
        'Ø§Ø­Ø³Ø¨ Ø¨ØµÙ…Ø© â€œHello Labâ€ Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… SHA-1ØŒ Ø«Ù… ØºÙŠÙ‘Ø± Ø­Ø±ÙÙ‹Ø§ ÙˆÙ‚Ø§Ø±Ù† Ø§Ù„Ø¨ØµÙ…ØªÙŠÙ†.',
    warningEn:
        'SHA-1 has known collision attacks and must not protect new security systems.',
    warningAr:
        'Ù„Ø¯Ù‰ SHA-1 Ù‡Ø¬Ù…Ø§Øª ØªØµØ§Ø¯Ù… Ù…Ø¹Ø±ÙˆÙØ© ÙˆÙ„Ø§ ÙŠÙ†Ø¨ØºÙŠ Ø§Ø³ØªØ®Ø¯Ø§Ù…Ù‡Ø§ Ù„Ø­Ù…Ø§ÙŠØ© Ø£Ù†Ø¸Ù…Ø© Ø¬Ø¯ÙŠØ¯Ø©.',
    useEn:
        'It remains useful in historical examples and compatibility contexts.',
    useAr:
        'Ù‚Ø¯ ØªØ¸Ù‡Ø± ÙÙŠ Ø£Ù…Ø«Ù„Ø© ØªØ§Ø±ÙŠØ®ÙŠØ© Ø£Ùˆ Ù„Ø£ØºØ±Ø§Ø¶ Ø§Ù„ØªÙˆØ§ÙÙ‚ Ù…Ø¹ Ø£Ù†Ø¸Ù…Ø© Ù‚Ø¯ÙŠÙ…Ø©.',
    limitsEn: 'A matching digest alone does not prove who sent the data.',
    limitsAr:
        'ØªØ·Ø§Ø¨Ù‚ Ø§Ù„Ø¨ØµÙ…Ø© ÙˆØ­Ø¯Ù‡ Ù„Ø§ ÙŠØ«Ø¨Øª Ù‡ÙˆÙŠØ© Ù…Ø±Ø³Ù„ Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª.',
  ),
  _lesson(
    id: 'dss',
    name: 'DSS / DSA',
    category: 'digital signatures',
    taglineEn: 'A public-key method for signing and verification.',
    taglineAr: 'Ø£Ø³Ù„ÙˆØ¨ Ù…ÙØªØ§Ø­ Ø¹Ø§Ù… Ù„Ù„ØªÙˆÙ‚ÙŠØ¹ ÙˆØ§Ù„ØªØ­Ù‚Ù‚.',
    overviewEn:
        'DSS uses a private key to create a signature and the matching public key to verify it. It provides authenticity and integrity, not secrecy.',
    overviewAr:
        'ÙŠØ³ØªØ®Ø¯Ù… DSS Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø®Ø§Øµ Ù„Ø¥Ù†Ø´Ø§Ø¡ ØªÙˆÙ‚ÙŠØ¹ ÙˆØ§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø¹Ø§Ù… Ø§Ù„Ù…Ø·Ø§Ø¨Ù‚ Ù„Ù„ØªØ­Ù‚Ù‚ Ù…Ù†Ù‡. ÙŠÙˆÙØ± Ø¥Ø«Ø¨Ø§Øª Ø§Ù„Ù…ØµØ¯Ø± ÙˆØ§Ù„Ø³Ù„Ø§Ù…Ø©ØŒ Ù„Ø§ Ø§Ù„Ø³Ø±ÙŠØ©.',
    problemEn:
        'How can a recipient check who signed a message and whether it changed?',
    problemAr:
        'ÙƒÙŠÙ ÙŠØªØ­Ù‚Ù‚ Ø§Ù„Ù…Ø³ØªÙ„Ù… Ù…Ù…Ù† ÙˆÙ‚Ù‘Ø¹ Ø§Ù„Ø±Ø³Ø§Ù„Ø© ÙˆÙ…Ø§ Ø¥Ø°Ø§ ÙƒØ§Ù†Øª Ù‚Ø¯ ØªØºÙŠØ±ØªØŸ',
    howEn:
        'The signer combines a message digest with private-key operations to create a pair of signature values; verification checks them with the public key.',
    howAr:
        'ÙŠØ¯Ù…Ø¬ Ø§Ù„Ù…ÙˆÙ‚Ù‘Ø¹ Ø¨ØµÙ…Ø© Ø§Ù„Ø±Ø³Ø§Ù„Ø© Ù…Ø¹ Ø¹Ù…Ù„ÙŠØ§Øª Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø®Ø§Øµ Ù„Ø¥Ù†Ø´Ø§Ø¡ Ù‚ÙŠÙ…ØªÙŠ ØªÙˆÙ‚ÙŠØ¹Ø› ÙˆÙŠØªØ­Ù‚Ù‚ Ø§Ù„Ù…Ø³ØªÙ„Ù… Ù…Ù†Ù‡Ù…Ø§ Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø¹Ø§Ù….',
    steps: [
      (
        'Generate or choose parameters and keys',
        'Ø¥Ù†Ø´Ø§Ø¡ Ø£Ùˆ Ø§Ø®ØªÙŠØ§Ø± Ø§Ù„Ù…Ø¹Ø§Ù…Ù„Ø§Øª ÙˆØ§Ù„Ù…ÙØ§ØªÙŠØ­',
      ),
      (
        'Sign the message with the private key',
        'ØªÙˆÙ‚ÙŠØ¹ Ø§Ù„Ø±Ø³Ø§Ù„Ø© Ø¨Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø®Ø§Øµ',
      ),
      (
        'Verify using the public key',
        'Ø§Ù„ØªØ­Ù‚Ù‚ Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø¹Ø§Ù…',
      ),
    ],
    formulas: [
      (
        'Sign: private key; Verify: matching public key',
        'Ø§Ù„ØªÙˆÙ‚ÙŠØ¹: Ù…ÙØªØ§Ø­ Ø®Ø§ØµØ› Ø§Ù„ØªØ­Ù‚Ù‚: Ø§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø¹Ø§Ù… Ø§Ù„Ù…Ø·Ø§Ø¨Ù‚',
      ),
    ],
    advantages: [
      (
        'Lets others verify a message without learning the signing private key.',
        'ÙŠØ³Ù…Ø­ Ù„Ù„Ø¢Ø®Ø±ÙŠÙ† Ø¨Ø§Ù„ØªØ­Ù‚Ù‚ Ù…Ù† Ø§Ù„Ø±Ø³Ø§Ù„Ø© Ø¯ÙˆÙ† Ù…Ø¹Ø±ÙØ© Ù…ÙØªØ§Ø­ Ø§Ù„ØªÙˆÙ‚ÙŠØ¹ Ø§Ù„Ø®Ø§Øµ.',
      ),
    ],
    inputs: [
      (
        'Message, key parameters, and private or public key depending on operation.',
        'Ø§Ù„Ø±Ø³Ø§Ù„Ø© ÙˆÙ…Ø¹Ø§Ù…Ù„Ø§Øª Ø§Ù„Ù…ÙØ§ØªÙŠØ­ ÙˆØ§Ù„Ù…ÙØªØ§Ø­ Ø§Ù„Ø®Ø§Øµ Ø£Ùˆ Ø§Ù„Ø¹Ø§Ù… Ø­Ø³Ø¨ Ø§Ù„Ø¹Ù…Ù„ÙŠØ©.',
      ),
    ],
    outputs: [
      (
        'A signature pair and a valid/invalid verification result.',
        'Ø²ÙˆØ¬ Ù‚ÙŠÙ… Ù„Ù„ØªÙˆÙ‚ÙŠØ¹ ÙˆÙ†ØªÙŠØ¬Ø© ØªØ­Ù‚Ù‚ ØµØ­ÙŠØ­Ø© Ø£Ùˆ ØºÙŠØ± ØµØ­ÙŠØ­Ø©.',
      ),
    ],
    exampleEn:
        'In Secure Data Lab, generate demo keys, sign â€œHello Labâ€, then verify the signature.',
    exampleAr:
        'ÙÙŠ Ù…Ø®ØªØ¨Ø± Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª Ø§Ù„Ø¢Ù…Ù†ØŒ Ø£Ù†Ø´Ø¦ Ù…ÙØ§ØªÙŠØ­ ØªØ¬Ø±ÙŠØ¨ÙŠØ© ÙˆÙˆÙ‚Ù‘Ø¹ â€œHello Labâ€ Ø«Ù… ØªØ­Ù‚Ù‚ Ù…Ù† Ø§Ù„ØªÙˆÙ‚ÙŠØ¹.',
    warningEn:
        'The API parameters are tiny classroom examples, not secure signing keys.',
    warningAr:
        'Ù…Ø¹Ø§Ù…Ù„Ø§Øª Ø§Ù„Ù€API ØµØºÙŠØ±Ø© Ù„Ù„ØªØ¹Ù„ÙŠÙ… ÙˆÙ„ÙŠØ³Øª Ù…ÙØ§ØªÙŠØ­ ØªÙˆÙ‚ÙŠØ¹ Ø¢Ù…Ù†Ø©.',
    useEn:
        'Digital signatures help verify software releases, documents, and protocol messages.',
    useAr:
        'ØªØ³Ø§Ø¹Ø¯ Ø§Ù„ØªÙˆÙ‚ÙŠØ¹Ø§Øª Ø§Ù„Ø±Ù‚Ù…ÙŠØ© ÙÙŠ Ø§Ù„ØªØ­Ù‚Ù‚ Ù…Ù† Ø¥ØµØ¯Ø§Ø±Ø§Øª Ø§Ù„Ø¨Ø±Ø§Ù…Ø¬ ÙˆØ§Ù„Ù…Ø³ØªÙ†Ø¯Ø§Øª ÙˆØ±Ø³Ø§Ø¦Ù„ Ø§Ù„Ø¨Ø±ÙˆØªÙˆÙƒÙˆÙ„Ø§Øª.',
    limitsEn:
        'DSS does not hide the message, and poor randomness can expose a signing key.',
    limitsAr:
        'Ù„Ø§ ÙŠØ®ÙÙŠ DSS Ø§Ù„Ø±Ø³Ø§Ù„Ø©ØŒ ÙˆÙ‚Ø¯ ØªÙƒØ´Ù Ø§Ù„Ø¹Ø´ÙˆØ§Ø¦ÙŠØ© Ø§Ù„Ø¶Ø¹ÙŠÙØ© Ù…ÙØªØ§Ø­ Ø§Ù„ØªÙˆÙ‚ÙŠØ¹.',
  ),
  _lesson(
    id: 'pipeline',
    name: 'Algorithm Pipelines',
    category: 'combined workflows',
    taglineEn: 'Connect algorithms into a single data workflow.',
    taglineAr:
        'Ø§Ø±Ø¨Ø· Ø§Ù„Ø®ÙˆØ§Ø±Ø²Ù…ÙŠØ§Øª Ø¶Ù…Ù† Ù…Ø³Ø§Ø± Ø¨ÙŠØ§Ù†Ø§Øª ÙˆØ§Ø­Ø¯.',
    overviewEn:
        'A pipeline passes each stage output to the next stage and shows intermediate values for learning.',
    overviewAr:
        'ÙŠÙ…Ø±Ø± Ø§Ù„Ù…Ø³Ø§Ø± Ù†Ø§ØªØ¬ ÙƒÙ„ Ù…Ø±Ø­Ù„Ø© Ø¥Ù„Ù‰ Ø§Ù„ØªØ§Ù„ÙŠØ© ÙˆÙŠØ¹Ø±Ø¶ Ø§Ù„Ù†ØªØ§Ø¦Ø¬ Ø§Ù„ÙˆØ³ÙŠØ·Ø© Ù„Ù„ØªØ¹Ù„Ù….',
    problemEn:
        'How can key exchange, encryption, hashing, and signing work together?',
    problemAr:
        'ÙƒÙŠÙ ØªØ¹Ù…Ù„ Ù…Ø¨Ø§Ø¯Ù„Ø© Ø§Ù„Ù…ÙØ§ØªÙŠØ­ ÙˆØ§Ù„ØªØ´ÙÙŠØ± ÙˆØ§Ù„Ø¨ØµÙ…Ø© ÙˆØ§Ù„ØªÙˆÙ‚ÙŠØ¹ Ù…Ø¹Ù‹Ø§ØŸ',
    howEn:
        'Choose an input and ordered stages. Each stage consumes the previous output, so order and data formats matter.',
    howAr:
        'Ø§Ø®ØªØ± Ù…Ø¯Ø®Ù„Ù‹Ø§ ÙˆÙ…Ø±Ø§Ø­Ù„ Ù…Ø±ØªØ¨Ø©. ØªØ³ØªÙ‡Ù„Ùƒ ÙƒÙ„ Ù…Ø±Ø­Ù„Ø© Ù†Ø§ØªØ¬ Ø§Ù„Ù…Ø±Ø­Ù„Ø© Ø§Ù„Ø³Ø§Ø¨Ù‚Ø©ØŒ Ù„Ø°Ù„Ùƒ ÙŠÙ‡Ù… Ø§Ù„ØªØ±ØªÙŠØ¨ ÙˆØªÙ†Ø³ÙŠÙ‚ Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª.',
    steps: [
      (
        'Choose input and first stage',
        'Ø§Ø®ØªØ± Ø§Ù„Ù…Ø¯Ø®Ù„ ÙˆØ§Ù„Ù…Ø±Ø­Ù„Ø© Ø§Ù„Ø£ÙˆÙ„Ù‰',
      ),
      (
        'Add later stages in order',
        'Ø£Ø¶Ù Ø§Ù„Ù…Ø±Ø§Ø­Ù„ Ø§Ù„ØªØ§Ù„ÙŠØ© Ø¨Ø§Ù„ØªØ±ØªÙŠØ¨',
      ),
      (
        'Inspect each intermediate output',
        'Ø§ÙØ­Øµ Ù†Ø§ØªØ¬ ÙƒÙ„ Ù…Ø±Ø­Ù„Ø© ÙˆØ³ÙŠØ·Ø©',
      ),
    ],
    formulas: [
      (
        'Example: plaintext â†’ DES encrypt â†’ SHA-1 digest',
        'Ù…Ø«Ø§Ù„: Ù†Øµ ØµØ±ÙŠØ­ â† ØªØ´ÙÙŠØ± DES â† Ø¨ØµÙ…Ø© SHA-1',
      ),
    ],
    advantages: [
      (
        'Makes algorithm composition and data flow visible.',
        'ÙŠÙˆØ¶Ø­ ØªØ±ÙƒÙŠØ¨ Ø§Ù„Ø®ÙˆØ§Ø±Ø²Ù…ÙŠØ§Øª ÙˆØªØ¯ÙÙ‚ Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª.',
      ),
    ],
    inputs: [
      (
        'Text and a compatible ordered list of algorithm operations.',
        'Ù†Øµ ÙˆÙ‚Ø§Ø¦Ù…Ø© Ù…Ø±ØªØ¨Ø© ÙˆÙ…ØªÙˆØ§ÙÙ‚Ø© Ù…Ù† Ø¹Ù…Ù„ÙŠØ§Øª Ø§Ù„Ø®ÙˆØ§Ø±Ø²Ù…ÙŠØ§Øª.',
      ),
    ],
    outputs: [
      (
        'Final output plus the intermediate result from every stage.',
        'Ø§Ù„Ù†Ø§ØªØ¬ Ø§Ù„Ù†Ù‡Ø§Ø¦ÙŠ ÙˆÙ†ØªÙŠØ¬Ø© ÙƒÙ„ Ù…Ø±Ø­Ù„Ø© ÙˆØ³ÙŠØ·Ø©.',
      ),
    ],
    exampleEn:
        'The default Pipeline example encrypts â€œHello Labâ€ with DES-CBC and hashes the ciphertext with SHA-1.',
    exampleAr:
        'ÙŠØ´ÙØ± Ù…Ø«Ø§Ù„ Pipeline Ø§Ù„Ø§ÙØªØ±Ø§Ø¶ÙŠ â€œHello Labâ€ Ø¨Ø§Ø³ØªØ®Ø¯Ø§Ù… DES-CBC Ø«Ù… ÙŠØ­Ø³Ø¨ SHA-1 Ù„Ù„Ù†Øµ Ø§Ù„Ù…Ø´ÙÙ‘Ø±.',
    warningEn:
        'Encrypt-then-hash with an ordinary public hash is only a classroom demonstration; use authenticated encryption or a MAC in real systems.',
    warningAr:
        'Ø§Ù„ØªØ´ÙÙŠØ± Ø«Ù… Ø¨ØµÙ…Ø© Ø¹Ø§Ù…Ø© Ø¹Ø§Ø¯ÙŠØ© Ù…Ø«Ø§Ù„ ØªØ¹Ù„ÙŠÙ…ÙŠ ÙÙ‚Ø·Ø› Ø§Ø³ØªØ®Ø¯Ù… ØªØ´ÙÙŠØ±Ù‹Ø§ Ù…ÙˆØ«Ù‚Ù‹Ø§ Ø£Ùˆ MAC ÙÙŠ Ø§Ù„Ø£Ù†Ø¸Ù…Ø© Ø§Ù„Ø­Ù‚ÙŠÙ‚ÙŠØ©.',
    useEn:
        'Pipelines help demonstrate hybrid encryption and signature workflows.',
    useAr:
        'ØªØ³Ø§Ø¹Ø¯ Ø§Ù„Ù…Ø³Ø§Ø±Ø§Øª Ø¹Ù„Ù‰ Ø´Ø±Ø­ Ø§Ù„ØªØ´ÙÙŠØ± Ø§Ù„Ù‡Ø¬ÙŠÙ† ÙˆØªØ¯ÙÙ‚Ø§Øª Ø§Ù„ØªÙˆÙ‚ÙŠØ¹.',
    limitsEn:
        'Every stage must agree on encoding, key format, and expected input.',
    limitsAr:
        'ÙŠØ¬Ø¨ Ø£Ù† ØªØªÙˆØ§ÙÙ‚ ÙƒÙ„ Ù…Ø±Ø­Ù„Ø© Ù…Ø¹ ØªØ±Ù…ÙŠØ² Ø§Ù„Ø¨ÙŠØ§Ù†Ø§Øª ÙˆØªÙ†Ø³ÙŠÙ‚ Ø§Ù„Ù…ÙØªØ§Ø­ ÙˆÙ†ÙˆØ¹ Ø§Ù„Ù…Ø¯Ø®Ù„ Ø§Ù„Ù…ØªÙˆÙ‚Ø¹.',
  ),
];
