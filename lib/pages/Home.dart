import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child:  Container(
            height: double.maxFinite,
            width: double.maxFinite,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/background.jpg"),
                fit: BoxFit.cover
              )
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 3,
                    children: [
                      Icon(
                        Icons.location_pin,
                        size: 20,
                        color:Colors.white
                      ),
                      Text(
                        "Choice Location",
                        style:TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        )
                      )
                    ],
                  ),
                  Text(
                    "10.00 PM",
                    style:TextStyle(
                      fontSize: 32.00,
                      fontWeight: FontWeight.w500,
                      color:Colors.white
                    )
                  ),
                ],
              ),
            ),
          ),
        ),
      );   
  }
}