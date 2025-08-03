import 'package:flutter/material.dart';

class CustomSlideFadeTransition extends StatelessWidget {
  final Animation<Offset> position;
  final double opacity;
  final Widget child;

  const CustomSlideFadeTransition({
    super.key,
    required this.position,
    required this.opacity,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: position,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 800),
        opacity: opacity,
        child: child,
      ),
    );
  }
}
