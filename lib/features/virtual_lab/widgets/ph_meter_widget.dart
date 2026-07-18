import 'package:flutter/material.dart';
import 'package:chemverse/core/constants/app_colors.dart';

class PHMeterWidget extends StatelessWidget {
  final double phValue;

  const PHMeterWidget({super.key, required this.phValue});

  // pH අගය අනුව ඩිජිටල් මීටරයේ වර්ණය තීරණය කරන උපකාරක ශ්‍රිතය
  Color _getPHColor(double ph) {
    if (ph < 3.0) return const Color(0xFFEF4444); // ප්‍රබල අම්ල (රතු)
    if (ph < 7.0) return const Color(0xFFF97316); // දුබල අම්ල (තැඹිලි)
    if (ph == 7.0) return const Color(0xFF06B6D4); // උදාසීන (Cyan Accent)
    if (ph <= 10.0) return const Color(0xFF10B981); // දුබල භෂ්ම (කොළ)
    return const Color(0xFF3B82F6); // ප්‍රබල භෂ්ම (තද නිල්)
  }

  // pH අගය අනුව ද්‍රාවණයේ ස්වභාවය පවසන ලේබලය
  String _getPHStatusText(double ph) {
    if (ph < 3.0) return "ප්‍රබල ආම්ලික (Strong Acidic)";
    if (ph < 7.0) return "දුබල ආම්ලික (Weak Acidic)";
    if (ph == 7.0) return "උදාසීන (Neutral)";
    if (ph <= 10.0) return "දුබල භාෂ්මික (Weak Alkaline)";
    return "ප්‍රබල භාෂ්මික (Strong Alkaline)";
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getPHColor(phValue);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Digital pH Meter",
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _getPHStatusText(phValue),
                style: TextStyle(
                  color: statusColor.withValues(alpha: 0.9),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // ඩිජිටල් LED ඩිස්ප්ලේ එක
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A), // Dark segments background
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white),
            ),
            child: Text(
              phValue.toStringAsFixed(1),
              style: TextStyle(
                color: statusColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontFamily: 'Courier', // ඩිජිටල් පෙනුම ලබාදීමට
                shadows: [
                  Shadow(
                    color: statusColor.withValues(alpha: 0.6),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
