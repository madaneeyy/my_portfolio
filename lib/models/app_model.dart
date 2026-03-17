import 'package:flutter/material.dart';

class AppModel {
  String name;
  String? assetPath;
  final Widget icon;
  Color color;
  Widget? screen;
  String? link;
  AppModel({
    required this.name,
    required this.color,
    this.assetPath,
    required this.icon,
    this.screen,
    this.link,
  }) : assert(assetPath == null);
}
