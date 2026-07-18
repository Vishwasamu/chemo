import 'dart:async';
import 'package:flutter/material.dart';

// 1. ප්‍රශ්නයක ව්‍යුහය පාලනය කරන Model Class එක
class QuizQuestion {
  final int id;
  final String questionText;
  final List<String> options;
  final int correctAnswerIndex; // 0, 1, 2, 3 ලෙස Index අගයන්

  QuizQuestion({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
  });
}

// 2. Quiz එකෙහි සියලුම වෙනස්වීම් පාලනය කරන State Provider එක
class QuizStateProvider extends ChangeNotifier {
  List<QuizQuestion> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _isQuizCompleted = false;

  // Timer එකට අදාළ සක්‍රීය Variables
  Timer? _timer;
  int _remainingTime = 15; // එක් ප්‍රශ්නයකට ලබාදෙන කාලය (තත්පර 15)
  static const int _questionDuration = 15;

  // Getters - UI එකට අදාළ දත්ත ලබාදීමට
  List<QuizQuestion> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get score => _score;
  int? get selectedAnswerIndex => _selectedAnswerIndex;
  bool get isQuizCompleted => _isQuizCompleted;
  int get remainingTime => _remainingTime;

  QuizQuestion get currentQuestion => _questions[_currentQuestionIndex];

  // 3. Quiz එක ආරම්භ කිරීමේ ප්‍රධාන ශ්‍රිතය (Start Quiz)
  void startQuiz(List<QuizQuestion> loadQuestions) {
    _questions = loadQuestions;
    _currentQuestionIndex = 0;
    _score = 0;
    _selectedAnswerIndex = null;
    _isQuizCompleted = false;
    _remainingTime = _questionDuration;
    _startTimer();
    notifyListeners();
  }

  // 4. පසුගාමී ටයිමරය ක්‍රියාත්මක කරන අභ්‍යන්තර ශ්‍රිතය (Internal Timer Setup)
  void _startTimer() {
    _timer?.cancel(); // දැනට ක්‍රියාත්මක වන පැරණි ටයිමරයක් ඇත්නම් නවත්වන්න
    _remainingTime = _questionDuration;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        _remainingTime--;
        notifyListeners();
      } else {
        // කාලය තත්පර 0 වූ විට ස්වයංක්‍රීයව පිළිතුර සලකුණු කර මීළඟ ප්‍රශ්නයට යාම හෝ අවසන් කිරීම
        _timer?.cancel();
        nextQuestion();
      }
    });
  }

  // 5. පරිශීලකයා පිළිතුරක් තෝරාගත් විට ක්‍රියාත්මක වන ශ්‍රිතය
  void selectAnswer(int index) {
    // දැනටමත් පිළිතුරක් ලබා දී ඇත්නම් නැවත වෙනස් කිරීමට ඉඩ නොදේ
    if (_selectedAnswerIndex != null) return;

    _selectedAnswerIndex = index;

    // තෝරාගත් පිළිතුර නිවැරදි නම් ලකුණු එකතු කිරීම (එක් ප්‍රශ්නයකට ලකුණු 10)
    if (index == currentQuestion.correctAnswerIndex) {
      _score += 10;
    }

    _timer?.cancel(); // පිළිතුරක් ලබාදුන් පසු ටයිමරය නවත්වන්න
    notifyListeners();
  }

  // 6. මීළඟ ප්‍රශ්නයට යාම (Next Question Logic)
  void nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      _selectedAnswerIndex = null; // තෝරාගත් පිළිතුර reset කිරීම
      _startTimer(); // නව ප්‍රශ්නය සඳහා ටයිමරය මුල සිට ආරම්භ කිරීම
    } else {
      _isQuizCompleted =
          true; // සියලුම ප්‍රශ්න අවසන් නම් Result screen එක පෙන්වීමට සක්‍රීය කිරීම
      _timer?.cancel();
    }
    notifyListeners();
  }

  // 7. Quiz එක අවසන් කර සියල්ල මුල් තත්ත්වයට පත් කිරීම (Reset State)
  void resetQuiz() {
    _timer?.cancel();
    _questions = [];
    _currentQuestionIndex = 0;
    _score = 0;
    _selectedAnswerIndex = null;
    _isQuizCompleted = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer
        ?.cancel(); // Memory leaks මඟහැරවීමට App එක වසා දමන විට ටයිමරය මුළුමනින්ම ඉවත් කිරීම
    super.dispose();
  }
}
