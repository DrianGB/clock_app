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
                fit: BoxFit.fill
              )
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(onPressed: (){
                      Navigator.pushNamed(context, "/ChoiceLocation");
                    }, 
                    label: Text(
                      "Choice Location",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize:15,
                        fontWeight: FontWeight.w400
                      )
                    ),
                    icon: Icon(
                          Icons.location_pin,
                          size: 20,
                          color:Colors.white
                        ),
                  )
                  ,
                  SizedBox(height:5),
                  Text(
                    "10.00 PM",
                    style:TextStyle(
                      fontSize: 32.00,
                      fontWeight: FontWeight.w500,
                      color:Colors.white
                    )
                  ),
                  SizedBox(height:15),
                  Text(
                    "Indonesian in Java",
                    style: TextStyle(
                      color:Colors.white,
                      fontSize:15,
                      fontWeight: FontWeight.w400
                    )
                  )
                ],
              ),
            ),
          ),
        ),
      );   
  }
}