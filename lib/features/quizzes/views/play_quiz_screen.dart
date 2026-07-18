import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chemverse/core/constants/app_colors.dart';
import 'package:chemverse/features/quizzes/controllers/quiz_state_provider.dart';

class PlayQuizScreen extends StatelessWidget {
  const PlayQuizScreen({
    super.key,
  }); // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Quiz Arena",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appBarBackground,
        elevation: 0,
        automaticallyImplyLeading:
            false, // Quiz එක මැදදී වැරදීමකින් back යාම වැළැක්වීමට
        actions: [
          IconButton(
            icon: const Icon(Icons.close_rounded, color: Colors.white54),
            onPressed: () => _showExitDialog(context),
          ),
        ],
      ),
      body: Consumer<QuizStateProvider>(
        builder: (context, quizProvider, child) {
          // 1. Quiz එක අවසන් වී ඇත්නම් ලකුණු පුවරුව (Result View) පෙන්වීම
          if (quizProvider.isQuizCompleted) {
            return _buildResultView(context, quizProvider);
          }

          // ප්‍රශ්න කිසිවක් නොමැති නම් Loading එකක් පෙන්වීම
          if (quizProvider.questions.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryCyan),
            );
          }

          final currentQuestion = quizProvider.currentQuestion;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 2. Timer සහ ප්‍රගති දර්ශකය (Progress Bar)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Question ${quizProvider.currentQuestionIndex + 1} of ${quizProvider.questions.length}",
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.timer_outlined,
                          color: AppColors.accentOrange,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "${quizProvider.remainingTime}s",
                          style: TextStyle(
                            color: quizProvider.remainingTime <= 5
                                ? AppColors.errorRed
                                : AppColors.accentOrange,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Linear Progress Indicator එකක් මඟින් කාලය අඩුවන බව පෙන්වීම
                LinearProgressIndicator(
                  value: quizProvider.remainingTime / 15,
                  backgroundColor: Colors.white10,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    quizProvider.remainingTime <= 5
                        ? AppColors.errorRed
                        : AppColors.primaryCyan,
                  ),
                  minHeight: 6,
                ),
                const SizedBox(height: 30),

                // 3. Question Card Layout
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Text(
                    currentQuestion.questionText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // 4. MCQ Options List (A, B, C, D පිළිතුරු ලැයිස්තුව)
                Expanded(
                  child: ListView.builder(
                    itemCount: currentQuestion.options.length,
                    itemBuilder: (context, index) {
                      return _buildOptionButton(
                        quizProvider,
                        currentQuestion,
                        index,
                      );
                    },
                  ),
                ),

                // 5. Next Question Trigger Button
                if (quizProvider.selectedAnswerIndex != null)
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryCyan,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () => quizProvider.nextQuestion(),
                      child: Text(
                        quizProvider.currentQuestionIndex ==
                                quizProvider.questions.length - 1
                            ? "Finish Quiz"
                            : "Next Question →",
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Option Button Builder
  Widget _buildOptionButton(
    QuizStateProvider provider,
    dynamic question,
    int index,
  ) {
    final isSelected = provider.selectedAnswerIndex == index;
    final isCorrectAnswer = question.correctAnswerIndex == index;
    final hasAnswered = provider.selectedAnswerIndex != null;

    Color buttonColor = AppColors.cardBackground;
    Color borderColor = Colors.white12;
    IconData? rightIcon;

    if (hasAnswered) {
      if (isCorrectAnswer) {
        buttonColor = AppColors.successEmerald.withValues(
          alpha: 0.15,
        ); // 🔥 withValues යොදන ලදී
        borderColor = AppColors.successEmerald;
        rightIcon = Icons.check_circle_rounded;
      } else if (isSelected && !isCorrectAnswer) {
        buttonColor = AppColors.errorRed.withValues(
          alpha: 0.15,
        ); // 🔥 withValues යොදන ලදී
        borderColor = AppColors.errorRed;
        rightIcon = Icons.cancel_rounded;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GestureDetector(
        onTap: () => provider.selectAnswer(index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  question.options[index],
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.textPrimary.withValues(
                            alpha: 0.9,
                          ), // 🔥 withValues යොදන ලදී
                    fontSize: 15,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
              if (rightIcon != null)
                Icon(rightIcon, color: borderColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }

  // Score Board (Result View)
  Widget _buildResultView(BuildContext context, QuizStateProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.emoji_events_rounded,
              color: Colors.amber,
              size: 80,
            ),
            const SizedBox(height: 15),
            const Text(
              "Quiz Completed!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "ඔබ ප්‍රශ්නාවලිය සාර්ථකව අවසන් කළා.",
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  const Text(
                    "YOUR SCORE",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${provider.score}",
                    style: const TextStyle(
                      color: AppColors.primaryCyan,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      provider.resetQuiz();
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Back to Topics",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryCyan,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      provider.startQuiz(provider.questions);
                    },
                    child: const Text(
                      "Try Again ↺",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: const Text(
          "Quit Quiz?",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "ඔබට මෙම ප්‍රශ්නාවලියෙන් ඉවත් වීමට අවශ්‍යද? දැනට ලබාගත් ලකුණු අහිමි වී යනු ඇත.",
        ),
        actions: [
          TextButton(
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.white38),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text(
              "Exit",
              style: TextStyle(color: AppColors.errorRed),
            ),
            onPressed: () {
              Provider.of<QuizStateProvider>(
                context,
                listen: false,
              ).resetQuiz();
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
