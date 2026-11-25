
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart' as spin;

class Loading extends StatefulWidget{
  @override
  State<Loading> createState() => _Loading();
}

class _Loading extends State<Loading>{

  @override
  void initState() async {
    Future.delayed(Duration(seconds: 5),(){
      Navigator.pushReplacementNamed(context, "/Home");
    });
  }

  @override
  Widget build(BuildContext build){
    return Scaffold(
      backgroundColor: Colors.blue[800],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            spin.SpinKitCubeGrid(
              size: 60,
              color: Colors.white,
            ),
            SizedBox(height:40),
            Text(
              "Adriansyah App Clock",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold
              )
            )
          ]
        ),
      ),
    );
  }
}

