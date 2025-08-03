import 'dart:ui';
import 'package:flutter/material.dart';

class CutCardBlurBox extends StatelessWidget {
  final double width;
  final double height;
  final double top;
  final double left;
  final double borderRadius;
  final double blurSigmaX;
  final double blurSigmaY;
  final Color backgroundColor;

  const CutCardBlurBox({
    super.key,
    required this.width,
    required this.height,
    this.top = 0,
    this.left = 0,
    this.borderRadius = 20,
    this.blurSigmaX = 20,
    this.blurSigmaY = 20,
    this.backgroundColor = const Color.fromARGB(40, 255, 255, 255),
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurSigmaX,
            sigmaY: blurSigmaY,
          ),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
      ),
    );
  }
}
