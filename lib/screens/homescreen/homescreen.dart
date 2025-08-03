import 'package:flutter/material.dart';
import 'package:snack_app/screens/homescreen/widgets/cut_card/cut_card.dart';
import 'package:snack_app/screens/homescreen/widgets/cut_card/burger/burger_icon.dart';
import 'package:snack_app/screens/homescreen/widgets/snackbar/snack_card_list.dart';
import 'package:snack_app/screens/homescreen/widgets/snack_filter_list.dart'; // ✅ korrekt importiert
import 'package:snack_app/screens/homescreen/widgets/snackbar/snack_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(
              'assets/background/bg_homescreen.png',
              fit: BoxFit.cover,
            ),
          ),
          const SnackFilterList(),
          const CutCardWidget(),
          const BurgerIcon(),
          const SnackCardList(),
        ],
      ),
    );
  }
}
