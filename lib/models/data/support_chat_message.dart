import 'package:humhum_partner/misc/date_time_formatter.dart';
import 'package:humhum_partner/models/data/message_type.dart';
import 'package:humhum_partner/models/data/support_chat_account_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_chat_message.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@DateTimeConverter()
class SupportChatMessage extends Comparable {
  final String id;

  final String userId;

  final SupportChatAccountType accountType;

  final String? message;

  final MessageType messageType;

  final DateTime sendTime;

  SupportChatMessage(this.id, this.userId, this.accountType, this.message, this.messageType, this.sendTime);

  factory SupportChatMessage.fromJson(Map<String, dynamic> json) => _$SupportChatMessageFromJson(json);

  Map<String, dynamic> toJson() => _$SupportChatMessageToJson(this);

  @override
  bool operator ==(Object other) {
    if (other is SupportChatMessage) {
      return id == other.id;
    } else {
      return false;
    }
  }

  @override
  int get hashCode => id.hashCode;

  @override
  int compareTo(other) {
    return sendTime.compareTo(other.sendTime);
  }
}
