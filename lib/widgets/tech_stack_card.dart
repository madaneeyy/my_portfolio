import 'package:flutter/material.dart';

class TechStackCard extends StatefulWidget {
  const TechStackCard({super.key});

  @override
  State<TechStackCard> createState() => _TechStackCardState();
}

class _TechStackCardState extends State<TechStackCard>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  final List<String> techs = [
    "Flutter",
    "Firebase",
    "UI/UX",
    "REST API",
    "Git",
    "Supabase",
  ];

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true); // pulsing effect
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        /// TITLE
        const Text(
          "Tech Stack",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 12),

        /// TECH GRID
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: techs.map((tech) {
            return _TechChip(label: tech);
          }).toList(),
        ),

        const SizedBox(height: 18),

        /// DIVIDER
        Container(
          height: 1,
          width: 100,
          color: Colors.white.withValues(alpha: 0.2),
        ),

        const SizedBox(height: 14),

        /// AVAILABILITY
        AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            double glow = 0.4 + controller.value * 0.6;

            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color.fromARGB(30, 0, 255, 150),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff00ff95).withValues(alpha: glow),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 10, color: Color(0xff00ff95)),
                  SizedBox(width: 6),
                  Text(
                    "Available for Work",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// 🔥 TECH CHIP (modern badge)

class _TechChip extends StatefulWidget {
  final String label;

  const _TechChip({required this.label});

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: hovering
              ? const Color.fromARGB(40, 255, 255, 255)
              : const Color.fromARGB(20, 255, 255, 255),
          border: Border.all(
            color: hovering
                ? const Color(0xff2575fc)
                : Colors.white.withValues(alpha: 0.2),
          ),
        ),
        child: Text(
          widget.label,
          style: const TextStyle(color: Colors.white, fontSize: 11),
        ),
      ),
    );
  }
}
