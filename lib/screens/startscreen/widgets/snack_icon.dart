import 'package:flutter/material.dart';

class SnackIcon extends StatelessWidget {
  const SnackIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.11,
      right: -172,
      child: Transform.rotate(
        angle: -0.08,
        child: Image.asset('assets/images/icons/cupcake_chick.png',
            height: 620, width: 620, fit: BoxFit.fitWidth),
      ),
    );
  }
}
