import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_style.dart';

import '../../../../../../core/app_colors.dart';

class AzkarWid extends StatelessWidget {
  String azkarImage;
  String azkarName;
   AzkarWid({super.key,required this.azkarImage,required this.azkarName});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: (){},
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: width*0.03,vertical: height*0.01),
        child: Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(20),
              border: BoxBorder.all(
                width: 2,
                color: AppColors.gold,
              )
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(azkarImage),
                Text(azkarName,style: AppStyle.bold20Gold.copyWith(color: AppColors.white),)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
