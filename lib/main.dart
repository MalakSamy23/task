import 'package:flutter/material.dart';
import 'package:task/Explore_Egypt.dart';
import 'package:task/Whats_App.dart';

void main(){
  runApp(MyApp());


}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Screen2(),
    );
  }
}