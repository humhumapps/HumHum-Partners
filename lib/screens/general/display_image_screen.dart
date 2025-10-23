import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/ui/display_image_screen_model.dart';
import 'package:photo_view/photo_view.dart';

class DisplayImageScreen extends StatefulWidget {
  final DisplayImageScreenModel model;

  DisplayImageScreen(Map<String, dynamic> json, {Key? key})
      : model = DisplayImageScreenModel.fromJson(json),
        super(key: key);

  @override
  _DisplayImageScreen createState() => _DisplayImageScreen();
}

class _DisplayImageScreen extends State<DisplayImageScreen>
    with AutomaticKeepAliveClientMixin<DisplayImageScreen>, RestorationMixin<DisplayImageScreen> {
  @override
  Widget build(BuildContext context) {
    super.build(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).primaryColor,
          statusBarBrightness: Theme.of(context).brightness,
          statusBarIconBrightness: Brightness.light),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              widget.model.title,
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Container(
            child: PhotoView(
              imageProvider: CachedNetworkImageProvider(widget.model.imageUrl),
              loadingBuilder: (context, index) => const Center(
                child: CircularProgressIndicator(value: null),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.displayImageScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
