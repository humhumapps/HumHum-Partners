import 'package:humhum_partner/misc/date_time_formatter.dart';
import 'package:humhum_partner/models/data/support_chat_message.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_chat.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@DateTimeConverter()
class SupportChat {
  final String id;

  final String employeeId;

  final List<SupportChatMessage> messages;

  final DateTime createdAt;

  final DateTime updatedAt;

  SupportChat(this.id, this.employeeId, this.messages, this.createdAt, this.updatedAt);

  factory SupportChat.fromJson(Map<String, dynamic> json) => _$SupportChatFromJson(json);

  Map<String, dynamic> toJson() => _$SupportChatToJson(this);
}
