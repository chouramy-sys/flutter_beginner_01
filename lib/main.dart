import 'package:flutter/material.dart';
import 'package:flutter_beginner_01/screen/ScreenHome.dart';
import 'package:flutter_beginner_01/screen/chart_screen.dart';
import 'package:flutter_beginner_01/screen/logInScreen.dart';

void  main(){
  runApp(Root());

}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: logInScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
