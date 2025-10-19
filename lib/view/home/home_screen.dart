// ignore_for_file: deprecated_member_use

import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:art_galleryy/view/home/widgets/large_tiles.dart';
import 'package:art_galleryy/view/home/widgets/search_bar.dart';
import 'package:art_galleryy/widgets/circle_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 70.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Welcome to",
                  style:
                      AppTypography.inter14Medium.copyWith(letterSpacing: 0.0),
                ),
                Spacer(),
                CircleIconWidget(icon: Icons.menu),
                SizedBox(width: 6.w),
                CircleIconWidget(isIcon: false)
              ],
            ),
            Text(
              "Arts Gallery",
              style: AppTypography.playfair38Bold.copyWith(height: 0.6),
            ),
            SizedBox(height: 30.h),
            Row(
              children: [
                SearchBarWidget(),
                SizedBox(width: 8.w),
                CircleIconWidget(icon: Icons.notifications_active_outlined),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("For You", style: AppTypography.playfair24Medium),
                Icon(Icons.arrow_forward_ios_rounded),
              ],
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 400.h,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(width: 10.w),
                itemCount: 5,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return LargeTiles();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
