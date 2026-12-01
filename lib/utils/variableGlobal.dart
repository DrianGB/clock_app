import 'dart:collection';

import 'package:card_app/models/location.dart';

class Prefkey{
  static String location = "location";
}
class DataLocation{
  static Map<String,Location> location = {
    "/Asia/Jakarta": Location("Asia", "Jakarta", "https://flagcdn.com/w80/id.png"),
    "/Asia/Tokyo" : Location("Asia", "Tokyo", "https://flagcdn.com/w80/jp.png"),
    "/Asia/Seoul" : Location("Asia", "Seoul", "https://flagcdn.com/w80/kr.png"),
    "/Asia/Singapore" : Location("Asia", "Singapore", "https://flagcdn.com/w80/sg.png"),
    "/Asia/Kuala_Lumpur" : Location("Asia", "Kuala Lumpur", "https://flagcdn.com/w80/my.png"),
    "/America/New_York" : Location("America", "New York", "https://flagcdn.com/w80/us.png"),
    "/Europe/London" : Location("Europe", "London", "https://flagcdn.com/w80/gb.png"),
    "/Europe/Berlin" : Location("Europe", "Berlin", "https://flagcdn.com/w80/de.png"),
    "/Europe/Paris" : Location("Europe", "Paris", "https://flagcdn.com/w80/fr.png"),
    "/Australia/Sydney" : Location("Australia", "Sydney", "https://flagcdn.com/w80/au.png"),
  };
}