import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'models/assessment_data.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/health_library_screen.dart';
import 'screens/assessment/demographic_screen.dart';
import 'screens/assessment/lifestyle_factors_screen.dart';
import 'screens/assessment/lifestyle_factors_2_screen.dart';
import 'screens/assessment/family_history_screen.dart';
import 'screens/assessment/medical_history_screen.dart';
import 'screens/assessment/awareness_screen.dart';
import 'screens/assessment/environmental_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const RenalCheckApp());
}

class RenalCheckApp extends StatefulWidget {
  const RenalCheckApp({super.key});

  @override
  State<RenalCheckApp> createState() => _RenalCheckAppState();
}

class _RenalCheckAppState extends State<RenalCheckApp> {
  final AssessmentData _assessmentData = AssessmentData();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RenalCheck PH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget page;
        switch (settings.name) {
          case '/':
            page = const WelcomeScreen();
            break;
          case '/home':
            page = HomeScreen(assessmentData: _assessmentData);
            break;
          case '/assessment/demographic':
            page = DemographicScreen(assessmentData: _assessmentData);
            break;
          case '/assessment/lifestyle1':
            page = LifestyleFactorsScreen(assessmentData: _assessmentData);
            break;
          case '/assessment/lifestyle2':
            page = LifestyleFactors2Screen(assessmentData: _assessmentData);
            break;
          case '/assessment/family':
            page = FamilyHistoryScreen(assessmentData: _assessmentData);
            break;
          case '/assessment/medical':
            page = MedicalHistoryScreen(assessmentData: _assessmentData);
            break;
          case '/assessment/awareness':
            page = AwarenessScreen(assessmentData: _assessmentData);
            break;
          case '/assessment/environmental':
            page = EnvironmentalScreen(assessmentData: _assessmentData);
            break;
          case '/health-library':
            page = const HealthLibraryScreen();
            break;
          default:
            page = const WelcomeScreen();
        }
        return MaterialPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}
