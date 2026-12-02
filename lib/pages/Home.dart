import 'dart:async';
import 'dart:collection';

import 'package:card_app/models/location.dart';
import 'package:card_app/services/serviceClock.dart';
import 'package:card_app/utils/variableGlobal.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget{
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home>{

  final SharedPreferencesAsync _pref = SharedPreferencesAsync();

  Map<String,dynamic>? args;
  String time = "00.00 PM";
  DateTime dateTimeBefore = DateTime.now();
  DateTime? dateNow;
  String location = "Empty";
  String country = "Empty";
  String place = "Empty";
  Timer? timerNow;
  double radius = 25;
  String urlImage = "";



  @override
  void initState() {
    super.initState();
    
  }

  void timerMinute(DateTime now){
    if(timerNow != null){
      timerNow!.cancel();
    }
    timerNow = Timer.periodic(Duration(seconds: 10),(minute){
      setState((){
        Duration differenceTime = DateTime.now().difference(dateTimeBefore);
        time = DateFormat.jm().format(now.add(differenceTime));
      });
    });
  }

  bool _isNotFirst = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if(_isNotFirst) return;
    _isNotFirst = true;
    args = ModalRoute.of(context)?.settings.arguments as Map<String,dynamic>?;

    dateNow = DateTime.tryParse(args?["datetime"] ?? "");
    location = args?["location"] ?? "Empty";

    timerSetUI(
      dateNow: dateNow,
      location: location
    );
  }

  void timerSetUI({DateTime? dateNow, String location = ""}){
    // Set image to ClipOval
    urlImage = (DataLocation.location[location] ?? Location("","","")).flagNetwork;

    List<String> listLocation = List.from(location
                              .split("/")
                              .where((value) => (value.trim() != ""))
                            );

    setState((){
      if(dateNow != null){
        time = DateFormat.jm().format(dateNow);
      }
      if(listLocation.length == 2){
        Location locationNow = DataLocation.location[location] ?? Location("Empty","Empty","Empty");

        country = locationNow.country;
        place = locationNow.location;
      }
    });

    // timer every minute
    if(dateNow != null){
      timerMinute(dateNow);
    } 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child:  Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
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
                        TextButton.icon(onPressed: () async {
                            await Navigator.pushNamed(context, "/ChoiceLocation");
                
                            String? location = await _pref.getString(Prefkey.location);
                            ServiceClock service = (location == null || location.trim() == "") ? ServiceClock():ServiceClock(location);
                            
                            Map<String, dynamic>? resultTime = await service.getClock();
                
                            DateTime date = DateTime.tryParse(resultTime?["datetime"]) ?? DateTime(0);
                            var hoursOffset = int.tryParse(((resultTime?["utc_offset"] ?? "0") as String).substring(1,3)) ?? 0;
                            date = date.add(Duration(hours: hoursOffset));
                
                            timerSetUI(
                              dateNow: date,
                              location: location ?? ""
                            );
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
                          "$time",
                          style:TextStyle(
                            fontSize: 32.00,
                            fontWeight: FontWeight.w500,
                            color:Colors.white
                          )
                        ),
                        SizedBox(height:15),
                        Text(
                          "$place in $country",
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
              Align(
                alignment: Alignment.topLeft,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: CircleAvatar(
                      radius: radius,
                      backgroundColor: Colors.grey.shade200,
                      child: ClipOval(
                        child: (urlImage.trim() == "") ? 
                        Icon(Icons.error, size: radius) : 
                        Image.network(
                            urlImage,
                            fit: BoxFit.cover,
                            height: radius * 2,
                            width: radius * 2,
                            errorBuilder: (buildContext, object, track) => Icon(Icons.error, size: radius),
                          )
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );   
  }
}