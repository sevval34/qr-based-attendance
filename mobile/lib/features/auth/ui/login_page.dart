import 'package:flutter/material.dart';
import '../widgets/login_form.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [

              const Icon(
                Icons.qr_code_scanner,
                size: 80,
                color: AppColors.primary,
              ),

              const SizedBox(height: 20),

              Text(
                AppStrings.loginTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              const LoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}