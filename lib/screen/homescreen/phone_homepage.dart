import 'package:custom_button_builder/custom_button_builder.dart';
import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/const/data.dart';
import 'package:my_portfolio/providers/current_states.dart';
import 'package:provider/provider.dart';

class PhoneHomepage extends StatelessWidget {
  const PhoneHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    CurrentState currentState = Provider.of<CurrentState>(
      context,
      listen: false,
    );

    return Container(
      padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.start,
        spacing: 15,
        children: [
          ...List.generate(
            apps.length,
            (index) => Container(
              margin: const EdgeInsets.only(
                right: 10,
                left: 10,
                top: 10,
                bottom: 20,
              ),
              child: Column(
                children: [
                  CustomButton(
                    margin: const EdgeInsets.only(bottom: 5),
                    onPressed: () {
                      if (apps[index].link != null) {
                        currentState.launchURL(apps[index].link!);
                      } else if (apps[index].screen != null) {
                        currentState.changePhoneScreen(
                          apps[index].screen!,
                          false,
                          titleL: apps[index].name,
                        );
                      }
                    },
                    height: 45,
                    width: 45,
                    backgroundColor: apps[index].color,
                    borderRadius:
                        currentState.currentDevice == Devices.ios.iPhone13
                        ? 8
                        : 100,
                    child: Center(
                      child: apps[index].icon, // ✅ fixed
                    ),
                  ),
                  SizedBox(
                    width: 60,
                    child: Center(
                      child: Text(
                        apps[index].name,
                        style: GoogleFonts.openSans(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
