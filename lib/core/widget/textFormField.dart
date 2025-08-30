import 'package:flutter/material.dart';
import 'package:flutter_nti/core/utils/color.dart';

class MyTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String? labelText;
  final Widget? suffixIcon;
  final bool obscureText;
  const MyTextFormField({
    super.key,
    required this.controller,
    this.validator,
    required this.labelText,
    this.suffixIcon,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      validator: validator,
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        suffixIcon: suffixIcon,
        labelStyle: TextStyle(color: AppColor.greuTextColor, fontSize: 13),
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.textFormFieldline),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.textFormFieldline),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.textFormFieldline),
        ),
      ),
    );
  }
}
