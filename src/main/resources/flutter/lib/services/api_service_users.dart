

import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user.dart';




class ApiServiceUsers {
  final String baseUrl = 'http://localhost:8080/api/users';
  final String registerUrl = 'http://localhost:8080/api/v1/auth';

  Future<List<User>> getAllUsers(String token) async {
    final response = await http.get(Uri.parse(baseUrl),headers: {'Authorization': token});
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    }
    throw Exception('Failed to load users');
  }
   
  void clearAll(String token)  {
    http.get(Uri.parse(baseUrl + "/clear"),headers: {'Authorization': token});
  }
  Future<bool> createUser(String name ,String password) async {
     final uri = Uri.parse('$registerUrl/signup');
    final response = await http.post(
      uri,
      body: jsonEncode({'username': name, 'password': password}),
      headers: {'Content-Type': 'application/json'},
    );
    //print(response.statusCode);
    if (response.statusCode == 200) {
      return (response.body == "User registered successfully");
    }
    return false;
  }

  Future<String> loginUser(String name, String password) async {

   final uri = Uri.parse('$registerUrl/signin');

    final response = await http.post(
      uri,
      body:  jsonEncode({"username": name, "password": password}),
      headers: {"Content-Type": "application/json"},
    );
    print(response.statusCode);
    if (response.statusCode == 200) {
      return response.body;
    }
    throw Exception('Failed to login');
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
