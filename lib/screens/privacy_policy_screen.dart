import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/services/general_api_service.dart';
import 'package:humhum_partner/stores/connection_state_store.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  _PrivacyPolicyScreen createState() => _PrivacyPolicyScreen();
}

class _PrivacyPolicyScreen extends State<PrivacyPolicyScreen>
    with AutomaticKeepAliveClientMixin<PrivacyPolicyScreen>, RestorationMixin<PrivacyPolicyScreen> {
  late AppTr _appTr;

  late final _generalApiService = GetIt.instance.get<GeneralApiService>();
  final _store = ConnectionStore(false);

  @override
  void initState() {
    super.initState();

    if (Data.appSettings == null) {
      _store.setIsConnecting(true);

      _generalApiService.getAppSettings().then((appSettings) async {
        if (appSettings == null) {
          await Utils.showAlert(context, "app_name", "error_connection");

          Navigator.pop(context);
        } else {
          Data.appSettings = appSettings;

          _store.setIsConnecting(false);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).primaryColor,
          statusBarBrightness: Theme.of(context).brightness,
          statusBarIconBrightness: Brightness.light),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(_appTr.text("privacy_policy")),
            leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
          ),
          body: Container(
            child: Observer(
              builder: (context) =>
                  _store.isConnecting ? const Center(child: CircularProgressIndicator(value: null)) : getUi(),
            ),
          ),
        ),
      ),
    );
  }

  Widget getUi() {
    final String? privacyPolicy =
        Utils.isCurrentLanguage(Const.arabic, context) ? Data.appSettings?.arabicPrivacyPolicy : Data.appSettings?.englishPrivacyPolicy;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          color: AppColors.greyBackground,
          padding: const EdgeInsets.all(16),
          child: Text(
            privacyPolicy ?? "",
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.privacyPolicyScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
