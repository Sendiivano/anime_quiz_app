import 'package:flutter/material.dart';
import 'package:anime_quiz_app/utils/color_utils.dart';
import '../models/question.dart';
import '../data/question_database.dart';
import 'results_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  final List<Question> _questions = QuestionDatabase.getQuestions();
  int _currentQuestionIndex = 0;
  final Map<String, String> _userPreferences = {};
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _answerQuestion(String value) {
    setState(() {
      _userPreferences[_questions[_currentQuestionIndex].category] = value;

      if (_currentQuestionIndex < _questions.length - 1) {
        _animationController.reset();
        _currentQuestionIndex++;
        _animationController.forward();
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultsScreen(userPreferences: _userPreferences),
          ),
        );
      }
    });
  }

  void _goBack() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _animationController.reset();
        _currentQuestionIndex--;
        _userPreferences.remove(_questions[_currentQuestionIndex].category);
        _animationController.forward();
      });
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
        title: Text('Question ${_currentQuestionIndex + 1}/${_questions.length}'),
        elevation: 0,
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
          ),
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      currentQuestion.question,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    ...currentQuestion.answers.map((answer) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: _buildAnswerCard(answer),
                      );
                    }).toList(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerCard(Answer answer) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => _answerQuestion(answer.value),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              if (answer.emoji != null)
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacitySafe(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(answer.emoji!, style: const TextStyle(fontSize: 28)),
                  ),
                ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(answer.text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 20),
            ],
          ),
        ),
      ),
    );
  }
}