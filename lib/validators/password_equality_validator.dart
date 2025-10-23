import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/validators/validation_rule.dart';

class PasswordEqualityValidator extends ValidationRule {
  final bool isRequired;
  final String Function() source;
  final BuildContext context;

  PasswordEqualityValidator(this.isRequired, this.source, this.context);

  @override
  String? validate(String? input) {
    if (isRequired && source().isNotEmpty != true) {
      return AppTr.of(context).text("error_required");
    }

    if (!isRequired && source().isNotEmpty != true) {
      return null;
    }

    if (source().isNotEmpty != true || source() != input) {
      return AppTr.of(context).text("error_confirm_password");
    }

    return null;
  }
}
