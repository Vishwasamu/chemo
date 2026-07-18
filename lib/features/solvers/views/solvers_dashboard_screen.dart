import 'package:flutter/material.dart';
import 'package:chemverse/core/constants/app_colors.dart';
import 'package:chemverse/features/dashboard/widgets/feature_card.dart'; // අප සෑදූ Reusable Card එක

class SolversDashboardScreen extends StatelessWidget {
  const SolversDashboardScreen({
    super.key,
  }); // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Chemistry Solvers",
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
              "ගණනය කිරීම් මෙවලම්",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "ඔබට අවශ්‍ය මෙවලම තෝරාගෙන රසායනික ගැටලු විනාඩියෙන් විසඳාගන්න.",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 25),

            // මෙවලම් සඳහා Grid එක
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
                children: [
                  FeatureCard(
                    title: "Equation Balancer",
                    subtitle: "සමීකරණ තුලනය",
                    icon: Icons.auto_awesome_rounded,
                    iconColor: Colors.greenAccent,
                    onTap: () {
                      Navigator.pushNamed(context, '/equation_balancer');
                    },
                  ),
                  FeatureCard(
                    title: "Molar Mass",
                    subtitle: "මවුලික ස්කන්ධය",
                    icon: Icons.scale_rounded,
                    iconColor: Colors.cyanAccent,
                    onTap: () {
                      Navigator.pushNamed(context, '/molar_mass');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
