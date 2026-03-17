import 'package:flutter/material.dart';
import 'package:my_portfolio/const/data.dart';
import 'package:my_portfolio/providers/current_states.dart';
import 'package:my_portfolio/widgets/themebutton.dart';
import 'package:provider/provider.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final currentState = Provider.of<CurrentState>(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        /// Title
        const Text(
          "Themes",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 15),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(colorPalettes.length, (index) {
            bool selected = currentState.knobSelected == index;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ThemeButton(
                  index: index,
                  selected: selected,
                  onTap: () {
                    currentState.changeSelectedKnob(index);
                  },
                ),
                const SizedBox(height: 4),
                Text(
                  colorPalettes[index].name,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            );
          }),
        ),

        /// Theme Buttons
      ],
    );
  }
}
