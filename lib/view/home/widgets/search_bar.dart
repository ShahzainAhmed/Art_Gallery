// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const SearchBarWidget({
    super.key,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 200.w,
      decoration: BoxDecoration(
        color: AppColors.kWhiteColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(50),
        // boxShadow: [
        //   BoxShadow(
        //     color: AppColors.kBlackColor.withOpacity(0.05),
        //     blurRadius: 8,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
      ),
      child: Center(
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          textAlignVertical: TextAlignVertical.center,
          style: AppTypography.inter14Medium
              .copyWith(color: AppColors.kBlackColor),
          decoration: InputDecoration(
            prefixIcon: Icon(
              CupertinoIcons.search,
              color: AppColors.kGreyColor,
            ),
            hintText: "Search Gallery",
            hintStyle: AppTypography.inter10Light.copyWith(
                color: AppColors.kGreyColor.withOpacity(0.7), letterSpacing: 0),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            contentPadding: EdgeInsets.only(bottom: 8.h),
          ),
        ),
      ),
    );
  }
}
