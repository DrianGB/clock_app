import 'package:card_app/models/location.dart';
import 'package:card_app/utils/variableGlobal.dart' as variable;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChoiceLocation extends StatefulWidget{

  @override
  State<ChoiceLocation> createState() => _ChoiceLocation();
  
}

class _ChoiceLocation extends State<ChoiceLocation>{

  Map<String,Location> location = variable.DataLocation.location;
  final SharedPreferencesAsync _pref = SharedPreferencesAsync();
  
  @override
  void initState() {
    super.initState();
  }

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
        padding: const EdgeInsets.all(5),
        itemCount: 10,
        itemBuilder: (build,index){
            var imageUrl = location.values.elementAtOrNull(index)?.flagNetwork ?? "";
            var country = location.values.elementAtOrNull(index)?.country ?? "Empty";
            var place = location.values.elementAtOrNull(index)?.location ?? "Empty";
            var radius = 18.0;
            return Padding(
              padding: const EdgeInsets.fromLTRB(5,8,5,8),
              child: ListTile(
                leading: CircleAvatar(
                          radius: radius,
                          backgroundColor: Colors.grey.shade200,
                          child: ClipOval(
                            child: (imageUrl.trim().isEmpty)
                                ? Icon(
                                      Icons.error,
                                      size: radius
                                  )
                                : Image.network(
                                    imageUrl.trim(),
                                    width: radius * 2,
                                    height: radius * 2,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Icon(
                                      Icons.error,
                                      size: radius
                                    ),
                                  ),
                          ),
                        ),
                title: Text(
                  "$place in $country",
                  style: TextStyle(
                    fontWeight: FontWeight.bold
                  )
                ),
                trailing: IconButton(
                  onPressed: (){
                    
                  },
                  icon: Icon(
                    Icons.more_vert
                  )),
                onTap: () async {
                  await _pref.setString(variable.Prefkey.location,location.keys.elementAtOrNull(index) ?? "");
                
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context);
                },
              ),
            );
          },
        ),
    );   
  }
}