import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(child: Image.asset('assets/logo.png', width: 220)),
          const SizedBox(height: 16),
          const Text(
            'A coaching quiz to revise for your PPL, chapter by chapter. '
            'Answer a question and get instant feedback: green for the '
            'right answer, red for the wrong one.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Questions based on the ECQB-PPL(A) question bank '
            '(Aircademy / LPLUS), for personal revision.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
          const SizedBox(height: 32),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/jeys_code.jpg', width: 120),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Created by Jeys Code',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
