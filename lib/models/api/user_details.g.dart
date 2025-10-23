// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDetails _$UserDetailsFromJson(Map json) => UserDetails(
      id: json['Id'] as String,
      name: json['Name'] as String,
      mobileNumber: json['MobileNumber'] as String,
      ordersCount: json['OrdersCount'] as int,
      rating: (json['Rating'] as num).toDouble(),
      profilePhoto: json['ProfilePhoto'] as String?,
    );

Map<String, dynamic> _$UserDetailsToJson(UserDetails instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'MobileNumber': instance.mobileNumber,
      'OrdersCount': instance.ordersCount,
      'Rating': instance.rating,
      'ProfilePhoto': instance.profilePhoto,
    };
