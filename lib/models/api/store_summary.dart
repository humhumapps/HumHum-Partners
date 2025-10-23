import 'package:json_annotation/json_annotation.dart';

part 'store_summary.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class StoreSummary {
  final String id;

  final String arabicName;

  final String englishName;

  final String image;

  StoreSummary(this.id, this.arabicName, this.englishName, this.image);

  factory StoreSummary.fromJson(Map<String, dynamic> json) =>
      _$StoreSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$StoreSummaryToJson(this);
}
