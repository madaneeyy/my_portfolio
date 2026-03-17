import 'package:flutter/material.dart';
import 'contact_popup.dart';

class HireMeCard extends StatefulWidget {
  const HireMeCard({super.key});

  @override
  State<HireMeCard> createState() => _HireMeCardState();
}

class _HireMeCardState extends State<HireMeCard>
    with SingleTickerProviderStateMixin {
  bool hovering = false;
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true); // breathing effect
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void openContact(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .6),
      builder: (_) => const ContactPopup(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Column(
          children: [
            Text(
              "Let's build something amazing together!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Flutter apps • UI/UX • Fast delivery",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Colors.white60),
            ),
          ],
        ),
        const SizedBox(height: 13),
        MouseRegion(
          onEnter: (_) => setState(() => hovering = true),
          onExit: (_) => setState(() => hovering = false),
          child: GestureDetector(
            onTap: () => openContact(context),
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                double glow = 0.5 + controller.value * 0.5;

                return AnimatedScale(
                  scale: hovering ? 1.08 : 1,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xff2575fc,
                          ).withValues(alpha: hovering ? 0.9 : glow),
                          blurRadius: hovering ? 25 : 18,
                          spreadRadius: hovering ? 2 : 1,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.rocket_launch,
                          color: Colors.white,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Hire Me",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
