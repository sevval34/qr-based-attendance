import 'package:flutter/material.dart';
import '../../home/ui/home_shell.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _studentNoController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _loading = false;

  void _login() async {
    setState(() => _loading = true);

    await Future.delayed(const Duration(seconds: 1)); // mock backend

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeShell(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _studentNoController,
          decoration: const InputDecoration(
            labelText: AppStrings.studentNumber,
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 16),

        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: AppStrings.password,
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: FilledButton(
            onPressed: _loading ? null : _login,
            child: _loading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(AppStrings.loginButton),
          ),
        ),

        const SizedBox(height: 10),

        TextButton(
          onPressed: () {},
          child: const Text(
            AppStrings.forgotPassword,
            style: TextStyle(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}