import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class FloatingIntro extends StatefulWidget {
  const FloatingIntro({super.key});

  @override
  State<FloatingIntro> createState() => _FloatingIntroState();
}

class _FloatingIntroState extends State<FloatingIntro>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> floatingAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5), // slower animation
    )..repeat(reverse: true);

    floatingAnimation = Tween<double>(
      begin: -6,
      end: 6,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: floatingAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, floatingAnimation.value),
          child: child,
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Hi 👋",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "I'm Madan",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 22,
            child: AnimatedTextKit(
              repeatForever: true,
              animatedTexts: [
                FadeAnimatedText(
                  'Flutter Developer',
                  textStyle: GoogleFonts.openSans(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                  duration: const Duration(seconds: 2),
                ),
                FadeAnimatedText(
                  'Mobile App Developer',
                  textStyle: GoogleFonts.openSans(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                  duration: const Duration(seconds: 2),
                ),
                FadeAnimatedText(
                  'UI Enthusiast',
                  textStyle: GoogleFonts.openSans(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                  duration: const Duration(seconds: 2),
                ),
                FadeAnimatedText(
                  'Video Editor',
                  textStyle: GoogleFonts.openSans(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                  duration: const Duration(seconds: 2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
