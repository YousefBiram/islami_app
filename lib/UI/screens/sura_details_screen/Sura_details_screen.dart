import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_style.dart';
import 'package:islami_app/model/quran_res.dart';

import '../../../core/app_assets.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late int index;
  List<String> verses = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSuraContent(index).then((value) {
        setState(() => verses = value);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    index = ModalRoute.of(context)?.settings.arguments as int;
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
          QuranRes.englishQuranSuraList[index],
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
                  QuranRes.arabicQuranSuraList[index],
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
                  child: Text(
                    List.generate(
                        verses.length,
                        (index) => "${verses[index]}(${index + 1})",
                    ).join(),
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

  Future<List<String>> getSuraContent(int index) async {
    String suraContent = await rootBundle.loadString(
      "assets/files/sura/${index + 1}.txt",
    );
    return suraContent
        .split("\n")
        .where((e) => e.trim().isNotEmpty)
        .map((e) => e.trim())
        .toList();
  }
}
