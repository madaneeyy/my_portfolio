import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:my_portfolio/screen/homescreen/phone_homepage.dart';
import 'package:url_launcher/url_launcher.dart';

class CurrentState extends ChangeNotifier {
  DeviceInfo currentDevice = Devices.ios.iPhone13;
  int knobSelected = 3;
  void changeSelectedDevice(DeviceInfo device) {
    currentDevice = device;
    notifyListeners();
  }

  bool isMainScreen = true;
  String? title;
  Widget currentScreen = const PhoneHomepage();
  void openScreen(Widget screen) {
    currentScreen = screen;
    notifyListeners();
  }

  void changeSelectedKnob(int index) {
    knobSelected = index;
    notifyListeners();
  }

  void changePhoneScreen(Widget screen, bool isMain, {String? titleL}) {
    currentScreen = screen;
    isMainScreen = isMain;
    title = titleL;
    notifyListeners();
  }

  Future<void> launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
