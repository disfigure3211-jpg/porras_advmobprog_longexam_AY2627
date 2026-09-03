import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_font.dart';
import '../widgets/constants.dart';
import '../models/post.dart';
import '../models/comment.dart';
import '../services/post_service.dart';

class ProfileScreen extends StatefulWidget {
  final String userName;
  final int userId;
  final String userImage;

  const ProfileScreen({
    super.key,
    this.userName = 'John Roy Porras',
    this.userId = 1,
    this.userImage = '',
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final PostService _postService = PostService();
  List<Post> _userPosts = [];
  bool _isLoadingPosts = true;
  String? _postsError;
  final String followersText = '2.8K';
  final String followingText = '256';

  final List<Map<String, dynamic>> profilePosts = [
    {'content': 'uhh yeaa', 'likes': 120, 'comments': 14, 'date': 'April 1'},
    {'content': 'Focus.', 'likes': 98, 'comments': 10, 'date': 'March 30'},
    {'content': 'Learning Flutter!!', 'likes': 150, 'comments': 22, 'date': 'March 28'},
    {'content': 'Late nights, early mornings.', 'likes': 87, 'comments': 9, 'date': 'March 25'},
    {'content': 'LFG!!!!', 'likes': 200, 'comments': 31, 'date': 'March 20'},
  ];

  final List<String> photoGrid = [
    'assets/images/65f27ab2-fb93-494a-94ce-81d12e8be498.jpg',
    'assets/images/c9a0d0c3-d169-40e1-80ba-5a8d3c4cd4df.jpg',
    'assets/images/f4b34eb2-c8a8-4ee1-b485-a6cabe843cac.jpg',
    'assets/images/9f3fad14-5ecd-4b50-841e-30254988b540.jpg',
    'assets/images/47810426-675f-4c8b-8959-f1883b7a6740.jpg',
    'assets/images/c336ab91-5a54-41a6-8a81-15e5cda5208f.jpg',
    'assets/images/193a82d3-8407-4014-9161-b7e6aebf5aca.jpg',
    'assets/images/5edca251-c3ab-4b97-9a86-88b26b0523ad.jpg',
    'assets/images/a2e55061-2f28-4a1d-878f-c6c97e32ed69.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _loadUserPosts();
  }

  Future<void> _loadUserPosts() async {
    setState(() {
      _isLoadingPosts = true;
      _postsError = null;
    });

    try {
      final posts = await _postService.fetchPostsByUserId(widget.userId);
      if (!mounted) return;
      setState(() {
        _userPosts = posts;
        _isLoadingPosts = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingPosts = false;
        _postsError = 'Unable to load posts. Check your connection.';
      });
    }
  }

  void _openPhoto(int index) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        transitionDuration: const Duration(milliseconds: 280),
        reverseTransitionDuration: const Duration(milliseconds: 220),
        pageBuilder: (context, animation, secondaryAnimation) {
          return PhotoPreviewScreen(
            imagePath: photoGrid[index],
            heroTag: 'profile-photo-$index',
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: FB_PRIMARY,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 200,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/images/65f27ab2-fb93-494a-94ce-81d12e8be498.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: ScreenUtil().setWidth(20),
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: FB_LIGHT_PRIMARY,
                    backgroundImage: widget.userImage.isNotEmpty
                        ? NetworkImage(widget.userImage)
                        : const AssetImage(
                            'assets/images/c9a0d0c3-d169-40e1-80ba-5a8d3c4cd4df.jpg',
                          ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(55)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: widget.userName,
                    fontSize: ScreenUtil().setSp(20),
                    fontWeight: FontWeight.bold,
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  Row(
                    children: [
                      CustomFont(
                        text: followersText,
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                        color: FB_TEXT_COLOR_WHITE,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(6)),
                      CustomFont(
                        text: 'followers',
                        fontSize: ScreenUtil().setSp(14),
                        color: FB_TEXT_COLOR_GREY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(12)),
                      CustomFont(
                        text: followingText,
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                        color: FB_TEXT_COLOR_WHITE,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(6)),
                      CustomFont(
                        text: 'following',
                        fontSize: ScreenUtil().setSp(14),
                        color: FB_TEXT_COLOR_GREY,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(14)),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: ScreenUtil().setHeight(42),
                          decoration: BoxDecoration(
                            color: FB_OPIUM_RED,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextButton(
                            onPressed: () {},
                            child: CustomFont(
                              text: 'Follow',
                              fontSize: ScreenUtil().setSp(14),
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      Expanded(
                        child: Container(
                          height: ScreenUtil().setHeight(42),
                          decoration: BoxDecoration(
                            border: Border.all(color: FB_OPIUM_RED, width: 1.5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextButton(
                            onPressed: () {},
                            child: CustomFont(
                              text: 'Message',
                              fontSize: ScreenUtil().setSp(14),
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(20)),
            const TabBar(
              indicatorColor: FB_OPIUM_RED,
              labelColor: FB_TEXT_COLOR_WHITE,
              unselectedLabelColor: FB_TEXT_COLOR_GREY,
              tabs: [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // ===== POSTS TAB =====
                  _buildPostsTab(),

                  // ===== ABOUT TAB =====
                  ListView(
                    padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
                    children: [
                      CustomFont(
                        text: 'About',
                        fontSize: ScreenUtil().setSp(18),
                        fontWeight: FontWeight.bold,
                        color: FB_TEXT_COLOR_WHITE,
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      CustomFont(
                        text:
                            'Aspiring mobile developer passionate about Flutter, UI design, and continuous self-improvement.',
                        fontSize: ScreenUtil().setSp(14),
                        color: FB_TEXT_COLOR_WHITE,
                      ),
                    ],
                  ),

                  // ===== PHOTOS TAB =====
                  GridView.builder(
                    padding: EdgeInsets.all(ScreenUtil().setWidth(8)),
                    itemCount: photoGrid.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 6,
                    ),
                    itemBuilder: (context, index) {
                      return Hero(
                        tag: 'profile-photo-$index',
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(6),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => _openPhoto(index),
                            splashColor: FB_OPIUM_RED.withValues(alpha: 0.35),
                            highlightColor: FB_OPIUM_RED.withValues(alpha: 0.15),
                            child: Ink.image(
                              image: AssetImage(photoGrid[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostsTab() {
    if (_isLoadingPosts) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_postsError != null) {
      return Center(
        child: TextButton.icon(
          onPressed: _loadUserPosts,
          icon: const Icon(Icons.refresh),
          label: Text(_postsError!),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadUserPosts,
      child: ListView.builder(
        itemCount: _userPosts.length,
        itemBuilder: (context, index) {
          final post = _userPosts[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PostDetailsScreen(
                  userName: widget.userName,
                  postId: post.id,
                  postContent: '${post.title}\n\n${post.body}',
                  initialLikes: post.reactions,
                  initialComments: 0,
                ),
              ),
            ),
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
                vertical: ScreenUtil().setHeight(8),
              ),
              padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
              decoration: BoxDecoration(
                color: FB_SECONDARY,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: post.title,
                    fontSize: ScreenUtil().setSp(16),
                    color: FB_TEXT_COLOR_WHITE,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(8)),
                  CustomFont(
                    text: post.body,
                    fontSize: ScreenUtil().setSp(14),
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(8)),
                  CustomFont(
                    text: '${post.reactions} Likes',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_TEXT_COLOR_GREY,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class PhotoPreviewScreen extends StatelessWidget {
  final String imagePath;
  final String heroTag;

  const PhotoPreviewScreen({
    super.key,
    required this.imagePath,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.96),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Hero(
                tag: heroTag,
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4,
                  child: Image.asset(imagePath),
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: IconButton(
                tooltip: 'Close photo',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= POST DETAILS SCREEN =================

class PostDetailsScreen extends StatefulWidget {
  final String userName;
  final int postId;
  final String postContent;
  final int initialLikes;
  final int initialComments;

  const PostDetailsScreen({
    super.key,
    required this.userName,
    required this.postId,
    required this.postContent,
    required this.initialLikes,
    required this.initialComments,
  });

  @override
  State<PostDetailsScreen> createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  final PostService _postService = PostService();
  final TextEditingController _commentController = TextEditingController();
  List<Comment> commentsList = [];
  bool isLoadingComments = true;
  String? commentsError;
  late int likes;
  late int comments;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.initialLikes;
    comments = widget.initialComments;
    _loadComments();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadComments() async {
    try {
      final loadedComments = await _postService.fetchCommentsByPostId(widget.postId);
      if (!mounted) return;
      setState(() {
        commentsList = loadedComments;
        comments = loadedComments.length;
        isLoadingComments = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        isLoadingComments = false;
        commentsError = 'Unable to load comments.';
      });
    }
  }

  void _addComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      commentsList = [
        ...commentsList,
        Comment(
          id: DateTime.now().millisecondsSinceEpoch,
          body: text,
          username: 'You',
        ),
      ];
      comments = commentsList.length;
      _commentController.clear();
    });
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_SECONDARY,
        title: Text(widget.userName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, {'likes': likes, 'comments': comments});
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
            CustomFont(
              text: widget.postContent,
              fontSize: 16,
              color: FB_TEXT_COLOR_WHITE,
            ),
            const SizedBox(height: 12),
            CustomFont(
              text: '$likes Likes • $comments Comments',
              fontSize: 12,
              color: FB_TEXT_COLOR_GREY,
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: toggleLike,
                  icon: Icon(Icons.thumb_up,
                      color: isLiked ? Colors.blue : FB_TEXT_COLOR_GREY),
                  label: Text('Like',
                      style: TextStyle(
                          color: isLiked ? Colors.blue : FB_TEXT_COLOR_GREY)),
                ),
                TextButton.icon(
                  onPressed: () => FocusScope.of(context).requestFocus(),
                  icon: const Icon(Icons.comment_outlined,
                      color: FB_TEXT_COLOR_GREY),
                  label: const Text('Comment',
                      style: TextStyle(color: FB_TEXT_COLOR_GREY)),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined,
                      color: FB_TEXT_COLOR_GREY),
                  label: const Text('Share',
                      style: TextStyle(color: FB_TEXT_COLOR_GREY)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Comments',
              style: TextStyle(
                color: FB_TEXT_COLOR_WHITE,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            if (isLoadingComments)
              const Center(child: CircularProgressIndicator())
            else if (commentsError != null)
              TextButton.icon(
                onPressed: _loadComments,
                icon: const Icon(Icons.refresh),
                label: Text(commentsError!),
              )
            else if (commentsList.isEmpty)
              const Text(
                'No comments yet.',
                style: TextStyle(color: FB_TEXT_COLOR_GREY),
              )
            else
              ...commentsList.map(
                (comment) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(
                    comment.username,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(comment.body),
                ),
              ),
            const SizedBox(height: 8),
            TextField(
              controller: _commentController,
              style: const TextStyle(color: FB_TEXT_COLOR_WHITE),
              decoration: InputDecoration(
                hintText: 'Write a comment...',
                suffixIcon: IconButton(
                  tooltip: 'Post comment',
                  onPressed: _addComment,
                  icon: const Icon(Icons.send),
                ),
              ),
              onSubmitted: (_) => _addComment(),
            ),
          ],
        ),
    );
  }
}
