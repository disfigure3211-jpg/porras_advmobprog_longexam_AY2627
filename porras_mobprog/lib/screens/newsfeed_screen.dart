import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/post_service.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';
import 'detail_screen.dart';

const List<String> _feedImages = [
  'assets/images/193a82d3-8407-4014-9161-b7e6aebf5aca.jpg',
  'assets/images/47810426-675f-4c8b-8959-f1883b7a6740.jpg',
  'assets/images/5edca251-c3ab-4b97-9a86-88b26b0523ad.jpg',
  'assets/images/65f27ab2-fb93-494a-94ce-81d12e8be498.jpg',
  'assets/images/9f3fad14-5ecd-4b50-841e-30254988b540.jpg',
  'assets/images/a2e55061-2f28-4a1d-878f-c6c97e32ed69.jpg',
  'assets/images/a7a9e606-94e5-4938-bc50-89f4bd6e036d.jpg',
  'assets/images/c336ab91-5a54-41a6-8a81-15e5cda5208f.jpg',
  'assets/images/c9a0d0c3-d169-40e1-80ba-5a8d3c4cd4df.jpg',
  'assets/images/f4b34eb2-c8a8-4ee1-b485-a6cabe843cac.jpg',
  'assets/images/hellstar.jpeg',
  'assets/images/owl.jpg',
];

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final PostService _postService = PostService();
  late Future<List<Post>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = _postService.fetchPosts();
  }

  Future<void> _refreshPosts() async {
    setState(() {
      _postsFuture = _postService.fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshPosts,
      child: FutureBuilder<List<Post>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: FB_TEXT_COLOR_GREY),
                  const SizedBox(height: 8),
                  Text(
                    'Unable to load posts',
                    style: const TextStyle(color: FB_TEXT_COLOR_WHITE),
                  ),
                  TextButton(
                    onPressed: _refreshPosts,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final posts = snapshot.data ?? const <Post>[];
          if (posts.isEmpty) {
            return const Center(
              child: Text(
                'No posts available',
                style: TextStyle(color: FB_TEXT_COLOR_WHITE),
              ),
            );
          }

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              final imagePath = _feedImages[index % _feedImages.length];

              return _StatusCard(
                userName: post.userName.isNotEmpty ? post.userName : 'User #${post.userId}',
                postContent: post.body,
                numLikes: post.reactions,
                numComments: 0,
                date: 'Recently',
                imagePath: imagePath,
                postId: post.id,
              );
            },
          );
        },
      ),
    );
  }
}

class _StatusCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numLikes;
  final int numComments;
  final String? imagePath;
  final int postId;

  const _StatusCard({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numLikes,
    required this.numComments,
    this.imagePath,
    required this.postId,
  });

  @override
  State<_StatusCard> createState() => _StatusCardState();
}

class _StatusCardState extends State<_StatusCard> {
  late int _numLikes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _numLikes = widget.numLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _numLikes += _isLiked ? 1 : -1;
    });
  }

  // Open Post Details Screen and wait for updated likes
  Future<void> _openPostDetails() async {
    final updatedLikes = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) => PostDetailsScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          initialLikes: _numLikes,
          numComments: widget.numComments,
          imagePath: widget.imagePath, // Pass the image here
          postId: widget.postId,
        ),
      ),
    );

    if (updatedLikes != null) {
      setState(() {
        _numLikes = updatedLikes;
        _isLiked = _numLikes > widget.numLikes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openPostDetails,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FB_SECONDARY,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User name & date
            Row(
              children: [
                const Icon(Icons.person, color: FB_TEXT_COLOR_GREY),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: widget.userName,
                      fontSize: 15,
                      color: FB_TEXT_COLOR_WHITE,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomFont(
                      text: widget.date,
                      fontSize: 12,
                      color: FB_TEXT_COLOR_GREY,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Post content
            CustomFont(
              text: widget.postContent,
              fontSize: 14,
              color: FB_TEXT_COLOR_WHITE,
            ),

            // Optional image
            if (widget.imagePath != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  widget.imagePath!,
                  fit: BoxFit.cover,
                ),
              ),
            ],
            const SizedBox(height: 12),

            // Likes & comments
            Row(
              children: [
                CustomFont(
                  text: '$_numLikes Likes',
                  fontSize: 12,
                  color: FB_TEXT_COLOR_GREY,
                ),
                const SizedBox(width: 10),
                CustomFont(
                  text: '${widget.numComments} Comments',
                  fontSize: 12,
                  color: FB_TEXT_COLOR_GREY,
                ),
              ],
            ),
            const Divider(color: FB_DIVIDER_COLOR),

            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    color: _isLiked ? Colors.blue : FB_TEXT_COLOR_GREY,
                  ),
                  label: CustomFont(
                    text: 'Like',
                    fontSize: 13,
                    color: _isLiked ? Colors.blue : FB_TEXT_COLOR_GREY,
                  ),
                ),
                const _ActionButton(icon: Icons.comment_outlined, label: 'Comment'),
                const _ActionButton(icon: Icons.share_outlined, label: 'Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: FB_TEXT_COLOR_GREY),
      label: CustomFont(
        text: label,
        fontSize: 13,
        color: FB_TEXT_COLOR_GREY,
      ),
    );
  }
}
