import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_style.dart';

class SebhaTab extends StatefulWidget {
  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int _counter = 0;
  String zikr = 'سبحان الله';
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      spacing: height * 0.04,
      children: [
        Text(
          "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
          style: AppStyle.bold40White
        ),
        Stack(
          children:[
            Center(child: Image.asset(AppAssets.sebhaItem)),
            InkWell(
              onTap: (){
                _counter++;

                if(_counter > 0&&_counter <= 33){
                  zikr = "سبحان الله";
                }else if(_counter > 33&&_counter <= 66){
                  zikr = "الحمد لله";
                }else if(_counter > 66&&_counter < 99 ){
                  zikr = "الله اكبر";
                }else if(_counter > 99){
                  zikr = "سبحان الله";
                  _counter = 0;
                }
                setState(() {

                });

              },
              child: Padding(
                padding: EdgeInsets.only(top: height * 0.075),
                child: AnimatedRotation(
                turns: _counter/33,
                duration: const Duration(milliseconds: 300),
                child: Center(child: Image.asset(AppAssets.sebhaBody)),),
              ),
            ),
            Padding(
              padding:  EdgeInsets.only(top: height * 0.22),
              child: Column(
                spacing: height * 0.01,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(child: Text(zikr,style: AppStyle.bold40White,)),
                  Center(child: Text("$_counter",style: AppStyle.bold40White,))
                ],
              ),
            )
          ]
        ),
      ],
    );
  }
}
