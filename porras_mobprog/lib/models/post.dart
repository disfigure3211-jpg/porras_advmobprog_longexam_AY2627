// lib/models/post_model.dart
class Post {
  final int id;
  final int userId;
  final String title;
  final String body;
  final List<String> tags;
  final int reactions;
  final String userName;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.tags,
    required this.reactions,
    this.userName = '',
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    int reactionCount = 0;
    if (json['reactions'] is Map) {
      reactionCount = json['reactions']['likes'] ?? 0;
    } else if (json['reactions'] is num) {
      reactionCount = json['reactions'];
    }

    return Post(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      reactions: reactionCount,
      userName: '',
    );
  }
}
