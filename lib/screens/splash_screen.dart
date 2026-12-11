import 'package:flutter/material.dart';

import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFE6ED), Color(0xFFFFF8F3), Color(0xFFF8DCE5)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 35,
                right: 30,
                child: Text(
                  '✿',
                  style: TextStyle(fontSize: 45, color: Color(0xFFDDA1B3)),
                ),
              ),

              const Positioned(
                bottom: 100,
                left: 25,
                child: Text(
                  '✧',
                  style: TextStyle(fontSize: 55, color: Color(0xFFDDA1B3)),
                ),
              ),

              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 145,
                        height: 145,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.75),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFD99BAD).withOpacity(0.25),
                              blurRadius: 30,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.menu_book_rounded,
                            size: 75,
                            color: Color(0xFFD78FA7),
                          ),
                        ),
                      ),

                      const SizedBox(height: 35),

                      const Text(
                        'My Diary',
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: Color(0xFF49343D),
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Catatan Pribadi',
                        style: TextStyle(
                          fontSize: 17,
                          color: Color(0xFF95727F),
                          letterSpacing: 1,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Every day is a new story 🌷',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFAA8996),
                          fontStyle: FontStyle.italic,
                        ),
                      ),

                      const SizedBox(height: 55),

                      Container(
                        width: 55,
                        height: 55,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.7),
                          shape: BoxShape.circle,
                        ),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Color(0xFFD78FA7),
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'Preparing your little space...',
                        style: TextStyle(
                          color: Color(0xFFAA8996),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Positioned(
                bottom: 25,
                left: 0,
                right: 0,
                child: Text(
                  'Made with love ♡',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFB895A2), fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
