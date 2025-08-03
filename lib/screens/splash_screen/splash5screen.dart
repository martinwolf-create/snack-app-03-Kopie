import 'package:flutter/material.dart';
import '../../animation/custom_controller.dart';
import '../homescreen/homescreen.dart';
import '../startscreen/startscreen.dart';

class Splash5Screen extends StatefulWidget {
  const Splash5Screen({super.key});

  @override
  State<Splash5Screen> createState() => _Splash5ScreenState();
}

class _Splash5ScreenState extends State<Splash5Screen>
    with TickerProviderStateMixin {
  late AnimationController splashController;
  late AnimationController homeController;
  bool animationStarted = false;

  @override
  void initState() {
    super.initState();
    splashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    homeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  void _startTransition() {
    if (!animationStarted) {
      setState(() {
        animationStarted = true;
      });

      splashController.forward().then((_) => homeController.forward());
    }
  }

  @override
  void dispose() {
    splashController.dispose();
    homeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SnackStartScreen(onStartPressed: _startTransition),
        if (animationStarted)
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: splashController,
              curve: Curves.easeInOut,
            )),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromRGBO(255, 148, 194, 1),
                    Color.fromRGBO(255, 191, 219, 1),
                  ],
                ),
              ),
            ),
          ),
        if (animationStarted)
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: homeController,
              curve: Curves.easeInOut,
            )),
            child: const HomeScreen(),
          ),
      ],
    );
  }
}
