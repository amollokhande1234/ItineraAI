import 'package:flutter/material.dart';
import 'package:itineraai/presentation/screens/log_in_screen.dart';
import 'package:itineraai/presentation/widgets/customButton.dart';
import 'package:itineraai/presentation/widgets/customTextFeild.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  // final _emailController = TextEditingController();

  // final _passwordController = TextEditingController();

  // final _confirmController = TextEditingController();

  // bool _obscurePassword = true;

  // bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/logos/aroplane.png'),
                    SizedBox(width: 8),
                    Text(
                      'Itinera AI',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'Create your Account',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Lets get started',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const SizedBox(height: 32),
                Container(
                  width: 329,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Image.asset(
                        'assets/logos/google.png', // Add Google logo in assets
                        height: 24,
                      ),
                      const SizedBox(width: 16),
                      const Text(
                        'Sign up with Google',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey.shade400,
                        thickness: 1,
                        endIndent: 8,
                      ),
                    ),
                    const Text(
                      'or Sign up with Email',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    Expanded(
                      child: Divider(
                        color: Colors.grey.shade400,
                        thickness: 1,
                        indent: 8,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                customTextFeild(
                  'Email address',
                  'john@gmail',
                  Icons.mail_outline,
                ),
                const SizedBox(height: 16),
                customTextFeild(
                  'Password',
                  'john@gmail',
                  Icons.mail_outline,
                  trailingIcon: Icons.visibility_outlined,
                ),

                const SizedBox(height: 16),
                customTextFeild(
                  'Confirm Password',
                  'john@gmail',
                  Icons.mail_outline,
                  trailingIcon: Icons.visibility_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: customButton(
              btnName: "Sign Up",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LogInScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
