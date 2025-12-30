import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';

  // LOGIN
  Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    return response.statusCode == 200;
  }

  // GET LAMARAN
  Future<List<dynamic>> getLamaran() async {
    final response = await http.get(Uri.parse('$baseUrl/lamaran'));
    return jsonDecode(response.body);
  }

  // CREATE LAMARAN
  Future<void> createLamaran(Map<String, dynamic> data) async {
    await http.post(
      Uri.parse('$baseUrl/lamaran'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
  }

  // DELETE LAMARAN
  Future<void> deleteLamaran(int id) async {
    await http.delete(Uri.parse('$baseUrl/lamaran/$id'));
  }
}
