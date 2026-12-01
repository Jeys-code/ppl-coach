import 'package:flutter/material.dart';
import 'question.dart';

class ResultScreen extends StatelessWidget {
  final String title;
  final int score;
  final int total;
  final List<Question> missed;
  const ResultScreen({
    super.key,
    required this.title,
    required this.score,
    required this.total,
    required this.missed,
  });

  @override
  Widget build(BuildContext context) {
    final percent = (score / total * 100).round();
    final passed = percent >= 75;
    return Scaffold(
      appBar: AppBar(title: Text('$title - Result')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Text('$score / $total',
                style: const TextStyle(
                    fontSize: 48, fontWeight: FontWeight.bold)),
          ),
          Center(
            child: Text('$percent %',
                style: TextStyle(
                  fontSize: 22,
                  color: passed ? Colors.greenAccent : Colors.orangeAccent,
                )),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              passed
                  ? 'Great job, you are ready!'
                  : 'Keep going, aim for 75 % to be safe.',
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          if (missed.isNotEmpty) ...[
            Text('To review (${missed.length})',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            for (final q in missed)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(q.text,
                          style:
                              const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text('Answer: ${q.options[q.answer]}',
                          style: const TextStyle(color: Colors.greenAccent)),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Back to home'),
          ),
        ],
      ),
    );
  }
}
