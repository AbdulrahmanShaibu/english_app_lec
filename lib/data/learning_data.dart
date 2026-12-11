import 'package:flutter/material.dart';

// ============================================================
// 1. LEARNING LEVEL MODEL
// ============================================================

class LearningLevel {
  final String title;
  final String imageUrl;

  const LearningLevel({
    required this.title,
    required this.imageUrl,
  });
}

// ============================================================
// 2. LEARNING CATEGORY MODEL
// ============================================================

class LearningCategory {
  final String title;
  final IconData icon;

  const LearningCategory(this.title, this.icon);
}

// ============================================================
// 3. EXTERNAL LEARNING RESOURCE MODEL
// ============================================================

class LearningResource {
  final String title;
  final String description;
  final String url;

  const LearningResource({
    required this.title,
    required this.description,
    required this.url,
  });
}

// ============================================================
// 4. LEARNING LEVELS
// ============================================================

const learningLevels = <LearningLevel>[
  LearningLevel(
    title: 'Special Class 1',
    imageUrl:
        'https://images.unsplash.com/photo-1588072432836-e10032774350?w=1000&auto=format&fit=crop&q=85',
  ),
  LearningLevel(
    title: 'Special Class 2',
    imageUrl:
        'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=1000&auto=format&fit=crop&q=85',
  ),
  LearningLevel(
    title: 'Beginner',
    imageUrl:
        'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=1000&auto=format&fit=crop&q=85',
  ),
  LearningLevel(
    title: 'Low Intermediate',
    imageUrl:
        'https://images.unsplash.com/photo-1513258496099-48168024aec0?w=1000&auto=format&fit=crop&q=85',
  ),
  LearningLevel(
    title: 'Intermediate',
    imageUrl:
        'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=1000&auto=format&fit=crop&q=85',
  ),
  LearningLevel(
    title: 'Advanced',
    imageUrl:
        'https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=1000&auto=format&fit=crop&q=85',
  ),
  LearningLevel(
    title: 'Teachers',
    imageUrl:
        'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=1000&auto=format&fit=crop&q=85',
  ),
];

// ============================================================
// 5. LEARNING CATEGORIES
// ============================================================

const learningCategories = <LearningCategory>[
  LearningCategory(
    'Grammar & Tenses',
    Icons.menu_book_rounded,
  ),
  LearningCategory(
    'Sentence Structure',
    Icons.article_rounded,
  ),
  LearningCategory(
    'Writing Skills',
    Icons.edit_note_rounded,
  ),
  LearningCategory(
    'Phonology & Pronunciation',
    Icons.record_voice_over_rounded,
  ),
  LearningCategory(
    'English Conversations',
    Icons.forum_rounded,
  ),
  LearningCategory(
    'Videos',
    Icons.video_library_rounded,
  ),
  LearningCategory(
    'English Tests',
    Icons.quiz_rounded,
  ),
];

// ============================================================
// 6. SUBTOPICS
// ============================================================

const subtopicsByCategory = <String, List<String>>{
  'Grammar & Tenses': [
    'Present Simple',
    'Present Continuous',
    'Past Simple',
    'Present Perfect',
    'Future Tenses',
    'Modal Verbs',
  ],
  'Sentence Structure': [
    'Simple Sentences',
    'Compound Sentences',
    'Complex Sentences',
    'Questions and Negations',
    'Passive Voice',
  ],
  'Writing Skills': [
    'Curriculum Vitae (CV)',
    'Formal Letter Writing',
    'Story Writing',
    'Advertisement Writing',
    'Email Writing',
    'Essay Writing',
  ],
  'Phonology & Pronunciation': [
    'Vowels',
    'Consonants',
    'Word Stress',
    'Intonation',
    'Linking Sounds',
    'Pronunciation Practice',
  ],
  'English Conversations': [
    'Greetings & Introductions',
    'At a Restaurant',
    'Shopping',
    'Asking for Directions',
    'Making Plans',
    'At the Airport',
    'Telephone Conversations',
    'Socializing',
  ],
  'Videos': [
    'English Grammar Fundamentals',
    'Daily Conversation Practice',
    'Pronunciation Tutorials',
    'Writing Workshop',
    'Listening Comprehension Exercises',
  ],
  'English Tests': [
    'Multiple Choice Questions',
    'Fill in the Blanks',
    'Sentence Correction',
    'Writing Tasks',
    'Listening Comprehension',
    'Speaking Practice',
  ],
};

// ============================================================
// 7. TRUSTED EXTERNAL LEARNING RESOURCES
// ============================================================

