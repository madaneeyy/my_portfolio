import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_portfolio/models/app_model.dart';
import 'package:my_portfolio/models/color_model.dart';
import 'package:my_portfolio/models/device_model.dart';
import 'package:my_portfolio/screen/tabs/about.dart';

List<DeviceModel> devices = [
  DeviceModel(device: Devices.android.onePlus8Pro, icon: Icons.phone_android),
  DeviceModel(device: Devices.ios.iPhone13, icon: Icons.apple),
  DeviceModel(device: Devices.ios.iPad, icon: Icons.tablet_mac),
];
List<ColorModel> colorPalettes = [
  ColorModel(
    name: "Ocean",
    svgPath: 'assets/images/Cloudy_.svg',
    gradient: const LinearGradient(
      colors: [
        Color.fromARGB(255, 153, 0, 255),
        Color.fromARGB(255, 0, 176, 220),
      ],
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ),
    color: const Color.fromARGB(255, 0, 94, 255),
  ),
  ColorModel(
    name: "Sunset",
    svgPath: 'assets/images/CloudyRed.svg',
    gradient: LinearGradient(
      colors: [Colors.yellowAccent, Colors.deepOrange.shade700],
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ),
    color: const Color.fromARGB(255, 255, 179, 0),
  ),
  ColorModel(
    name: "Midnight",
    svgPath: 'assets/images/Cloudy_.svg',
    gradient: const LinearGradient(
      colors: [Color(0xff141e30), Color(0xff243b55)],
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ),
    color: const Color.fromARGB(255, 7, 14, 32),
  ),
  ColorModel(
    name: "Dusk",
    svgPath: 'assets/images/cloudyg.svg',
    gradient: const LinearGradient(
      colors: [
        Color.fromARGB(255, 6, 176, 65),
        Color.fromARGB(255, 136, 242, 152),
      ],
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ),
    color: const Color.fromARGB(255, 17, 255, 0),
  ),
];
List<AppModel> apps = [
  AppModel(
    name: "About",
    color: Colors.white,
    icon: const FaIcon(
      FontAwesomeIcons.person,
      size: 40,
      color: Colors.blueGrey,
    ),
    screen: const AboutTab(),
  ),
  AppModel(
    name: "Youtube",
    color: Colors.white,
    icon: const FaIcon(FontAwesomeIcons.youtube, size: 40, color: Colors.red),
    link: youtubeLink,
  ),
  AppModel(
    name: "Facebook",
    color: Colors.white,
    icon: const FaIcon(FontAwesomeIcons.facebook, size: 40, color: Colors.blue),
    link: facebookLink,
  ),
  AppModel(
    name: "Instagram",
    color: Colors.white,
    icon: const FaIcon(
      FontAwesomeIcons.instagram,
      size: 40,
      color: Colors.purple,
    ),
    link: instagramLink,
  ),
  AppModel(
    name: "Github",
    color: Colors.white,
    icon: const FaIcon(FontAwesomeIcons.github, size: 40, color: Colors.black),
    link: gitHubLink,
  ),
  AppModel(
    name: "Linked In",
    color: Colors.white,
    icon: const FaIcon(FontAwesomeIcons.linkedin, size: 40, color: Colors.blue),
    link: linkedInLink,
  ),
];

const String gitHubLink = "https://github.com/madaneeyy";
const String linkedInLink =
    "https://www.linkedin.com/in/madan-pandey-25789b31a/";
const String instagramLink = "https://www.instagram.com/madaneeyy/";
const String facebookLink = "https://www.facebook.com/madaneeyy/";
const String youtubeLink = "https://www.youtube.com/@madanpandey3918";
const String introductionText =
    "I am Madan Pandey, a Flutter developer with a passion for creating beautiful and functional mobile applications. With experience in building apps for both Android and iOS platforms, I specialize in crafting seamless user experiences and writing clean, maintainable code. Let's work together to bring your app ideas to life!";
