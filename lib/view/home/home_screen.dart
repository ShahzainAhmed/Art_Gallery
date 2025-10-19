// ignore_for_file: deprecated_member_use

import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 200.h,
                  width: 200.w,
                  decoration: BoxDecoration(
                    color: AppColors.kWhiteColor,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.kBlackColor.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(
                      AppAssets.pic1,
                      height: 140.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                    color: AppColors.kGold,
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    width: 200.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Omar Mahfoudi",
                              style: AppTypography.inter16Bold,
                            ),
                            Icon(
                              CupertinoIcons.heart,
                              size: 20.sp,
                              color: AppColors.kGreyColor.withOpacity(0.5),
                            ),
                          ],
                        ),
                        Text(
                          "Morning Bird 5, 2024",
                          style: AppTypography.interLight(11),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          "Ink on paper",
                          style: AppTypography.inter12Light
                              .copyWith(color: Colors.grey[600]),
                        ),
                        Text(
                          "\$1,500",
                          style: AppTypography.inter14ExtraBold,
                        ),
                      ],
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
