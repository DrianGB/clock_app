import 'package:flutter/material.dart';

class ChoiceLocation extends StatefulWidget{

  @override
  State<ChoiceLocation> createState() => _ChoiceLocation();
  
}

class _ChoiceLocation extends State<ChoiceLocation>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Choice Location",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500
          ),
        ),
        backgroundColor: Colors.blue[800],
        iconTheme: IconThemeData(
          color: Colors.white
        ),
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (build,index){
            return ListTile(
              leading: const CircleAvatar(
                
              ),
            );
          },
        ),
    );   
  }
}