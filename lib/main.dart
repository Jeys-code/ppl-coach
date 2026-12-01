import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() => runApp(const PplCoachApp());

class PplCoachApp extends StatelessWidget {
  const PplCoachApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PPL Coach',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 11, 90, 143),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glow;

  @override
  void initState() {
    super.initState();
    _glow = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    Timer(const Duration(milliseconds: 3000), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: AnimatedBuilder(
                  animation: _glow,
                  builder: (context, child) => Stack(
                    alignment: Alignment.center,
                    children: [
                      Opacity(
                        opacity: 0.25 + 0.6 * _glow.value,
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
                          child: Image.asset('assets/logo.png'),
                        ),
                      ),
                      child!,
                    ],
                  ),
                  child: Image.asset('assets/logo.png'),
                ),
              ),
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text(
                'Created Jeys Code',
                style: TextStyle(color: Color.fromARGB(137, 255, 255, 255)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
