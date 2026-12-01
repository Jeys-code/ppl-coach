import 'package:flutter/material.dart';
import 'question.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String title;
  final String chapterId;
  final int count;
  const QuizScreen({
    super.key,
    required this.title,
    required this.chapterId,
    this.count = 20,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question>? _questions;
  final List<Question> _missed = [];
  int _index = 0;
  int _score = 0;
  int? _selected;

  bool get _answered => _selected != null;

  @override
  void initState() {
    super.initState();
    loadQuestions(widget.chapterId).then((all) {
      all.shuffle();
      setState(() => _questions = all.take(widget.count).toList());
    });
  }

  void _pick(int i) {
    if (_answered) return;
    final q = _questions![_index];
    setState(() {
      _selected = i;
      if (i == q.answer) {
        _score++;
      } else {
        _missed.add(q);
      }
    });
  }

  void _next() {
    if (_index + 1 < _questions!.length) {
      setState(() {
        _index++;
        _selected = null;
      });
    } else {
      _finish();
    }
  }

 void _finish() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          title: widget.title,
          score: _score,
          total: _questions!.length,
          missed: _missed,
        ),
      ),
    );
  }

  Color? _color(int i, Question q) {
    if (!_answered) return null;
    if (i == q.answer) return const Color(0xFF166534);
    if (i == _selected) return const Color(0xFF991B1B);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final qs = _questions;
    if (qs == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final q = qs[_index];
    final correct = _selected == q.answer;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: Text('${_index + 1} / ${qs.length}')),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(value: _index / qs.length),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    q.text,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  for (int i = 0; i < q.options.length; i++)
                    Card(
                      color: _color(i, q),
                      child: ListTile(
                        onTap: () => _pick(i),
                        leading: CircleAvatar(
                          radius: 14,
                          child: Text('ABCD'[i],
                              style: const TextStyle(fontSize: 13)),
                        ),
                        title: Text(q.options[i]),
                      ),
                    ),
                  if (_answered)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        correct
                            ? 'Correct!'
                            : 'Wrong. The right answer is in green.',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: correct
                              ? Colors.greenAccent
                              : Colors.redAccent,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (_answered)
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _next,
                    child: Text(
                        _index + 1 < qs.length ? 'Next' : 'See result'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}