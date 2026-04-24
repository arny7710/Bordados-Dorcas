import 'package:flutter/material.dart';
import 'screens/presentation_screen.dart';
import 'theme/app_colors.dart';

class BordadosDorcasApp extends StatelessWidget {
  const BordadosDorcasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bordados Dorcas',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.navy,
          primary: AppColors.navy,
          surface: AppColors.white,
        ),
        fontFamily: 'Roboto',
      ),
      home: const PresentationScreen(),
    );
  }
}