import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/widgets/chat/left_chat_bubble_cliper.dart';
import 'package:humhum_partner/widgets/chat/righ_chat_bubble_cliper.dart';

class TextChatBubble extends StatelessWidget {
  final bool isSender;

  final String message;

  final DateTime messageTime;

  const TextChatBubble({
    Key? key,
    required this.isSender,
    required this.message,
    required this.messageTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isRightOrLeft;

    if (Directionality.of(context) == TextDirection.rtl) {
      isRightOrLeft = !isSender;
    } else {
      isRightOrLeft = isSender;
    }

    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.only(top: 8, right: isRightOrLeft ? 8 : 32, bottom: 8, left: isRightOrLeft ? 32 : 8),
      alignment: isRightOrLeft ? Alignment.centerRight : Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: 0.8,
        child: ClipPath(
          clipper: isRightOrLeft ? RightChatBubbleClipper() : LeftChatBubbleClipper(),
          child: Container(
            color: isSender ? AppColors.accent : AppColors.chatBubbleColor,
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 14,
                    color: isSender ? AppColors.primary : Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  Data.timeFormatter.format(messageTime),
                  style: TextStyle(
                    fontSize: 12,
                    color: isSender ? AppColors.primary : Colors.white,
                  ),
                  textAlign: isRightOrLeft ? TextAlign.left : TextAlign.right,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
