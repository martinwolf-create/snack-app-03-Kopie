import 'package:flutter/material.dart';

class CutCardButton extends StatelessWidget {
  const CutCardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 120,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/button/button.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Transform.translate(
        offset: Offset(0, -12),
        child: const Text(
          "Add to order",
          style: TextStyle(
            color: Color.fromARGB(255, 254, 254, 254),
            fontWeight: FontWeight.bold,
            fontSize: 16,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
