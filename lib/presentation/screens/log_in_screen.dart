import 'package:flutter/material.dart';
import 'package:itineraai/presentation/screens/home_screen.dart';
import 'package:itineraai/presentation/widgets/customButton.dart';
import 'package:itineraai/presentation/widgets/customTextFeild.dart';

class LogInScreen extends StatelessWidget {
  const LogInScreen({super.key});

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
                  'Hi, Welcome Back',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Login to your account',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const SizedBox(height: 42),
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
                const SizedBox(height: 26),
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
                      'or Sign in with Email',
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
                Row(
                  children: [
                    Icon(Icons.check_box_sharp, color: Colors.green),
                    SizedBox(width: 5),
                    Text(
                      'Remember me',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'Forgot your password?',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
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
              btnName: "Login",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
