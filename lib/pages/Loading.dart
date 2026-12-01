
import 'package:card_app/services/serviceClock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart' as spin;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:card_app/utils/variableGlobal.dart';

class Loading extends StatefulWidget{
  const Loading({super.key});

  @override
  State<Loading> createState() => _Loading();
}

class _Loading extends State<Loading>{
  final SharedPreferencesAsync _pref = SharedPreferencesAsync();

  void timeConfiguration() async {
    String? locationBefore = await _pref.getString(Prefkey.location); 
    ServiceClock serviceClock = (locationBefore == null) ? ServiceClock():ServiceClock(locationBefore);

    Map<String,dynamic>? resultTime = await serviceClock.getClock();

    late int hoursOffset;

    DateTime date = DateTime.tryParse(resultTime?["datetime"]) ?? DateTime(0);
    hoursOffset = int.tryParse(((resultTime?["utc_offset"] ?? "0") as String).substring(1,3)) ?? 0;
    date = date.add(Duration(hours: hoursOffset));

    Navigator.pushReplacementNamed(context, "/Home",arguments: {
      "location": locationBefore ?? "/Asia/Jakarta",
      "datetime": date.toString()
    });
  }
  
  @override
  void initState(){
    super.initState();
    timeConfiguration();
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

