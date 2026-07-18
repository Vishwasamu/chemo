import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Themes
import 'package:chemverse/core/constants/app_themes.dart';

// Providers
import 'package:chemverse/features/periodic_table/controllers/periodic_table_provider.dart';
import 'package:chemverse/features/quizzes/controllers/quiz_state_provider.dart';
import 'package:chemverse/features/solvers/controllers/solver_controller.dart';

// Views
import 'package:chemverse/features/onboarding/views/welcome_screen.dart';
import 'package:chemverse/features/dashboard/views/dashboard_screen.dart';
import 'package:chemverse/features/periodic_table/views/periodic_table_screen.dart';
import 'package:chemverse/features/virtual_lab/views/virtual_lab_screen.dart';
import 'package:chemverse/features/quizzes/views/quiz_topics_screen.dart';
import 'package:chemverse/features/quizzes/views/play_quiz_screen.dart';
import 'package:chemverse/features/solvers/views/solvers_dashboard_screen.dart';
import 'package:chemverse/features/solvers/views/equation_balancer_screen.dart';
import 'package:chemverse/features/solvers/views/molar_mass_screen.dart';
import 'package:chemverse/features/periodic_table/views/element_detail_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // SharedPreferences කියවා පළමු පිටුව තීරණය කරන සරල Future මෙවලම
  Future<bool> _checkFirstTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_first_time') ?? true;
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // 🔥 1. මුළු ඇප් එකේම තේමාව (Dark/Light) පාලනය කරන ThemeProvider එක ලියාපදිංචි කිරීම
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => PeriodicTableProvider()),
        ChangeNotifierProvider(create: (_) => QuizStateProvider()),
        ChangeNotifierProvider(create: (_) => SolverController()),
      ],
      // 🔥 2. Consumer එකක් හරහා ThemeMode එක වෙනස් වන විට MaterialApp එක Refresh කරවීම
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'ChemVerse',
            debugShowCheckedModeBanner: false,

            // 🔥 3. AppThemes පන්තියේ ඇති Light සහ Dark Themes මෙතැනට සම්බන්ධ කිරීම
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode:
                themeProvider.themeMode, // ස්වයංක්‍රීයවම වෙනස්වීම් හඳුනාගනී

            home: FutureBuilder<bool>(
              future: _checkFirstTime(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(
                    backgroundColor: Color(0xFF0F172A),
                    body: Center(
                      child: CircularProgressIndicator(
                        color: Colors.cyanAccent,
                      ),
                    ),
                  );
                }

                final bool isFirstTime = snapshot.data ?? true;
                return isFirstTime
                    ? const WelcomeScreen()
                    : const DashboardScreen();
              },
            ),

            routes: {
              '/dashboard': (context) => const DashboardScreen(),
              '/welcome': (context) => const WelcomeScreen(),
              '/periodic_table': (context) => const PeriodicTableScreen(),
              '/virtual_lab': (context) => const VirtualLabScreen(),
              '/quizzes': (context) => const QuizTopicsScreen(),
              '/quiz_play': (context) => const PlayQuizScreen(),
              '/solvers': (context) => const SolversDashboardScreen(),
              '/element_detail': (context) => const ElementDetailScreen(),
              '/equation_balancer': (context) => const EquationBalancerScreen(),
              '/molar_mass': (context) => const MolarMassScreen(),
            },
          );
        },
      ),
    );
  }
}
