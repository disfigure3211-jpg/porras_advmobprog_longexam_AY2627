// lib/services/user_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:porras_mobprog/models/user_model.dart';

class UserService {
  Future<User?> login(String username, String password) async {
    final url = Uri.parse('https://dummyjson.com/auth/login');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json', // 👈 MAKE SURE THIS LINE EXISTS
        },
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return User.fromJson(data);
      } else {
        // This runs if DummyJSON returns a 400 bad request error code
        print("API Error Status: ${response.statusCode}");
        print("API Error Body: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Network block exception caught: $e");
      return null;
    }
  }
}
