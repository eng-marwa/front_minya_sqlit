import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';
import 'package:front_minya_sqlit/resources/app_icons.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(backgroundColor: AppColors.whiteColor,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(AppIcons.menu),
          Text('ToDo', style: AppTextStyles.grey12Color18ExtraBold),
          // SvgPicture.asset(AppIcons.notifications),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
