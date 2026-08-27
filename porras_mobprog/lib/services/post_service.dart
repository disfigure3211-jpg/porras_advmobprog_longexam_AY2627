// lib/services/post_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:porras_mobprog/models/post.dart';
import 'package:porras_mobprog/models/comment.dart';

class PostService {
  Future<List<Post>> fetchPostsByUserId(int userId) async {
    if (userId <= 0) {
      throw ArgumentError.value(userId, 'userId', 'Must be greater than zero');
    }

    final url = Uri.parse('https://dummyjson.com/users/$userId/posts');
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 15));
      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final postsJson = (data['posts'] as List<dynamic>? ?? []);
        return postsJson
            .map((json) => Post.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(data['message'] ?? 'Failed to load user posts');
      }
    } catch (e) {
      if (e is ArgumentError) rethrow;
      throw Exception('User post retrieval error: $e');
    }
  }

  Future<List<Comment>> fetchCommentsByPostId(int postId) async {
    if (postId <= 0) {
      throw ArgumentError.value(postId, 'postId', 'Must be greater than zero');
    }

    final url = Uri.parse('https://dummyjson.com/posts/$postId/comments');
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 15));
      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final commentsJson = data['comments'] as List<dynamic>? ?? [];
        return commentsJson
            .map((json) => Comment.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      throw Exception(data['message'] ?? 'Failed to load comments');
    } catch (e) {
      if (e is ArgumentError) rethrow;
      throw Exception('Comment retrieval error: $e');
    }
  }
}
