import 'package:car_booking/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

class CarRentalApp extends StatelessWidget {
  const CarRentalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Rental App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home:const LoginView(),
    );
  }
}
