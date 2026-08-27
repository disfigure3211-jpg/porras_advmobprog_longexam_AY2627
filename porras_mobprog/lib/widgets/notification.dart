import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_font.dart';
import '../widgets/constants.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.likes,
    required this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final int likes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15.sp),
        decoration: const BoxDecoration(
          color: FB_SECONDARY,
          border: Border(
            bottom: BorderSide(
              color: FB_DIVIDER_COLOR,
              width: 0.8,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.person,
              size: 58.sp,
              color: FB_TEXT_COLOR_GREY,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: name,
                    fontSize: 18.sp,
                    color: FB_TEXT_COLOR_WHITE,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomFont(
                    text: post,
                    fontSize: 13.sp,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                  SizedBox(height: 4.h),
                  CustomFont(
                    text: '$likes Likes',
                    fontSize: 12.sp,
                    color: FB_TEXT_COLOR_GREY,
                  ),
                  CustomFont(
                    text: description,
                    fontSize: 11.sp,
                    color: FB_TEXT_COLOR_GREY,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.more_horiz,
              color: FB_TEXT_COLOR_GREY,
            ),
          ],
        ),
      ),
    );
  }
}
