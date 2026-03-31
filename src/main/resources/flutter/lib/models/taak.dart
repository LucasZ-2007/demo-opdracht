class Taak {
  final int? id;
  final String json;
  //final String email;
  final String time;

  Taak({
    this.id,
    required this.json,
    //required this.email,
    required this.time,

  });

  factory Taak.fromJson(Map<String, dynamic> json) {
    return Taak(
      id: json['id'],
      time: json['time'] ?? '',
      //email: json['email'],
      json: json['json'] ?? ''
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'json': json,
      //'email': email,
      'time': time
    };
  }
}
