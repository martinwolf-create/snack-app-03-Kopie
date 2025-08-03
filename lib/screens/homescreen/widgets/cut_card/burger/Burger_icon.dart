import 'package:flutter/material.dart';

class BurgerIcon extends StatelessWidget {
  const BurgerIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.35,
      right: -15,
      child: Transform.rotate(
        angle: -12.45,
        child: Image.asset(
          'assets/images/icons/burger.png',
          width: 250,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
