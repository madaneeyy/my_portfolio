import 'package:flutter/material.dart';
import 'package:my_portfolio/widgets/hiremecard.dart';

class AnimatedHireMeContainer extends StatefulWidget {
  const AnimatedHireMeContainer({super.key});

  @override
  State<AnimatedHireMeContainer> createState() =>
      _AnimatedHireMeContainerState();
}

class _AnimatedHireMeContainerState extends State<AnimatedHireMeContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        // subtle vertical floating
        double offset = (controller.value - 0.5) * 10;

        return Transform.translate(
          offset: Offset(0, offset),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),

              // ambient glow behind container
              boxShadow: [
                BoxShadow(
                  color: const Color(
                    0xff2575fc,
                  ).withValues(alpha: 0.15 + controller.value * 0.15),
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const HireMeCard(),
          ),
        );
      },
    );
  }
}
