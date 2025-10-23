import 'dart:async';

import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:sprintf/sprintf.dart';

class ElapsedTimeTextWidget extends StatefulWidget {
  final DateTime dateTime;
  final TextStyle? textStyle;
  final int updateInterval;

  const ElapsedTimeTextWidget(
      {Key? key,
      required this.dateTime,
      this.textStyle,
      this.updateInterval = 10})
      : super(key: key);

  @override
  State<ElapsedTimeTextWidget> createState() => _ElapsedTimeTextWidget();
}

class _ElapsedTimeTextWidget extends State<ElapsedTimeTextWidget> {
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(Duration(seconds: widget.updateInterval), (timer) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final String time = Data.timeFormatter.format(widget.dateTime);
    final String elapsedTime = getOrderElapsedTimeText();

    return Text("$time ($elapsedTime)", style: widget.textStyle);
  }

  String getOrderElapsedTimeText() {
    final Duration timeGap =
        DateTime.now().difference((widget.dateTime).toLocal());

    final int totalSeconds = timeGap.inSeconds;

    final String durationText;

    if (totalSeconds <= 10) {
      //now
      durationText = AppTr.of(context).text("now");
    } else if (totalSeconds < 60) {
      //less than minute
      durationText =
          sprintf(AppTr.of(context).text("seconds_ago"), [totalSeconds]);
    } else if (totalSeconds < 60 * 60) {
      //minutes
      final int minutes = totalSeconds ~/ 60;
      durationText = sprintf(AppTr.of(context).text("minutes_ago"), [minutes]);
    } else {
      //hours
      final int hours = totalSeconds ~/ 60;
      durationText = sprintf(AppTr.of(context).text("hours_ago"), [hours]);
    }

    return durationText;
  }

  @override
  void dispose() {
    super.dispose();

    _timer.cancel();
  }
}
