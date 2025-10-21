// ignore_for_file: deprecated_member_use

import 'package:art_galleryy/models/art_gallery_model.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:like_button/like_button.dart';

class LargeTiles extends StatelessWidget {
  final ArtGalleryModel artGalleryModel;
  final VoidCallback onTap;

  const LargeTiles({
    super.key,
    required this.artGalleryModel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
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
              child: Container(
                height: 140.h,
                width: 120.w,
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
                    image: AssetImage(artGalleryModel.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Container(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              width: 200.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        artGalleryModel.artist,
                        style: AppTypography.inter16Bold,
                      ),
                      LikeButton(
                        size: 20.sp,
                        circleColor: CircleColor(
                          start: AppColors.kCategory3,
                          end: AppColors.kCategory3,
                        ),
                        bubblesColor: BubblesColor(
                          dotPrimaryColor: AppColors.kCategory3,
                          dotSecondaryColor: AppColors.kCategory3,
                        ),
                        likeBuilder: (bool isLiked) {
                          return Icon(
                            isLiked ? Iconsax.heart5 : Iconsax.heart,
                            color: isLiked ? AppColors.kCategory3 : Colors.grey,
                            size: 20.sp,
                          );
                        },
                      ),
                    ],
                  ),
                  Text(
                    artGalleryModel.subtitle,
                    style: AppTypography.interLight(11),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    artGalleryModel.medium,
                    style: AppTypography.inter12Light.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    "\$${artGalleryModel.price}",
                    style: AppTypography.inter16ExtraBold,
                  ),
                ],
              ))
        ],
      ),
    );
  }
}
