import 'package:art_galleryy/routes/app_routes.dart';
import 'package:art_galleryy/view/detail/detail_screen.dart';
import 'package:art_galleryy/view/home/home_screen.dart';
import 'package:art_galleryy/view/splash/splash_screen.dart';
import 'package:art_galleryy/widgets/bottom_bar_widget.dart';
import 'package:get/get.dart';

class AppPages {
  AppPages._(); // private
  static var getPages = [
    GetPage(name: AppRoutes.splashScreen, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.bottomNavigationBar, page: () => const BottomBar()),
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.detailScreen, page: () => const DetailScreen()),
  ];
}
