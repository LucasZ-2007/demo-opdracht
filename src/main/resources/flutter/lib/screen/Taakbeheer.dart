import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/taak.dart';
import 'package:flutter_application_1/models/user.dart';
import 'package:flutter_application_1/services/api_service_taak.dart';

class Taakbeheer extends StatefulWidget {
  final User user;
  const Taakbeheer({super.key, required this.user});

  @override
  State<Taakbeheer> createState() => TaakbeheerState(user);
}

class TaakbeheerState extends State<Taakbeheer> {
  final User user;

  double getZise(BuildContext context, int ammant) {
    return MediaQuery.of(context).size.width / ammant;
  }

  TaakbeheerState(this.user) {
    load();
  }
  //String ListInfojason = "";
  //String L

  bool goToNext(Label label, int next) {
    bool returnVal = false;
    setState(() {
      for (custumList get in rows) {
        if (get.listInfo.order == next) {
          if (label.order >= get.labels.length) {
            label.order = get.labels.length;
            get.labels.add(label);
          } else {
            for (Label label2 in get.labels.getRange(
              label.order,
              get.labels.length,
            )) {
              label2.order = label2.order + 1;
            }
            get.labels.add(label);
          }
          orderList(get.labels);

          returnVal = true;
        }
      }
    });
    return returnVal;
  }

  String toJasonNifo() {
    var jsonArray = json.encode(rows);
    return jsonArray;
  }

  void load() async {
    /*final dir = await getApplicationDocumentsDirectory();
    final customDir = Directory('${dir.path}/customWepData');
    await customDir.create(recursive: true);
    //try {
    final file = File('${customDir.path}/curent.json');*/
    try {
      Taak taak = await ApiServiceTaak().getLast();

      final jsonData = jsonDecode(taak.json);
      if (jsonData is List) {
        setState(() {
          rows = jsonData.map((item) => custumList.fromJson(item)).toList();
        });
      }
    } catch (e) {
      print("no privuse info");
    }
    getTaaken();
    //getAllFiles();
  }

  void update() async {
    DateTime.now().toIso8601String();
    ApiServiceTaak().AddTaak(
      toJasonNifo(),
      DateTime.now().toString().replaceAll(':', '-'),
    );

    getTaaken();
    /*final dir = await getApplicationDocumentsDirectory();
    final customDir = Directory('${dir.path}/customWepData');
    await customDir.create(recursive: true);
    
    final file2 = File(
      '${customDir.path}/${DateTime.now().toString().replaceAll(':', '-')}.json',
    );
    final file = File('${customDir.path}/curent.json');
    await file.writeAsString(toJasonNifo());
    await file2.writeAsString(toJasonNifo());*/
    // getAllFiles();
  }

  void getTaaken() async {
    print("running");
    List<Taak> taak = await ApiServiceTaak().getAllTaaken();
    setState(() {
      versons = taak;
    });
  }

  List<Taak> versons = [];
  List<custumList> rows = [];

  void orderList(List<Label> list) {
    list.sort((a, b) => a.order.compareTo(b.order));

    for (int t = 0; t < list.length; t++) {
      list.elementAt(t).order = t;
    }
  }

