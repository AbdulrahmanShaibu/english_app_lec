
import 'package:flutter/material.dart';
import '../data/quiz_data.dart';

class QuizScreen extends StatefulWidget {
  final String testTitle;

  const QuizScreen({
    super.key,
    required this.testTitle,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const Color primaryColor = Color(0xFF243B80);
  static const Color accentColor = Color(0xFF526DE0);
  static const Color backgroundColor = Color(0xFFF4F6FC);

  late final List<QuizQuestion> _questions;

  int _currentIndex = 0;
  int _score = 0;

  String? _selectedAnswer;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _questions = questionsFor(widget.testTitle);
  }

  void _selectAnswer(String answer) {
    if (_selectedAnswer != null || _finished) return;

    setState(() {
      _selectedAnswer = answer;

      if (answer == _questions[_currentIndex].answer) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_selectedAnswer == null) return;

    if (_currentIndex == _questions.length - 1) {
      setState(() {
        _finished = true;
      });
    } else {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedAnswer = null;
      _finished = false;
    });
  }

  double get _percentage {
    if (_questions.isEmpty) return 0;

    return (_score / _questions.length) * 100;
  }

  String get _performanceMessage {
    if (_percentage >= 80) {
      return 'Excellent work! You have demonstrated a strong understanding.';
    } else if (_percentage >= 60) {
      return 'Good job! Keep practising to improve your performance.';
    } else if (_percentage >= 40) {
      return 'You are making progress. Review the lessons and try again.';
    } else {
      return 'Keep learning! Practise more and attempt the quiz again.';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return _buildEmptyScreen();
    }

    if (_finished) {
      return _buildResultScreen();
    }

    final question = _questions[_currentIndex];

    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 22, 18, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProgressCard(progress),

                    const SizedBox(height: 24),

                    _buildQuestionCard(question),

                    const SizedBox(height: 22),

                    _buildOptions(question),

                    if (_selectedAnswer != null) ...[
                      const SizedBox(height: 18),
                      _buildFeedback(question),
                    ],

                    const SizedBox(height: 25),

                    _buildNextButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 25),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF17285F),
            Color(0xFF344FA8),
            Color(0xFF526DE0),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _headerButton(
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.pop(context),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Text(
                  widget.testTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Icon(
                Icons.quiz_rounded,
                color: Colors.white,
                size: 25,
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'LUMINOUS ENGLISH CLASS',
              style: TextStyle(
                color: Color(0xFFDCE4FF),
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.4,
              ),
            ),
          ),

          const SizedBox(height: 7),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Test Your Knowledge',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Choose the correct answer for each question.',
              style: TextStyle(
                color: Color(0xFFDCE4FF),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withOpacity(0.15),
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard(double progress) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'YOUR PROGRESS',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: primaryColor,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: const Color(0xFFE8ECF6),
              valueColor: const AlwaysStoppedAnimation<Color>(
                accentColor,
              ),
            ),
          ),

