import 'package:flutter/material.dart';

typedef VoidCallBackNew = void Function();


void showSnackBar(BuildContext context, VoidCallBackNew callBack,{String label = "",String message = ""}){
    
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Expanded(child: Text(message))
          ],
        ),
        behavior: SnackBarBehavior.floating,
        duration: Duration(days: 365),
        action: SnackBarAction(label: label, onPressed: callBack),
      )
    );
  }