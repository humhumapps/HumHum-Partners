import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/validators/validation_rule.dart';
import 'package:sprintf/sprintf.dart';

class PasswordValidator extends ValidationRule {
  final bool isRequired;
  final int minimumLength;
  final int maximumLength;
  final bool containOneLetter;
  final BuildContext context;

  PasswordValidator(this.isRequired, this.minimumLength, this.maximumLength, this.containOneLetter, this.context);

  @override
  String? validate(String? input) {
    if (isRequired && input?.isNotEmpty != true) {
      return AppTr.of(context).text("error_required");
    }

    if (!isRequired && input?.isNotEmpty != true) {
      return null;
    }

    int length = input!.length;

    if (length < minimumLength) {
      return sprintf(AppTr.of(context).text("error_minimum_characters"), [minimumLength]);
    }

    if (length > maximumLength) {
      return sprintf(AppTr.of(context).text("error_maximum_characters"), [maximumLength]);
    }

    if (containOneLetter && !RegExp("[a-zA-Z]").hasMatch(input)) {
      return AppTr.of(context).text("error_one_letter");
    }

    return null;
  }
}
