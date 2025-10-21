import 'package:flutter/material.dart';

class CircularIconButton extends StatelessWidget {
  const CircularIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 36.0,
    this.elevation = 2.0,
    this.backgroundColor = Colors.white,
    this.shadowColor = const Color(0x26000000),
    this.shape = const CircleBorder(),
  });

  final Widget icon;
  final VoidCallback? onTap;
  final double size;
  final double elevation;
  final Color backgroundColor;
  final Color shadowColor;
  final ShapeBorder shape;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      shape: shape,
      elevation: elevation,
      shadowColor: shadowColor,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: SizedBox.square(
          dimension: size,
          child: Center(child: icon),
        ),
      ),
    );
  }
}
