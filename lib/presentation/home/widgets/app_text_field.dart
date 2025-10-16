import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({super.key, required this.label, required this.hint, required this.controller});

  final String label;
  final String hint;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.grey49Color16Bold),
        SizedBox(height: 5),
        TextFormField(validator: (value) => value!.isEmpty ? 'Required' : null,
          controller: controller,
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.purple9CColor),
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
      ],
    );
  }
}
