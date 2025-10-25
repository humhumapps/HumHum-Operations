import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humhum_admin/misc/app_theme.dart';
import 'package:humhum_admin/validators/validation_rule.dart';

class OutlinedFormField extends StatefulWidget {
  final String text;
  final String? initialValue;
  final ValidationRule? validator;
  final FormFieldSetter<String> onChanged;
  final FormFieldSetter<String> onSaved;
  final TextInputAction action;
  final TextInputType textInputType;
  final String? hintText;
  final TextEditingController? controller;
  final bool enabled;
  final bool enableSuggestions;
  final bool autoCorrect;
  final bool hideCounterText;
  final Widget? prefix;
  final Widget? suffix;
  final TextStyle? labelStyle;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final FocusNode? nextWidgetFocusNode;

  const OutlinedFormField(
    this.text,
    this.initialValue,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.action,
    this.textInputType, {
    this.hintText,
    this.controller,
    this.enabled = true,
    this.enableSuggestions = true,
    this.autoCorrect = true,
    this.hideCounterText = false,
    this.prefix,
    this.suffix,
    this.labelStyle,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.focusNode,
    this.nextWidgetFocusNode,
    Key? key,
  }) : super(key: key);

  @override
  State<OutlinedFormField> createState() => _OutlinedFormField();
}

class _OutlinedFormField extends State<OutlinedFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      keyboardType: widget.textInputType,
      initialValue: widget.initialValue,
      controller: widget.controller,
      inputFormatters: widget.inputFormatters,
      textAlignVertical: TextAlignVertical.top,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: AppTheme.primary,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: AppTheme.accent,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.redAccent,
          ),
        ),
        labelText: widget.text,
        labelStyle: widget.labelStyle,
        focusColor: AppTheme.accent,
        filled: true,
        fillColor: AppTheme.greyBackground,
        prefixIcon: widget.prefix,
        suffixIcon: widget.suffix,
        counter: widget.hideCounterText ? const SizedBox(height: 0) : null,
        hintText: widget.hintText,
      ),
      validator: (input) => widget.validator?.validate(input),
      onSaved: widget.onSaved,
      onChanged: widget.onChanged,
      onEditingComplete: () {
        if (widget.action == TextInputAction.next) {
          if (widget.nextWidgetFocusNode != null) {
            widget.nextWidgetFocusNode?.requestFocus();
          } else {
            FocusScope.of(context).nextFocus();
          }
        } else if (widget.action == TextInputAction.done) {
          FocusScope.of(context).unfocus();
        }
      },
      textInputAction: widget.action,
      enableSuggestions: widget.enableSuggestions,
      autocorrect: widget.autoCorrect,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
    );
  }
}
