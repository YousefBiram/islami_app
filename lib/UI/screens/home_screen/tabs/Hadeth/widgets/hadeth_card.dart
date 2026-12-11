import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_style.dart';

import '../../../../../../core/app_assets.dart';

class HadethCard extends StatelessWidget {
  String title;
  String content;
  VoidCallback? onTap;
   HadethCard({super.key,required this.title,required this.content,this.onTap});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Stack(
          children: [
            Expanded(child: Image.asset(AppAssets.hadethCard)),
            Container(
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 1,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding:  EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height*0.05),
                    child: Column(
                      spacing: height * 0.01,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(title,style: AppStyle.bold24Black),
                        SizedBox(
                          height: height * 0.015,
                        ),
                        Text(content,style: AppStyle.bold16Gold.copyWith(
                            color: AppColors.black
                        ),
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ]
      ),
    );
  }
}
