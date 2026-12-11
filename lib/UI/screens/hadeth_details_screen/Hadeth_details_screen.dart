import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_style.dart';
import 'package:islami_app/model/hadeth_model.dart';

import '../../../core/app_assets.dart';

class HadethDetailsScreen extends StatefulWidget {
  const HadethDetailsScreen({super.key});

  @override
  State<HadethDetailsScreen> createState() => _HadethDetailsScreenState();
}

class _HadethDetailsScreenState extends State<HadethDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as List<Object>;
    final hadeth = args[0] as HadethModel;
    final index = args[1] as int;
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: AppColors.gold,
            size: width * 0.07,
          ),
        ),
        backgroundColor: AppColors.black,
        centerTitle: true,
        title: Text(
          "Hadeth ${index+1}",
          style: AppStyle.bold24Gold,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: height * 0.02,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: width * 0.03,
              right: width * 0.03,
              top: height * 0.02,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.leftCorner),
                Text(
                  hadeth.title,
                  style: AppStyle.bold24Gold,
                ),
                Image.asset(AppAssets.rightCorner),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 1,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Text( hadeth.content.join(),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: AppStyle.bold20Gold,
                  ),
                );
              },
            ),
          ),
          Image.asset(AppAssets.bottomDecor),
        ],
      ),
    );
  }


}
