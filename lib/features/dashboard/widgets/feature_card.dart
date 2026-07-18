import 'package:flutter/material.dart';

class FeatureCard extends StatelessWidget {
  final String title; // කාඩ්පතේ ඉංග්‍රීසි නම (e.g., "Virtual Lab")
  final String subtitle; // කාඩ්පතේ සිංහල කෙටි විස්තරය (e.g., "රසායනාගාරය")
  final IconData icon; // කාඩ්පතට අදාළ අයිකනය (e.g., Icons.science)
  final Color iconColor; // අයිකනය සහ එහි පසුබිම වර්ණ ගැන්වීමට ගන්නා පාට
  final VoidCallback
  onTap; // කාඩ්පත ක්ලික් කළ විට සිදුවිය යුතු ක්‍රියාව (Navigation)

  const FeatureCard({
    super.key, // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  }); // 🔥 super(key: key) ඉවත් කරන ලදී

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B), // Modern Dark Slate Gray background
          borderRadius: BorderRadius.circular(
            24,
          ), // වටකුරු දාර (Apple Style Layout)
          border: Border.all(
            color: Colors.white.withValues(
              alpha: 0.08,
            ), // 🔥 withValues යොදන ලදී
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: 0.25,
              ), // 🔥 withValues යොදන ලදී
              blurRadius: 12,
              offset: const Offset(
                0,
                6,
              ), // පාවෙන ස්වභාවයක් (Floating Effect) ලබාදීමට
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Highlighted Icon Container
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withValues(
                    alpha: 0.12,
                  ), // 🔥 withValues යොදන ලදී
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor, size: 32),
              ),
              const Spacer(),
              // English Title
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              // Sinhala Subtitle
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(
                    alpha: 0.5,
                  ), // 🔥 withValues යොදන ලදී
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow:
                    TextOverflow.ellipsis, // දිග වැඩි වුවහොත් කපා හැරීමට (...)
              ),
            ],
          ),
        ),
      ),
    );
  }
}
