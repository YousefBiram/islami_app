import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_routes.dart';

import '../../../core/app_style.dart';
import 'intro_page.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        spacing: height * 0.06,
        children: [
          SafeArea(child: Image.asset(AppAssets.islami)),
          Expanded(
            child: IntroductionScreen(

              globalBackgroundColor: AppColors.black,
              dotsDecorator: DotsDecorator(
                activeColor: AppColors.gold,
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(27)
                ),
                activeSize: Size(18, 7),
              ),
              showBackButton: true,
              done: Text("Done",style: AppStyle.bold16Gold,),
              back:  Text("BacK",style: AppStyle.bold16Gold,),
              next:  Text("Next",style: AppStyle.bold16Gold),
              pages: [
                introPage(title: 'Welcome To Islami App', body: '', image: AppAssets.frame1),
                introPage(title: 'Welcome To Islami', body: 'We Are Very Excited To Have You In Our Community', image: AppAssets.frame2),
                introPage(title: 'Reading the Quran', body: 'Read, and your Lord is the Most Generous', image: AppAssets.frame3),
                introPage(title: 'Bearish', body: 'Praise the name of your Lord, the Most High', image: AppAssets.frame4),
                introPage(title: 'Holy Quran Radio', body: 'You can listen to the Holy Quran Radio through the application for free and easily', image: AppAssets.frame5),
              ],
              onDone: () {
                Navigator.pushNamed(context, AppRoutes.homeRouteName);
              },
            ),
          ),
        ],
      ),
    );
  }
}
