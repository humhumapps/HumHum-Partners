import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/defined_location.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/models/data/message_type.dart';
import 'package:humhum_partner/models/data/support_chat.dart';
import 'package:humhum_partner/models/data/support_chat_message.dart';
import 'package:humhum_partner/models/ui/pick_location_screen_model.dart';
import 'package:humhum_partner/services/location_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/services/technical_support_api_service.dart';
import 'package:humhum_partner/stores/home/technical_support_chat_screen_store.dart';
import 'package:humhum_partner/widgets/chat/image_chat_bubble.dart';
import 'package:humhum_partner/widgets/chat/location_chat_bubble.dart';
import 'package:humhum_partner/widgets/chat/text_chat_bubble.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:signalr_netcore/http_connection_options.dart';
import 'package:signalr_netcore/hub_connection.dart';
import 'package:signalr_netcore/hub_connection_builder.dart';
import 'package:signalr_netcore/itransport.dart';
import 'package:sticky_grouped_list/sticky_grouped_list.dart';

class TechnicalSupportScreen extends StatefulWidget {
  final Employee employee;

  TechnicalSupportScreen(Map<String, dynamic> json, {Key? key})
      : employee = Employee.fromJson(json),
        super(key: key);

  @override
  _TechnicalSupportScreen createState() => _TechnicalSupportScreen();
}

