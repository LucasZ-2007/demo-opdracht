import 'package:flutter/material.dart';
import 'package:flutter_application_1/screen/LogIn.dart';
import 'package:flutter_application_1/screen/Taakbeheer.dart';


class Home extends StatelessWidget {

 
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text("home"),
        ),
        body: Center(

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LogIn()),
                  );
                },
                
                child: Text("LogIn"),
              ),
               /*TextButton(
                /*onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Taakbeheer()),
                  );
                },*/
                
                child: Text("Taakbeheer"),
              ),*/
            ],
          ),
          
        ),
      );
  }
}
