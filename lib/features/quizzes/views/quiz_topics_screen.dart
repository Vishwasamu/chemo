import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chemverse/core/constants/app_colors.dart';
import 'package:chemverse/features/quizzes/controllers/quiz_state_provider.dart';

// Dummy Data: දැනට පවතින ප්‍රශ්න පත්‍ර මාතෘකා සහ ඒවායේ ප්‍රශ්න
class QuizTopic {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<QuizQuestion> questions;

  QuizTopic({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.questions,
  });
}

class QuizTopicsScreen extends StatelessWidget {
  const QuizTopicsScreen({
    super.key,
  }); // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී

  @override
  Widget build(BuildContext context) {
    // සරල නිදර්ශක ප්‍රශ්න කිහිපයක් සමඟ මාතෘකා ලැයිස්තුව
    final List<QuizTopic> topics = [
      QuizTopic(
        title: "Inorganic Chemistry",
        subtitle: "ආවර්තිතා වගුව සහ මූලද්‍රව්‍ය",
        icon: Icons.grid_view_rounded,
        accentColor: Colors.cyanAccent,
        questions: [
          QuizQuestion(
            id: 1,
            questionText: "ආවර්තිතා වγුවේ සැහැල්ලුම මූලද්‍රව්‍යය කුමක්ද?",
            options: ["Helium", "Hydrogen", "Lithium", "Oxygen"],
            correctAnswerIndex: 1,
          ),
          QuizQuestion(
            id: 2,
            questionText: "කාණ්ඩ අංක 18 හි පවතින වායු හඳුන්වන නම කුමක්ද?",
            options: ["Halogens", "Alkali Metals", "Noble Gases", "Metalloids"],
            correctAnswerIndex: 2,
          ),
        ],
      ),
      QuizTopic(
        title: "Organic Chemistry",
        subtitle: "හයිඩ්‍රොකාබන සහ කාබනික සංයෝග",
        icon: Icons.grain_rounded,
        accentColor: Colors.orangeAccent,
        questions: [
          QuizQuestion(
            id: 1,
            questionText: "සරලම ඇල්කේනය (Alkane) කුමක්ද?",
            options: ["Methane", "Ethane", "Propane", "Butane"],
            correctAnswerIndex: 0,
          ),
        ],
      ),
      QuizTopic(
        title: "Physical Chemistry",
        subtitle: "රසායනික බන්ධන සහ ශක්ති විද්‍යාව",
        icon: Icons.bolt_rounded,
        accentColor: Colors.greenAccent,
        questions: [
          QuizQuestion(
            id: 1,
            questionText: "උදාසීන ද්‍රාවණයක pH අගය කොපමණද?",
            options: ["1", "5", "7", "14"],
            correctAnswerIndex: 2,
          ),
        ],
      ),
      QuizTopic(
        title: "Lab Safety",
        subtitle: "රසායනාගාර ආරක්ෂණ ක්‍රමවේද",
        icon: Icons.gavel_rounded,
        accentColor: Colors.pinkAccent,
        questions: [
          QuizQuestion(
            id: 1,
            questionText:
                "සාන්ද්‍ර අම්ලයක් ඇඟට වැටුණු විට ප්‍රථමයෙන්ම කළ යුත්තේ කුමක්ද?",
            options: [
              "භෂ්මයක් දැමීම",
              "වැඩිපුර ජලයෙන් සේදීම",
              "රෙදි කඩකින් පිසදැමීම",
              "වෛද්‍යවරයකු හමුවීම",
            ],
            correctAnswerIndex: 1,
          ),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Chemistry Quizzes",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appBarBackground,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "විෂය මාතෘකාවක් තෝරාගන්න",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "ඔබේ දැනුම පරීක්ෂා කර බැලීමට සුදුසුම මාතෘකාවක් තෝරන්න.",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Topics Grid Setup
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemCount: topics.length,
                itemBuilder: (context, index) {
                  final topic = topics[index];
                  return _buildTopicCard(context, topic);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // තනි තනි Topic Card එක නිමවන Widget එක
  Widget _buildTopicCard(BuildContext context, QuizTopic topic) {
    return GestureDetector(
      onTap: () {
        // Quiz State Provider එක හරහා ප්‍රශ්න පත්‍රය සක්‍රීය කිරීම
        Provider.of<QuizStateProvider>(
          context,
          listen: false,
        ).startQuiz(topic.questions);

        // ප්‍රශ්න පත්‍රය පෙන්වන Screen එක වෙත Navigation සිදු කිරීම
        Navigator.pushNamed(context, '/quiz_play');
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.08),
            width: 1.5,
          ), // 🔥 withValues යොදන ලදී
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: 0.2,
              ), // 🔥 withValues යොදන ලදී
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon Holder Container
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: topic.accentColor.withValues(
                    alpha: 0.12,
                  ), // 🔥 withValues යොදන ලදී
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(topic.icon, color: topic.accentColor, size: 30),
              ),
              const Spacer(),
              // Title English
              Text(
                topic.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // Subtitle Sinhala
              Text(
                topic.subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(
                    alpha: 0.5,
                  ), // 🔥 withValues යොදන ලදී
                  fontSize: 11,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
