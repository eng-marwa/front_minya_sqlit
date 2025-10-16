import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:front_minya_sqlit/resources/app_icons.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          'https://img.freepik.com/premium-vector/vector-illustration-about-concept-no-items-found-no-results-found_675567-6643.jpg',
          width: 150,),
        SizedBox(height: 16),
        Text(
          'No tasks yet',
          style: AppTextStyles.greyA6Color16Bold,
        ),
      ],
    );
  }
}
