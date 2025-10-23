import 'package:flutter/material.dart';

class BorderedContainer extends StatelessWidget {
  final Widget child;
  final Color borderColor;
  final double borderWidth;
  final BoxShape shape;

  const BorderedContainer(
      {Key? key,
      required this.child,
      required this.borderColor,
      required this.borderWidth,
      this.shape = BoxShape.circle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: child,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(border: Border.all(width: borderWidth, color: borderColor), shape: shape),
    );
  }
}
