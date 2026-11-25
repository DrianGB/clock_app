import 'package:card_app/pages/Home.dart';
import 'package:card_app/pages/ChoiceLocation.dart';
import 'package:card_app/pages/Loading.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyAppCard());
}



class MyAppCard extends StatefulWidget{

  MyAppCard({super.key});

  @override
  State<MyAppCard> createState() => _MyAppCardState();
}

class _MyAppCardState extends State<MyAppCard> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(      
      initialRoute: "/",
      routes: {
        "/": (context) => Loading(),
        "/Home": (context) => Home(),
        "/ChoiceLocation": (context) => ChoiceLocation()
      },
    );
  }
}



