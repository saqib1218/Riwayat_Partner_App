import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riwayat_app/pages/dasboard_page.dart';
import 'package:riwayat_app/pages/landing_page.dart';
import 'package:riwayat_app/pages/login_page.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_flow.dart';
import 'package:riwayat_app/pages/signup_flow/signup_flow.dart';
import 'package:riwayat_app/theme/light_mode.dart';
import 'package:riwayat_app/utils/media_helper.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      home: LandingPage(),
      routes: {
        '/login': (context) => LoginPage(),
        '/signup': (context) => const SignupFlow(),
        '/dashboard': (context) => const DasboardPage(),
        '/onboarding': (context) => const OnboardingFlow(),
      },
    );
  }
}
