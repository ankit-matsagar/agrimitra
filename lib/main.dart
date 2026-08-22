import 'package:flutter/material.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'presentation/onboarding/onboarding_screen.dart';
import 'presentation/splash/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const AgriMitraApp());
}

class AgriMitraApp extends StatelessWidget {
  const AgriMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgriMitra',

      // Remove the debug banner from the application.
      debugShowCheckedModeBanner: false,

      // Common AgriMitra theme.
      theme: AppTheme.lightTheme,

      // Start the application from Splash Screen.
      initialRoute: AppRoutes.splash,

      // Centralized application routes.
      routes: {
        // Member 1 — Splash
        AppRoutes.splash: (_) => const SplashScreen(),

        // Member 1 — Onboarding
        AppRoutes.onboarding: (_) => const OnboardingScreen(),

        // Temporary integration placeholder.
        // Member 2 will replace this with the actual Login screen.
        AppRoutes.login: (_) => const Scaffold(
              body: Center(
                child: Text(
                  'Login Screen — Member 2',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
      },
    );
  }
}