import 'package:flutter/material.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/validators/validation_rule.dart';

class EmailValidator extends ValidationRule {
  final String emailRegex = "[a-zA-Z0-9\\+\\.\\_\\%\\-\\+]{1,256}"
      "\\@"
      "[a-zA-Z0-9][a-zA-Z0-9\\-]{0,64}"
      "("
      "\\."
      "[a-zA-Z0-9][a-zA-Z0-9\\-]{0,25}"
      ")+";

  final bool isRequired;
  final BuildContext context;

  EmailValidator(this.isRequired, this.context);

  @override
  String? validate(String? input) {
    if (isRequired && input?.isNotEmpty != true) {
      return AppTr.of(context).errorRequired;
    }

    if (!isRequired && input?.isNotEmpty != true) {
      return null;
    }

    bool didMatch = RegExp(emailRegex).hasMatch(input!);

    return didMatch ? null : AppTr.of(context).errorEmail;
  }
}
