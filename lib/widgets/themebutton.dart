import 'package:flutter/material.dart';
import 'package:my_portfolio/const/data.dart';

class ThemeButton extends StatefulWidget {
  final int index;
  final bool selected;
  final VoidCallback onTap;

  const ThemeButton({
    super.key,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  @override
  State<ThemeButton> createState() => _ThemeButtonState();
}

class _ThemeButtonState extends State<ThemeButton> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    final palette = colorPalettes[widget.index];

    return MouseRegion(
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: SizedBox(
          height: 60,
          width: 60, // fixed space so Wrap layout doesn't move

          child: Stack(
            alignment: Alignment.center,
            children: [
              /// Gradient preview
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: hovering ? 1 : 0,
                child: Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    gradient: palette.gradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: palette.color.withOpacity(.5),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),
              ),

              /// Theme circle
              AnimatedScale(
                duration: const Duration(milliseconds: 200),
                scale: hovering ? 1.15 : 1,
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.color,
                    border: widget.selected
                        ? Border.all(color: Colors.white, width: 3)
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
