import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF800000),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20), // Keeps spacing consistent
            ElevatedButton(
              onPressed: () {
                // Navigate to LoginScreen for Administration
                Navigator.pushNamed(context, '/login');
              },
              child: const Text("Administration"),
            ),
            ElevatedButton(
              onPressed: () {
                // Navigate to LoginScreen for Students
                Navigator.pushNamed(context, '/login');
              },
              child: const Text("Students"),
            ),
            ElevatedButton(
              onPressed: () {
                // Navigate to LoginScreen for Program Chair
                Navigator.pushNamed(context, '/login');
              },
              child: const Text("Program Chair"),
            ),
          ],
        ),
      ),
    );
  }
}
