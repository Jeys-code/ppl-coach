import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'quiz_screen.dart';

class Chapter {
  final String title;
  final String id;
  final IconData icon;
  final bool available;
  const Chapter(this.title, this.id, this.icon, {this.available = false});

  String get background => 'assets/chapitres/$id.jpg';
}

const chapters = [
  Chapter('Navigation', 'navigation', Icons.explore, available: true),
  Chapter('Operational Procedures', 'operational_procedures', Icons.checklist, available: true),
  Chapter('Air Law', 'air_law', Icons.gavel, available: true),
  Chapter('Human Performance', 'human_performance', Icons.psychology, available: true),
  Chapter('Aircraft General Knowledge', 'aircraft_general_knowledge',
      Icons.flight, available: true),
  Chapter('Meteorology', 'meteorology', Icons.cloud, available: true),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _start(BuildContext context, Chapter c, int count) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            QuizScreen(title: c.title, chapterId: c.id, count: count),
      ),
    );
  }

  void _chooseMode(BuildContext context, Chapter c) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                c.title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bolt),
              title: const Text('Quick quiz'),
              subtitle: const Text('20 random questions'),
              onTap: () {
                Navigator.of(sheetContext).pop();
                _start(context, c, 20);
              },
            ),
            ListTile(
              leading: const Icon(Icons.all_inclusive),
              title: const Text('Full chapter'),
              subtitle: const Text('All questions, random order'),
              onTap: () {
                Navigator.of(sheetContext).pop();
                _start(context, c, 9999);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PPL Coach'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AboutScreen()),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: chapters.length,
        itemBuilder: (context, i) {
          final c = chapters[i];
          return _ChapterCard(
            chapter: c,
            onTap: c.available ? () => _chooseMode(context, c) : null,
          );
        },
      ),
    );
  }
}

class _ChapterCard extends StatelessWidget {
  final Chapter chapter;
  final VoidCallback? onTap;
  const _ChapterCard({required this.chapter, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = chapter;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 120,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: c.available
                        ? [const Color(0xFF0E7490), const Color(0xFF1E3A8A)]
                        : [const Color(0xFF334155), const Color(0xFF1E293B)],
                  ),
                ),
              ),
              Image.asset(
                c.background,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    const SizedBox.shrink(),
              ),
              Container(color: Colors.black45),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(c.icon, size: 36, color: Colors.white),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            c.available ? 'Tap to start' : 'Coming soon',
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    if (!c.available)
                      const Icon(Icons.lock, color: Colors.white54),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}