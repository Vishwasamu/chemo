import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 🔥 Provider පාවිච්චි කිරීමට එකතු කරන ලදී
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chemverse/core/constants/app_themes.dart'; // 🔥 ThemeProvider එක සඳහා

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _displayName = "Vishwa";

  @override
  void initState() {
    super.initState();
    _loadSavedName();
  }

  Future<void> _loadSavedName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? savedName = prefs.getString('user_name');
    if (savedName != null && savedName.isNotEmpty) {
      setState(() {
        _displayName = savedName;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 දැනට ඇප් එකේ පවතින තේමාවේ ස්වභාවය හඳුනා ගැනීම
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    // Dynamic පසුබිම් සහ අකුරු වර්ණ තීරණය කිරීම
    final scaffoldBg = isDark
        ? const Color(0xFF0F172A)
        : const Color(0xFFF8F9FA);
    final cardBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final primaryTextColor = isDark ? Colors.white : const Color(0xFF1A2332);
    final secondaryTextColor = isDark
        ? Colors.white60
        : const Color(0xFF475569);
    final borderColor = isDark ? Colors.white10 : const Color(0xFFE2E8F0);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Stack(
        children: [
          // Background Decorative Circles (Dark mode එකට ගැළපෙන සේ පැහැය සුසර කර ඇත)
          Positioned(
            top: -150,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(
                      0xFF00E5FF,
                    ).withValues(alpha: isDark ? 0.05 : 0.2),
                    const Color(
                      0xFF7C3AED,
                    ).withValues(alpha: isDark ? 0.02 : 0.05),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    const Color(
                      0xFF10B981,
                    ).withValues(alpha: isDark ? 0.04 : 0.15),
                    const Color(
                      0xFF00E5FF,
                    ).withValues(alpha: isDark ? 0.01 : 0.05),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Modern App Header with Dynamic Theme Switch
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: borderColor),
                        boxShadow: [
                          BoxShadow(
                            color: isDark
                                ? Colors.black26
                                : Colors.grey.withValues(alpha: 0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF00E5FF),
                                      Color(0xFF7C3AED),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.science_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "ChemVerse",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: primaryTextColor,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),

                          // 🔥 හෙඩර් එක ඇතුළතම තියෙන ලස්සන Theme Toggle Button එක
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  isDark
                                      ? Icons.light_mode_rounded
                                      : Icons.dark_mode_rounded,
                                  color: isDark
                                      ? Colors.amberAccent
                                      : const Color(0xFF1E293B),
                                  size: 22,
                                ),
                                onPressed: () {
                                  themeProvider.toggleTheme(!isDark);
                                },
                              ),
                              const SizedBox(width: 4),
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: borderColor,
                                    width: 2,
                                  ),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: isDark
                                      ? const Color(0xFF0F172A)
                                      : Colors.white,
                                  radius: 18,
                                  child: const Icon(
                                    Icons.person_rounded,
                                    color: Color(0xFF00E5FF),
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Welcome Section with Academic Style
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(
                              0xFF00E5FF,
                            ).withValues(alpha: isDark ? 0.12 : 0.08),
                            const Color(
                              0xFF7C3AED,
                            ).withValues(alpha: isDark ? 0.08 : 0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(
                            0xFF00E5FF,
                          ).withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "👋 ආයුබෝවන්, $_displayName",
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "රසායන විද්‍යාව ස්මාර්ට්ව ඉගෙන ගනිමු",
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF00E5FF,
                              ).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.school_rounded,
                                  color: Color(0xFF00E5FF),
                                  size: 16,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Science Student",
                                  style: TextStyle(
                                    color: Color(0xFF00E5FF),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Quick Stats Row
                    Row(
                      children: [
                        _buildStatCard(
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          icon: Icons.book_rounded,
                          label: "Topics",
                          value: "12",
                          color: const Color(0xFF00E5FF),
                        ),
                        const SizedBox(width: 12),
                        _buildStatCard(
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          icon: Icons.emoji_events_rounded,
                          label: "Quiz Score",
                          value: "85%",
                          color: const Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 12),
                        _buildStatCard(
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          icon: Icons.timer_rounded,
                          label: "Study Time",
                          value: "2.5h",
                          color: const Color(0xFF10B981),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Section Title
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "📚 Learning Tools",
                          style: TextStyle(
                            color: primaryTextColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.3,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: cardBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: borderColor),
                          ),
                          child: Text(
                            "4 Modules",
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white60
                                  : const Color(0xFF64748B),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Grid System with Clean Academic Cards
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                      children: [
                        _buildMenuCard(
                          context: context,
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          title: "Periodic Table",
                          subtitle: "ආවර්තිතා වගුව",
                          icon: Icons.grid_view_rounded,
                          iconColor: const Color(0xFF00E5FF),
                          bgColor: const Color(
                            0xFF00E5FF,
                          ).withValues(alpha: 0.1),
                          route: '/periodic_table',
                        ),
                        _buildMenuCard(
                          context: context,
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          title: "Virtual Lab",
                          subtitle: "රසායනාගාරය",
                          icon: Icons.science_rounded,
                          iconColor: const Color(0xFF7C3AED),
                          bgColor: const Color(
                            0xFF7C3AED,
                          ).withValues(alpha: 0.1),
                          route: '/virtual_lab',
                        ),
                        _buildMenuCard(
                          context: context,
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          title: "Calculators",
                          subtitle: "සමීකරණ විසඳන්නන්",
                          icon: Icons.calculate_rounded,
                          iconColor: const Color(0xFF10B981),
                          bgColor: const Color(
                            0xFF10B981,
                          ).withValues(alpha: 0.1),
                          route: '/solvers',
                        ),
                        _buildMenuCard(
                          context: context,
                          cardBg: cardBg,
                          textColor: primaryTextColor,
                          borderColor: borderColor,
                          title: "Quizzes",
                          subtitle: "ප්‍රශ්න විචාරාත්මක",
                          icon: Icons.emoji_events_rounded,
                          iconColor: const Color(0xFFEF4444),
                          bgColor: const Color(
                            0xFFEF4444,
                          ).withValues(alpha: 0.1),
                          route: '/quizzes',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Recent Activity Section
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: borderColor),
                        boxShadow: [
                          BoxShadow(
                            color: isDark
                                ? Colors.black12
                                : Colors.grey.withValues(alpha: 0.06),
                            blurRadius: 15,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "📊 Recent Activity",
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildActivityTile(
                            textColor: primaryTextColor,
                            icon: Icons.check_circle_rounded,
                            title: "Completed: Chemical Bonding",
                            time: "2 hours ago",
                            color: const Color(0xFF10B981),
                            isDark: isDark,
                          ),
                          Divider(height: 20, color: borderColor),
                          _buildActivityTile(
                            textColor: primaryTextColor,
                            icon: Icons.timer_rounded,
                            title: "Pending: Periodic Table Quiz",
                            time: "5 hours ago",
                            color: const Color(0xFFEF4444),
                            isDark: isDark,
                          ),
                          Divider(height: 20, color: borderColor),
                          _buildActivityTile(
                            textColor: primaryTextColor,
                            icon: Icons.star_rounded,
                            title: "Achievement: 85% Accuracy",
                            time: "Yesterday",
                            color: const Color(0xFF7C3AED),
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),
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

  Widget _buildStatCard({
    required Color cardBg,
    required Color textColor,
    required Color borderColor,
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required Color cardBg,
    required Color textColor,
    required Color borderColor,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String route,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const Spacer(),
            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_forward_rounded, color: iconColor, size: 12),
                  const SizedBox(width: 2),
                  Text(
                    "Start",
                    style: TextStyle(
                      color: iconColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTile({
    required Color textColor,
    required IconData icon,
    required String title,
    required String time,
    required Color color,
    required bool isDark,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                time,
                style: TextStyle(
                  color: isDark ? Colors.white38 : Colors.grey[500],
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        Icon(Icons.more_vert_rounded, color: Colors.grey[400], size: 16),
      ],
    );
  }
}
