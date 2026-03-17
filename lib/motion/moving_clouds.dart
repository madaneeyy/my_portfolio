import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MovingCloud extends StatefulWidget {
  final bool reverse;
  final double top;
  final double size;

  const MovingCloud({
    super.key,
    this.reverse = false,
    required this.top,
    this.size = 200,
  });

  @override
  State<MovingCloud> createState() => _MovingCloudState();
}

class _MovingCloudState extends State<MovingCloud>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60), // slow cloud movement
    )..repeat();

    animation = Tween<double>(
      begin: widget.reverse ? 1.2 : -0.2,
      end: widget.reverse ? -0.2 : 1.2,
    ).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Positioned(
          top: widget.top,
          left: animation.value * screenWidth,
          child: child!,
        );
      },
      child: Lottie.asset(
        "assets/lotties/Rainy.json",
        width: widget.size,
        repeat: true,
      ),
    );
  }
}
