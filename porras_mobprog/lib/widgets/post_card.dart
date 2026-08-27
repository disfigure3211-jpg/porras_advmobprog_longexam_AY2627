import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/constants.dart';
import 'custom_font.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numLikes;
  final int numComments;
  final String? imagePath;
  final VoidCallback? onTap;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numLikes,
    required this.numComments,
    this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: FB_SECONDARY,
        elevation: 0,
        margin: EdgeInsets.all(ScreenUtil().setWidth(8)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.person, color: FB_TEXT_COLOR_GREY),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: userName,
                          fontSize: ScreenUtil().setSp(16),
                          color: FB_TEXT_COLOR_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomFont(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: FB_TEXT_COLOR_GREY,
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_GREY),
                  ],
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                CustomFont(
                  text: postContent,
                  fontSize: ScreenUtil().setSp(14),
                  color: FB_TEXT_COLOR_WHITE,
                ),
              ],
            ),
          ),
          if (imagePath != null) ...[
            Container(
              height: ScreenUtil().setHeight(200),
              width: double.infinity,
              decoration: BoxDecoration(
                color: FB_LIGHT_PRIMARY,
                image: DecorationImage(
                  image: AssetImage(imagePath!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
          ],
          Padding(
            padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
            child: Row(
              children: [
                CustomFont(
                  text: '$numLikes Likes',
                  fontSize: ScreenUtil().setSp(12),
                  color: FB_TEXT_COLOR_GREY,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                CustomFont(
                  text: '$numComments Comments',
                  fontSize: ScreenUtil().setSp(12),
                  color: FB_TEXT_COLOR_GREY,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: FB_DIVIDER_COLOR),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _ActionButton(icon: Icons.thumb_up_outlined, label: 'Like'),
              _ActionButton(icon: Icons.comment_outlined, label: 'Comment'),
              _ActionButton(icon: Icons.share_outlined, label: 'Share'),
            ],
          ),
          const _CommentInput(),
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
        fontSize: ScreenUtil().setSp(14),
        color: FB_TEXT_COLOR_GREY,
      ),
    );
  }
}

class _CommentInput extends StatelessWidget {
  const _CommentInput();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(10),
        vertical: ScreenUtil().setHeight(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.person, color: FB_TEXT_COLOR_GREY, size: 22),
          SizedBox(width: ScreenUtil().setWidth(8)),
          Expanded(
            child: Container(
              height: ScreenUtil().setHeight(36),
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(12),
              ),
              decoration: BoxDecoration(
                color: FB_LIGHT_PRIMARY,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                'Write a comment...',
                style: TextStyle(
                  color: FB_TEXT_COLOR_GREY,
                  fontSize: ScreenUtil().setSp(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
