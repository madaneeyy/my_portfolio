import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/providers/current_states.dart';
import 'package:my_portfolio/screen/homescreen/phone_homepage.dart';
import 'package:provider/provider.dart';

class PhoneScreenWrraper extends StatelessWidget {
  final Widget childG;
  const PhoneScreenWrraper({super.key, required this.childG});

  @override
  Widget build(BuildContext context) {
    CurrentState instance = Provider.of<CurrentState>(context, listen: false);
    return Column(
      children: [
        Consumer<CurrentState>(
          builder: (context, _, __) {
            if (instance.isMainScreen == false) {
              return Container(
                color: Colors.white,
                padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      instance.title ?? "",
                      style: GoogleFonts.inter(fontSize: 18),
                    ),
                    IconButton(
                      onPressed: () {
                        instance.changePhoneScreen(const PhoneHomepage(), true);
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              );
            } else {
              return Container();
            }
          },
        ),
        Expanded(child: childG),
      ],
    );
  }
}
