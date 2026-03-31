import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user.dart';




class ApiServiceUsers {
  final String baseUrl = 'http://localhost:8080/api/users';

  Future<List<User>> getAllUsers() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    }
    throw Exception('Failed to load users');
  }
   
  void clearAll() async {
    final response = await http.get(Uri.parse(baseUrl + "/clear"));
    if (response.statusCode == 200) {
      print("cleard users");
    }
    
  }
  Future<User> createUser(String name ,String password) async {
     final uri = Uri.parse(baseUrl).replace(
      queryParameters: {'name': name, 'password': password},
    );
    //print(uri);
    final response = await http.post(
      uri,
      //Uri.parse(baseUrl),
      
      headers: {'Content-Type': 'application/json'},
      //body: {"name" : name,"password" : password},
    );
    //print(response.statusCode);
    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to create user');
  }

  Future<User> LoginUser(String name, String password) async {
   final uri = Uri.parse('$baseUrl/login').replace(
    queryParameters: {'name': name, 'password': password},
    );

    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to login');
  }
  Future<User> LoginFromCode(String code) async {
    final uri = Uri.parse(baseUrl).replace(
      path: '${Uri.parse(baseUrl).path}/code',
      queryParameters: {'code': code},
    );

    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed wrang code');
  }


  /*Future<User> updateUser(int id, User user) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to update user');
  }*/

  /*Future<void> deleteUser(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 204) {
      throw Exception('Failed to delete user');
    }
  }*/
}
