import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class Question {
  final int number;
  final String text;
  final List<String> options;
  final int answer;

  const Question({
    required this.number,
    required this.text,
    required this.options,
    required this.answer,
  });

  factory Question.fromJson(Map<String, dynamic> j) => Question(
        number: j['n'] as int,
        text: j['q'] as String,
        options: List<String>.from(j['o'] as List),
        answer: j['a'] as int,
      );
}

Future<List<Question>> loadQuestions(String chapter) async {
  final raw = await rootBundle.loadString('assets/data/$chapter.json');
  final list = jsonDecode(raw) as List;
  return list
      .map((e) => Question.fromJson(e as Map<String, dynamic>))
      .toList();
}
