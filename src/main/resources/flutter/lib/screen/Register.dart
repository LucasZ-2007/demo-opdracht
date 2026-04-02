import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/api_service_users.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  String name = "";
  String password = "";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text("Register"),
        ),
        body: Center(
          child: Container(
            width: 200,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                Column(
                  children: [
                    Text("Welkom"),
                    TextField(
                      decoration: InputDecoration(
                        border: UnderlineInputBorder(),
                        hintText: "uzer name",
                      ),
                      onChanged: (value) => setState(() {
                        name = value;
                      }),
                    ),

                    TextField(
                      decoration: InputDecoration(
                        border: UnderlineInputBorder(),
                        hintText: "password",
                      ),
                      obscureText: true,
                      onChanged: (value) => setState(() {
                        password = value;
                      }),
                    ),
                  ],
                ),

                Column(
                  children: [
                    TextButton(
                      child: Text("Register"),
                      style: TextButton.styleFrom(
                        minimumSize: Size(200, 50),
                        backgroundColor: Colors.blueAccent,
                      ),
                      onPressed: () async {
                        if(name != "" && password != ""){
                          if(await ApiServiceUsers().createUser(name, password)){//await ApiService().LoginUser(name,password);
                            Navigator.pop(context,ApiServiceUsers().loginUser(name, password));
                          }
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
