import 'package:flutter/material.dart';

import '../../../../../../core/app_assets.dart';
import '../../../../../../core/app_colors.dart';
import '../../../../../../core/app_style.dart';

class MostRecent extends StatelessWidget {
  const MostRecent({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: height * 0.01,
      children: [
        Text(
          "Most Recently ",
          style: AppStyle.bold16Gold.copyWith(color: AppColors.white),
        ),
        SizedBox(
          height: height * 0.16,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context,index) {
              return Padding(
                padding:  EdgeInsets.symmetric(horizontal: width* 0.01),
                child: Container(
                  padding:  EdgeInsets.symmetric(horizontal: width* 0.04),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(20)
                  ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Al-Anbiya",style: AppStyle.bold24Black,),
                        Text("الأنبياء",style: AppStyle.bold24Black,),
                        Text("112 Verses",style: AppStyle.bold14Black,)
                      ],
                    ),
                    Image.asset(AppAssets.mrImage)
                  ],
                ),),
              );
            } ,itemCount: 20, 
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: height * 0.02);
          },
            
          ),
        ),
      ],
    );
  }
}
