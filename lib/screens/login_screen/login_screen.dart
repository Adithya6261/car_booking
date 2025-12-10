import 'package:flutter/material.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/app_button.dart';
import '../../widgets/gap.dart';
import '../cars_list/cars_list_screen.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  void login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const CarListView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: buildLogin(context, maxWidth: double.infinity),
      tablet: buildLogin(context, maxWidth: 420),
      desktop: buildLogin(context, maxWidth: 420),
    );
  }

  Widget buildLogin(BuildContext context, {required double maxWidth}) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: maxWidth,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App Icon
                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.directions_car, color: Colors.white, size: 40),
                ),
                const Gap(20),

                // Title
                Text("RideRent", style: Theme.of(context).textTheme.headlineLarge),
                const Gap(8),
                const Text(
                  "Premium car rental experience",
                  style: TextStyle(color: Color(0xFF6B6B6B)),
                ),
                const Gap(30),

                // Input Fields
                AppTextField(
                  controller: emailCtrl,
                  label: "Email",
                  hint: "Enter your email",
                  icon: Icons.email_outlined,
                ),
                const Gap(16),

                AppTextField(
                  controller: passwordCtrl,
                  label: "Password",
                  hint: "Enter your password",
                  icon: Icons.lock_outline,
                  obscure: true,
                ),
                const Gap(24),

                // Login Button
                AppButton(
                  label: "Sign In",
                  onPressed: login,
                ),
                const Gap(14),

                // Create Account Button
                AppButton(
                  label: "Create Account",
                  isPrimary: false,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
