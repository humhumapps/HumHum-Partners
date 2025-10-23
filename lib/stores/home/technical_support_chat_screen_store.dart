import 'package:humhum_partner/models/data/support_chat_message.dart';
import 'package:mobx/mobx.dart';

part 'technical_support_chat_screen_store.g.dart';

class TechnicalSupportChatScreenStore = TechnicalSupportChatScreenBase with _$TechnicalSupportChatScreenStore;

abstract class TechnicalSupportChatScreenBase with Store {
  @observable
  bool isOnline;

  @observable
  bool isConnecting = false;

  @observable
  bool isSending = false;

  @observable
  String textMessage = "";

  @observable
  ObservableSet<SupportChatMessage> messages = ObservableSet();

  TechnicalSupportChatScreenBase(this.isOnline);

  @action
  void setIsOnline(bool isOnline) {
    this.isOnline = isOnline;
  }

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setIsSending(bool isSending) {
    this.isSending = isSending;
  }

  @action
  void setTextMessage(String textMessage) {
    this.textMessage = textMessage;
  }

  @action
  void addMessages(List<SupportChatMessage> messages, bool clear) {
    if (clear) this.messages.clear();

    this.messages.addAll(messages);
  }

  @action
  void clearMessages() {
    messages.clear();
  }

  @action
  void addMessage(SupportChatMessage message) {
    messages.add(message);
  }

  @action
  void removeMessage(SupportChatMessage message) {
    messages.remove(message);
  }
}
