import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class SectionWidget extends StatelessWidget {
  const SectionWidget({super.key, required this.sectionTitle});

  final String sectionTitle;

  @override
  Widget build(BuildContext context) {
    return Text(
      sectionTitle,
      style: AppTextStyles.grey12Color18ExtraBold,
      textAlign: TextAlign.start,
    );
  }
}
