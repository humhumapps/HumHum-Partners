// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportChat _$SupportChatFromJson(Map json) => SupportChat(
      json['Id'] as String,
      json['EmployeeId'] as String,
      (json['Messages'] as List<dynamic>)
          .map((e) =>
              SupportChatMessage.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      const DateTimeConverter().fromJson(json['CreatedAt'] as String),
      const DateTimeConverter().fromJson(json['UpdatedAt'] as String),
    );

Map<String, dynamic> _$SupportChatToJson(SupportChat instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'EmployeeId': instance.employeeId,
      'Messages': instance.messages.map((e) => e.toJson()).toList(),
      'CreatedAt': const DateTimeConverter().toJson(instance.createdAt),
      'UpdatedAt': const DateTimeConverter().toJson(instance.updatedAt),
    };
