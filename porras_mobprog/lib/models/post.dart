// lib/models/post_model.dart
class Post {
  final int id;
  final String title;
  final String body;
  final List<String> tags;
  final int reactions; // Handles basic structure

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
    required this.reactions,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    // Handle nested structure safely
    int reactionCount = 0;
    if (json['reactions'] is Map) {
      reactionCount = json['reactions']['likes'] ?? 0;
    } else if (json['reactions'] is num) {
      reactionCount = json['reactions'];
    }

    return Post(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      reactions: reactionCount,
    );
  }
}
