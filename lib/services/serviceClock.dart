import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ServiceClock{
  String location;

  ServiceClock([this.location = "/Asia/Jakarta"]);


  String url = "https://world-time-api3.p.rapidapi.com/timezone";
  Map<String,String> headers = {
    "x-rapidapi-host": "world-time-api3.p.rapidapi.com",
    "x-rapidapi-key": "8862518a28msha82dc8354998469p1f7495jsn9eba56d11137"
  };
  
  Future<Map<String, dynamic>?> getClock() async {
    Map<String,dynamic>? result;

    try{
      http.Response response = await http.get(
        Uri.parse("$url$location"),
        headers: headers
      );
      if(response.statusCode == 200){
        result = jsonDecode(response.body);
      }else {
        throw Exception("There are Error: Status not 200");
      }
    }catch(e){
      print("Data is invalid $e");
      return null;
    }

    return result;
    
  }

}