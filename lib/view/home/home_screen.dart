import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:art_galleryy/view/home/widgets/search_bar.dart';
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
            Text("Welcome to",
                style: AppTypography.kMedium14.copyWith(letterSpacing: 0.0)),
            Text(
              "Arts Gallery",
              style: AppTypography.kBold22
                  .copyWith(fontSize: 44, height: 1.2, letterSpacing: 0.0),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                SearchBarWidget(),
                SizedBox(width: 8.w),
                CircleAvatar(
                  backgroundColor: AppColors.kWhiteColor,
                  radius: 16.r,
                  child: Icon(Icons.notifications_active_outlined,
                      color: AppColors.kBlackColor, size: 14.sp),
                )
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "For You",
                  style: AppTypography.kMedium26,
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16.sp,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
