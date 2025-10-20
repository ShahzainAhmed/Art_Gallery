import 'package:art_galleryy/models/category_model.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 4.h,
        crossAxisSpacing: 4.w,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: categoryList[index].color,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                categoryList[index].image,
                height: 100.h,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 10.h),
              Text(
                categoryList[index].title,
                style: AppTypography.inter10Light
                    .copyWith(color: AppColors.kWhiteColor),
              )
            ],
          ),
        );
      },
    );
  }
}
