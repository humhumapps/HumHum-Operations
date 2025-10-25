import 'package:flutter/material.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/validators/validation_rule.dart';

class RequiredValidator extends ValidationRule {
  final BuildContext context;

  RequiredValidator(this.context);

  @override
  String? validate(String? input) {
    bool isValid = input?.isNotEmpty == true;

    return isValid ? null : AppTr.of(context).errorRequired;
  }
}
