import 'package:flutter/material.dart';

class HeightSizedListTile extends StatelessWidget {
  final double height;
  final EdgeInsets contentPadding;
  final Widget title;
  final Widget? subtitle;
  final Widget leading;
  final Widget trailing;
  final Function()? onTap;
  final Color? tileColor;

  const HeightSizedListTile({
    Key? key,
    required this.height,
    required this.contentPadding,
    required this.title,
    required this.subtitle,
    required this.leading,
    required this.trailing,
    this.onTap,
    this.tileColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: tileColor,
      padding: EdgeInsets.zero,
      child: InkWell(
        child: Padding(
          padding: contentPadding,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              leading,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      if (subtitle != null) subtitle!,
                    ],
                  ),
                ),
              ),
              trailing
            ],
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
