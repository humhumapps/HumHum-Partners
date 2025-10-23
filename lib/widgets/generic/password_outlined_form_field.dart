import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/validators/validation_rule.dart';

class PasswordOutlinedFormField extends StatefulWidget {
  final String text;
  final TextEditingController controller;
  final ValidationRule? validator;
  final FormFieldSetter<String> onChanged;
  final FormFieldSetter<String> onSaved;
  final TextInputAction action;
  final bool enabled;
  final bool enableSuggestions;
  final bool autoCorrect;
  final Widget? prefix;
  final TextStyle? labelStyle;
  final int? maxLength;
  final FocusNode? focusNode;
  final FocusNode? nextWidgetFocusNode;

  const PasswordOutlinedFormField(
    this.text,
    this.controller,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.action, {
    this.enabled = true,
    this.enableSuggestions = true,
    this.autoCorrect = true,
    this.prefix,
    this.labelStyle,
    this.maxLength,
    this.focusNode,
    this.nextWidgetFocusNode,
    Key? key,
  }) : super(key: key);

  @override
  _PasswordOutlinedFormField createState() => _PasswordOutlinedFormField();
}

class _PasswordOutlinedFormField extends State<PasswordOutlinedFormField> {
  late bool _isVisible;

  @override
  void initState() {
    super.initState();

    _isVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      keyboardType: TextInputType.visiblePassword,
      obscureText: !_isVisible,
      controller: widget.controller,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primary,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.accent,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.redAccent,
          ),
        ),
        labelText: widget.text,
        labelStyle: widget.labelStyle,
        focusColor: AppColors.accent,
        filled: true,
        fillColor: AppColors.greyBackground,
        prefixIcon: widget.prefix,
        suffixIcon: IconButton(
          icon: Icon(_isVisible ? Icons.visibility : Icons.visibility_off,
              color: Colors.white),
          onPressed: () {
            setState(() {
              _isVisible = !_isVisible;
            });
          },
        ),
      ),
      validator: (input) => widget.validator?.validate(input),
      onSaved: widget.onSaved,
      onChanged: widget.onChanged,
      onEditingComplete: () {
        if (widget.action == TextInputAction.next) {
          widget.nextWidgetFocusNode?.requestFocus();
        } else if (widget.action == TextInputAction.done) {
          FocusScope.of(context).unfocus();
        }
      },
      textInputAction: widget.action,
      enableSuggestions: widget.enableSuggestions,
      autocorrect: widget.autoCorrect,
      maxLength: widget.maxLength,
      onTap: () {
        if (widget.controller.selection ==
            TextSelection.fromPosition(
                TextPosition(offset: widget.controller.text.length - 1))) {
          widget.controller.selection = TextSelection.fromPosition(
              TextPosition(offset: widget.controller.text.length));
        }
      },
    );
  }
}