class _TechnicalSupportScreen extends State<TechnicalSupportScreen>
    with AutomaticKeepAliveClientMixin<TechnicalSupportScreen> {
  static const technicalSupportScreenMethodChannel = MethodChannel("com.humhum.partner/technical_support_screen_method_channel");

  late AppTr _appTr;

  final _controller = TextEditingController();
  final _store = TechnicalSupportChatScreenStore(true);

  late HubConnection _hubConnection;

  late final _technicalSupportApiService =
      GetIt.instance.get<TechnicalSupportApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();
  late final _locationService = GetIt.instance.get<LocationService>();

  SupportChat? _model;

  @override
  void initState() {
    super.initState();

    technicalSupportScreenMethodChannel.setMethodCallHandler((call) async {
      try {
        switch (call.method) {
          case "app_will_enter_foreground":
            getData(true);
            return;
          case "update_state_event":
            break;
          default:
            return;
        }

        Map eventData = call.arguments as Map;

        if (eventData["Event"] ==
            Notifications.employeeNewSupportChatMessageEvent) {
          Map<String, dynamic> messageMap =
              jsonDecode(eventData["Data"] as String);

          final message = SupportChatMessage.fromJson(messageMap["Data"]);

          if (_model!.messages
                  .singleWhereOrNull((element) => element.id == message.id) !=
              null) return;

          _model!.messages.add(message);

          _store.addMessages(_model!.messages, true);
        }
      } catch (e) {
        debugPrint(e.toString());

        getData(false);
      }
    });

    _hubConnection = HubConnectionBuilder()
        .withAutomaticReconnect()
        .withUrl(
          "${Const.supportChatHubUrl}?access_token=${Data.sessionToken}&uid=${widget.employee.uid}&culture=${Data.language}",
          options: HttpConnectionOptions(
            skipNegotiation: true,
            transport: HttpTransportType.WebSockets,
          ),
        )
        .build();

    _hubConnection.onreconnecting(({error}) {});

    _hubConnection.onreconnected(({connectionId}) {
      debugPrint('reconnected: ${connectionId ?? ""}');

      _store.setIsOnline(true);

      getData(true);
    });

    _hubConnection.onclose(({error}) {
      debugPrint('disconnect: ${error?.toString() ?? ""}');

      _store.setIsOnline(false);
    });

    try {
      _hubConnection.start()?.then((value) {
        _store.setIsOnline(true);

        getData(true);
      }, onError: (e) {
        debugPrint(e.toString());

        if (_hubConnection.state == HubConnectionState.Connected) {
          _store.setIsOnline(true);
        } else {
          _store.setIsOnline(false);
        }
      });
    } catch (e) {
      debugPrint(e.toString());

      _store.setIsOnline(false);
    }

    _hubConnection.on("NewMessage", (arguments) {
      try {
        final messageMap = arguments?.firstOrNull as Map<String, dynamic>?;

        if (_model == null || messageMap == null) {
          getData(false);

          return;
        }

        final chatMessage = SupportChatMessage.fromJson(messageMap);

        _model!.messages.add(chatMessage);

        _store.addMessages(_model!.messages, true);
      } catch (e) {
        debugPrint(e.toString());

        getData(false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).primaryColorDark,
          statusBarBrightness: Theme.of(context).brightness,
          statusBarIconBrightness: Brightness.light),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              _appTr.text("technical_support"),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () async => getData(true),
              )
            ],
          ),
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();

              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: Container(
              color: Colors.black,
              child: Observer(
                builder: (context) => _store.isConnecting
                    ? const Center(
                        child: CircularProgressIndicator(
                        value: null,
                      ))
                    : getUi(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getEmptyUi() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 32, horizontal: 64),
          child: Icon(
            Icons.mark_chat_unread,
            size: 120,
            color: AppColors.accent,
          ),
        ),
        Text(
          _appTr.text("no_messages_found"),
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        )
      ],
    );
  }

  Widget getUi() {
    return Stack(
      children: [
        SvgPicture.asset(
          "images/dark_background.svg",
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          fit: BoxFit.cover,
          color: Colors.black.withOpacity(0.15),
          colorBlendMode: BlendMode.dstATop,
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Observer(
              builder: (context) => _store.isOnline
                  ? const SizedBox(height: 0)
                  : Container(
                      height: 56,
                      width: double.maxFinite,
                      color: Colors.red,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        _appTr.text("offline_message"),
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
            ),
            Expanded(
              child: Observer(
                builder: (context) =>
                    StickyGroupedListView<SupportChatMessage, DateTime>(
                  elements:
                      _store.messages.where((m) => m.message != null).toList(),
                  groupBy: (chatMessage) {
                    final localDateTime = chatMessage.sendTime.toLocal();

                    return DateTime(localDateTime.year, localDateTime.month,
                        localDateTime.day);
                  },
                  groupSeparatorBuilder: (chatMessage) =>
                      getChatDateChip(chatMessage),
                  itemBuilder: (context, chatMessage) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: getChatBubble(chatMessage),
                  ),
                  stickyHeaderBackgroundColor: Colors.transparent,
                  floatingHeader: true,
                  order: StickyGroupedListOrder.DESC,
                  reverse: true,
                  addAutomaticKeepAlives: true,
                ),
              ),
            ),
            const SizedBox(height: 8),
            getChatFooter(),
          ],
        ),
      ],
    );
  }

  Widget getChatDateChip(SupportChatMessage chatMessage) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final messageLocalTime = chatMessage.sendTime.toLocal();
    final messageDate = DateTime(
        messageLocalTime.year, messageLocalTime.month, messageLocalTime.day);

    String dateText;

    if (messageDate == today) {
      dateText = _appTr.text("today");
    } else if (messageDate == yesterday) {
      dateText = _appTr.text("yesterday");
    } else {
      dateText = DateFormat.yMMMMd().format(messageLocalTime);
    }

    return Chip(
      label: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          dateText,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black45,
    );
  }

  Widget getChatBubble(SupportChatMessage chatMessage) {
    Widget uiWidget;

    switch (chatMessage.messageType) {
      case MessageType.text:
        uiWidget = TextChatBubble(
            isSender: chatMessage.userId == widget.employee.id,
            message: chatMessage.message!,
            messageTime: chatMessage.sendTime.toLocal());
        break;
      case MessageType.image:
        uiWidget = ImageChatBubble(
            isSender: chatMessage.userId == widget.employee.id,
            title: _appTr.text("technical_support"),
            imageUrl: chatMessage.message!,
            messageTime: chatMessage.sendTime.toLocal());
        break;
      case MessageType.location:
        final locationCoordinates = chatMessage.message!.split(",");

        final location = LatLng(double.parse(locationCoordinates[0]),
            double.parse(locationCoordinates[1]));

        uiWidget = LocationChatBubble(
            isSender: chatMessage.userId == widget.employee.id,
            location: location,
            messageTime: chatMessage.sendTime.toLocal());
        break;
      default:
        uiWidget = const SizedBox(height: 0);
        break;
    }

    return uiWidget;
  }

  Widget getChatFooter() {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                width: double.maxFinite,
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.newline,
                  keyboardType: TextInputType.multiline,
                  minLines: 1,
                  maxLines: 8,
                  maxLength: 4000,
                  onChanged: (value) => _store.setTextMessage(value),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.primary,
                    counter: const SizedBox(width: 0),
                    contentPadding: const EdgeInsets.all(12),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFFE4E4E4),
                      ),
                    ),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () async => openLocationPicker(),
                          child: const Icon(Icons.location_on,
                              color: AppColors.accent),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () async => openImagePicker(),
                          child: const Icon(Icons.camera_alt,
                              color: AppColors.accent),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                  onTap: () {
                    if (_controller.selection ==
                        TextSelection.fromPosition(TextPosition(
                            offset: _controller.text.length - 1))) {
                      _controller.selection = TextSelection.fromPosition(
                          TextPosition(offset: _controller.text.length));
                    }
                  },
                ),
              ),
            ),
            const SizedBox(width: 8),
            Align(
              alignment: Alignment.center,
              child: SizedBox(
                height: 50,
                width: 46,
                child: FittedBox(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Observer(
                      builder: (context) => FloatingActionButton(
                        heroTag: null,
                        child: _store.isSending
                            ? const CircularProgressIndicator(
                                value: null,
                                color: Colors.black,
                              )
                            : const Center(
                                child: Icon(
                                  Icons.send,
                                  color: AppColors.primary,
                                ),
                              ),
                        onPressed: _store.textMessage.trim().isNotEmpty
                            ? () async {
                                sendMessage(_store.textMessage.trim(),
                                    MessageType.text);
                              }
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> openImagePicker() async {
    FocusScope.of(context).requestFocus(FocusNode());

    Utils.showImagePicker(context, (pickedFile) async {
      if (pickedFile == null) return;

      await sendChatImage(pickedFile);
    });
  }

  Future<void> openLocationPicker() async {
    FocusScope.of(context).requestFocus(FocusNode());

    final LatLng? currentLocation = await _locationService.getCurrentLocation();

    if (currentLocation == null) {
      _locationService.checkLocationServiceAndPermission(context);

      return;
    }

    final model = PickLocationScreenModel(_appTr.text("pick_location"),
        LatLng(currentLocation.latitude, currentLocation.longitude));

    final DefinedLocation? result = await Navigator.pushNamed(
            context, Routes.pickLocationScreen, arguments: model.toJson())
        as DefinedLocation?;

    if (result == null) return;

    final message = "${result.location.latitude},${result.location.longitude}";

    sendMessage(message, MessageType.location);
  }

  Future<void> getData(bool isRefreshing) async {
    if (isRefreshing) {
      _store.setIsConnecting(true);

      _store.clearMessages();

      _model = null;
    }

    try {
      final Object? apiResponseObject =
          await _hubConnection.invoke("GetMessages");

      ApiResponse apiResponse =
          ApiResponse.fromJson(apiResponseObject as Map<String, dynamic>);

      if (isRefreshing) _store.setIsConnecting(false);

      if (apiResponse.error) {
        final errorMessage =
            Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
        await Utils.showAlert(context, "app_name", errorMessage);

        if (Utils.shouldSignOut(apiResponse.code)) {
          await _sessionService.signOut();

          Navigator.restorablePushNamedAndRemoveUntil(
              context, Routes.loginScreen, (route) => false);
        }

        return;
      }

      _model = SupportChat.fromJson(apiResponse.data!);

      _store.addMessages(_model!.messages, true);
    } catch (e) {
      debugPrint(e.toString());

      if (isRefreshing) _store.setIsConnecting(false);

      return;
    }
  }

  Future<void> sendChatImage(XFile pickedFile) async {
    _store.setIsSending(true);

    final ApiResponse apiResponse =
        await _technicalSupportApiService.sendSupportImageMessage(
            filePath: pickedFile.path, uid: widget.employee.uid);

    _store.setIsSending(false);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      await _sessionService.signOut();

      Navigator.pop(context);

      Navigator.restorablePushNamedAndRemoveUntil(
          context, Routes.loginScreen, (route) => false);

      return;
    }

    if (apiResponse.error) {
      final errorMessage =
          Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
      await Utils.showAlert(context, "app_name", errorMessage);

      if (Utils.shouldSignOut(apiResponse.code)) {
        await _sessionService.signOut();

        Navigator.restorablePushNamedAndRemoveUntil(
            context, Routes.loginScreen, (route) => false);

        return;
      }

      final snackBar = SnackBar(
        content: Text(_appTr.text("message_send_failed"),
            style: const TextStyle(color: Colors.white)),
        action: SnackBarAction(
          label: _appTr.text("retry_again"),
          textColor: AppColors.accent,
          onPressed: () async => sendChatImage(pickedFile),
        ),
        duration: const Duration(days: 1),
        backgroundColor: AppColors.greyBackground,
      );

      ScaffoldMessenger.maybeOf(context)?.showSnackBar(snackBar);

      return;
    }

    final SupportChatMessage message =
        SupportChatMessage.fromJson(apiResponse.data!);

    _model!.messages.add(message);

    _store.addMessages(_model!.messages, true);
  }

  Future<void> sendMessage(String message, MessageType messageType) async {
    try {
      _store.setIsSending(true);

      final Object? apiResponseObject = await _hubConnection
          .invoke("SendMessage", args: [message, messageType.index]);

      ApiResponse apiResponse =
          ApiResponse.fromJson(apiResponseObject as Map<String, dynamic>);

      _store.setIsSending(false);

      if (apiResponse.error) {
        final errorMessage =
            Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
        await Utils.showAlert(context, "app_name", errorMessage);

        if (Utils.shouldSignOut(apiResponse.code)) {
          await _sessionService.signOut();

          Navigator.restorablePushNamedAndRemoveUntil(
              context, Routes.loginScreen, (route) => false);

          return;
        }

        final snackBar = SnackBar(
          content: Text(_appTr.text("message_send_failed"),
              style: const TextStyle(color: Colors.white)),
          action: SnackBarAction(
            label: _appTr.text("retry_again"),
            textColor: AppColors.accent,
            onPressed: () async => sendMessage(message, messageType),
          ),
          duration: const Duration(days: 1),
          backgroundColor: AppColors.greyBackground,
        );

        ScaffoldMessenger.maybeOf(context)?.showSnackBar(snackBar);

        return;
      }

      if (messageType == MessageType.text) {
        _controller.clear();

        _store.setTextMessage("");
      }

      final SupportChatMessage chatMessage =
          SupportChatMessage.fromJson(apiResponse.data!);

      _model!.messages.add(chatMessage);

      _store.addMessages(_model!.messages, true);
    } catch (e) {
      debugPrint(e.toString());

      _store.setIsSending(false);

      final snackBar = SnackBar(
        content: Text(_appTr.text("message_send_failed"),
            style: const TextStyle(color: Colors.white)),
        action: SnackBarAction(
          label: _appTr.text("retry_again"),
          textColor: AppColors.accent,
          onPressed: () async => sendMessage(message, messageType),
        ),
        duration: const Duration(days: 1),
        backgroundColor: AppColors.greyBackground,
      );

      ScaffoldMessenger.maybeOf(context)?.showSnackBar(snackBar);
    }
  }

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() async {
    _controller.dispose();

    technicalSupportScreenMethodChannel.setMethodCallHandler(null);

    super.dispose();

    await _hubConnection.stop();
  }
}
