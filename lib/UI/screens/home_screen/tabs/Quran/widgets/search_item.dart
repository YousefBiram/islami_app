import 'package:flutter/material.dart';

import '../../../../../../core/app_assets.dart';
import '../../../../../../core/app_colors.dart';
import '../../../../../../core/app_style.dart';

class SearchItem extends StatelessWidget {
  const SearchItem({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: AppStyle.bold16Gold.copyWith(color: AppColors.white),
      cursorColor: AppColors.gold,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        prefixIcon: ImageIcon(
          AssetImage(AppAssets.icQuran),
          color: AppColors.gold,
        ),
        hintText: 'Sura Name',
        hintStyle: AppStyle.bold16Gold.copyWith(color: AppColors.white),
      ),
    );
  }
}
