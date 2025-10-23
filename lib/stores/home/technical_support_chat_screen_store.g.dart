// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technical_support_chat_screen_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TechnicalSupportChatScreenStore
    on TechnicalSupportChatScreenBase, Store {
  late final _$isOnlineAtom =
      Atom(name: 'TechnicalSupportChatScreenBase.isOnline', context: context);

  @override
  bool get isOnline {
    _$isOnlineAtom.reportRead();
    return super.isOnline;
  }

  @override
  set isOnline(bool value) {
    _$isOnlineAtom.reportWrite(value, super.isOnline, () {
      super.isOnline = value;
    });
  }

  late final _$isConnectingAtom = Atom(
      name: 'TechnicalSupportChatScreenBase.isConnecting', context: context);

  @override
  bool get isConnecting {
    _$isConnectingAtom.reportRead();
    return super.isConnecting;
  }

  @override
  set isConnecting(bool value) {
    _$isConnectingAtom.reportWrite(value, super.isConnecting, () {
      super.isConnecting = value;
    });
  }

  late final _$isSendingAtom =
      Atom(name: 'TechnicalSupportChatScreenBase.isSending', context: context);

  @override
  bool get isSending {
    _$isSendingAtom.reportRead();
    return super.isSending;
  }

  @override
  set isSending(bool value) {
    _$isSendingAtom.reportWrite(value, super.isSending, () {
      super.isSending = value;
    });
  }

  late final _$textMessageAtom = Atom(
      name: 'TechnicalSupportChatScreenBase.textMessage', context: context);

  @override
  String get textMessage {
    _$textMessageAtom.reportRead();
    return super.textMessage;
  }

  @override
  set textMessage(String value) {
    _$textMessageAtom.reportWrite(value, super.textMessage, () {
      super.textMessage = value;
    });
  }

  late final _$messagesAtom =
      Atom(name: 'TechnicalSupportChatScreenBase.messages', context: context);

  @override
  ObservableSet<SupportChatMessage> get messages {
    _$messagesAtom.reportRead();
    return super.messages;
  }

  @override
  set messages(ObservableSet<SupportChatMessage> value) {
    _$messagesAtom.reportWrite(value, super.messages, () {
      super.messages = value;
    });
  }

  late final _$TechnicalSupportChatScreenBaseActionController =
      ActionController(
          name: 'TechnicalSupportChatScreenBase', context: context);

  @override
  void setIsOnline(bool isOnline) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.setIsOnline');
    try {
      return super.setIsOnline(isOnline);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setIsSending(bool isSending) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.setIsSending');
    try {
      return super.setIsSending(isSending);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setTextMessage(String textMessage) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.setTextMessage');
    try {
      return super.setTextMessage(textMessage);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addMessages(List<SupportChatMessage> messages, bool clear) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.addMessages');
    try {
      return super.addMessages(messages, clear);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearMessages() {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.clearMessages');
    try {
      return super.clearMessages();
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addMessage(SupportChatMessage message) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.addMessage');
    try {
      return super.addMessage(message);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeMessage(SupportChatMessage message) {
    final _$actionInfo = _$TechnicalSupportChatScreenBaseActionController
        .startAction(name: 'TechnicalSupportChatScreenBase.removeMessage');
    try {
      return super.removeMessage(message);
    } finally {
      _$TechnicalSupportChatScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isOnline: ${isOnline},
isConnecting: ${isConnecting},
isSending: ${isSending},
textMessage: ${textMessage},
messages: ${messages}
    ''';
  }
}
