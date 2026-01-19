import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/constants/strings.dart';
import 'package:oee_dashboard/screens/home_screen.dart';
import 'package:oee_dashboard/screens/welcome_screen.dart';
import 'package:oee_dashboard/services/oee_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.accentGreen,
        useMaterial3: true,
        fontFamily: 'Inter', // Assuming Inter or system font
      ),
      initialBinding: InitialBinding(),
      home: const WelcomeScreen(),
    );
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OEEService());
  }
}
