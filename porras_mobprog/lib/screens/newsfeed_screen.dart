import 'package:flutter/material.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';
import 'detail_screen.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _StatusCard(
          userName: 'John Roy Porras',
          postContent: 'Nagugutom ako',
          numLikes: 43,
          numComments: 13,
          date: 'December 1',
          imagePath: 'assets/images/f4b34eb2-c8a8-4ee1-b485-a6cabe843cac.jpg',
          postId: 1,
        ),
        _StatusCard(
          userName: 'NETTSPEND',
          postContent: 'NOTHING LIKE UUU',
          numLikes: 12932,
          numComments: 542,
          date: 'November 28',
          imagePath: 'assets/images/a7a9e606-94e5-4938-bc50-89f4bd6e036d.jpg',
          postId: 2,
        ),
        _StatusCard(
          userName: 'Lebron James',
          postContent: 'LETS GO MERALCO BOLTS!!',
          numLikes: 431528,
          numComments: 5344,
          date: 'November 1',
          postId: 3,
        ),
        _StatusCard(
          userName: 'Renji Abarai',
          postContent: 'i hate hollows </3',
          numLikes: 231,
          numComments: 1,
          date: 'October 28',
          imagePath: 'assets/images/9f3fad14-5ecd-4b50-841e-30254988b540.jpg',
          postId: 4,
        ),
        _StatusCard(
          userName: 'Cheska Salazar',
          postContent: 'LETS GO NU!!!!',
          numLikes: 32,
          numComments: 0,
          date: 'January 9',
          postId: 5,
        ),
      ],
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
