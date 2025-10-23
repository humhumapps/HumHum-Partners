import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:image_picker/image_picker.dart';

class Utils {
  static Future<void> showAlert(BuildContext context, String title, String message,
      {bool barrierDismissible = true,
      String? actionButtonText,
      Color actionTextButtonColor = AppColors.accent}) async {
    String localizedMessage = AppTr.of(context).text(message);

    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        return AlertDialog(
          title: Text(AppTr.of(context).text(title)),
          content: Text(localizedMessage.isEmpty ? message : localizedMessage),
          actions: <Widget>[
            TextButton(
              child: Text(actionButtonText ?? AppTr.of(context).text("ok"),
                  style: TextStyle(color: actionTextButtonColor)),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  static Future<ConfirmAction?> showConfirmationDialog(BuildContext context, String title, String message,
      {String positiveButton = "ok", String negativeButton = "cancel"}) {
    String localizedMessage = AppTr.of(context).text(message);

    return showDialog<ConfirmAction>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(AppTr.of(context).text(title)),
          content: Text(localizedMessage.isEmpty ? message : localizedMessage),
          actions: <Widget>[
            TextButton(
              child: Text(AppTr.of(context).text(negativeButton), style: const TextStyle(color: AppColors.accent)),
              onPressed: () {
                Navigator.of(context).pop(ConfirmAction.cancel);
              },
            ),
            TextButton(
              child: Text(AppTr.of(context).text(positiveButton), style: const TextStyle(color: AppColors.accent)),
              onPressed: () {
                Navigator.of(context).pop(ConfirmAction.accept);
              },
            )
          ],
        );
      },
    );
  }

  static Future<void> showProgressDialog(BuildContext context, String? message) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return WillPopScope(
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircularProgressIndicator(value: null),
                message?.isNotEmpty == true
                    ? Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(AppTr.of(context).text(message!)),
                      )
                    : const SizedBox(height: 0),
              ],
            ),
          ),
          onWillPop: () async => false,
        );
      },
    );
  }

  static Future<void> showImagePicker(BuildContext context, Function(XFile? pickedFile) onPicked) async {
    try {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Container(
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: Text(AppTr.of(context).text("photo_library")),
                      onTap: () async {
                        Navigator.of(context).pop();

                        final XFile? pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);

                        onPicked(pickedFile);
                      }),
                  ListTile(
                    leading: const Icon(Icons.photo_camera),
                    title: Text(AppTr.of(context).text("camera")),
                    onTap: () async {
                      Navigator.of(context).pop();

                      final XFile? pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);

                      onPicked(pickedFile);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static List<String> getErrorMessages(ApiResponse apiResponse) {
    if (apiResponse.code == Codes.connectionFailed) {
      return ["error_connection"];
    }

    return apiResponse.messages;
  }

  static bool shouldSignOut(int code) {
    bool shouldSignOut;

    switch (code) {
      case Codes.accountDoesNotExist:
      case Codes.accountIsBlocked:
      case Codes.accountIsPending:
      case Codes.branchNotFound:
        shouldSignOut = true;
        break;
      default:
        shouldSignOut = false;
    }

    return shouldSignOut;
  }

  static bool isCurrentLanguage(String languageCode, BuildContext context) {
    return AppTr.of(context).locale.toLanguageTag().toLowerCase().contains(languageCode);
  }
}

enum ConfirmAction { accept, cancel }
