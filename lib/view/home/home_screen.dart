// ignore_for_file: deprecated_member_use

import 'package:art_galleryy/models/art_gallery_model.dart';
import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:art_galleryy/routes/app_routes.dart';
import 'package:art_galleryy/view/home/widgets/category_widget.dart';
import 'package:art_galleryy/view/home/widgets/large_tiles.dart';
import 'package:art_galleryy/view/home/widgets/search_bar.dart';
import 'package:art_galleryy/widgets/circle_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List auctionList = [
      AppAssets.auction1,
      AppAssets.auction2,
      AppAssets.auction3,
      AppAssets.auction4,
      AppAssets.auction5,
      AppAssets.auction6,
    ];
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 70.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Text(
                      "Welcome to",
                      style: AppTypography.inter14Medium
                          .copyWith(letterSpacing: 0.0),
                    ),
                    Spacer(),
                    CircleIconWidget(icon: Icons.menu),
                    SizedBox(width: 6.w),
                    CircleIconWidget(isIcon: false)
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Arts Gallery",
                  style: AppTypography.playfair38Bold.copyWith(height: 0.6),
                ),
              ),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    SearchBarWidget(),
                    SizedBox(width: 8.w),
                    CircleIconWidget(icon: Icons.notifications_active_outlined),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("For You", style: AppTypography.playfair26Medium),
                    Icon(Icons.arrow_forward_ios_rounded),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                height: 305.h,
                child: ListView.separated(
                  itemCount: artGalleryList.length,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  separatorBuilder: (context, index) => SizedBox(width: 10.w),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return LargeTiles(
                      artGalleryModel: artGalleryList[index],
                      onTap: () => Get.toNamed(
                        AppRoutes.detailScreen,
                        arguments: artGalleryList[index],
                      ),
                    );
                  },
                ),
              ),
              Divider(
                indent: 20.w,
                endIndent: 20.w,
                thickness: 1,
                color: AppColors.kGreyColor.withOpacity(0.2),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child:
                    Text("Categories", style: AppTypography.playfair26Medium),
              ),
              CategoryWidget(),
              SizedBox(height: 10.h),
              Divider(
                indent: 20.w,
                endIndent: 20.w,
                thickness: 1,
                color: AppColors.kGreyColor.withOpacity(0.2),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text("Auctions", style: AppTypography.playfair26Medium),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 100.h,
                child: ListView.separated(
                  itemCount: auctionList.length,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  separatorBuilder: (context, index) => SizedBox(width: 10.w),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: 100.h,
                      width: 100.w,
                      child: Image.asset(
                        auctionList[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
