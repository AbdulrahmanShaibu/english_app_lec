
class QuizQuestion {
  final String question;
  final List<String> options;
  final String answer;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    this.explanation = '',
  });
}

// =====================================================
// MULTIPLE CHOICE QUESTIONS
// =====================================================

const multipleChoiceQuestions = <QuizQuestion>[
  QuizQuestion(
    question: 'She ____ to school every day.',
    options: ['go', 'goes', 'going'],
    answer: 'goes',
    explanation: 'Use goes with he, she or it in the present simple.',
  ),
  QuizQuestion(
    question: 'They _____ playing football now.',
    options: ['is', 'are', 'am'],
    answer: 'are',
    explanation: 'Use are with the plural subject they.',
  ),
  QuizQuestion(
    question: 'I _____ a book yesterday.',
    options: ['read', 'reads', 'reading'],
    answer: 'read',
    explanation: 'Read is the past form of read. Its spelling is the same.',
  ),
  QuizQuestion(
    question: 'He _____ his homework every evening.',
    options: ['do', 'does', 'did'],
    answer: 'does',
    explanation: 'Use does with he, she and it in the present simple.',
  ),
  QuizQuestion(
    question: 'We _____ to the market last weekend.',
    options: ['go', 'went', 'going'],
    answer: 'went',
    explanation: 'Went is the past tense of go.',
  ),
  QuizQuestion(
    question: 'The sun _____ in the east.',
    options: ['rise', 'rises', 'rising'],
    answer: 'rises',
    explanation: 'Use rises for a singular subject in the present simple.',
  ),
  QuizQuestion(
    question: 'She _____ not like spicy food.',
    options: ['does', 'do', 'did'],
    answer: 'does',
    explanation: 'Use does not with she in the present simple.',
  ),
  QuizQuestion(
    question: '_____ you speak English?',
    options: ['Do', 'Does', 'Is'],
    answer: 'Do',
    explanation: 'Use do to form present simple questions with you.',
  ),
  QuizQuestion(
    question: 'They _____ watching a movie now.',
    options: ['is', 'are', 'be'],
    answer: 'are',
    explanation: 'The present continuous uses are with they.',
  ),
  QuizQuestion(
    question: 'He _____ never been to London.',
    options: ['has', 'have', 'having'],
    answer: 'has',
    explanation: 'Use has with he in the present perfect tense.',
  ),
  QuizQuestion(
    question: 'My mother _____ cooking dinner now.',
    options: ['is', 'are', 'am'],
    answer: 'is',
    explanation: 'Use is with a singular subject.',
  ),
  QuizQuestion(
    question: 'We _____ English every Monday.',
    options: ['studies', 'study', 'studying'],
    answer: 'study',
    explanation: 'Use the base form study with we.',
  ),
  QuizQuestion(
    question: 'The children _____ in the garden yesterday.',
    options: ['play', 'plays', 'played'],
    answer: 'played',
    explanation: 'Use played for an action completed in the past.',
  ),
  QuizQuestion(
    question: 'I have lived here _____ 2020.',
    options: ['for', 'since', 'at'],
    answer: 'since',
    explanation: 'Use since with a starting point in time.',
  ),
  QuizQuestion(
    question: 'There _____ many books on the table.',
    options: ['is', 'are', 'am'],
    answer: 'are',
    explanation: 'Use are with plural nouns.',
  ),
  QuizQuestion(
    question: 'She is _____ than her sister.',
    options: ['tall', 'taller', 'tallest'],
    answer: 'taller',
    explanation: 'Use the comparative form taller when comparing two people.',
  ),
  QuizQuestion(
    question: 'I _____ visit my grandmother tomorrow.',
    options: ['will', 'was', 'did'],
    answer: 'will',
    explanation: 'Use will to talk about future actions.',
  ),
  QuizQuestion(
    question: 'A person who teaches students is a _____.',
    options: ['doctor', 'teacher', 'farmer'],
    answer: 'teacher',
    explanation: 'A teacher is someone who teaches learners.',
  ),
  QuizQuestion(
    question: 'What is the opposite of difficult?',
    options: ['easy', 'heavy', 'slow'],
    answer: 'easy',
    explanation: 'Easy is the opposite of difficult.',
  ),
  QuizQuestion(
    question: 'Which word is a noun?',
    options: ['quickly', 'beautiful', 'teacher'],
    answer: 'teacher',
    explanation: 'Teacher is a noun because it names a person.',
  ),
];

// =====================================================
// FILL IN THE BLANKS
// =====================================================

