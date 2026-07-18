import 'package:flutter/material.dart';

class BeakerWidget extends StatelessWidget {
  final Color solutionColor;
  final bool hasPrecipitate;
  final Color precipitateColor;

  const BeakerWidget({
    super.key,
    required this.solutionColor,
    required this.hasPrecipitate,
    required this.precipitateColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 190,
        height: 250,
        decoration: const BoxDecoration(
          // බීකරයේ වීදුරු දාරය (Glass Border)
          border: Border(
            left: BorderSide(color: Colors.white70, width: 4),
            right: BorderSide(color: Colors.white70, width: 4),
            bottom: BorderSide(color: Colors.white70, width: 6),
          ),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
        ),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // 1. ප්‍රධාන රසායනික ද්‍රාවණය (Base Chemical Fluid)
            AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              width: double.infinity,
              height: 165, // බීකරයෙන් 70% ක් පමණ පිරී පවතී
              decoration: BoxDecoration(
                color: solutionColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                ),
              ),
            ),

            // 2. අවක්ෂේප ස්තරය (Precipitate Layer - පතුලට තැන්පත් වීම)
            if (hasPrecipitate)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutBack,
                width: double.infinity,
                height: 40,
                decoration: BoxDecoration(
                  color: precipitateColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: precipitateColor.withValues(alpha: 0.4),
                      blurRadius: 6,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Precipitate ↓",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),

            // 3. බීකරයේ පරිමාව මනින ඉරි (Measurement Markings & Glass Reflection)
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMarkingLine("200 ml"),
                    const Spacer(),
                    _buildMarkingLine("150 ml"),
                    const Spacer(),
                    _buildMarkingLine("100 ml"),
                    const Spacer(),
                    _buildMarkingLine("50 ml"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // පරිමා ඉරි සැකසීමේ උපකාරක ශ්‍රිතය
  Widget _buildMarkingLine(String label) {
    return Row(
      children: [
        Container(width: 15, height: 2, color: Colors.white38),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white24,
            fontSize: 9,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
