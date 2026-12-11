import 'package:flutter/cupertino.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/app_style.dart';


PageViewModel introPage({
  required String title,
  required String body,
  required String image,
}) {
  return PageViewModel(
    title: title,
    body: body,
    image: Image.asset(image,width: double.infinity,fit: BoxFit.contain,),
    decoration: PageDecoration(
      imageFlex: 5,
      bodyFlex: 2,
      titleTextStyle: AppStyle.bold24Gold,
      bodyTextStyle: AppStyle.bold20Gold,
    )
  );
}
