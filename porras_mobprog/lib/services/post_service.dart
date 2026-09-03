// lib/services/post_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:porras_mobprog/models/post.dart';
import 'package:porras_mobprog/models/comment.dart';

class PostService {
  Future<List<Post>> fetchPosts() async {
    final postsUrl = Uri.parse('https://dummyjson.com/posts');
    final usersUrl = Uri.parse('https://dummyjson.com/users?limit=100');

    try {
      final postsResponse = await http.get(postsUrl).timeout(const Duration(seconds: 15));
      final usersResponse = await http.get(usersUrl).timeout(const Duration(seconds: 15));

      if (postsResponse.statusCode != 200) {
        final data = jsonDecode(postsResponse.body) as Map<String, dynamic>;
        throw Exception(data['message'] ?? 'Failed to load posts');
      }

      if (usersResponse.statusCode != 200) {
        throw Exception('Failed to load users');
      }

      final postsData = jsonDecode(postsResponse.body) as Map<String, dynamic>;
      final usersData = jsonDecode(usersResponse.body) as Map<String, dynamic>;

      final users = usersData['users'] as List<dynamic>? ?? [];
      final userMap = <int, Map<String, dynamic>>{};
      for (final user in users) {
        final map = user as Map<String, dynamic>;
        final id = map['id'] as int? ?? 0;
        if (id > 0) {
          userMap[id] = map;
        }
      }

      final postsJson = postsData['posts'] as List<dynamic>? ?? [];
      return postsJson.map((json) {
        final postJson = json as Map<String, dynamic>;
        final post = Post.fromJson(postJson);
        final user = userMap[post.userId];
        final firstName = user?['firstName'] as String? ?? '';
        final lastName = user?['lastName'] as String? ?? '';
        final username = user?['username'] as String? ?? '';
        final fullName = [firstName, lastName].where((value) => value.trim().isNotEmpty).join(' ');
        final authorName = fullName.isNotEmpty ? fullName : username;

        return Post(
          id: post.id,
          userId: post.userId,
          title: post.title,
          body: post.body,
          tags: post.tags,
          reactions: post.reactions,
          userName: authorName.isNotEmpty ? authorName : 'User #${post.userId}',
        );
      }).toList();
    } catch (e) {
      throw Exception('Post retrieval error: $e');
    }
  }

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
