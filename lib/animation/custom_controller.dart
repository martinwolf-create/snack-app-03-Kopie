import 'package:flutter/material.dart';

class CustomTransitionController {
  final AnimationController controller;
  late final Animation<Offset> splashSlide;
  late final Animation<Offset> homeSlide;

  CustomTransitionController({required TickerProvider vsync})
      : controller = AnimationController(
          vsync: vsync,
          duration: const Duration(milliseconds: 800),
        ) {
    splashSlide = Tween<Offset>(
      begin: const Offset(0.0, -1.0),
      end: const Offset(0.0, 1.0),
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    homeSlide = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  void forward() => controller.forward();
  void dispose() => controller.dispose();
}
