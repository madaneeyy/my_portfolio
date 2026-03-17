import 'package:flutter/material.dart';

class ColorModel {
  final String name;
  final String svgPath;
  final Gradient gradient;
  final Color color;

  ColorModel({
    required this.svgPath,
    required this.gradient,
    required this.color,
    required this.name,
  });
}
