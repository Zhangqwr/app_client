import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  final Color leftTopColor;
  final Color rightBottomColor;

  const GradientBackground(
      {Key? key,
      required this.child,
      required this.leftTopColor,
      required this.rightBottomColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      decoration: BoxDecoration(
        // Box decoration takes a gradient
        gradient: LinearGradient(
            // Where the linear gradient begins and ends
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            // Add one stop for each color. Stops should increase from 0 to 1
            stops: const [0.3, 0.5, 0.7, 0.9],
            colors: getColorList(leftTopColor, rightBottomColor)),
      ),
      curve: Curves.linear,
      child: child,
      duration: const Duration(milliseconds: 500),
    );
  }

  List<Color> getColorList(Color leftTopColor, Color rightBottomColor) {
    if (leftTopColor is MaterialColor && rightBottomColor is MaterialColor) {
      return [
        leftTopColor[300]!,
        leftTopColor[600]!,
        rightBottomColor[700]!,
        rightBottomColor[900]!,
      ];
    } else {
      List<Color> colors = [
        leftTopColor,
        leftTopColor,
        rightBottomColor,
        rightBottomColor
      ];
      return colors;
    }
  }
}
