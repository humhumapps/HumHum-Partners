import 'package:humhum_partner/misc/date_time_formatter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'app_settings.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
@DateTimeConverter()
class AppSettings {
  final int androidAppVersion;

  final DateTime? androidAppDate;

  @JsonKey(name: "iOSAppVersion")
  final int iOSAppVersion;

  @JsonKey(name: "iOSAppDate")
  final DateTime? iOSAppDate;

  final String arabicTermsAndConditions;

  final String arabicPrivacyPolicy;

  final String englishTermsAndConditions;

  final String englishPrivacyPolicy;

  final String outdatedAppArabicMessage;

  final String outdatedAppEnglishMessage;

  final String? iOSAppUrl;

  final int smsVerificationResendTime;

  AppSettings(
      this.androidAppVersion,
      this.androidAppDate,
      this.iOSAppVersion,
      this.iOSAppDate,
      this.arabicTermsAndConditions,
      this.arabicPrivacyPolicy,
      this.englishTermsAndConditions,
      this.englishPrivacyPolicy,
      this.outdatedAppArabicMessage,
      this.outdatedAppEnglishMessage,
      this.iOSAppUrl,
      this.smsVerificationResendTime);

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$AppSettingsToJson(this);
}