          const SizedBox(height: 13),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),

              Row(
                children: [
                  const Icon(
                    Icons.stars_rounded,
                    color: Colors.amber,
                    size: 17,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Score: $_score',
                    style: const TextStyle(
                      color: primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(QuizQuestion question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(
          color: const Color(0xFFE8ECF5),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE9EDFF),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              'QUESTION ${_currentIndex + 1}',
              style: const TextStyle(
                color: accentColor,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            question.question,
            style: const TextStyle(
              color: Color(0xFF202D50),
              fontSize: 19,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Select one correct answer from the options below.',
            style: TextStyle(
              color: Colors.black45,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptions(QuizQuestion question) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ANSWER OPTIONS',
          style: TextStyle(
            color: primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),

        const SizedBox(height: 13),

        ...List.generate(
          question.options.length,
          (index) {
            final option = question.options[index];

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildOptionCard(
                option: option,
                index: index,
                correctAnswer: question.answer,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildOptionCard({
    required String option,
    required int index,
    required String correctAnswer,
  }) {
    final selected = option == _selectedAnswer;
    final correct = option == correctAnswer;
    final answered = _selectedAnswer != null;

    Color borderColor = const Color(0xFFE1E6F0);
    Color backgroundColor = Colors.white;
    Color iconColor = Colors.black38;
    IconData icon = Icons.circle_outlined;

    if (answered && correct) {
      borderColor = const Color(0xFF21A366);
      backgroundColor = const Color(0xFFE9F8EF);
      iconColor = const Color(0xFF21A366);
      icon = Icons.check_circle_rounded;
    } else if (selected && !correct) {
      borderColor = const Color(0xFFE05252);
      backgroundColor = const Color(0xFFFFEEEE);
      iconColor = const Color(0xFFE05252);
      icon = Icons.cancel_rounded;
    }

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: answered ? null : () => _selectAnswer(option),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 17,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
              width: 1.4,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 33,
                height: 33,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: answered && (correct || selected)
                      ? borderColor.withOpacity(0.12)
                      : const Color(0xFFF0F2F9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    color: answered && (correct || selected)
                        ? borderColor
                        : primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Text(
                  option,
                  style: TextStyle(
                    color: const Color(0xFF30384D),
                    fontSize: 14,
                    fontWeight: selected || (answered && correct)
                        ? FontWeight.bold
                        : FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Icon(
                icon,
                color: iconColor,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedback(QuizQuestion question) {
    final isCorrect = _selectedAnswer == question.answer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isCorrect
            ? const Color(0xFFE9F8EF)
            : const Color(0xFFFFEEEE),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: isCorrect
              ? const Color(0xFFB7E5C6)
              : const Color(0xFFF3C3C3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect
                    ? Icons.check_circle_rounded
                    : Icons.info_rounded,
                color: isCorrect
                    ? const Color(0xFF16834A)
                    : const Color(0xFFC03939),
              ),

              const SizedBox(width: 9),

              Expanded(
                child: Text(
                  isCorrect
                      ? 'Excellent! Correct answer.'
                      : 'Not quite! Keep learning.',
                  style: TextStyle(
                    color: isCorrect
                        ? const Color(0xFF16834A)
                        : const Color(0xFFC03939),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          if (!isCorrect) ...[
            const SizedBox(height: 10),

            Text(
              'Correct answer: ${question.answer}',
              style: const TextStyle(
                color: Color(0xFF30384D),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],

          if (question.explanation.isNotEmpty) ...[
            const SizedBox(height: 12),

            const Text(
              'EXPLANATION',
              style: TextStyle(
                color: Color(0xFF526078),
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              question.explanation,
              style: const TextStyle(
                color: Color(0xFF35436A),
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final isLastQuestion =
        _currentIndex == _questions.length - 1;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _selectedAnswer == null ? null : _nextQuestion,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          disabledBackgroundColor: const Color(0xFFB9C1D8),
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isLastQuestion ? 'FINISH QUIZ' : 'NEXT QUESTION',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),

            const SizedBox(width: 10),

            Icon(
              isLastQuestion
                  ? Icons.flag_rounded
                  : Icons.arrow_forward_rounded,
              size: 19,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    final percentage = _percentage;

    final Color resultColor = percentage >= 50
        ? const Color(0xFF21A366)
        : const Color(0xFFE05252);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 25),

              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: primaryColor,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: 125,
                height: 125,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4D8),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.15),
                      blurRadius: 25,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFFE5A000),
                  size: 75,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Quiz Completed!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 9),

              Text(
                widget.testTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(23),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      '${percentage.toStringAsFixed(0)}%',
                      style: TextStyle(
                        color: resultColor,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'YOUR FINAL SCORE',
                      style: TextStyle(
                        color: Colors.black45,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Row(
                      children: [
                        Expanded(
                          child: _resultStat(
                            icon: Icons.check_circle_rounded,
                            title: 'Correct',
                            value: '$_score',
                            color: const Color(0xFF21A366),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _resultStat(
                            icon: Icons.cancel_rounded,
                            title: 'Incorrect',
                            value: '${_questions.length - _score}',
                            color: const Color(0xFFE05252),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _resultStat(
                            icon: Icons.quiz_rounded,
                            title: 'Total',
                            value: '${_questions.length}',
                            color: accentColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(19),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0FF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.lightbulb_rounded,
                      color: accentColor,
                      size: 29,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      _performanceMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: primaryColor,
                        fontSize: 14,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: _restartQuiz,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('TRY AGAIN'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('BACK TO LESSONS'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryColor,
                    side: const BorderSide(
                      color: Color(0xFFCBD4F0),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultStat({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 7,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 22,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyScreen() {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: Text(widget.testTitle),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color(0xFFE9EDFF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.quiz_outlined,
                  size: 48,
                  color: accentColor,
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'No Questions Available',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'There are currently no questions for this test. Please add questions to quiz_data.dart.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('BACK TO LESSONS'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
