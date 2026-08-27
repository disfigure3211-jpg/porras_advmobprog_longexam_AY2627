// lib/models/user_model.dart
class User {
  final int id; //
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String token; // Crucial for storing session details

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      token: json['accessToken'] ?? json['token'] ?? '', // Handles both old and new DummyJSON specs
    );
  }
}
