import 'package:flutter/material.dart';
import 'package:islami_app/UI/screens/hadeth_details_screen/Hadeth_details_screen.dart' hide SuraDetailsScreen;
import 'package:islami_app/UI/screens/intro_screen/intro_screen.dart';
import 'package:islami_app/UI/screens/sura_details_screen/Sura_details_screen.dart';

import 'UI/screens/home_screen/home_screen.dart';
import 'core/app_routes.dart';

void main (){
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName : (context)=> HomeScreen(),
        AppRoutes.introRouteName : (context)=> IntroScreen(),
        AppRoutes.suraDetailsRouteName : (context)=> SuraDetailsScreen(),
        AppRoutes.hadethDetailsRouteName : (context)=> HadethDetailsScreen(),



      },

    );
  }
}
