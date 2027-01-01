import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/texts.dart';

class NumberField extends StatelessWidget {
  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.unit,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String unit;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: kCardTitle,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(labelText: label, suffixText: unit),
      validator: validator,
    );
  }
}
