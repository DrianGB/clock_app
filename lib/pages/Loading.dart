
import 'package:card_app/services/serviceClock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart' as spin;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:card_app/utils/variableGlobal.dart';

class Loading extends StatefulWidget{
  @override
  State<Loading> createState() => _Loading();
}

class _Loading extends State<Loading>{
  final SharedPreferencesAsync _pref = SharedPreferencesAsync();

  String time = "";

  void timeConfiguration() async {
    String? locationBefore = await _pref.getString(Prefkey.location); 
    ServiceClock serviceClock = (locationBefore == null) ? ServiceClock():ServiceClock(locationBefore);

    Map<String,dynamic>? resultTime = await serviceClock.getClock();

    setState(() {
      time = resultTime?["utc_offset"];
    });
  }
  
  @override
  void initState(){
    timeConfiguration();

    ServiceClock serviceClock = ServiceClock();

    serviceClock.getClock()
      .then((value){
        setState((){
          time = value?["datetime"];
        });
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

