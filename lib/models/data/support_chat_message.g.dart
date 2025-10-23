// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_chat_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportChatMessage _$SupportChatMessageFromJson(Map json) => SupportChatMessage(
      json['Id'] as String,
      json['UserId'] as String,
      $enumDecode(_$SupportChatAccountTypeEnumMap, json['AccountType']),
      json['Message'] as String?,
      $enumDecode(_$MessageTypeEnumMap, json['MessageType']),
      const DateTimeConverter().fromJson(json['SendTime'] as String),
    );

Map<String, dynamic> _$SupportChatMessageToJson(SupportChatMessage instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'UserId': instance.userId,
      'AccountType': _$SupportChatAccountTypeEnumMap[instance.accountType]!,
      'Message': instance.message,
      'MessageType': _$MessageTypeEnumMap[instance.messageType]!,
      'SendTime': const DateTimeConverter().toJson(instance.sendTime),
    };

const _$SupportChatAccountTypeEnumMap = {
  SupportChatAccountType.admin: 0,
  SupportChatAccountType.employee: 1,
  SupportChatAccountType.captain: 2,
  SupportChatAccountType.client: 3,
};

const _$MessageTypeEnumMap = {
  MessageType.text: 0,
  MessageType.image: 1,
  MessageType.location: 2,
};
