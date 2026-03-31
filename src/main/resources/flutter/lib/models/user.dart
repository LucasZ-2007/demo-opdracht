class User {
  final int? id;
  final String name;
  //final String email;
  final String password;
  final String code;

  User({
    this.id,
    required this.name,
    //required this.email,
    required this.password,
    required this.code,
    
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'] ?? '',
      //email: json['email'],
      password: json['password'] ?? '',
      code: json['code'] ?? ''
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      //'email': email,
      'password': password,
      'code' : code
    };
  }
  static User empty = User(name: "", password: "",code: "");
}
