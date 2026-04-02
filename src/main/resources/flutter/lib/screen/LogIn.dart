import 'package:flutter/material.dart';

import 'package:flutter_application_1/screen/Register.dart';
import 'package:flutter_application_1/screen/Taakbeheer.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service_users.dart';

/*class CookieManager {
  static Future<void> saveCookie(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cookie_$key', value);
  }
  
  static Future<String?> getCookie(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('cookie_$key');
  }
}*/

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  String name = "";
  String password = "";
  String displyText = "";

  void test() async {}

  void saveCookie(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cookie_$key', value);
  }

  Future<String?> getCookie(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('cookie_$key');
  }

  void checkCookie() async {
    final userCode = await getCookie("user");
    if (userCode != null) {
      sentTrow(userCode);
    }
  }

  void sentTrow(String code) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Taakbeheer(code : code)),
    );
  }

  @override
  Widget build(BuildContext context) {
    checkCookie();
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text("login"),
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
                      child: Text("login"),
                      style: TextButton.styleFrom(
                        minimumSize: Size(200, 50),
                        backgroundColor: Colors.blueAccent,
                      ),
                      onPressed: () async {
                        try {
                          String ifUser = await ApiServiceUsers().loginUser(
                            name,
                            password,
                          );
                          saveCookie("user", ifUser);
                          sentTrow(ifUser);
                        } catch (e) {
                          print("wrang paswurd or uzername");
                        }
                      },
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Colors.blueAccent),
                          left: BorderSide(color: Colors.blueAccent),
                          right: BorderSide(color: Colors.blueAccent),
                          bottom: BorderSide(color: Colors.blueAccent),
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(100)),
                      ),
                      child: TextButton(
                        child: Text("Register"),

                        style: TextButton.styleFrom(
                          minimumSize: Size(200, 50),

                          //surfaceTintColor: Colors.blueAccent
                          //backgroundColor:
                        ),
                        onPressed: () async {
                          try {
                            String data = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Register(),
                              ),
                            );
                            saveCookie("user", data);
                            sentTrow(data);
                          } catch (e) {
                            print("no data");
                          }
                          //Navigator.pop(context,"Register"),
                        },
                      ),
                    ),
                  ],
                ),

                Column(
                  children: [
                    TextButton(
                      child: Text("Forgot Password?"),
                      onPressed: () => {
                        setState(() {
                          print("?");
                        }),
                      },
                    ),
                    if (displyText != "") Text(displyText),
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
