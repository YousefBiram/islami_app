import 'package:flutter/cupertino.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_style.dart';
import 'package:islami_app/model/quran_res.dart';

class SuraItem extends StatelessWidget {
  int index;
   SuraItem({super.key,required this.index});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Row(
      spacing: width *0.06,
      children: [
        Stack(
          alignment: Alignment.center,
            children: [
              Image.asset(AppAssets.suraFrame),
              Text("${index+1}",style: AppStyle.bold20Gold.copyWith(color: AppColors.white),),
            ]
        ),
        Column(
          spacing: height *0.01,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(QuranRes.englishQuranSuraList[index],style: AppStyle.bold20Gold.copyWith(color: AppColors.white),),
            Text('${QuranRes.ayaNumberList[index]} Verses',style: AppStyle.bold14Black.copyWith(color: AppColors.white),)
          ],
        ),
        Spacer(),
        Text(QuranRes.arabicQuranSuraList[index],style: AppStyle.bold20Gold.copyWith(color: AppColors.white),)
      ],
    );
  }
}
