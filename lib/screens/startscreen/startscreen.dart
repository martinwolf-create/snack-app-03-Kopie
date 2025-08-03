import 'package:flutter/material.dart';
import 'package:snack_app/screens/startscreen/widgets/snack_icon.dart';
import 'widgets/glass_box.dart';

class SnackStartScreen extends StatelessWidget {
  final VoidCallback? onStartPressed;

  const SnackStartScreen({super.key, this.onStartPressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/background/bg_startscreen.png',
              fit: BoxFit.cover,
            ),
          ),
          const SnackIcon(),
          GlassBox(onPressed: onStartPressed),
        ],
      ),
    );
  }
}
