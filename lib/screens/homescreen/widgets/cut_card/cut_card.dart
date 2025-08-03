import 'package:flutter/material.dart';
import 'package:snack_app/screens/homescreen/widgets/cut_card/text/cut_card_text.dart';
import 'package:snack_app/screens/homescreen/widgets/cut_card/button/cut_card_button.dart';
import 'package:snack_app/screens/homescreen/widgets/cut_card/star_icon/star_icon.dart';

class CutCardWidget extends StatelessWidget {
  final double width;
  final double height;
  final double top;
  final double left;

  const CutCardWidget({
    super.key,
    this.width = 400,
    this.height = 600,
    this.top = 95,
    this.left = 15,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      child: Stack(
        children: [
          Image.asset(
            'assets/images/card/cutcard.png',
            width: width,
            height: height,
            fit: BoxFit.contain,
          ),
          const Positioned(
            top: 180,
            left: 25,
            child: CutCardText(),
          ),
          const Positioned(
            top: 335,
            left: -30,
            child: CutCardButton(),
          ),
          const Positioned(
            top: 190,
            right: 30,
            child: StarIcon(),
          ),
        ],
      ),
    );
  }
}
