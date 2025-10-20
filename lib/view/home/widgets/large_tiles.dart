// ignore_for_file: deprecated_member_use

import 'package:art_galleryy/models/art_gallery_model.dart';
import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LargeTiles extends StatelessWidget {
  final ArtGalleryModel artGalleryModel;
  final VoidCallback onTap;
  const LargeTiles(
      {super.key, required this.artGalleryModel, required this.onTap});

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
              child: Image.asset(
                artGalleryModel.image,
                height: 140.h,
                fit: BoxFit.cover,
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
                      Icon(
                        CupertinoIcons.heart,
                        size: 20.sp,
                        color: AppColors.kGreyColor.withOpacity(0.5),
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
