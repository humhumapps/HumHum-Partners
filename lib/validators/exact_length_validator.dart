import 'package:humhum_partner/validators/validation_rule.dart';

class ExactLengthValidator extends ValidationRule {
  final bool isRequired;
  final int exactLength;
  final String errorMessage;

  ExactLengthValidator({
    this.isRequired = true,
    required this.exactLength,
    required this.errorMessage,
  });

  @override
  String? validate(String? input) {
    if (!isRequired && input?.isNotEmpty != true) return null;

    return input?.length == exactLength ? null : errorMessage;
  }
}
