import 'package:flutter/material.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Hadeth/hadith_tab.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Quran/quran_tab.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Radio/radio_tab.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Sebha/sebha_tab.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/time/time_tab.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_style.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return HomeScreenState();
  }

}
class HomeScreenState extends State<HomeScreen>{
  int selectedIndex = 0;

  List<Widget> tabList = [
    QuranTab(),HadithTab(),SebhaTab(),RadioTab(),TimeTab(),
  ];
  List<String> bgImageList = [
    AppAssets.bgQuran,AppAssets.bgHadeth,AppAssets.bgSebha,AppAssets.bgRadio,AppAssets.bgTime,
  ];
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: Stack(
        children: [
          Image.asset(bgImageList[selectedIndex],width: double.infinity,height: double.infinity,fit: BoxFit.fill,),
          SafeArea(
            child: Column(
              children: [
                Center(child: Image.asset(AppAssets.islami)),
                Expanded(child: tabList[selectedIndex]),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColors.gold,
          selectedItemColor: AppColors.white,
          unselectedItemColor: AppColors.black,
          showUnselectedLabels: false,
          selectedLabelStyle: AppStyle.bold12Gold,
          currentIndex: selectedIndex,
          onTap: (index) {
            selectedIndex = index;
                setState(() {

                });
          },

          type: BottomNavigationBarType.fixed,
          items: [
            _bottomNavigationBar(icon: AppAssets.icQuran, label: 'Quran', width: width, height: height),
            _bottomNavigationBar(icon: AppAssets.icHadith, label: 'Hadeth', width: width, height: height),
            _bottomNavigationBar(icon: AppAssets.icSebha, label: 'Sebha', width: width, height: height),
            _bottomNavigationBar(icon: AppAssets.icRadio, label: 'Radio', width: width, height: height),
            _bottomNavigationBar(icon: AppAssets.icTime, label: 'Time', width: width, height: height),
          ]
      ),
    );
  }
  BottomNavigationBarItem _bottomNavigationBar({
    required String icon, required String label, required dynamic width, required dynamic height
  }){
    return BottomNavigationBarItem(
      icon: ImageIcon(AssetImage(icon)),
      label: label,
      activeIcon: Container(
        width: width * 0.13,
        height: height * 0.04,
        decoration: BoxDecoration(
          color: AppColors.ff,
          borderRadius: BorderRadiusGeometry.circular(66)
        ),
        child: ImageIcon(AssetImage(icon)),
      ),
    );
  }


}