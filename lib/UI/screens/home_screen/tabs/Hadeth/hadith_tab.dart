import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Hadeth/widgets/hadeth_card.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_routes.dart';
import 'package:islami_app/model/hadeth_model.dart';

class HadithTab extends StatefulWidget {
  @override
  State<HadithTab> createState() => _HadithTabState();
}

class _HadithTabState extends State<HadithTab> {
  List<HadethModel> hadith = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getHadethContent();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return CarouselSlider.builder(
      itemCount: hadith.length,
      itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
          HadethCard(
            title: hadith[itemIndex].title,
            content: hadith[itemIndex].content.join(),
            onTap:(){
              Navigator.pushNamed(context, AppRoutes.hadethDetailsRouteName,arguments:[hadith[itemIndex],itemIndex] );
            } ,
          ),
      options: CarouselOptions(
        height: height * 0.66,
        enlargeCenterPage: true,
        viewportFraction: 0.7,
        autoPlay: false,
        enlargeFactor: 0.25,
      ),
    );
  }

  void getHadethContent() async {
    for (int i = 1; i <= 50; i++) {
      String hadethContent = await rootBundle.loadString(
        "assets/files/hadeth/h$i.txt",
      );
      List<String> hadethLine = hadethContent
          .split("\n");
      String hadethTitle = hadethLine[0];
      hadethLine.removeAt(0);

      HadethModel hadethModel = HadethModel(
        title: hadethTitle,
        content: hadethLine,
      );
      hadith.add(hadethModel);
    }
    setState(() {});

  }
}
