// lib/models/user_model.dart
class User {
  final int id; //
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String token; // Crucial for storing session details
  final String image;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.token,
    required this.image,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      token: json['accessToken'] ?? json['token'] ?? '', // Handles both old and new DummyJSON specs
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'token': token,
      'image': image,
    };
  }
}
