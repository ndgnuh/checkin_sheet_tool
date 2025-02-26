import 'package:flutter/material.dart';

class EzTextInput extends StatelessWidget {
  final String? label;
  final String? placeholder;
  final String? value;
  final ValueChanged<String?>? onSubmitted;
  final bool multiline;
  final void Function()? onTap;
  final TextInputType? keyboardType;
  final bool enabled;
  final bool readOnly;

  const EzTextInput({
    super.key,
    this.label,
    this.keyboardType,
    this.multiline = false,
    this.enabled = true,
    this.readOnly = true,
    this.onTap,
    this.placeholder,
    this.value,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      enabled: enabled,
      readOnly: readOnly,
      maxLines: multiline ? null : 1,
      keyboardType: multiline ? TextInputType.multiline : keyboardType,
      onSubmitted: onSubmitted,
      onTap: onTap,
      controller: TextEditingController(text: value),
      decoration: InputDecoration(
        hintText: placeholder,
        labelText: label,
        floatingLabelBehavior: switch (placeholder) {
          null => FloatingLabelBehavior.auto,
          _ => FloatingLabelBehavior.always
        },
      ),
    );
  }
}
