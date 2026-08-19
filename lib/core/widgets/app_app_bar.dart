import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppAppBar extends AppBar {
  AppAppBar({
    super.key,
    required String titleText,
    super.actions,
  }) : super(
          title: Text(titleText),
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          elevation: 0,
        );
}
