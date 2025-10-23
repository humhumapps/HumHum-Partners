import 'package:flutter/material.dart';

class RightChatBubbleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    double factor = 10.0;

    path.lineTo(0, size.height - (factor * 2));
    path.quadraticBezierTo(0, size.height - factor, factor, size.height - factor);

    path.lineTo(size.width - factor, size.height - factor);
    path.lineTo(size.width, size.height);

    path.lineTo(size.width, factor * 2);
    path.quadraticBezierTo(size.width, 0, size.width - factor, 0);

    path.lineTo(factor * 2, 0);

    path.quadraticBezierTo(0, 0, 0, factor);

    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) => true;
}
