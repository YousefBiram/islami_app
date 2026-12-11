import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/time/widgets/azkar_wid.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_style.dart';

import '../../../../../core/app_colors.dart';

class TimeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      spacing: height * 0.02,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(AppAssets.timeImage),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text("16 Jul,", style: AppStyle.bold16White),
                        Text("2024", style: AppStyle.bold16White),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Pray Time", style: AppStyle.bold20Black),
                        Text("Tuesday", style: AppStyle.bold20Black),
                      ],
                    ),
                    Column(
                      children: [
                        Text("09 Muh,", style: AppStyle.bold16White),
                        Text("1446", style: AppStyle.bold16White),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: width * 0.065,right:  width * 0.065,top: height*0.035),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: height * 0.17,
                      enlargeCenterPage: true,
                      viewportFraction: 0.28,
                      autoPlay: false,
                      enlargeFactor: 0.14,
                      enableInfiniteScroll: false,
                      initialPage: 2,
                    ),
                    items: [
                      Stack(children: [
                        Image.asset(AppAssets.prayTime),
                        Padding(
                          padding:  EdgeInsets.only(top: height*0.01,left: width*0.017),
                          child: Column(
                            spacing: height*0.01,
                            children: [
                              Text("Fagr",style: AppStyle.bold16White,),
                              Text("01:04",style: AppStyle.bold40White.copyWith(
                                fontSize: 32
                              ),),
                              Text("PM",style: AppStyle.bold16White,),

                            ],
                          ),
                        )
                      ]
                      ),
                      Stack(children: [
                        Image.asset(AppAssets.prayTime),
                        Padding(
                          padding:  EdgeInsets.only(top: height*0.01,left: width*0.017),
                          child: Column(
                            spacing: height*0.01,
                            children: [
                              Text("Dhuhr",style: AppStyle.bold16White,),
                              Text("01:01",style: AppStyle.bold40White.copyWith(
                                  fontSize: 32
                              ),),
                              Text("PM",style: AppStyle.bold16White,),

                            ],
                          ),
                        )
                      ]
                      ),
                      Stack(children: [
                        Image.asset(AppAssets.prayTime),
                        Padding(
                          padding:  EdgeInsets.only(top: height*0.01,left: width*0.017),
                          child: Column(
                            spacing: height*0.01,
                            children: [
                              Text("ASR",style: AppStyle.bold16White,),
                              Text("04:38",style: AppStyle.bold40White.copyWith(
                                  fontSize: 32
                              ),),
                              Text("PM",style: AppStyle.bold16White,),

                            ],
                          ),
                        )
                      ]
                      ),
                      Stack(children: [
                        Image.asset(AppAssets.prayTime),
                        Padding(
                          padding:  EdgeInsets.only(top: height*0.01,left: width*0.017),
                          child: Column(
                            spacing: height*0.01,
                            children: [
                              Text("Maghrib",style: AppStyle.bold16White,),
                              Text("07:57",style: AppStyle.bold40White.copyWith(
                                  fontSize: 32
                              ),),
                              Text("PM",style: AppStyle.bold16White,),

                            ],
                          ),
                        )
                      ]
                      ),
                      Stack(children: [
                        Image.asset(AppAssets.prayTime),
                        Padding(
                          padding:  EdgeInsets.only(top: height*0.01,left: width*0.017),
                          child: Column(
                            spacing: height*0.01,
                            children: [
                              Text("Isha",style: AppStyle.bold16White,),
                              Text("09:57",style: AppStyle.bold40White.copyWith(
                                  fontSize: 32
                              ),),
                              Text("PM",style: AppStyle.bold16White,),

                            ],
                          ),
                        )
                      ]
                      ),

                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: width * 0.23),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("Next Pray - 02:32", style: AppStyle.bold16Black),
                      Icon(Icons.volume_off_rounded),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: width*0.04),
          child: Text("Azkar",style: AppStyle.bold16White,),
        ),
        Expanded(
          child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                childAspectRatio: 0.75
              ),
            children: [
              AzkarWid(azkarImage: AppAssets.azkarMasaa, azkarName: 'Evening Azkar',),
              AzkarWid(azkarImage: AppAssets.azkarSabah, azkarName: 'Morning Azkar',),
              AzkarWid(azkarImage: AppAssets.azkarSabah, azkarName: 'Waking Azkar',),
              AzkarWid(azkarImage: AppAssets.azkarMasaa, azkarName: 'Sleeping Azkar',),
            ],
          ),
        )
      ],
    );
  }
}
