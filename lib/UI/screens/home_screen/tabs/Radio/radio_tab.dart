import 'package:flutter/material.dart';
import 'package:islami_app/UI/screens/home_screen/tabs/Radio/widegts/radio_list.dart';
import 'package:islami_app/core/app_colors.dart';

class RadioTab extends StatefulWidget{
  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return DefaultTabController(
      length: 2,
      child:
        Column(
          children: [
            Container(
              height: height*0.043,
              margin: EdgeInsets.symmetric(horizontal: width*0.035),
              decoration: BoxDecoration(
                color: AppColors.ff,
                borderRadius: BorderRadius.circular(16)
              ),
              child: TabBar(
                labelColor: Colors.black,
                unselectedLabelColor: AppColors.white,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: AppColors.transparent,
                  indicator: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  indicatorColor: AppColors.gold,
                  tabs: [
                    Text("Radio",style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(400),
                    ),),
                    Text("Reciters",style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(400),

                    ),),
                  ]
              ),
            ),
            SizedBox(
              height: height*0.01,
            ),
            Expanded(
              child: TabBarView(children: [
                ListView(
                  children: [
                    RadioList(audioName: 'Radio Ibrahim Al-Akdar',),
                    RadioList(audioName: 'Radio Al-Qaria Yassen',),
                    RadioList(audioName: "Radio Ahmed Al-trabulsi",),
                    RadioList(audioName: "Radio Addokali Mohammad Alalim",),
                    RadioList(audioName: "Radio Addokali Mohammad Alalim",),
                    RadioList(audioName: "Radio Addokali Mohammad Alalim",),
                    RadioList(audioName: 'Radio Ibrahim Al-Akdar',),
                    RadioList(audioName: 'Radio Al-Qaria Yassen',),
                    RadioList(audioName: "Radio Ahmed Al-trabulsi",),
                    RadioList(audioName: "Radio Addokali Mohammad Alalim",),
                    RadioList(audioName: "Radio Addokali Mohammad Alalim",),
                    RadioList(audioName: "Radio Addokali Mohammad Alalim",),

                  ],
               ),
                ListView(children: [
                  RadioList(audioName: "Ibrahim Al-Akdar"),
                  RadioList(audioName: "Akram Alalaqmi"),
                  RadioList(audioName: "Majed Al-Enezi"),
                  RadioList(audioName: "Malik shaibat Alhamed"),
                  RadioList(audioName: "Malik shaibat Alhamed"),
                  RadioList(audioName: "Malik shaibat Alhamed"),
                  RadioList(audioName: "Ibrahim Al-Akdar"),
                  RadioList(audioName: "Akram Alalaqmi"),
                  RadioList(audioName: "Majed Al-Enezi"),
                  RadioList(audioName: "Malik shaibat Alhamed"),
                  RadioList(audioName: "Malik shaibat Alhamed"),
                  RadioList(audioName: "Malik shaibat Alhamed"),
                ]),


              ]),
            )
          ],
        ),
    );
  }
}