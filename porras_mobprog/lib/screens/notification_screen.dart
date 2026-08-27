import 'package:flutter/material.dart';
import '../widgets/custom_font.dart';
import '../widgets/constants.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> notifications = [
    {
      'name': 'Jamir Kurt Quillang',
      'post': 'TOP 1 GLOBAL GUSION.',
      'description': 'tagged you in a post',
      'imagePath': 'assets/images/5edca251-c3ab-4b97-9a86-88b26b0523ad.jpg',
      'likes': 0,
      'comments': 2,
    },
    {
      'name': 'Cheska Salazar',
      'post': '',
      'description': 'sent a friend request.',
      'imagePath': 'assets/images/93fda14-5ecd-4b50-841e-30254988b540.jpg',
      'likes': 0,
      'comments': 0,
    },
    {
      'name': 'Enzo Macaspac',
      'post': 'NEW MOUSE',
      'description': 'added a new post.',
      'imagePath': 'assets/images/65f27ab2-fb93-494a-94ce-81d12e8be498.jpg',
      'likes': 3,
      'comments': 1,
    },
    {
      'name': 'Josh Ding',
      'post': 'Lifestyle lang dong',
      'description': 'shared a video with you.',
      'imagePath': 'assets/images/193a82d3-8407-4014-9161-b7e6aebf5aca.jpg',
      'likes': 1,
      'comments': 4,
    },
    {
      'name': 'Carl Joshua Bernardo',
      'post': 'ivana alawi talaga oh!!!',
      'description': 'mentioned you in a story.',
      'imagePath': 'assets/images/47810426-675f-4c8b-8959-f1883b7a6740.jpg',
      'likes': 5,
      'comments': 3,
    },
    {
      'name': '2hollis',
      'post': 'boy life.',
      'description': 'added a new post.',
      'imagePath': 'assets/images/a2e55061-2f28-4a1d-878f-6cc97e32ed69.jpg',
      'likes': 7,
      'comments': 2,
    },
    {
      'name': 'Renz Ignacio',
      'post': 'tungko number 1!!!!!',
      'description': 'tagged you in a post',
      'imagePath': 'assets/images/a7a9e606-94e5-4938-bc50-89f4bd6e036d.jpg',
      'likes': 2,
      'comments': 1,
    },
    {
      'name': 'NETTSPEND',
      'post': 'New music out now.',
      'description': 'added a new post.',
      'imagePath': 'assets/images/c9a0d0c3-d169-40e1-80ba-5a8d3c4cd4df.jpg',
      'likes': 10,
      'comments': 6,
    },
    {
      'name': 'Jsam Kurosaki',
      'post': 'Parang tayo lang perds',
      'description': 'reacted ❤️ to your post.',
      'imagePath': 'assets/images/c336ab91-5a54-41a6-8a81-15e5cda5208f.jpg',
      'likes': 4,
      'comments': 0,
    },
    {
      'name': 'Mj Lalu',
      'post': 'Lakas ko mag bilyar ya',
      'description': 'commented "Paturo kuyaaa".',
      'imagePath': 'assets/images/f4b34eb2-c8a8-4ee1-b485-a6cabe843caj.jpg',
      'likes': 6,
      'comments': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final item = notifications[index];

        return NotificationTile(
          name: item['name'],
          post: item['post'],
          description: item['description'],
          imagePath: item['imagePath'],
          likes: item['likes'],
          comments: item['comments'],
          onTap: () async {
            final result = await Navigator.push<Map<String, int>>(
              context,
              MaterialPageRoute(
                builder: (_) => PostDetailsScreen(
                  userName: item['name'],
                  postContent: item['post'],
                  imagePath: item['imagePath'],
                  initialLikes: item['likes'],
                  initialComments: item['comments'],
                ),
              ),
            );

            if (result != null) {
              setState(() {
                notifications[index]['likes'] = result['likes'];
                notifications[index]['comments'] = result['comments'];
              });
            }
          },
        );
      },
    );
  }
}

/* ===================== NOTIFICATION TILE ===================== */

class NotificationTile extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String imagePath;
  final int likes;
  final int comments;
  final VoidCallback onTap;

  const NotificationTile({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.imagePath,
    required this.likes,
    required this.comments,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          color: FB_SECONDARY,
          border: Border(
            bottom: BorderSide(color: FB_DIVIDER_COLOR, width: 0.8),
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 29,
              backgroundImage: AssetImage(imagePath),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: name,
                    fontSize: 18,
                    color: FB_TEXT_COLOR_WHITE,
                    fontWeight: FontWeight.bold,
                  ),
                  if (post.isNotEmpty)
                    CustomFont(
                      text: post,
                      fontSize: 13,
                      color: FB_TEXT_COLOR_GREY,
                    ),
                  CustomFont(
                    text: '$likes Likes • $comments Comments',
                    fontSize: 12,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                  CustomFont(
                    text: description,
                    fontSize: 12,
                    color: FB_TEXT_COLOR_GREY,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_GREY),
          ],
        ),
      ),
    );
  }
}

/* ===================== POST DETAILS SCREEN ===================== */

class PostDetailsScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String imagePath;
  final int initialLikes;
  final int initialComments;

  const PostDetailsScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.imagePath,
    required this.initialLikes,
    required this.initialComments,
  });

  @override
  State<PostDetailsScreen> createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  late int likes;
  late int comments;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.initialLikes;
    comments = widget.initialComments;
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, {
              'likes': likes,
              'comments': comments,
            });
          },
        ),
        title: Text(widget.userName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage(widget.imagePath),
                ),
                const SizedBox(width: 10),
                Text(widget.userName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            Text(widget.postContent,
                style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 12),
            Text('$likes Likes • $comments Comments',
                style: const TextStyle(color: FB_TEXT_COLOR_GREY)),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: toggleLike,
                  icon: Icon(
                    Icons.thumb_up,
                    color: isLiked ? Colors.blue : FB_TEXT_COLOR_GREY,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked ? Colors.blue : FB_TEXT_COLOR_GREY,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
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
          ],
        ),
      ),
    );
  }
}