// These are website links, not direct audio or video files.
// They can be opened using url_launcher or another link handler.

const learningResourcesByCategory = <String, List<LearningResource>>{
  'Grammar & Tenses': [
    LearningResource(
      title: 'British Council Grammar',
      description:
          'Grammar explanations and interactive exercises for different levels.',
      url: 'https://learnenglish.britishcouncil.org/grammar',
    ),
    LearningResource(
      title: 'BBC Learning English Grammar',
      description:
          'Grammar lessons, explanations and practical English examples.',
      url: 'https://www.bbclearningenglish.org/',
    ),
  ],
  'Sentence Structure': [
    LearningResource(
      title: 'British Council Grammar',
      description:
          'Practise sentence construction, tenses and grammatical structures.',
      url: 'https://learnenglish.britishcouncil.org/grammar',
    ),
    LearningResource(
      title: 'Cambridge Dictionary',
      description: 'Explore English grammar, words and usage examples.',
      url: 'https://dictionary.cambridge.org/grammar/',
    ),
  ],
  'Writing Skills': [
    LearningResource(
      title: 'British Council Writing',
      description:
          'Writing practice, examples and activities for English learners.',
      url: 'https://learnenglish.britishcouncil.org/skills/writing',
    ),
    LearningResource(
      title: 'Cambridge Write & Improve',
      description: 'Practise writing and receive automated feedback.',
      url: 'https://writeandimprove.com/',
    ),
  ],
  'Phonology & Pronunciation': [
    LearningResource(
      title: 'Cambridge Pronunciation',
      description:
          'Listen to British and American English pronunciation and explore phonetic symbols.',
      url: 'https://dictionary.cambridge.org/pronunciation/',
    ),
    LearningResource(
      title: 'BBC Pronunciation',
      description:
          'Learn English sounds, vowels, consonants and natural speech.',
      url: 'https://www.bbclearningenglish.org/section/pronunciation',
    ),
    LearningResource(
      title: 'British Council Sounds Right',
      description:
          'Explore English vowel and consonant sounds using an interactive pronunciation chart.',
      url: 'https://www.britishcouncil.or.tz/english/online/apps',
    ),
  ],
  'English Conversations': [
    LearningResource(
      title: 'British Council Speaking',
      description: 'Practise everyday communication and speaking activities.',
      url: 'https://learnenglish.britishcouncil.org/skills/speaking',
    ),
    LearningResource(
      title: 'BBC Real Easy English',
      description:
          'Listen to natural conversations and develop speaking confidence.',
      url: 'https://www.bbclearningenglish.org/',
    ),
  ],
  'Videos': [
    LearningResource(
      title: 'BBC Learning English Videos',
      description:
          'Watch English lessons covering grammar, pronunciation and everyday communication.',
      url: 'https://www.bbclearningenglish.org/',
    ),
    LearningResource(
      title: 'British Council Video Resources',
      description:
          'Use videos and listening activities to improve English comprehension.',
      url: 'https://learnenglish.britishcouncil.org/free-resources',
    ),
  ],
  'English Tests': [
    LearningResource(
      title: 'British Council Learning Activities',
      description:
          'Practise English using interactive activities and level-based exercises.',
      url: 'https://learnenglish.britishcouncil.org/free-resources',
    ),
    LearningResource(
      title: 'Cambridge English',
      description: 'Explore English learning and assessment resources.',
      url: 'https://www.cambridgeenglish.org/learning-english/',
    ),
  ],
};

// ============================================================
// 8. PRONUNCIATION AUDIO
// ============================================================

// IMPORTANT:
// Do not put ordinary music files here.
// This map is intentionally empty until you add genuine,
// verified pronunciation recordings in MP3 format.
//
// Your PhonologyAudioScreen can display its existing
// "audio unavailable" message when a URL is not available.

const Map<String, String> pronunciationAudioUrls = {
  // Vowel pronunciation
  'Vowels': 'https://delivery-edge.libsyn.com/shows/90154/items/28296434/funfair.mp3',

  // Consonant pronunciation
  'Consonants': 'https://delivery-edge.libsyn.com/shows/90154/items/32273487/parisgames.mp3',

  // Word stress practice
  'Word Stress': 'https://delivery-edge.libsyn.com/shows/90154/items/39108790/londoneye.mp3',

  // Intonation and showing interest
  'Intonation':
      'https://delivery-edge.libsyn.com/shows/90154/items/40540305/plumes.mp3',

  // Linking words and connected speech
  'Linking Sounds':
      'https://www.podcastsinenglish.com/listen/level0/world1.mp3',
};
