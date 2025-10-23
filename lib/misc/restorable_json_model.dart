import 'dart:convert';

import 'package:flutter/material.dart';

class RestorableJsonModel<T> extends RestorableValue<T> {
  final T defaultValue;
  final T Function(Map<String, dynamic>) fromJson;

  RestorableJsonModel(this.defaultValue, this.fromJson);

  @override
  T createDefaultValue() => defaultValue;

  @override
  void didUpdateValue(T? oldValue) {
    if (oldValue == null || oldValue != value) notifyListeners();
  }

  @override
  T fromPrimitives(Object? data) {
    if (data == null) return defaultValue;

    return fromJson(jsonDecode(data as String));
  }

  @override
  Object? toPrimitives() {
    return jsonEncode(value);
  }
}
