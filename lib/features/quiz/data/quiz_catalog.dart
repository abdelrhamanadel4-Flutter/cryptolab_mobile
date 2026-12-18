import '../../learning/domain/entities/localized_text.dart';
import '../domain/entities/quiz_definition.dart';
import '../domain/entities/quiz_question.dart';

class QuizCatalog {
  QuizCatalog._();

  static final List<QuizDefinition> all = [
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
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ™â€ Ã˜Â§Ã˜ÂªÃ˜Â¬ Ã˜Â§Ã™â€žÃ˜Â°Ã™Å  Ã˜ÂµÃ™ÂÃ™â€¦Ã™â€¦Ã˜Âª MD5 Ã™â€žÃ˜Â¥Ã™â€ Ã˜ÂªÃ˜Â§Ã˜Â¬Ã™â€¡Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'A fixed-length message digest',
              ar: 'Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã˜Â¨Ã˜Â·Ã™Ë†Ã™â€ž Ã˜Â«Ã˜Â§Ã˜Â¨Ã˜Âª',
            ),
            LocalizedText(
              en: 'A reversible ciphertext',
              ar: 'Ã™â€ Ã˜Âµ Ã™â€¦Ã˜Â´Ã™ÂÃ˜Â± Ã™â€šÃ˜Â§Ã˜Â¨Ã™â€ž Ã™â€žÃ™â€žÃ˜Â¹Ã™Æ’Ã˜Â³',
            ),
            LocalizedText(
              en: 'A public and private key pair',
              ar: 'Ã˜Â²Ã™Ë†Ã˜Â¬ Ã™â€¦Ã™â€  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â¹Ã˜Â§Ã™â€¦ Ã™Ë†Ã˜Â®Ã˜Â§Ã˜Âµ',
            ),
            LocalizedText(
              en: 'A shared network session',
              ar: 'Ã˜Â¬Ã™â€žÃ˜Â³Ã˜Â© Ã˜Â´Ã˜Â¨Ã™Æ’Ã˜Â© Ã™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’Ã˜Â©',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'MD5 maps input data to a 128-bit digest; it does not encrypt data.',
            ar: 'Ã˜ÂªÃ˜Â­Ã™Ë†Ã™â€ž MD5 Ã˜Â§Ã™â€žÃ˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª Ã˜Â¥Ã™â€žÃ™â€° Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã™â€¦Ã™â€  128 Ã˜Â¨Ã˜ÂªÃ˜Å’ Ã™Ë†Ã™â€žÃ˜Â§ Ã˜ÂªÃ™ÂÃ˜Â´Ã™ÂÃ™â€˜Ã˜Â±Ã™â€¡Ã˜Â§.',
          ),
        ),
        QuizQuestion(
          id: 'md5-2',
          prompt: LocalizedText(
            en: 'Can an MD5 digest be decrypted to recover the original message?',
            ar: 'Ã™â€¡Ã™â€ž Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™ÂÃ™Æ’ Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© MD5 Ã™â€žÃ˜Â§Ã˜Â³Ã˜ÂªÃ˜Â¹Ã˜Â§Ã˜Â¯Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã˜Â§Ã™â€žÃ˜Â£Ã˜ÂµÃ™â€žÃ™Å Ã˜Â©Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'No. Hashing is designed to be one-way.',
              ar: 'Ã™â€žÃ˜Â§Ã˜Å’ Ã™ÂÃ˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã™â€¦Ã˜ÂµÃ™â€¦Ã™â€¦Ã˜Â© Ã™â€žÃ˜ÂªÃ™Æ’Ã™Ë†Ã™â€  Ã˜Â£Ã˜Â­Ã˜Â§Ã˜Â¯Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â§Ã˜ÂªÃ˜Â¬Ã˜Â§Ã™â€¡.',
            ),
            LocalizedText(
              en: 'Yes, with the public key.',
              ar: 'Ã™â€ Ã˜Â¹Ã™â€¦Ã˜Å’ Ã˜Â¨Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦.',
            ),
            LocalizedText(
              en: 'Yes, if the digest is 128 bits.',
              ar: 'Ã™â€ Ã˜Â¹Ã™â€¦Ã˜Å’ Ã˜Â¥Ã˜Â°Ã˜Â§ Ã™Æ’Ã˜Â§Ã™â€ Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© 128 Ã˜Â¨Ã˜Âª.',
            ),
            LocalizedText(
              en: 'Only after padding is removed.',
              ar: 'Ã™ÂÃ™â€šÃ˜Â· Ã˜Â¨Ã˜Â¹Ã˜Â¯ Ã˜Â¥Ã˜Â²Ã˜Â§Ã™â€žÃ˜Â© Ã˜Â§Ã™â€žÃ˜Â­Ã˜Â´Ã™Ë†.',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Hashing has no decryption operation. Guessing candidate inputs is not decryption.',
            ar: 'Ã™â€žÃ˜Â§ Ã˜ÂªÃ™Ë†Ã˜Â¬Ã˜Â¯ Ã˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â© Ã™ÂÃ™Æ’ Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â©Ã˜â€º Ã˜ÂªÃ˜Â¬Ã˜Â±Ã˜Â¨Ã˜Â© Ã™â€¦Ã˜Â¯Ã˜Â®Ã™â€žÃ˜Â§Ã˜Âª Ã™â€¦Ã˜Â­Ã˜ÂªÃ™â€¦Ã™â€žÃ˜Â© Ã™â€žÃ™Å Ã˜Â³Ã˜Âª Ã™ÂÃ™Æ’ Ã˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â±.',
          ),
        ),
        QuizQuestion(
          id: 'md5-3',
          prompt: LocalizedText(
            en: 'What is a collision in a hash function?',
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ™â€¦Ã™â€šÃ˜ÂµÃ™Ë†Ã˜Â¯ Ã˜Â¨Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã™ÂÃ™Å  Ã˜Â¯Ã˜Â§Ã™â€žÃ˜Â© Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â©Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'Two different inputs produce the same digest',
              ar: 'Ã™â€¦Ã˜Â¯Ã˜Â®Ã™â€žÃ˜Â§Ã™â€  Ã™â€¦Ã˜Â®Ã˜ÂªÃ™â€žÃ™ÂÃ˜Â§Ã™â€  Ã™Å Ã™â€ Ã˜ÂªÃ˜Â¬Ã˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã™â€ Ã™ÂÃ˜Â³Ã™â€¡Ã˜Â§',
            ),
            LocalizedText(
              en: 'A digest changes length for each input',
              ar: 'Ã™Å Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â± Ã˜Â·Ã™Ë†Ã™â€ž Ã˜Â§Ã™â€žÃ˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã™â€¦Ã˜Â¹ Ã™Æ’Ã™â€ž Ã™â€¦Ã˜Â¯Ã˜Â®Ã™â€ž',
            ),
            LocalizedText(
              en: 'The input is encrypted twice',
              ar: 'Ã™Å Ã™ÂÃ˜Â´Ã™ÂÃ™â€˜Ã˜Â± Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â¯Ã˜Â®Ã™â€ž Ã™â€¦Ã˜Â±Ã˜ÂªÃ™Å Ã™â€ ',
            ),
            LocalizedText(
              en: 'A key cannot be generated',
              ar: 'Ã˜ÂªÃ˜Â¹Ã˜Â°Ã˜Â± Ã˜Â¥Ã™â€ Ã˜Â´Ã˜Â§Ã˜Â¡ Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'A collision is a pair of distinct messages with the same hash output.',
            ar: 'Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã™â€¡Ã™Ë† Ã™Ë†Ã˜Â¬Ã™Ë†Ã˜Â¯ Ã˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜ÂªÃ™Å Ã™â€  Ã™â€¦Ã˜Â®Ã˜ÂªÃ™â€žÃ™ÂÃ˜ÂªÃ™Å Ã™â€  Ã™â€žÃ™â€¡Ã™â€¦Ã˜Â§ Ã™â€ Ã˜Â§Ã˜ÂªÃ˜Â¬ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã™â€ Ã™ÂÃ˜Â³Ã™â€¡.',
          ),
        ),
        QuizQuestion(
          id: 'md5-4',
          prompt: LocalizedText(
            en: 'Why should MD5 not protect passwords or digital signatures today?',
            ar: 'Ã™â€žÃ™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™â€žÃ˜Â§ Ã™Å Ã™â€ Ã˜Â¨Ã˜ÂºÃ™Å  Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦ MD5 Ã™â€žÃ˜Â­Ã™â€¦Ã˜Â§Ã™Å Ã˜Â© Ã™Æ’Ã™â€žÃ™â€¦Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â±Ã™Ë†Ã˜Â± Ã˜Â£Ã™Ë† Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â±Ã™â€šÃ™â€¦Ã™Å Ã˜Â© Ã˜Â­Ã˜Â§Ã™â€žÃ™Å Ã™â€¹Ã˜Â§Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'Practical collision attacks make it unsuitable for security',
              ar: 'Ã™â€¡Ã˜Â¬Ã™â€¦Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã˜Â§Ã™â€žÃ˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â© Ã˜ÂªÃ˜Â¬Ã˜Â¹Ã™â€žÃ™â€¡Ã˜Â§ Ã˜ÂºÃ™Å Ã˜Â± Ã™â€¦Ã™â€ Ã˜Â§Ã˜Â³Ã˜Â¨Ã˜Â© Ã™â€žÃ™â€žÃ˜Â£Ã™â€¦Ã˜Â§Ã™â€ ',
            ),
            LocalizedText(
              en: 'It only accepts numbers',
              ar: 'Ã™â€žÃ˜Â£Ã™â€ Ã™â€¡Ã˜Â§ Ã˜ÂªÃ™â€šÃ˜Â¨Ã™â€ž Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â±Ã™â€šÃ˜Â§Ã™â€¦ Ã™ÂÃ™â€šÃ˜Â·',
            ),
            LocalizedText(
              en: 'It requires a private key',
              ar: 'Ã™â€žÃ˜Â£Ã™â€ Ã™â€¡Ã˜Â§ Ã˜ÂªÃ˜Â­Ã˜ÂªÃ˜Â§Ã˜Â¬ Ã˜Â¥Ã™â€žÃ™â€° Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â®Ã˜Â§Ã˜Âµ',
            ),
            LocalizedText(
              en: 'Its digest is variable-length',
              ar: 'Ã™â€žÃ˜Â£Ã™â€  Ã˜Â·Ã™Ë†Ã™â€ž Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜ÂªÃ™â€¡Ã˜Â§ Ã™â€¦Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â±',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'MD5 is cryptographically broken for collision resistance; use modern password hashing or secure hash algorithms.',
            ar: 'Ã˜Â£Ã™â€¦Ã˜Â§Ã™â€  Ã™â€¦Ã™â€šÃ˜Â§Ã™Ë†Ã™â€¦Ã˜Â© Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã™ÂÃ™Å  MD5 Ã™â€¦Ã™Æ’Ã˜Â³Ã™Ë†Ã˜Â±Ã˜â€º Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã™Æ’Ã™â€žÃ™â€¦Ã˜Â§Ã˜Âª Ã™â€¦Ã˜Â±Ã™Ë†Ã˜Â± Ã˜Â­Ã˜Â¯Ã™Å Ã˜Â«Ã˜Â© Ã˜Â£Ã™Ë† Ã˜Â¯Ã™Ë†Ã˜Â§Ã™â€ž Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã˜Â¢Ã™â€¦Ã™â€ Ã˜Â©.',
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
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â­Ã˜Â¬Ã™â€¦ Ã˜Â§Ã™â€žÃ™Æ’Ã˜ÂªÃ™â€žÃ˜Â© Ã™ÂÃ™Å  Ã˜Â®Ã™Ë†Ã˜Â§Ã˜Â±Ã˜Â²Ã™â€¦Ã™Å Ã˜Â© S-DES Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¹Ã™â€žÃ™Å Ã™â€¦Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦Ã˜Â© Ã™â€¡Ã™â€ Ã˜Â§Ã˜Å¸',
          ),
          choices: [
            LocalizedText(en: '8 bits', ar: '8 Ã˜Â¨Ã˜Âª'),
            LocalizedText(en: '10 bits', ar: '10 Ã˜Â¨Ã˜Âª'),
            LocalizedText(en: '64 bits', ar: '64 Ã˜Â¨Ã˜Âª'),
            LocalizedText(en: '128 bits', ar: '128 Ã˜Â¨Ã˜Âª'),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'The classic simplified DES teaching example encrypts 8-bit blocks.',
            ar: 'Ã™â€¦Ã˜Â«Ã˜Â§Ã™â€ž DES Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â¨Ã˜Â³Ã˜Â· Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¹Ã™â€žÃ™Å Ã™â€¦Ã™Å  Ã™Å Ã˜Â´Ã™ÂÃ˜Â± Ã™Æ’Ã˜ÂªÃ™â€žÃ™â€¹Ã˜Â§ Ã™â€¦Ã™â€  8 Ã˜Â¨Ã˜Âª.',
          ),
        ),
        QuizQuestion(
          id: 'sdes-2',
          prompt: LocalizedText(
            en: 'How long is the S-DES input key in this implementation?',
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â·Ã™Ë†Ã™â€ž Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¥Ã˜Â¯Ã˜Â®Ã˜Â§Ã™â€ž Ã™ÂÃ™Å  Ã˜ÂªÃ™â€ Ã™ÂÃ™Å Ã˜Â° S-DES Ã™â€¡Ã˜Â°Ã˜Â§Ã˜Å¸',
          ),
          choices: [
            LocalizedText(en: '10 bits', ar: '10 Ã˜Â¨Ã˜Âª'),
            LocalizedText(en: '8 bits', ar: '8 Ã˜Â¨Ã˜Âª'),
            LocalizedText(en: '56 bits', ar: '56 Ã˜Â¨Ã˜Âª'),
            LocalizedText(en: '128 bits', ar: '128 Ã˜Â¨Ã˜Âª'),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'The teaching version takes a 10-bit key and derives round subkeys from it.',
            ar: 'Ã™Å Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã˜Â§Ã™â€žÃ˜Â¥Ã˜ÂµÃ˜Â¯Ã˜Â§Ã˜Â± Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¹Ã™â€žÃ™Å Ã™â€¦Ã™Å  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­Ã™â€¹Ã˜Â§ Ã™â€¦Ã™â€  10 Ã˜Â¨Ã˜Âª Ã™Ë†Ã™Å Ã˜Â´Ã˜ÂªÃ™â€š Ã™â€¦Ã™â€ Ã™â€¡ Ã™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¬Ã™Ë†Ã™â€žÃ˜Â§Ã˜Âª.',
          ),
        ),
        QuizQuestion(
          id: 'sdes-3',
          prompt: LocalizedText(
            en: 'Which pair of operations describes a basic block cipher structure?',
            ar: 'Ã˜Â£Ã™Å  Ã˜Â²Ã™Ë†Ã˜Â¬ Ã™â€¦Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â§Ã˜Âª Ã™Å Ã˜ÂµÃ™Â Ã˜Â§Ã™â€žÃ˜Â¨Ã™â€ Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã˜Â§Ã˜Â³Ã™Å Ã˜Â© Ã™â€žÃ™â€žÃ˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â§Ã™â€žÃ™Æ’Ã˜ÂªÃ™â€žÃ™Å Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'Permutation and substitution',
              ar: 'Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¨Ã˜Â¯Ã™Å Ã™â€ž Ã™Ë†Ã˜Â§Ã™â€žÃ˜Â§Ã˜Â³Ã˜ÂªÃ˜Â¨Ã˜Â¯Ã˜Â§Ã™â€ž',
            ),
            LocalizedText(
              en: 'Hashing and compression only',
              ar: 'Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã™Ë†Ã˜Â§Ã™â€žÃ˜Â¶Ã˜ÂºÃ˜Â· Ã™ÂÃ™â€šÃ˜Â·',
            ),
            LocalizedText(
              en: 'Key agreement and signing',
              ar: 'Ã˜Â§Ã˜ÂªÃ™ÂÃ˜Â§Ã™â€š Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­ Ã™Ë†Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹',
            ),
            LocalizedText(
              en: 'Encoding and networking',
              ar: 'Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â±Ã™â€¦Ã™Å Ã˜Â² Ã™Ë†Ã˜Â§Ã™â€žÃ˜Â´Ã˜Â¨Ã™Æ’Ã˜Â§Ã˜Âª',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'S-DES illustrates repeated permutation/substitution operations controlled by round keys.',
            ar: 'Ã˜ÂªÃ™Ë†Ã˜Â¶Ã˜Â­ S-DES Ã˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â§Ã˜Âª Ã˜ÂªÃ˜Â¨Ã˜Â¯Ã™Å Ã™â€ž Ã™Ë†Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â¨Ã˜Â¯Ã˜Â§Ã™â€ž Ã™â€¦Ã˜ÂªÃ™Æ’Ã˜Â±Ã˜Â±Ã˜Â© Ã˜ÂªÃ˜ÂªÃ˜Â­Ã™Æ’Ã™â€¦ Ã˜Â¨Ã™â€¡Ã˜Â§ Ã™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¬Ã™Ë†Ã™â€žÃ˜Â§Ã˜Âª.',
          ),
        ),
        QuizQuestion(
          id: 'sdes-4',
          prompt: LocalizedText(
            en: 'Is S-DES suitable for protecting real messages?',
            ar: 'Ã™â€¡Ã™â€ž Ã˜ÂªÃ˜ÂµÃ™â€žÃ˜Â­ S-DES Ã™â€žÃ˜Â­Ã™â€¦Ã˜Â§Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã˜Â¦Ã™â€ž Ã˜Â§Ã™â€žÃ˜Â­Ã™â€šÃ™Å Ã™â€šÃ™Å Ã˜Â©Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'No. It is a small educational cipher.',
              ar: 'Ã™â€žÃ˜Â§Ã˜Å’ Ã˜Â¥Ã™â€ Ã™â€¡Ã˜Â§ Ã˜Â®Ã™Ë†Ã˜Â§Ã˜Â±Ã˜Â²Ã™â€¦Ã™Å Ã˜Â© Ã˜ÂªÃ˜Â¹Ã™â€žÃ™Å Ã™â€¦Ã™Å Ã˜Â© Ã˜ÂµÃ˜ÂºÃ™Å Ã˜Â±Ã˜Â©.',
            ),
            LocalizedText(
              en: 'Yes, because its key is 10 bits.',
              ar: 'Ã™â€ Ã˜Â¹Ã™â€¦Ã˜Å’ Ã™â€žÃ˜Â£Ã™â€  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­Ã™â€¡Ã˜Â§ 10 Ã˜Â¨Ã˜Âª.',
            ),
            LocalizedText(
              en: 'Yes, if the message is short.',
              ar: 'Ã™â€ Ã˜Â¹Ã™â€¦Ã˜Å’ Ã˜Â¥Ã˜Â°Ã˜Â§ Ã™Æ’Ã˜Â§Ã™â€ Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã™â€šÃ˜ÂµÃ™Å Ã˜Â±Ã˜Â©.',
            ),
            LocalizedText(
              en: 'Only for public-key encryption.',
              ar: 'Ã™ÂÃ™â€šÃ˜Â· Ã™â€žÃ™â€žÃ˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦.',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Its tiny key and block sizes make brute-force attacks trivial; use modern vetted encryption for real security.',
            ar: 'Ã˜ÂµÃ˜ÂºÃ˜Â± Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã™Ë†Ã˜Â§Ã™â€žÃ™Æ’Ã˜ÂªÃ™â€žÃ˜Â© Ã™Å Ã˜Â¬Ã˜Â¹Ã™â€ž Ã˜ÂªÃ˜Â¬Ã˜Â±Ã˜Â¨Ã˜Â© Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­ Ã˜Â³Ã™â€¡Ã™â€žÃ˜Â© Ã˜Â¬Ã˜Â¯Ã™â€¹Ã˜Â§Ã˜â€º Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â±Ã™â€¹Ã˜Â§ Ã˜Â­Ã˜Â¯Ã™Å Ã˜Â«Ã™â€¹Ã˜Â§ Ã™â€¦Ã˜Â¹Ã˜ÂªÃ™â€¦Ã˜Â¯Ã™â€¹Ã˜Â§ Ã™â€žÃ™â€žÃ˜Â£Ã™â€¦Ã˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ˜Â­Ã™â€šÃ™Å Ã™â€šÃ™Å .',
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
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦Ã˜ÂªÃ˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ™â€žÃ˜ÂªÃ˜Â§Ã™â€  Ã˜ÂªÃ™Æ’Ã™Ë†Ã™â€˜Ã™â€ Ã˜Â§Ã™â€  Ã™â€¦Ã˜Â¹Ã˜Â§Ã™â€¦Ã™â€ž RSA Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â³Ã™â€¦Ã™â€° nÃ˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'The product of two primes p and q',
              ar: 'Ã˜Â­Ã˜Â§Ã˜ÂµÃ™â€ž Ã˜Â¶Ã˜Â±Ã˜Â¨ Ã˜Â¹Ã˜Â¯Ã˜Â¯Ã™Å Ã™â€  Ã˜Â£Ã™Ë†Ã™â€žÃ™Å Ã™Å Ã™â€  p Ã™Ë†q',
            ),
            LocalizedText(
              en: 'The sum of the public and private exponents',
              ar: 'Ã™â€¦Ã˜Â¬Ã™â€¦Ã™Ë†Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã™Ë†Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ',
            ),
            LocalizedText(
              en: 'The hash of the plaintext',
              ar: 'Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã˜Â§Ã™â€žÃ™â€ Ã˜Âµ Ã˜Â§Ã™â€žÃ˜ÂµÃ˜Â±Ã™Å Ã˜Â­',
            ),
            LocalizedText(
              en: 'The shared Diffie-Hellman secret',
              ar: 'Ã˜Â³Ã˜Â± Diffie-Hellman Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'RSA computes n = p Ãƒâ€” q and uses n in both public and private keys.',
            ar: 'Ã˜ÂªÃ˜Â­Ã˜Â³Ã˜Â¨ RSA Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦Ã˜Â© n = p Ãƒâ€” q Ã™Ë†Ã˜ÂªÃ˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ n Ã™ÂÃ™Å  Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­Ã™Å Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã™Ë†Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ.',
          ),
        ),
        QuizQuestion(
          id: 'rsa-2',
          prompt: LocalizedText(
            en: 'Which key should a sender use to encrypt data for an RSA recipient?',
            ar: 'Ã˜Â£Ã™Å  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã™Å Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦Ã™â€¡ Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â±Ã˜Â³Ã™â€ž Ã™â€žÃ˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª Ã™â€¦Ã™Ë†Ã˜Â¬Ã™â€¡Ã˜Â© Ã˜Â¥Ã™â€žÃ™â€° Ã™â€¦Ã˜Â³Ã˜ÂªÃ™â€žÃ™â€¦ RSAÃ˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'The recipientÃ¢â‚¬â„¢s public key',
              ar: 'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã™â€žÃ™â€žÃ™â€¦Ã˜Â³Ã˜ÂªÃ™â€žÃ™â€¦',
            ),
            LocalizedText(
              en: 'The senderÃ¢â‚¬â„¢s private key',
              ar: 'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã™â€žÃ™â€žÃ™â€¦Ã˜Â±Ã˜Â³Ã™â€ž',
            ),
            LocalizedText(
              en: 'The recipientÃ¢â‚¬â„¢s private key',
              ar: 'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã™â€žÃ™â€žÃ™â€¦Ã˜Â³Ã˜ÂªÃ™â€žÃ™â€¦',
            ),
            LocalizedText(
              en: 'A hash digest',
              ar: 'Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â©',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Anyone may encrypt with the recipientÃ¢â‚¬â„¢s public key; only the matching private key decrypts.',
            ar: 'Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™â€žÃ™â€žÃ˜Â¬Ã™â€¦Ã™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã™â€žÃ™â€žÃ™â€¦Ã˜Â³Ã˜ÂªÃ™â€žÃ™â€¦Ã˜Å’ Ã˜Â¨Ã™Å Ã™â€ Ã™â€¦Ã˜Â§ Ã™Å Ã™ÂÃ™Æ’ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â·Ã˜Â§Ã˜Â¨Ã™â€š Ã™ÂÃ™â€šÃ˜Â·.',
          ),
        ),
        QuizQuestion(
          id: 'rsa-3',
          prompt: LocalizedText(
            en: 'What is required of the public exponent e relative to Ãâ€ (n)?',
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ˜Â´Ã˜Â±Ã˜Â· Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â·Ã™â€žÃ™Ë†Ã˜Â¨ Ã™â€žÃ™â€žÃ˜Â£Ã˜Â³ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ e Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€ Ã˜Â³Ã˜Â¨Ã˜Â© Ã˜Â¥Ã™â€žÃ™â€° Ãâ€ (n)Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'gcd(e, Ãâ€ (n)) = 1',
              ar: 'gcd(e, Ãâ€ (n)) = 1',
            ),
            LocalizedText(
              en: 'e must equal Ãâ€ (n)',
              ar: 'Ã™Å Ã˜Â¬Ã˜Â¨ Ã˜Â£Ã™â€  Ã™Å Ã˜Â³Ã˜Â§Ã™Ë†Ã™Å  e Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦Ã˜Â© Ãâ€ (n)',
            ),
            LocalizedText(
              en: 'e must be zero',
              ar: 'Ã™Å Ã˜Â¬Ã˜Â¨ Ã˜Â£Ã™â€  Ã™Å Ã˜Â³Ã˜Â§Ã™Ë†Ã™Å  e Ã˜ÂµÃ™ÂÃ˜Â±Ã™â€¹Ã˜Â§',
            ),
            LocalizedText(
              en: 'e must divide both p and q',
              ar: 'Ã™Å Ã˜Â¬Ã˜Â¨ Ã˜Â£Ã™â€  Ã™Å Ã™â€šÃ˜Â³Ã™â€¦ e Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â¯Ã˜Â¯Ã™Å Ã™â€  p Ã™Ë†q',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'The exponent must be coprime to Ãâ€ (n) so its modular inverse d can be found.',
            ar: 'Ã™Å Ã˜Â¬Ã˜Â¨ Ã˜Â£Ã™â€  Ã™Å Ã™Æ’Ã™Ë†Ã™â€  Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³ Ã˜Â£Ã™Ë†Ã™â€žÃ™Å Ã™â€¹Ã˜Â§ Ã™â€ Ã˜Â³Ã˜Â¨Ã™Å Ã™â€¹Ã˜Â§ Ã™â€¦Ã˜Â¹ Ãâ€ (n) Ã˜Â­Ã˜ÂªÃ™â€° Ã™Å Ã™Ë†Ã˜Â¬Ã˜Â¯ Ã™â€¦Ã˜Â¹Ã™Æ’Ã™Ë†Ã˜Â³Ã™â€¡ Ã˜Â§Ã™â€žÃ˜Â¶Ã˜Â±Ã˜Â¨Ã™Å  d.',
          ),
        ),
        QuizQuestion(
          id: 'rsa-4',
          prompt: LocalizedText(
            en: 'What does the private exponent d provide?',
            ar: 'Ã™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™Å Ã˜ÂªÃ™Å Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ dÃ˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'The inverse of e modulo Ãâ€ (n)',
              ar: 'Ã™â€¦Ã˜Â¹Ã™Æ’Ã™Ë†Ã˜Â³ e Ã˜Â¨Ã˜ÂªÃ˜Â±Ã˜Â¯Ã™Å Ã˜Â¯ Ãâ€ (n)',
            ),
            LocalizedText(
              en: 'The sum of p and q',
              ar: 'Ã™â€¦Ã˜Â¬Ã™â€¦Ã™Ë†Ã˜Â¹ p Ã™Ë†q',
            ),
            LocalizedText(
              en: 'A hash collision',
              ar: 'Ã˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â©',
            ),
            LocalizedText(
              en: 'A second public modulus',
              ar: 'Ã™â€¦Ã˜Â¹Ã˜Â§Ã™â€¦Ã™â€ž Ã˜Â¹Ã˜Â§Ã™â€¦ Ã˜Â«Ã˜Â§Ã™â€ Ã™Â',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'RSA chooses d so that eÃ‚Â·d Ã¢â€°Â¡ 1 (mod Ãâ€ (n)); d is kept private.',
            ar: 'Ã˜ÂªÃ˜Â®Ã˜ÂªÃ˜Â§Ã˜Â± RSA Ã™â€šÃ™Å Ã™â€¦Ã˜Â© d Ã˜Â¨Ã˜Â­Ã™Å Ã˜Â« eÃ‚Â·d Ã¢â€°Â¡ 1 (mod Ãâ€ (n)) Ã™Ë†Ã˜ÂªÃ˜Â¨Ã™â€šÃ™Å  d Ã˜Â³Ã˜Â±Ã™Å Ã˜Â©.',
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
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ˜ÂºÃ˜Â±Ã˜Â¶ Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã˜Â§Ã˜Â³Ã™Å  Ã™â€¦Ã™â€  Diffie-HellmanÃ˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'Agree on a shared secret over a public channel',
              ar: 'Ã˜Â§Ã™â€žÃ˜Â§Ã˜ÂªÃ™ÂÃ˜Â§Ã™â€š Ã˜Â¹Ã™â€žÃ™â€° Ã˜Â³Ã˜Â± Ã™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’ Ã˜Â¹Ã˜Â¨Ã˜Â± Ã™â€šÃ™â€ Ã˜Â§Ã˜Â© Ã˜Â¹Ã˜Â§Ã™â€¦Ã˜Â©',
            ),
            LocalizedText(
              en: 'Hash a message to a fixed length',
              ar: 'Ã˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã˜Â¥Ã™â€žÃ™â€° Ã˜Â·Ã™Ë†Ã™â€ž Ã˜Â«Ã˜Â§Ã˜Â¨Ã˜Âª',
            ),
            LocalizedText(
              en: 'Encrypt with one shared block key only',
              ar: 'Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â¨Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã™Æ’Ã˜ÂªÃ™â€žÃ™Å  Ã™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’ Ã™ÂÃ™â€šÃ˜Â·',
            ),
            LocalizedText(
              en: 'Create a digital certificate',
              ar: 'Ã˜Â¥Ã™â€ Ã˜Â´Ã˜Â§Ã˜Â¡ Ã˜Â´Ã™â€¡Ã˜Â§Ã˜Â¯Ã˜Â© Ã˜Â±Ã™â€šÃ™â€¦Ã™Å Ã˜Â©',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Diffie-Hellman establishes common secret material; it does not itself encrypt application data.',
            ar: 'Ã˜ÂªÃ™â€ Ã˜Â´Ã˜Â¦ Diffie-Hellman Ã™â€¦Ã˜Â§Ã˜Â¯Ã˜Â© Ã˜Â³Ã˜Â±Ã™Å Ã˜Â© Ã™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’Ã˜Â©Ã˜Å’ Ã™â€žÃ™Æ’Ã™â€ Ã™â€¡Ã˜Â§ Ã™â€žÃ˜Â§ Ã˜ÂªÃ˜Â´Ã™ÂÃ˜Â± Ã˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â·Ã˜Â¨Ã™Å Ã™â€š Ã˜Â¨Ã™â€ Ã™ÂÃ˜Â³Ã™â€¡Ã˜Â§.',
          ),
        ),
        QuizQuestion(
          id: 'dh-2',
          prompt: LocalizedText(
            en: 'Which information is normally public in a basic Diffie-Hellman exchange?',
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â¹Ã™â€žÃ™Ë†Ã™â€¦Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜ÂªÃ™Å  Ã˜ÂªÃ™Æ’Ã™Ë†Ã™â€  Ã˜Â¹Ã˜Â§Ã™â€¦Ã˜Â© Ã˜Â¹Ã˜Â§Ã˜Â¯Ã˜Â©Ã™â€¹ Ã™ÂÃ™Å  Ã˜ÂªÃ˜Â¨Ã˜Â§Ã˜Â¯Ã™â€ž Diffie-Hellman Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã˜Â§Ã˜Â³Ã™Å Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'The prime p, generator g, and exchanged public values',
              ar: 'Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â¯Ã˜Â¯ Ã˜Â§Ã™â€žÃ˜Â£Ã™Ë†Ã™â€žÃ™Å  p Ã™Ë†Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€žÃ˜Â¯ g Ã™Ë†Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦Ã˜Â© Ã˜Â§Ã™â€žÃ™â€¦Ã˜ÂªÃ˜Â¨Ã˜Â§Ã˜Â¯Ã™â€žÃ˜Â©',
            ),
            LocalizedText(
              en: 'AliceÃ¢â‚¬â„¢s and BobÃ¢â‚¬â„¢s private exponents',
              ar: 'Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã™â€˜Ã˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜ÂµÃ˜Â§Ã™â€  Ã˜Â¨Ã˜Â£Ã™â€žÃ™Å Ã˜Â³ Ã™Ë†Ã˜Â¨Ã™Ë†Ã˜Â¨',
            ),
            LocalizedText(
              en: 'The final private exponent',
              ar: 'Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã˜Â§Ã™â€žÃ™â€ Ã™â€¡Ã˜Â§Ã˜Â¦Ã™Å ',
            ),
            LocalizedText(
              en: 'Every password used by both parties',
              ar: 'Ã™Æ’Ã™â€ž Ã™Æ’Ã™â€žÃ™â€¦Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â±Ã™Ë†Ã˜Â± Ã˜Â§Ã™â€žÃ˜ÂªÃ™Å  Ã™Å Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦Ã™â€¡Ã˜Â§ Ã˜Â§Ã™â€žÃ˜Â·Ã˜Â±Ã™ÂÃ˜Â§Ã™â€ ',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Private exponents stay secret; public parameters and public values can be sent openly.',
            ar: 'Ã˜ÂªÃ˜Â¨Ã™â€šÃ™â€° Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã˜Â³ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜ÂµÃ˜Â© Ã˜Â³Ã˜Â±Ã™Å Ã˜Â©Ã˜Å’ Ã™Ë†Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™â€ Ã˜Â´Ã˜Â± Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â¹Ã˜Â§Ã™â€¦Ã™â€žÃ˜Â§Ã˜Âª Ã™Ë†Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦Ã˜Â©.',
          ),
        ),
        QuizQuestion(
          id: 'dh-3',
          prompt: LocalizedText(
            en: 'Why can both parties derive the same shared value?',
            ar: 'Ã™â€žÃ™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™Å Ã˜Â³Ã˜ÂªÃ˜Â·Ã™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜Â·Ã˜Â±Ã™ÂÃ˜Â§Ã™â€  Ã˜Â§Ã˜Â´Ã˜ÂªÃ™â€šÃ˜Â§Ã™â€š Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦Ã˜Â© Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’Ã˜Â© Ã™â€ Ã™ÂÃ˜Â³Ã™â€¡Ã˜Â§Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: '(gÃ¡ÂµÆ’)Ã¡Âµâ€¡ mod p equals (gÃ¡Âµâ€¡)Ã¡ÂµÆ’ mod p',
              ar: 'Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦Ã˜Â© (gÃ¡ÂµÆ’)Ã¡Âµâ€¡ mod p Ã˜ÂªÃ˜Â³Ã˜Â§Ã™Ë†Ã™Å  (gÃ¡Âµâ€¡)Ã¡ÂµÆ’ mod p',
            ),
            LocalizedText(
              en: 'They exchange their private exponents',
              ar: 'Ã™â€žÃ˜Â£Ã™â€ Ã™â€¡Ã™â€¦Ã˜Â§ Ã™Å Ã˜ÂªÃ˜Â¨Ã˜Â§Ã˜Â¯Ã™â€žÃ˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã˜Â³ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜ÂµÃ˜Â©',
            ),
            LocalizedText(
              en: 'Both hash the public prime',
              ar: 'Ã™â€žÃ˜Â£Ã™â€ Ã™â€¡Ã™â€¦Ã˜Â§ Ã™Å Ã˜Â¬Ã˜Â²Ã™â€˜Ã˜Â¦Ã˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â¯Ã˜Â¯ Ã˜Â§Ã™â€žÃ˜Â£Ã™Ë†Ã™â€žÃ™Å  Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦',
            ),
            LocalizedText(
              en: 'The generator is always the secret',
              ar: 'Ã™â€žÃ˜Â£Ã™â€  Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€žÃ˜Â¯ Ã™â€¡Ã™Ë† Ã˜Â§Ã™â€žÃ˜Â³Ã˜Â± Ã˜Â¯Ã˜Â§Ã˜Â¦Ã™â€¦Ã™â€¹Ã˜Â§',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Modular exponentiation gives g^(ab) mod p to both parties without revealing a or b.',
            ar: 'Ã™Å Ã˜Â¹Ã˜Â·Ã™Å  Ã˜Â±Ã™ÂÃ˜Â¹ Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³ Ã˜Â¨Ã˜ÂªÃ˜Â±Ã˜Â¯Ã™Å Ã˜Â¯ p Ã˜Â§Ã™â€žÃ™â€šÃ™Å Ã™â€¦Ã˜Â© g^(ab) Ã™â€žÃ™â€žÃ˜Â·Ã˜Â±Ã™ÂÃ™Å Ã™â€  Ã˜Â¯Ã™Ë†Ã™â€  Ã™Æ’Ã˜Â´Ã™Â a Ã˜Â£Ã™Ë† b.',
          ),
        ),
        QuizQuestion(
          id: 'dh-4',
          prompt: LocalizedText(
            en: 'What security problem remains if basic Diffie-Hellman is unauthenticated?',
            ar: 'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â´Ã™Æ’Ã™â€žÃ˜Â© Ã˜Â§Ã™â€žÃ˜Â£Ã™â€¦Ã™â€ Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜ÂªÃ™Å  Ã˜ÂªÃ˜Â¨Ã™â€šÃ™â€° Ã˜Â¥Ã˜Â°Ã˜Â§ Ã™â€žÃ™â€¦ Ã˜ÂªÃ˜ÂªÃ™â€¦ Ã™â€¦Ã˜ÂµÃ˜Â§Ã˜Â¯Ã™â€šÃ˜Â© Diffie-Hellman Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â³Ã˜Â§Ã˜Â³Ã™Å Ã˜Å¸',
          ),
          choices: [
            LocalizedText(
              en: 'A man-in-the-middle can establish separate secrets with each party',
              ar: 'Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™â€žÃ™â€¡Ã˜Â¬Ã™Ë†Ã™â€¦ Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â¬Ã™â€ž Ã™ÂÃ™Å  Ã˜Â§Ã™â€žÃ™Ë†Ã˜Â³Ã˜Â· Ã˜Â¥Ã™â€ Ã˜Â´Ã˜Â§Ã˜Â¡ Ã˜Â³Ã˜Â± Ã™â€¦Ã™â€ Ã™ÂÃ˜ÂµÃ™â€ž Ã™â€¦Ã˜Â¹ Ã™Æ’Ã™â€ž Ã˜Â·Ã˜Â±Ã™Â',
            ),
            LocalizedText(
              en: 'The shared secret is always public',
              ar: 'Ã™Å Ã™Æ’Ã™Ë†Ã™â€  Ã˜Â§Ã™â€žÃ˜Â³Ã˜Â± Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’ Ã˜Â¹Ã˜Â§Ã™â€¦Ã™â€¹Ã˜Â§ Ã˜Â¯Ã˜Â§Ã˜Â¦Ã™â€¦Ã™â€¹Ã˜Â§',
            ),
            LocalizedText(
              en: 'The prime becomes a password',
              ar: 'Ã™Å Ã˜ÂªÃ˜Â­Ã™Ë†Ã™â€ž Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â¯Ã˜Â¯ Ã˜Â§Ã™â€žÃ˜Â£Ã™Ë†Ã™â€žÃ™Å  Ã˜Â¥Ã™â€žÃ™â€° Ã™Æ’Ã™â€žÃ™â€¦Ã˜Â© Ã™â€¦Ã˜Â±Ã™Ë†Ã˜Â±',
            ),
            LocalizedText(
              en: 'The algorithm cannot use modular arithmetic',
              ar: 'Ã™â€žÃ˜Â§ Ã˜ÂªÃ˜Â³Ã˜ÂªÃ˜Â·Ã™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜Â®Ã™Ë†Ã˜Â§Ã˜Â±Ã˜Â²Ã™â€¦Ã™Å Ã˜Â© Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦ Ã˜Â§Ã™â€žÃ˜Â­Ã˜Â³Ã˜Â§Ã˜Â¨ Ã˜Â¨Ã˜ÂªÃ˜Â±Ã˜Â¯Ã™Å Ã˜Â¯ Ã˜Â¹Ã˜Â¯Ã˜Â¯',
            ),
          ],
          correctIndex: 0,
          explanation: LocalizedText(
            en: 'Authentication (for example, certificates or signatures) is needed to prevent key-substitution attacks.',
            ar: 'Ã˜ÂªÃ™â€žÃ˜Â²Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã˜ÂµÃ˜Â§Ã˜Â¯Ã™â€šÃ˜Â©Ã˜Å’ Ã™â€¦Ã˜Â«Ã™â€ž Ã˜Â§Ã™â€žÃ˜Â´Ã™â€¡Ã˜Â§Ã˜Â¯Ã˜Â§Ã˜Âª Ã˜Â£Ã™Ë† Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹Ã˜Â§Ã˜ÂªÃ˜Å’ Ã™â€žÃ™â€¦Ã™â€ Ã˜Â¹ Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â¨Ã˜Â¯Ã˜Â§Ã™â€ž Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­.',
          ),
        ),
      ],
    ),
    QuizDefinition(
      id: 'des-basics',
      algorithmId: 'des',
      title: 'DES',
      subtitle: 'Block size, Feistel rounds, and security limits',
      questions: [
        _question(
          'des-1',
          'How many rounds does DES use?',
          'Ã™Æ’Ã™â€¦ Ã˜Â¬Ã™Ë†Ã™â€žÃ˜Â© Ã™Å Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ DESÃ˜Å¸',
          [
            ('16 rounds', '16 Ã˜Â¬Ã™Ë†Ã™â€žÃ˜Â©'),
            ('8 rounds', '8 Ã˜Â¬Ã™Ë†Ã™â€žÃ˜Â§Ã˜Âª'),
            ('32 rounds', '32 Ã˜Â¬Ã™Ë†Ã™â€žÃ˜Â©'),
            ('10 rounds', '10 Ã˜Â¬Ã™Ë†Ã™â€žÃ˜Â§Ã˜Âª'),
          ],
          0,
          'DES processes data through 16 Feistel rounds.',
          'Ã™Å Ã˜Â¹Ã˜Â§Ã™â€žÃ˜Â¬ DES Ã˜Â§Ã™â€žÃ˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª Ã˜Â¹Ã˜Â¨Ã˜Â± 16 Ã˜Â¬Ã™Ë†Ã™â€žÃ˜Â© Ã™â€¦Ã™â€  Ã˜Â¨Ã™â€ Ã™Å Ã˜Â© Feistel.',
        ),
        _question(
          'des-2',
          'What is the DES block size?',
          'Ã™â€¦Ã˜Â§ Ã˜Â­Ã˜Â¬Ã™â€¦ Ã™Æ’Ã˜ÂªÃ™â€žÃ˜Â© Ã˜Â§Ã™â€žÃ˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª Ã™ÂÃ™Å  DESÃ˜Å¸',
          [
            ('64 bits', '64 Ã˜Â¨Ã˜Âª'),
            ('56 bits', '56 Ã˜Â¨Ã˜Âª'),
            ('128 bits', '128 Ã˜Â¨Ã˜Âª'),
            ('16 bits', '16 Ã˜Â¨Ã˜Âª'),
          ],
          0,
          'DES encrypts 64-bit blocks; 56 bits is its effective key size.',
          'Ã™Å Ã˜Â´Ã™ÂÃ˜Â± DES Ã™Æ’Ã˜ÂªÃ™â€žÃ™â€¹Ã˜Â§ Ã™â€¦Ã™â€  64 Ã˜Â¨Ã˜ÂªÃ˜â€º Ã˜Â£Ã™â€¦Ã˜Â§ 56 Ã˜Â¨Ã˜Âª Ã™ÂÃ™â€¡Ã™Ë† Ã˜Â­Ã˜Â¬Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ™ÂÃ˜Â¹Ã™â€žÃ™Å .',
        ),
        _question(
          'des-3',
          'What is the effective DES key size?',
          'Ã™â€¦Ã˜Â§ Ã˜Â­Ã˜Â¬Ã™â€¦ Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ DES Ã˜Â§Ã™â€žÃ™ÂÃ˜Â¹Ã™â€žÃ™Å Ã˜Å¸',
          [
            ('56 bits', '56 Ã˜Â¨Ã˜Âª'),
            ('64 bits', '64 Ã˜Â¨Ã˜Âª'),
            ('128 bits', '128 Ã˜Â¨Ã˜Âª'),
            ('10 bits', '10 Ã˜Â¨Ã˜Âª'),
          ],
          0,
          'The 64-bit DES key includes 8 parity bits, leaving 56 effective key bits.',
          'Ã™Å Ã˜ÂªÃ˜Â¶Ã™â€¦Ã™â€  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ DES Ã˜Â°Ã™Å  64 Ã˜Â¨Ã˜Âª Ã˜Â«Ã™â€¦Ã˜Â§Ã™â€ Ã™Å Ã˜Â© Ã˜Â¨Ã˜ÂªÃ˜Â§Ã˜Âª Ã™â€žÃ™â€žÃ˜ÂªÃ™Æ’Ã˜Â§Ã™ÂÃ˜Â¤Ã˜Å’ Ã™ÂÃ™Å Ã˜ÂªÃ˜Â¨Ã™â€šÃ™â€° 56 Ã˜Â¨Ã˜Âª Ã™ÂÃ˜Â¹Ã™â€žÃ™Å Ã™â€¹Ã˜Â§.',
        ),
        _question(
          'des-4',
          'Why is DES no longer suitable for real security?',
          'Ã™â€žÃ™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™â€žÃ™â€¦ Ã™Å Ã˜Â¹Ã˜Â¯ DES Ã™â€¦Ã™â€ Ã˜Â§Ã˜Â³Ã˜Â¨Ã™â€¹Ã˜Â§ Ã™â€žÃ˜Â­Ã™â€¦Ã˜Â§Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â­Ã™â€šÃ™Å Ã™â€šÃ™Å Ã˜Â©Ã˜Å¸',
          [
            (
              'Its key is too short against modern brute force',
              'Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­Ã™â€¡ Ã™â€šÃ˜ÂµÃ™Å Ã˜Â± Ã˜Â£Ã™â€¦Ã˜Â§Ã™â€¦ Ã™â€¡Ã˜Â¬Ã™â€¦Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â®Ã™â€¦Ã™Å Ã™â€  Ã˜Â§Ã™â€žÃ˜Â­Ã˜Â¯Ã™Å Ã˜Â«Ã˜Â©',
            ),
            (
              'It has no encryption operation',
              'Ã™â€žÃ˜Â§ Ã™Å Ã˜Â­Ã˜ÂªÃ™Ë†Ã™Å  Ã˜Â¹Ã™â€žÃ™â€° Ã˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â© Ã˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â±',
            ),
            (
              'It only works with public keys',
              'Ã™Å Ã˜Â¹Ã™â€¦Ã™â€ž Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦Ã˜Â© Ã™ÂÃ™â€šÃ˜Â·',
            ),
            (
              'Its output has variable length',
              'Ã˜Â·Ã™Ë†Ã™â€ž Ã™â€ Ã˜Â§Ã˜ÂªÃ˜Â¬Ã™â€¡ Ã™â€¦Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â±',
            ),
          ],
          0,
          'A 56-bit effective key can be searched with modern computing resources.',
          'Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã˜ÂªÃ˜Â¬Ã˜Â±Ã˜Â¨Ã˜Â© Ã™â€¦Ã™ÂÃ˜Â§Ã˜ÂªÃ™Å Ã˜Â­ 56 Ã˜Â¨Ã˜Âª Ã˜Â¨Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦ Ã™â€šÃ˜Â¯Ã˜Â±Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â­Ã™Ë†Ã˜Â³Ã˜Â¨Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â­Ã˜Â¯Ã™Å Ã˜Â«Ã˜Â©.',
        ),
      ],
    ),
    QuizDefinition(
      id: 'sha-1-basics',
      algorithmId: 'sha-1',
      title: 'SHA-1',
      subtitle: 'One-way hashing and collision resistance',
      questions: [
        _question(
          'sha1-1',
          'What is the size of a SHA-1 digest?',
          'Ã™â€¦Ã˜Â§ Ã˜Â­Ã˜Â¬Ã™â€¦ Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© SHA-1Ã˜Å¸',
          [
            ('160 bits', '160 Ã˜Â¨Ã˜Âª'),
            ('128 bits', '128 Ã˜Â¨Ã˜Âª'),
            ('256 bits', '256 Ã˜Â¨Ã˜Âª'),
            ('512 bits', '512 Ã˜Â¨Ã˜Âª'),
          ],
          0,
          'SHA-1 returns a 160-bit digest, usually shown as 40 hexadecimal characters.',
          'Ã™Å Ã™â€ Ã˜ÂªÃ˜Â¬ SHA-1 Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã™â€¦Ã™â€  160 Ã˜Â¨Ã˜ÂªÃ˜Å’ Ã™Ë†Ã˜ÂªÃ™ÂÃ˜Â¹Ã˜Â±Ã˜Â¶ Ã˜Â¹Ã˜Â§Ã˜Â¯Ã˜Â©Ã™â€¹ Ã™ÂÃ™Å  40 Ã˜Â®Ã˜Â§Ã™â€ Ã˜Â© Ã˜Â³Ã˜Â¯Ã˜Â§Ã˜Â³Ã™Å Ã˜Â© Ã˜Â¹Ã˜Â´Ã˜Â±Ã™Å Ã˜Â©.',
        ),
        _question(
          'sha1-2',
          'Can a SHA-1 digest be decrypted?',
          'Ã™â€¡Ã™â€ž Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™ÂÃ™Æ’ Ã˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© SHA-1Ã˜Å¸',
          [
            (
              'No; hashing is one-way',
              'Ã™â€žÃ˜Â§Ã˜â€º Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã˜Â£Ã˜Â­Ã˜Â§Ã˜Â¯Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â§Ã˜ÂªÃ˜Â¬Ã˜Â§Ã™â€¡',
            ),
            (
              'Yes, with the public key',
              'Ã™â€ Ã˜Â¹Ã™â€¦Ã˜Å’ Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦',
            ),
            (
              'Yes, with an IV',
              'Ã™â€ Ã˜Â¹Ã™â€¦Ã˜Å’ Ã˜Â¨Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦ IV',
            ),
            (
              'Only if the input is short',
              'Ã™ÂÃ™â€šÃ˜Â· Ã˜Â¥Ã˜Â°Ã˜Â§ Ã™Æ’Ã˜Â§Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¥Ã˜Â¯Ã˜Â®Ã˜Â§Ã™â€ž Ã™â€šÃ˜ÂµÃ™Å Ã˜Â±Ã™â€¹Ã˜Â§',
            ),
          ],
          0,
          'A hash has no decryption operation; candidate inputs can only be guessed and checked.',
          'Ã™â€žÃ˜Â§ Ã˜ÂªÃ™Ë†Ã˜Â¬Ã˜Â¯ Ã˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â© Ã™â€žÃ™ÂÃ™Æ’ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â©Ã˜â€º Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™ÂÃ™â€šÃ˜Â· Ã˜ÂªÃ˜Â®Ã™â€¦Ã™Å Ã™â€  Ã™â€¦Ã˜Â¯Ã˜Â®Ã™â€žÃ˜Â§Ã˜Âª Ã™â€¦Ã˜Â­Ã˜ÂªÃ™â€¦Ã™â€žÃ˜Â© Ã™Ë†Ã™â€¦Ã™â€šÃ˜Â§Ã˜Â±Ã™â€ Ã˜Â© Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜ÂªÃ™â€¡Ã˜Â§.',
        ),
        _question(
          'sha1-3',
          'What is a hash collision?',
          'Ã™â€¦Ã˜Â§ Ã˜Â§Ã™â€žÃ™â€¦Ã™â€šÃ˜ÂµÃ™Ë†Ã˜Â¯ Ã˜Â¨Ã˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â©Ã˜Å¸',
          [
            (
              'Different inputs produce the same digest',
              'Ã™â€¦Ã˜Â¯Ã˜Â®Ã™â€žÃ˜Â§Ã˜Âª Ã™â€¦Ã˜Â®Ã˜ÂªÃ™â€žÃ™ÂÃ˜Â© Ã˜ÂªÃ™â€ Ã˜ÂªÃ˜Â¬ Ã˜Â§Ã™â€žÃ˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã™â€ Ã™ÂÃ˜Â³Ã™â€¡Ã˜Â§',
            ),
            (
              'The digest changes length',
              'Ã™Å Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â± Ã˜Â·Ã™Ë†Ã™â€ž Ã˜Â§Ã™â€žÃ˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â©',
            ),
            (
              'The key is used twice',
              'Ã™Å Ã™ÂÃ˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã™â€¦Ã˜Â±Ã˜ÂªÃ™Å Ã™â€ ',
            ),
            (
              'The message cannot be encoded',
              'Ã™Å Ã˜ÂªÃ˜Â¹Ã˜Â°Ã˜Â± Ã˜ÂªÃ˜Â±Ã™â€¦Ã™Å Ã˜Â² Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â©',
            ),
          ],
          0,
          'A collision occurs when two distinct inputs have the same hash output.',
          'Ã™Å Ã˜Â­Ã˜Â¯Ã˜Â« Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã˜Â¹Ã™â€ Ã˜Â¯Ã™â€¦Ã˜Â§ Ã˜ÂªÃ™â€ Ã˜ÂªÃ˜Â¬ Ã™â€¦Ã˜Â¯Ã˜Â®Ã™â€žÃ˜Â§Ã˜Âª Ã™â€¦Ã˜Â®Ã˜ÂªÃ™â€žÃ™ÂÃ˜Â© Ã™â€ Ã˜Â§Ã˜ÂªÃ˜Â¬ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â¬Ã˜Â²Ã˜Â¦Ã˜Â© Ã™â€ Ã™ÂÃ˜Â³Ã™â€¡.',
        ),
        _question(
          'sha1-4',
          'Why should SHA-1 not be used for new security designs?',
          'Ã™â€žÃ™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™â€žÃ˜Â§ Ã™Å Ã™ÂÃ™â€ Ã˜ÂµÃ˜Â­ Ã˜Â¨Ã˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦ SHA-1 Ã™ÂÃ™Å  Ã˜Â£Ã™â€ Ã˜Â¸Ã™â€¦Ã˜Â© Ã˜Â£Ã™â€¦Ã™â€ Ã™Å Ã˜Â© Ã˜Â¬Ã˜Â¯Ã™Å Ã˜Â¯Ã˜Â©Ã˜Å¸',
          [
            (
              'Practical collision attacks are known',
              'Ã˜ÂªÃ™Ë†Ã˜Â¬Ã˜Â¯ Ã™â€¡Ã˜Â¬Ã™â€¦Ã˜Â§Ã˜Âª Ã˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦ Ã˜Â¹Ã™â€¦Ã™â€žÃ™Å Ã˜Â© Ã™â€¦Ã˜Â¹Ã˜Â±Ã™Ë†Ã™ÂÃ˜Â©',
            ),
            (
              'It only hashes numbers',
              'Ã™Å Ã˜Â¹Ã˜Â§Ã™â€žÃ˜Â¬ Ã˜Â§Ã™â€žÃ˜Â£Ã˜Â±Ã™â€šÃ˜Â§Ã™â€¦ Ã™ÂÃ™â€šÃ˜Â·',
            ),
            (
              'It requires a private key',
              'Ã™Å Ã˜ÂªÃ˜Â·Ã™â€žÃ˜Â¨ Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­Ã™â€¹Ã˜Â§ Ã˜Â®Ã˜Â§Ã˜ÂµÃ™â€¹Ã˜Â§',
            ),
            (
              'It returns a variable-length digest',
              'Ã™Å Ã™â€ Ã˜ÂªÃ˜Â¬ Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã™â€¦Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â±Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â·Ã™Ë†Ã™â€ž',
            ),
          ],
          0,
          'SHA-1 is obsolete for security-sensitive collision-resistance needs.',
          'Ã˜Â£Ã˜ÂµÃ˜Â¨Ã˜Â­ SHA-1 Ã™â€šÃ˜Â¯Ã™Å Ã™â€¦Ã™â€¹Ã˜Â§ Ã™Ë†Ã™â€žÃ˜Â§ Ã™Å Ã™â€ Ã˜Â§Ã˜Â³Ã˜Â¨ Ã˜Â§Ã™â€žÃ˜Â§Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã˜Â§Ã™â€¦Ã˜Â§Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â£Ã™â€¦Ã™â€ Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜ÂªÃ™Å  Ã˜ÂªÃ˜ÂªÃ˜Â·Ã™â€žÃ˜Â¨ Ã™â€¦Ã™â€šÃ˜Â§Ã™Ë†Ã™â€¦Ã˜Â© Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂµÃ˜Â§Ã˜Â¯Ã™â€¦.',
        ),
      ],
    ),
    QuizDefinition(
      id: 'dss-basics',
      algorithmId: 'dss',
      title: 'DSS / DSA',
      subtitle: 'Digital signatures, verification, and integrity',
      questions: [
        _question(
          'dss-1',
          'Which key creates a digital signature?',
          'Ã˜Â£Ã™Å  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã™Å Ã™ÂÃ˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã™â€žÃ˜Â¥Ã™â€ Ã˜Â´Ã˜Â§Ã˜Â¡ Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜Â±Ã™â€šÃ™â€¦Ã™Å Ã˜Å¸',
          [
            (
              'The signerÃ¢â‚¬â„¢s private key',
              'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€šÃ™â€˜Ã˜Â¹',
            ),
            (
              'The verifierÃ¢â‚¬â„¢s private key',
              'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã˜Â¨Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â­Ã™â€šÃ™â€š',
            ),
            ('A shared IV', 'Ã™â€šÃ™Å Ã™â€¦Ã˜Â© IV Ã™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’Ã˜Â©'),
            (
              'No key is involved',
              'Ã™â€žÃ˜Â§ Ã™Å Ã™ÂÃ˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã˜Â£Ã™Å  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­',
            ),
          ],
          0,
          'The signer uses a private key to create the signature.',
          'Ã™Å Ã˜Â³Ã˜ÂªÃ˜Â®Ã˜Â¯Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€šÃ™â€˜Ã˜Â¹ Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­Ã™â€¡ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã™â€žÃ˜Â¥Ã™â€ Ã˜Â´Ã˜Â§Ã˜Â¡ Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹.',
        ),
        _question(
          'dss-2',
          'Which key verifies a DSS signature?',
          'Ã˜Â£Ã™Å  Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã™Å Ã˜ÂªÃ˜Â­Ã™â€šÃ™â€š Ã™â€¦Ã™â€  Ã˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ DSSÃ˜Å¸',
          [
            (
              'The matching public key',
              'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â·Ã˜Â§Ã˜Â¨Ã™â€š',
            ),
            (
              'The signerÃ¢â‚¬â„¢s private key',
              'Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜Âµ Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€šÃ™â€˜Ã˜Â¹',
            ),
            ('The shared secret key', 'The shared key'),
            (
              'The message digest as a key',
              'Ã˜Â¨Ã˜ÂµÃ™â€¦Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã™Æ’Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­',
            ),
          ],
          0,
          'Anyone with the matching public key can verify the signature.',
          'Ã™Å Ã™â€¦Ã™Æ’Ã™â€  Ã™â€žÃ™â€¦Ã™â€  Ã™Å Ã™â€¦Ã™â€žÃ™Æ’ Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã˜Â§Ã™â€žÃ™â€¦Ã˜Â·Ã˜Â§Ã˜Â¨Ã™â€š Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â­Ã™â€šÃ™â€š Ã™â€¦Ã™â€  Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹.',
        ),
        _question(
          'dss-3',
          'What does a digital signature provide?',
          'Ã™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™Å Ã™Ë†Ã™ÂÃ˜Â± Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜Â±Ã™â€šÃ™â€¦Ã™Å Ã˜Å¸',
          [
            (
              'Authenticity and integrity',
              'Ã˜ÂªÃ™Ë†Ã˜Â«Ã™Å Ã™â€š Ã˜Â§Ã™â€žÃ™â€¦Ã˜ÂµÃ˜Â¯Ã˜Â± Ã™Ë†Ã˜Â³Ã™â€žÃ˜Â§Ã™â€¦Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª',
            ),
            (
              'Message secrecy by itself',
              'Ã˜Â³Ã˜Â±Ã™Å Ã˜Â© Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã™Ë†Ã˜Â­Ã˜Â¯Ã™â€¡Ã˜Â§',
            ),
            ('Compression', 'Ã˜Â¶Ã˜ÂºÃ˜Â· Ã˜Â§Ã™â€žÃ˜Â¨Ã™Å Ã˜Â§Ã™â€ Ã˜Â§Ã˜Âª'),
            (
              'A shared encryption key',
              'Ã™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜ÂªÃ˜Â´Ã™ÂÃ™Å Ã˜Â± Ã™â€¦Ã˜Â´Ã˜ÂªÃ˜Â±Ã™Æ’',
            ),
          ],
          0,
          'A signature helps verify the signer and detect message changes; it does not encrypt the message.',
          'Ã™Å Ã˜Â³Ã˜Â§Ã˜Â¹Ã˜Â¯ Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ Ã˜Â¹Ã™â€žÃ™â€° Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â­Ã™â€šÃ™â€š Ã™â€¦Ã™â€  Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€šÃ™â€˜Ã˜Â¹ Ã™Ë†Ã™Æ’Ã˜Â´Ã™Â Ã˜ÂªÃ˜ÂºÃ™Å Ã™Å Ã˜Â± Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â©Ã˜Å’ Ã™â€žÃ™Æ’Ã™â€ Ã™â€¡ Ã™â€žÃ˜Â§ Ã™Å Ã˜Â´Ã™ÂÃ˜Â±Ã™â€¡Ã˜Â§.',
        ),
        _question(
          'dss-4',
          'What should happen if the signed message is changed?',
          'Ã™â€¦Ã˜Â§Ã˜Â°Ã˜Â§ Ã™Å Ã™â€ Ã˜Â¨Ã˜ÂºÃ™Å  Ã˜Â£Ã™â€  Ã™Å Ã˜Â­Ã˜Â¯Ã˜Â« Ã˜Â¥Ã˜Â°Ã˜Â§ Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â±Ã˜Âª Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â© Ã˜Â§Ã™â€žÃ™â€¦Ã™Ë†Ã™â€šÃ˜Â¹Ã˜Â©Ã˜Å¸',
          [
            (
              'Signature verification should fail',
              'Ã™Å Ã™â€ Ã˜Â¨Ã˜ÂºÃ™Å  Ã˜Â£Ã™â€  Ã™Å Ã™ÂÃ˜Â´Ã™â€ž Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â­Ã™â€šÃ™â€š Ã™â€¦Ã™â€  Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹',
            ),
            (
              'The signature automatically encrypts the change',
              'Ã™Å Ã˜Â´Ã™ÂÃ˜Â± Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ Ã˜Â§Ã™â€žÃ˜ÂªÃ˜ÂºÃ™Å Ã™Å Ã˜Â± Ã˜ÂªÃ™â€žÃ™â€šÃ˜Â§Ã˜Â¦Ã™Å Ã™â€¹Ã˜Â§',
            ),
            (
              'The public key changes itself',
              'Ã™Å Ã˜ÂªÃ˜ÂºÃ™Å Ã˜Â± Ã˜Â§Ã™â€žÃ™â€¦Ã™ÂÃ˜ÂªÃ˜Â§Ã˜Â­ Ã˜Â§Ã™â€žÃ˜Â¹Ã˜Â§Ã™â€¦ Ã˜ÂªÃ™â€žÃ™â€šÃ˜Â§Ã˜Â¦Ã™Å Ã™â€¹Ã˜Â§',
            ),
            (
              'Nothing; signatures do not depend on the message',
              'Ã™â€žÃ˜Â§ Ã˜Â´Ã™Å Ã˜Â¡Ã˜â€º Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ Ã™â€žÃ˜Â§ Ã™Å Ã˜Â¹Ã˜ÂªÃ™â€¦Ã˜Â¯ Ã˜Â¹Ã™â€žÃ™â€° Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â©',
            ),
          ],
          0,
          'Verification checks the signature against the message; changing the message invalidates that check.',
          'Ã™Å Ã˜ÂªÃ˜Â­Ã™â€šÃ™â€š Ã˜Â§Ã™â€žÃ™â€ Ã˜Â¸Ã˜Â§Ã™â€¦ Ã™â€¦Ã™â€  Ã˜Â§Ã™â€žÃ˜ÂªÃ™Ë†Ã™â€šÃ™Å Ã˜Â¹ Ã˜Â¨Ã˜Â§Ã™â€žÃ™â€ Ã˜Â³Ã˜Â¨Ã˜Â© Ã˜Â¥Ã™â€žÃ™â€° Ã˜Â§Ã™â€žÃ˜Â±Ã˜Â³Ã˜Â§Ã™â€žÃ˜Â©Ã˜â€º Ã™Ë†Ã˜ÂªÃ˜ÂºÃ™Å Ã™Å Ã˜Â±Ã™â€¡Ã˜Â§ Ã™Å Ã™ÂÃ˜Â¨Ã˜Â·Ã™â€ž Ã™â€ Ã˜ÂªÃ™Å Ã˜Â¬Ã˜Â© Ã˜Â§Ã™â€žÃ˜ÂªÃ˜Â­Ã™â€šÃ™â€š.',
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

QuizQuestion _question(
  String id,
  String promptEn,
  String promptAr,
  List<(String, String)> choices,
  int correctIndex,
  String explanationEn,
  String explanationAr,
) => QuizQuestion(
  id: id,
  prompt: LocalizedText(en: promptEn, ar: promptAr),
  choices: [
    for (final choice in choices) LocalizedText(en: choice.$1, ar: choice.$2),
  ],
  correctIndex: correctIndex,
  explanation: LocalizedText(en: explanationEn, ar: explanationAr),
);
