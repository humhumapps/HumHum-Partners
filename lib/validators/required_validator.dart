import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/validators/validation_rule.dart';

class RequiredValidator extends ValidationRule {
  final BuildContext context;

  RequiredValidator(this.context);

  @override
  String? validate(String? input) {
    bool isValid = input?.isNotEmpty == true;

    return isValid ? null : AppTr.of(context).text("error_required");
  }
}