  String name = "";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text("Takenbeheer"),
        ),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*if(custom.name != "")custom.getRow(getZise(context, lists.length + 1)),*/
            for (custumList get in rows)
              getRow(getZise(context, rows.length + 1), get),

            SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        child: TextButton(
                          onPressed: () => {
                            setState(() {
                              rows.add(
                                custumList(
                                  List.empty(growable: true),
                                  ListInfo(name, "", rows.length),
                                ),
                              );
                              update();
                            }),
                          },
                          child: Text("+"),
                        ),
                      ),

                      Container(
                        width: getZise(context, rows.length + 1) - 50,
                        child: TextField(
                          autocorrect: true,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: "name of the list",
                          ),
                          onChanged: (value) => {
                            setState(() {
                              name = value;
                            }),
                          },
                        ),
                      ),
                    ],
                  ),

                  for (Taak taak in versons)
                    Container(
                      width: getZise(context, rows.length + 1),
                      child: TextButton(
                        onPressed: () async {
                          final jsonData = jsonDecode(taak.json);
                          if (jsonData is List) {
                            setState(() {
                              rows = jsonData
                                  .map((item) => custumList.fromJson(item))
                                  .toList();
                            });
                          }
                          update();
                          /*Directory dir =
                              await getApplicationDocumentsDirectory();
                          Directory customDir = Directory(
                            '${dir.path}/customWepData',
                          );
                          File file = File('${customDir.path}/curent.json');
                          File fileOg = File(
                            '${customDir.path}/${string}.json',
                          );
                          await file.writeAsString(await fileOg.readAsString()); //replase
                          load();*/
                        },
                        child: Text(taak.time),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getRow(double withOf, custumList thisRow) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text(thisRow.listInfo.ListName),
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                child: TextButton(
                  onPressed: () => {
                    setState(() {
                      thisRow.labels.add(
                        Label(thisRow.labels.length, thisRow.listInfo.typing),
                      );
                    }),
                    update(),
                  },
                  child: Text("+"),
                ),
              ),

              Container(
                width: withOf - 100,
                child: TextField(
                  autocorrect: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "name of item",
                  ),
                  onChanged: (value) => {thisRow.listInfo.typing = value},
                ),
              ),
              Container(
                width: 50,
                height: 50,
                child: TextButton(
                  onPressed: () => {
                    setState(() {
                      rows.remove(thisRow);
                    }),
                    update(),
                  },
                  child: Text("X"),
                ),
              ),
            ],
          ),
          for (Label la in thisRow.labels)
            Row(
              children: [
                Container(
                  width: 25,
                  height: 50,
                  child: TextButton(
                    onPressed: () => {
                      setState(() {
                        int dawn = la.order;
                        for (Label la2 in thisRow.labels) {
                          if (la2.order == la.order - 1) {
                            dawn = la2.order;
                            la2.order = la.order;
                          }
                        }

                        la.order = dawn;
                        orderList(thisRow.labels);
                      }),
                      update(),
                    },
                    child: Text("↑"),
                  ),
                ),
                Container(
                  width: 25,
                  height: 50,
                  child: TextButton(
                    onPressed: () => {
                      setState(() {
                        int dawn = la.order;
                        for (Label la2 in thisRow.labels) {
                          if (la2.order == la.order + 1) {
                            dawn = la2.order;
                            la2.order = la.order;
                          }
                        }

                        la.order = dawn;
                        orderList(thisRow.labels);
                      }),
                      update(),
                    },
                    child: Text("🡓"),
                  ),
                ),
                Text(la.value),
                Container(
                  width: 25,
                  height: 50,
                  child: TextButton(
                    onPressed: () => {
                      setState(() {
                        thisRow.labels.remove(la);
                        for (int t = 0; t < thisRow.labels.length; t++) {
                          thisRow.labels.elementAt(t).order = t;
                        }
                      }),
                      update(),
                    },
                    child: Text("X"),
                  ),
                ),
                Container(
                  width: 25,
                  height: 50,
                  child: TextButton(
                    onPressed: () => {
                      setState(() {
                        if (goToNext(la, thisRow.listInfo.order - 1)) {
                          thisRow.labels.remove(la);
                          orderList(thisRow.labels);
                        }
                      }),
                      update(),
                    },
                    child: Text("<"),
                  ),
                ),
                Container(
                  width: 25,
                  height: 50,
                  child: TextButton(
                    onPressed: () => {
                      setState(() {
                        if (goToNext(la, thisRow.listInfo.order + 1)) {
                          thisRow.labels.remove(la);
                          orderList(thisRow.labels);
                        }
                      }),
                      update(),
                    },
                    child: Text(">"),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class custumList {
  ListInfo listInfo;
  List<Label> labels;

  custumList(this.labels, this.listInfo);

  static custumList fromJson(_json) =>
      custumList(test(_json), ListInfo.fromJson(_json["listInfo"]));
  static List<Label> test(_json) {
    final jsonData = json.decode(_json["labels"]);
    if (jsonData is List) {
      return jsonData.map((item) => Label.fromJson(item)).toList();
    }

    return List.empty(growable: true);
  }

  Map<String, dynamic> toJson() => {
    'listInfo': listInfo.toJson(),
    'labels': json.encode(labels),
  };
}

class Label {
  int order;
  String value;

  Label(this.order, this.value);

  static Label fromJson(json) => Label(json["order"], json["value"]);

  Map<String, dynamic> toJson() => {'order': order, 'value': value};
}

class ListInfo {
  String ListName;
  int order;
  String typing;

  ListInfo(this.ListName, this.typing, this.order);

  static ListInfo fromJson(json) =>
      ListInfo(json["ListName"], "", json["order"]);

  Map<String, dynamic> toJson() => {'ListName': ListName, "order": order};
}
