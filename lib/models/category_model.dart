import 'dart:ui';

import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';

class CategoryModel {
  final String title;
  final String image;
  final Color color;

  CategoryModel({
    required this.title,
    required this.image,
    required this.color,
  });
}

List categoryList = [
  CategoryModel(
    title: "Size",
    image: AppAssets.category1,
    color: AppColors.kCategory1,
  ),
  CategoryModel(
    title: "Color",
    image: AppAssets.category2,
    color: AppColors.kCategory2,
  ),
  CategoryModel(
    title: "Movements",
    image: AppAssets.category3,
    color: AppColors.kCategory3,
  ),
  CategoryModel(
    title: "Mediums",
    image: AppAssets.category4,
    color: AppColors.kCategory4,
  ),
];
