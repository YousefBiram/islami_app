import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_style.dart';

import '../../../../../../core/app_colors.dart';

class RadioList extends StatefulWidget {
  String audioName;
  RadioList({super.key,required this.audioName});

  @override
  State<RadioList> createState() => _RadioListState();
}

class _RadioListState extends State<RadioList> {
  bool isPlayed = false;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
          margin: EdgeInsets.symmetric(horizontal: width*0.03,vertical: height*0.01),
          height: height*0.15,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Expanded(child:
              Image.asset(
                isPlayed
                    ?AppAssets.soundWave
                :AppAssets.mosque,
                width: double.infinity,
                fit: BoxFit.fill,
              )),
              Column(
                spacing: height*0.02,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(top: height*0.02),
                    child: Text(widget.audioName,style: AppStyle.bold20Gold.copyWith(color:Colors.black,),),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding:  EdgeInsets.only(left: width*0.13),
                        child: IconButton(onPressed: (){
                          setState(() {
                            isPlayed = !isPlayed;
                          });
                        },
                            icon: Icon(
                              isPlayed
                                  ?Icons.pause_rounded
                              :Icons.play_arrow_rounded,
                              size: 50,
                              color: Colors.black,
                            )
                        ),
                      ),
                      IconButton(onPressed: (){},
                          icon: Icon(Icons.volume_up_rounded,size: 40,color: Colors.black,)
                      )
                    ],
                  )
                ],
              )
            ],
          ),
        );
      }
}

