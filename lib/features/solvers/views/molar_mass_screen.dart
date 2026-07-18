import 'package:flutter/material.dart';
import 'package:chemverse/core/constants/app_colors.dart';

class MolarMassScreen extends StatefulWidget {
  const MolarMassScreen({
    super.key,
  }); // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී

  @override
  State<MolarMassScreen> createState() => _MolarMassScreenState();
}

class _MolarMassScreenState extends State<MolarMassScreen> {
  final TextEditingController _formulaController = TextEditingController();
  String _resultMass = "";
  String _breakdown =
      "ගණනය කිරීමට අවශ්‍ය රසායනික සූත්‍රය ඉහත කොටුවේ ටයිප් කරන්න.";
  bool _isSuccess = false;

  // සරල මවුලික ස්කන්ධ ගණනය කිරීමේ Simulation ශ්‍රිතය
  void _calculateMolarMass() {
    String input = _formulaController.text.trim().replaceAll(" ", "");

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("කරුණාකර රසායනික සූත්‍රයක් ඇතුළත් කරන්න!"),
        ),
      );
      return;
    }

    setState(() {
      // 1. H2O
      if (input == "H2O" || input == "H₂O") {
        _resultMass = "18.015 g/mol";
        _breakdown =
            "H (Hydrogen): 1.008 × 2 = 2.016 g/mol\nO (Oxygen): 15.999 × 1 = 15.999 g/mol\n\nඑකතුව = 2.016 + 15.999 = 18.015 g/mol";
        _isSuccess = true;
      }
      // 2. CO2
      else if (input == "CO2" || input == "CO₂") {
        _resultMass = "44.009 g/mol";
        _breakdown =
            "C (Carbon): 12.011 × 1 = 12.011 g/mol\nO (Oxygen): 15.999 × 2 = 31.998 g/mol\n\nඑකතුව = 12.011 + 31.998 = 44.009 g/mol";
        _isSuccess = true;
      }
      // 3. NaCl
      else if (input == "NaCl") {
        _resultMass = "58.440 g/mol";
        _breakdown =
            "Na (Sodium): 22.990 × 1 = 22.990 g/mol\nCl (Chlorine): 35.450 × 1 = 35.450 g/mol\n\nඑකතුව = 22.990 + 35.450 = 58.440 g/mol";
        _isSuccess = true;
      }
      // 4. NaOH
      else if (input == "NaOH") {
        _resultMass = "39.997 g/mol";
        _breakdown =
            "Na (Sodium): 22.990 × 1 = 22.990 g/mol\nO (Oxygen): 15.999 × 1 = 15.999 g/mol\nH (Hydrogen): 1.008 × 1 = 1.008 g/mol\n\nඑකතුව = 22.990 + 15.999 + 1.008 = 39.997 g/mol";
        _isSuccess = true;
      }
      // 5. වෙනත් සංකීර්ණ හෝ වැරදි සූත්‍ර සඳහා
      else {
        _resultMass = "සොයාගත නොහැකි විය!";
        _breakdown =
            "ඇතුළත් කළ සූත්‍රය විශ්ලේෂණය කිරීමට අපොහොසත් විය. කරුණාකර නිවැරදි කැපිටල්/සිම්පල් අකුරු භාවිත කර ඇත්දැයි බලන්න (e.g., H2O, CO2, NaCl).";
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
          "Molar Mass Calculator",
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
              "මවුලික ස්කන්ධය ගණනය කරන්න ⚖️",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "ඕනෑම රසායනික සූත්‍රයක් ඇතුළත් කර එහි අණුක හෝ මවුලික ස්කන්ධය ලබාගන්න. (e.g., H2O, CO2)",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // 1. Input Field
            TextField(
              controller: _formulaController,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: "e.g., H2O",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: AppColors.cardBackground,
                prefixIcon: const Icon(
                  Icons.scale_outlined,
                  color: AppColors.primaryCyan,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear_rounded, color: Colors.white38),
                  onPressed: () {
                    _formulaController.clear();
                    setState(() {
                      _resultMass = "";
                      _breakdown =
                          "ගණනය කිරීමට අවශ්‍ය රසායනික සූත්‍රය ඉහත කොටුවේ ටයිප් කරන්න.";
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

            // 2. Calculate Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.calculate, color: Colors.black),
                label: const Text(
                  "ගණනය කරන්න (Calculate)",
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
                onPressed: _calculateMolarMass,
              ),
            ),
            const SizedBox(height: 30),

            // 3. Output Result Display
            const Text(
              "මවුලික ස්කන්ධය (Molar Mass):",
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
                    ? AppColors.primaryCyan.withValues(
                        alpha: 0.1,
                      ) // 🔥 withValues යොදන ලදී
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _isSuccess
                      ? AppColors.primaryCyan.withValues(
                          alpha: 0.4,
                        ) // 🔥 withValues යොදන ලදී
                      : Colors.white10,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  _resultMass.isEmpty ? "---" : _resultMass,
                  style: TextStyle(
                    color: _isSuccess ? AppColors.primaryCyan : Colors.white38,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 4. Breakdown Display Box
            const Text(
              "පරමාණුක ස්කන්ධ වෙන් කිරීම (Mass Breakdown):",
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
                    _breakdown,
                    style: TextStyle(
                      color: _resultMass.isEmpty
                          ? Colors.white38
                          : Colors.white,
                      fontSize: 14,
                      height: 1.5,
                      fontFamily: 'monospace',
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
