import 'package:flutter/material.dart';
import 'main_wrapper.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          // Fixed the name from MainStateAxisAlignment to MainAxisAlignment
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
                "Welcome to Recipe Finder!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MainWrapper())
              ),
              child: const Text("Get Started"),
            ),
          ],
        ),
      ),
    );
  }
}