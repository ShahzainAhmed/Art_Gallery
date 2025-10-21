import 'package:art_galleryy/resources/app_assets.dart';
import 'package:art_galleryy/resources/app_colors.dart';
import 'package:art_galleryy/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(AppRoutes.bottomNavigationBar);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kWhiteColor,
      body: Center(
        child: Image.asset(
          AppAssets.category1,
          height: 100.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
