import 'package:flutter/material.dart';

class FadeInWidget extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;

  const FadeInWidget({
    super.key,
    required this.child,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }
}
