import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Quran/widgets/sura_item.dart';
import 'package:islami_app/core/app_routes.dart';
import 'package:islami_app/model/quran_res.dart';

import '../../../../../../core/app_colors.dart';
import '../../../../../../core/app_style.dart';

class SuraList extends StatelessWidget {
  const SuraList({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Suras List",
          style: AppStyle.bold16Gold.copyWith(color: AppColors.white),
        ),
        SizedBox(height: height * 0.01),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(
                  AppRoutes.suraDetailsRouteName,
                  arguments: index,
                );
              },
              child: SuraItem(index: index),
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              color: AppColors.white,
              endIndent: width * 0.1,
              indent: width * 0.1,
            );
          },
          itemCount: QuranRes.englishQuranSuraList.length,
        ),
      ],
    );
  }
}
