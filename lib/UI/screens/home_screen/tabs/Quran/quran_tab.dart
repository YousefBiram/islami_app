import 'package:flutter/material.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Quran/widgets/most_recent.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Quran/widgets/search_item.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Quran/widgets/sura_list.dart';


class QuranTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.03),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchItem(),
            SizedBox(height: height * 0.02),
            MostRecent(),
            SizedBox(height: height * 0.02),
            SuraList()
          ],
        ),
      ),
    );
  }
}
