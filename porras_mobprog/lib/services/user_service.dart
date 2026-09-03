import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:porras_mobprog/models/user_model.dart';

class UserService {
  static const _savedUserKey = 'saved_user';

  Future<User?> login(String username, String password) async {
    final url = Uri.parse('https://dummyjson.com/auth/login');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final authenticatedUser = User.fromJson(data);

        // Fetch the full user record from the users endpoint after authentication.
        final user = await fetchUserById(authenticatedUser.id) ?? authenticatedUser;
        await saveUser(user);
        return user;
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

  Future<List<User>> fetchUsers() async {
    final url = Uri.parse('https://dummyjson.com/users');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Unable to fetch users: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final users = data['users'] as List<dynamic>;
    return users
        .map((user) => User.fromJson(user as Map<String, dynamic>))
        .toList();
  }

  Future<User?> fetchUserById(int userId) async {
    final url = Uri.parse('https://dummyjson.com/users/$userId');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      return null;
    }

    return User.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> saveUser(User user) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_savedUserKey, jsonEncode(user.toJson()));
  }

  Future<User?> loadSavedUser() async {
    final preferences = await SharedPreferences.getInstance();
    final savedUser = preferences.getString(_savedUserKey);
    if (savedUser == null) return null;

    return User.fromJson(jsonDecode(savedUser) as Map<String, dynamic>);
  }

  Future<void> clearSavedUser() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_savedUserKey);
  }
}
