import 'package:flutter/material.dart';
import '../auth/sign_in_screen.dart';
import 'screens/task_details_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    gotoNextScreen();
  }

  void gotoNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    // user login or not

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const TaskDetailsScreen(),
      ),
          (route) => false,
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              const Spacer(),
              Image.asset('assets/images/ostad.png', height: 300, width: 300),
              const Spacer(),
              const CircularProgressIndicator(),
              const SizedBox(height: 17),
              const Text('v 1.0.1'),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
