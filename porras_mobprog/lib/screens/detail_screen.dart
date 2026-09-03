import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';
import '../models/comment.dart';
import '../services/post_service.dart';
import '../services/user_service.dart';

class PostDetailsScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final int initialLikes;
  final int numComments;
  final String? imagePath;
  final int? postId;

  const PostDetailsScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.initialLikes,
    this.numComments = 0,
    this.postId,
    this.imagePath,
  });

  @override
  State<PostDetailsScreen> createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  late int likes;
  bool isLiked = false;
  final PostService _postService = PostService();
  final TextEditingController _commentController = TextEditingController();
  List<Comment> _comments = [];
  bool _isLoadingComments = false;
  String? _commentsError;
  String _currentUserName = 'You';

  @override
  void initState() {
    super.initState();
    likes = widget.initialLikes;
    _loadCurrentUserName();
    if (widget.postId != null) _loadComments();
  }

  Future<void> _loadCurrentUserName() async {
    final savedUser = await UserService().loadSavedUser();
    if (!mounted) return;

    final fullName = [savedUser?.firstName, savedUser?.lastName]
        .where((value) => value != null && value.trim().isNotEmpty)
        .join(' ');

    setState(() {
      _currentUserName = fullName.isNotEmpty
          ? fullName
          : (savedUser?.username.isNotEmpty == true ? savedUser!.username : 'You');
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadComments() async {
    setState(() => _isLoadingComments = true);
    try {
      final comments = await _postService.fetchCommentsByPostId(widget.postId!);
      if (!mounted) return;
      setState(() {
        _comments = comments;
        _isLoadingComments = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoadingComments = false;
        _commentsError = 'Unable to load comments.';
      });
    }
  }

  void _addComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments = [
        ..._comments,
        Comment(
          id: DateTime.now().millisecondsSinceEpoch,
          body: text,
          username: _currentUserName,
        ),
      ];
      _commentController.clear();
    });
  }

  int get _displayedCommentCount => _comments.length;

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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, likes); // Return updated likes
          },
        ),
        title: CustomFont(
          text: widget.userName,
          fontSize: 18.sp,
          color: FB_TEXT_COLOR_WHITE,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post content
            CustomFont(
              text: widget.postContent,
              fontSize: 16.sp,
              color: FB_TEXT_COLOR_WHITE,
            ),

            // Optional image
            if (widget.imagePath != null) ...[
              SizedBox(height: 12.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  widget.imagePath!,
                  fit: BoxFit.cover,
                ),
              ),
            ],

            SizedBox(height: 20.h),

            // Likes & comments
            Row(
              children: [
                CustomFont(
                  text: '$likes Likes',
                  fontSize: 13.sp,
                  color: FB_TEXT_COLOR_GREY,
                ),
                SizedBox(width: 15.w),
                CustomFont(
                  text: '$_displayedCommentCount Comments',
                  fontSize: 13.sp,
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
                  onPressed: toggleLike,
                  icon: Icon(
                    isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    color: isLiked ? Colors.blue : FB_TEXT_COLOR_GREY,
                  ),
                  label: CustomFont(
                    text: 'Like',
                    fontSize: 14.sp,
                    color: isLiked ? Colors.blue : FB_TEXT_COLOR_GREY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => FocusScope.of(context).requestFocus(),
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                  label: CustomFont(
                    text: 'Comment',
                    fontSize: 14.sp,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_outlined,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                  label: CustomFont(
                    text: 'Share',
                    fontSize: 14.sp,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                ),
              ],
            ),
            if (widget.postId != null) ...[
              const SizedBox(height: 16),
              const Text(
                'Comments',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              if (_isLoadingComments)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_commentsError != null)
                TextButton.icon(
                  onPressed: _loadComments,
                  icon: const Icon(Icons.refresh),
                  label: Text(_commentsError!),
                )
              else if (_comments.isEmpty)
                const Text('No comments yet.'),
              ..._comments.map(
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
              TextField(
                controller: _commentController,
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
          ],
        ),
      ),
    );
  }
}