const fillBlankQuestions = <QuizQuestion>[
  QuizQuestion(
    question: 'I _____ happy today.',
    options: ['am', 'is', 'are'],
    answer: 'am',
    explanation: 'Use am with the subject I.',
  ),
  QuizQuestion(
    question: 'She _____ spicy food.',
    options: ['does not like', 'do not like', 'not like'],
    answer: 'does not like',
    explanation: 'Use does not like with she.',
  ),
  QuizQuestion(
    question: 'They _____ to school every day.',
    options: ['go', 'goes', 'going'],
    answer: 'go',
    explanation: 'Use go with the plural subject they.',
  ),
  QuizQuestion(
    question: 'He _____ a pet dog.',
    options: ['have', 'has', 'having'],
    answer: 'has',
    explanation: 'Use has with he.',
  ),
  QuizQuestion(
    question: 'We _____ the museum last week.',
    options: ['visit', 'visited', 'visits'],
    answer: 'visited',
    explanation: 'Use visited for an action completed in the past.',
  ),
  QuizQuestion(
    question: 'The baby _____ sleeping now.',
    options: ['is', 'are', 'am'],
    answer: 'is',
    explanation: 'Use is with a singular subject.',
  ),
  QuizQuestion(
    question: 'My friends _____ very kind.',
    options: ['is', 'are', 'am'],
    answer: 'are',
    explanation: 'Use are with a plural subject.',
  ),
  QuizQuestion(
    question: 'She _____ a letter yesterday.',
    options: ['write', 'writes', 'wrote'],
    answer: 'wrote',
    explanation: 'Wrote is the past tense of write.',
  ),
  QuizQuestion(
    question: 'I _____ breakfast every morning.',
    options: ['eat', 'eats', 'eating'],
    answer: 'eat',
    explanation: 'Use eat with the subject I.',
  ),
  QuizQuestion(
    question: 'A week has _____ days.',
    options: ['five', 'seven', 'ten'],
    answer: 'seven',
    explanation: 'There are seven days in a week.',
  ),
  QuizQuestion(
    question: 'The opposite of hot is _____.',
    options: ['cold', 'warm', 'big'],
    answer: 'cold',
    explanation: 'Cold is the opposite of hot.',
  ),
  QuizQuestion(
    question: 'There _____ a cat under the table.',
    options: ['is', 'are', 'were'],
    answer: 'is',
    explanation: 'Use is with the singular noun cat.',
  ),
  QuizQuestion(
    question: 'The students _____ studying English now.',
    options: ['is', 'are', 'was'],
    answer: 'are',
    explanation: 'Use are in the present continuous with students.',
  ),
  QuizQuestion(
    question: 'She has _____ her homework.',
    options: ['finish', 'finished', 'finishing'],
    answer: 'finished',
    explanation: 'Use the past participle finished after has.',
  ),
  QuizQuestion(
    question: 'We went to school _____ Monday.',
    options: ['on', 'in', 'at'],
    answer: 'on',
    explanation: 'Use on with days of the week.',
  ),
];

// =====================================================
// SENTENCE CORRECTION
// =====================================================

const sentenceCorrectionQuestions = <QuizQuestion>[
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      "He don't like apples.",
      "He doesn't like apples.",
      "He doesn't likes apples."
    ],
    answer: "He doesn't like apples.",
    explanation: 'Use does not with he, followed by the base verb like.',
  ),
  QuizQuestion(
    question: 'Choose the correct past-tense sentence.',
    options: [
      'They go yesterday.',
      'They went yesterday.',
      'They gone yesterday.'
    ],
    answer: 'They went yesterday.',
    explanation: 'Went is the correct past tense of go.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'She are my friend.',
      'She is my friend.',
      'She am my friend.'
    ],
    answer: 'She is my friend.',
    explanation: 'Use is with the singular subject she.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'I has two brothers.',
      'I have two brothers.',
      'I having two brothers.'
    ],
    answer: 'I have two brothers.',
    explanation: 'Use have with the subject I.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'We was late.',
      'We were late.',
      'We is late.'
    ],
    answer: 'We were late.',
    explanation: 'Use were with we in the past tense.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'She go to church every Sunday.',
      'She goes to church every Sunday.',
      'She going to church every Sunday.'
    ],
    answer: 'She goes to church every Sunday.',
    explanation: 'Use goes with she in the present simple.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'They is happy.',
      'They am happy.',
      'They are happy.'
    ],
    answer: 'They are happy.',
    explanation: 'Use are with the plural subject they.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'I am reading a book.',
      'I is reading a book.',
      'I are reading a book.'
    ],
    answer: 'I am reading a book.',
    explanation: 'Use am with I in the present continuous.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'He have a new car.',
      'He has a new car.',
      'He having a new car.'
    ],
    answer: 'He has a new car.',
    explanation: 'Use has with he.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'The boys plays football.',
      'The boys play football.',
      'The boys playing football.'
    ],
    answer: 'The boys play football.',
    explanation: 'Use play with a plural subject.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'I did not went home.',
      'I did not go home.',
      'I did not going home.'
    ],
    answer: 'I did not go home.',
    explanation: 'After did not, use the base form of the verb.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'She is more taller than me.',
      'She is taller than me.',
      'She is tallest than me.'
    ],
    answer: 'She is taller than me.',
    explanation: 'Use taller, not more taller, for this comparison.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'There are a book on the desk.',
      'There is a book on the desk.',
      'There am a book on the desk.'
    ],
    answer: 'There is a book on the desk.',
    explanation: 'Use there is with a singular noun.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'My father work in Zanzibar.',
      'My father works in Zanzibar.',
      'My father working in Zanzibar.'
    ],
    answer: 'My father works in Zanzibar.',
    explanation: 'Use works with the singular subject my father.',
  ),
  QuizQuestion(
    question: 'Choose the correct sentence.',
    options: [
      'They have finished their work.',
      'They has finished their work.',
      'They having finished their work.'
    ],
    answer: 'They have finished their work.',
    explanation: 'Use have with they in the present perfect tense.',
  ),
];

// =====================================================
// SELECT QUESTIONS BY CATEGORY
// =====================================================

List<QuizQuestion> questionsFor(String title) {
  switch (title.trim()) {
    case 'Multiple Choice Questions':
      return multipleChoiceQuestions;

    case 'Fill in the Blanks':
      return fillBlankQuestions;

    case 'Sentence Correction':
      return sentenceCorrectionQuestions;

    default:
      return const [
        QuizQuestion(
          question: 'Which sentence is grammatically correct?',
          options: [
            'She go to school.',
            'She goes to school.',
            'She going school.'
          ],
          answer: 'She goes to school.',
          explanation:
              'The third-person singular subject she takes goes in the present simple.',
        ),
      ];
  }
}
