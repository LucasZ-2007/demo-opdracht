import 'dart:convert';

import 'package:flutter_application_1/models/taak.dart';
import 'package:http/http.dart' as http;

class ApiServiceTaak {
  final String baseUrl = 'http://localhost:8080/api/taakbeheer';

  Future<Taak> getLast() async {
    final uri = Uri.parse('$baseUrl/last');
    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return Taak.fromJson(jsonDecode(response.body));
    }
    throw Exception('cudent get last');
  }
  Future<Taak> AddTaak(String json, String time) async {
    final uri = Uri.parse(baseUrl).replace(
      queryParameters: {'json': json, 'time': time},
    );

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return Taak.fromJson(jsonDecode(response.body));
    }
    throw Exception('CudentUpdat: ${response.statusCode} - ${response.body}');

  }
  Future<List<Taak>> getAllTaaken() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Taak.fromJson(json)).toList();
    }
    throw Exception('Failed to load task');
  }
}
