import 'package:flutter/material.dart';

class ConstrainedVerticalScrollView extends StatelessWidget {
  final Widget? child;

  const ConstrainedVerticalScrollView({Key? key, this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth, minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: child,
            ),
          ),
        ),
      );
}
