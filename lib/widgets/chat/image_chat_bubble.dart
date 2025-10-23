import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/ui/display_image_screen_model.dart';
import 'package:humhum_partner/widgets/chat/righ_chat_bubble_cliper.dart';

import 'left_chat_bubble_cliper.dart';

class ImageChatBubble extends StatelessWidget {
  final bool isSender;

  final String title;

  final String imageUrl;

  final DateTime messageTime;

  const ImageChatBubble({
    Key? key,
    required this.isSender,
    required this.title,
    required this.imageUrl,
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

    return GestureDetector(
      onTap: () {
        final model = DisplayImageScreenModel(title, imageUrl);

        Navigator.restorablePushNamed(context, Routes.displayImageScreen, arguments: model.toJson());
      },
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.only(top: 8, right: isRightOrLeft ? 8 : 32, bottom: 8, left: isRightOrLeft ? 32 : 8),
        alignment: isRightOrLeft ? Alignment.centerRight : Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: 0.8,
          child: ClipPath(
            clipper: isRightOrLeft ? RightChatBubbleClipper() : LeftChatBubbleClipper(),
            child: Container(
              color: isSender ? AppColors.accent : AppColors.chatBubbleColor,
              constraints: BoxConstraints(maxHeight: 0.5 * MediaQuery.of(context).size.height),
              padding: const EdgeInsets.all(12),
              child: Stack(
                alignment: isRightOrLeft ? Alignment.bottomLeft : Alignment.bottomRight,
                children: [
                  CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: double.maxFinite,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        Data.timeFormatter.format(messageTime),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
