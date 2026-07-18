import 'package:flutter/material.dart';
import 'package:chemverse/core/constants/app_colors.dart';

class EquationBalancerScreen extends StatefulWidget {
  const EquationBalancerScreen({
    super.key,
  }); // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී

  @override
  State<EquationBalancerScreen> createState() => _EquationBalancerScreenState();
}

class _EquationBalancerScreenState extends State<EquationBalancerScreen> {
  final TextEditingController _equationController = TextEditingController();
  String _balancedResult = "";
  String _explanation =
      "තුලනය කිරීමට අවශ්‍ය රසායනික සමීකරණය ඉහත කොටුවේ ටයිප් කරන්න.";
  bool _isSuccess = false;

  // සරල රසායනික සමීකරණ තුලනය කිරීමේ Simulation Engine ශ්‍රිතය
  void _balanceEquation() {
    String input = _equationController.text.trim().replaceAll(" ", "");

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("කරුණාකර සමීකරණයක් ඇතුළත් කරන්න!")),
      );
      return;
    }

    setState(() {
      // 1. H2 + O2 -> H2O
      if (input.toLowerCase() == "h2+o2->h2o" ||
          input.toLowerCase() == "h2+o2=h2o") {
        _balancedResult = "2H₂ + O₂ → 2H₂O";
        _explanation =
            "ප්‍රතික්‍රියක පැත්තේ ඇති ඔක්සිජන් පරමාණු 2 තුලනය කිරීම සඳහා ජල අණුව ඉදිරියට 2ක් දමා, පසුව හයිඩ්‍රජන් පරමාණු 4 තුලනය කිරීමට H₂ ඉදිරියට 2ක් යොදනු ලැබේ.";
        _isSuccess = true;
      }
      // 2. N2 + H2 -> NH3
      else if (input.toLowerCase() == "n2+h2->nh3" ||
          input.toLowerCase() == "n2+h2=nh3") {
        _balancedResult = "N₂ + 3H₂ → 2NH₃";
        _explanation =
            "නයිට්‍රජන් පරමාණු 2 තුled කිරීමට NH₃ ඉදිරියට 2ක් දමන අතර, එමඟින් හයිඩ්‍රජන් පරමාණු 6ක් වන බැවින් ප්‍රතික්‍රියක පැත්තේ H₂ ඉදිරියට 3ක් යොදයි.";
        _isSuccess = true;
      }
      // 3. CH4 + O2 -> CO2 + H2O
      else if (input.toLowerCase() == "ch4+o2->co2+h2o" ||
          input.toLowerCase() == "ch4+o2=co2+h2o") {
        _balancedResult = "CH₄ + 2O₂ → CO₂ + 2H₂O";
        _explanation =
            "කාබන් දැනටමත් තුලනය වී ඇත. හයිඩ්‍රජන් පරමාණු 4 තුලනය කිරීමට H₂O ඉදිරියට 2ක් දමන විට ඵල පැත්තේ ඔක්සිජන් 4ක් වන බැවින් ප්‍රතික්‍රියක පැත්තේ O₂ ඉදිරියට 2ක් යොදයි.";
        _isSuccess = true;
      }
      // 4. වෙනත් නොදන්නා සමීකරණ සඳහා
      else {
        _balancedResult = "තුලනය කිරීමට අපොහොසත් විය!";
        _explanation =
            "කරුණාකර නිවැරදි රසායනික සංකේත සහ ව්‍යුහය (e.g., H2 + O2 -> H2O) භාවිත කර ඇති බව පරීක්ෂා කරන්න.";
        _isSuccess = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Equation Balancer",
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
              "සමීකරණ තුලනය කරන්න 🧪",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "අසමතුලිත සමීකරණය ඇතුළත් කර 'Balance' බොත්තම ඔබන්න. (e.g., H2 + O2 -> H2O)",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // 1. Input Field Group
            TextField(
              controller: _equationController,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: "Enter equation here...",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: AppColors.cardBackground,
                prefixIcon: const Icon(
                  Icons.science_outlined,
                  color: AppColors.primaryCyan,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear_rounded, color: Colors.white38),
                  onPressed: () {
                    _equationController.clear();
                    setState(() {
                      _balancedResult = "";
                      _explanation =
                          "තුලනය කිරීමට අවශ්‍ය රසායනික සමීකරණය ඉහත කොටුවේ ටයිප් කරන්න.";
                      _isSuccess = false;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.white10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    color: AppColors.primaryCyan,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 2. Balance Action Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.auto_awesome, color: Colors.black),
                label: const Text(
                  "තුලනය කරන්න (Balance)",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryCyan,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _balanceEquation,
              ),
            ),
            const SizedBox(height: 30),

            // 3. Result Display Box
            const Text(
              "තුලනය කළ සමීකරණය (Result):",
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _isSuccess
                    ? AppColors.successEmerald.withValues(
                        alpha: 0.1,
                      ) // 🔥 withValues යොදන ලදී
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _isSuccess
                      ? AppColors.successEmerald.withValues(
                          alpha: 0.4,
                        ) // 🔥 withValues යොදන ලදී
                      : Colors.white10,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  _balancedResult.isEmpty ? "---" : _balancedResult,
                  style: TextStyle(
                    color: _isSuccess
                        ? AppColors.successEmerald
                        : Colors.white38,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 4. Explanation Box
            const Text(
              "පියවර සහ පැහැදිලි කිරීම (Steps):",
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white10),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    _explanation,
                    style: TextStyle(
                      color: _balancedResult.isEmpty
                          ? Colors.white38
                          : Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
