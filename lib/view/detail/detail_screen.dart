// ignore_for_file: deprecated_member_use

import 'package:animate_do/animate_do.dart';
import 'package:bounce/bounce.dart' as bounce;
import 'package:art_galleryy/models/art_gallery_model.dart';
import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ArtGalleryModel modelData = Get.arguments;
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 90,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Iconsax.arrow_left_2),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Icon(Iconsax.menu),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    duration: const Duration(milliseconds: 600),
                    child: Text(
                      modelData.artist.replaceAll(' ', '\n'),
                      style: AppTypography.playfair40Bold.copyWith(height: 1.1),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 400),
                  duration: const Duration(milliseconds: 600),
                  child: Text(
                    modelData.subtitle,
                    style: AppTypography.inter12Medium,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 20.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 500),
                  duration: const Duration(milliseconds: 600),
                  child: Container(
                    height: 260.h,
                    width: 260.w,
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
                      child: FadeInUp(
                        delay: const Duration(milliseconds: 600),
                        duration: const Duration(milliseconds: 600),
                        child: bounce.Bounce(
                          child: Container(
                            height: 200.h,
                            width: 170.w,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.kBlackColor.withOpacity(0.3),
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  offset: Offset(1, 1),
                                ),
                              ],
                              image: DecorationImage(
                                image: AssetImage(modelData.image),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 700),
                  duration: const Duration(milliseconds: 600),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.star_outline_rounded,
                        size: 20,
                        color: AppColors.kBlackColor.withOpacity(0.7),
                      ),
                      Text(
                        "Unique Work",
                        style: AppTypography.interMedium(11).copyWith(
                          color: AppColors.kBlackColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                FadeInUp(
                  delay: const Duration(milliseconds: 800),
                  duration: const Duration(milliseconds: 600),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.star_outline_rounded,
                        size: 20,
                        color: AppColors.kBlackColor.withOpacity(0.7),
                      ),
                      Text(
                        "Includes a Certificate of Authenticity",
                        style: AppTypography.interMedium(11).copyWith(
                          decoration: TextDecoration.underline,
                          height: 2,
                          color: AppColors.kBlackColor,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 900),
                  duration: const Duration(milliseconds: 600),
                  child: Text(
                    modelData.medium,
                    style: AppTypography.interMedium(11).copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                FadeInUp(
                  delay: const Duration(milliseconds: 1000),
                  duration: const Duration(milliseconds: 600),
                  child: Text(
                    modelData.size,
                    style: AppTypography.interMedium(11).copyWith(
                      color: Colors.grey[600],
                      letterSpacing: 0,
                    ),
                  ),
                ),
                SizedBox(height: 26.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 1100),
                  duration: const Duration(milliseconds: 600),
                  child: bounce.Bounce(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 12.h),
                      decoration: BoxDecoration(
                        color: AppColors.kBlackColor,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        "Make an Offer",
                        style: AppTypography.inter14ExtraBold
                            .copyWith(color: AppColors.kWhiteColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 110.h,
              right: 10.w,
              child: Transform.rotate(
                angle: 0.2,
                child: bounce.Bounce(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      FadeInRight(
                        delay: const Duration(milliseconds: 1400),
                        duration: const Duration(milliseconds: 600),
                        child: Image.asset(
                          AppAssets.priceTag,
                          height: 70.h,
                        ),
                      ),
                      Positioned(
                        right: 34.w,
                        top: 28.h,
                        child: Transform.rotate(
                          angle: 0.26,
                          child: FadeInRight(
                            delay: const Duration(milliseconds: 1500),
                            duration: const Duration(milliseconds: 600),
                            child: Text(
                              "\$ ${modelData.price}",
                              style: AppTypography.inter16ExtraBold.copyWith(
                                color: AppColors.kBackgroundColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
