import 'package:json_annotation/json_annotation.dart';

part 'user_details.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class UserDetails {
  final String id;

  final String name;

  final String mobileNumber;

  final int ordersCount;

  final double rating;

  final String? profilePhoto;

  UserDetails({
    required this.id,
    required this.name,
    required this.mobileNumber,
    required this.ordersCount,
    required this.rating,
    required this.profilePhoto,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) => _$UserDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$UserDetailsToJson(this);
}
