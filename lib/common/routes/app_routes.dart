import 'package:base_project_flutter_getx/common/routes/route_names.dart';
import 'package:base_project_flutter_getx/features/collection/view/collection_screen.dart';
import 'package:base_project_flutter_getx/features/home/view/home_screeen.dart';
import 'package:base_project_flutter_getx/features/product/view/product_screen.dart';
import 'package:base_project_flutter_getx/features/welcome/view/welcome_screen.dart';
import 'package:get/get.dart';

import '../../features/auth/views/splash_screen.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */
class AppRoutes {
  static appRoutes() => [
        GetPage(
            name: RouteNames.splashScreen, page: () => const SplashScreen()),
        GetPage(
            name: RouteNames.welcomeScreen, page: () => const WelcomeScreen()),
        GetPage(name: RouteNames.homeScreen, page: () => const HomeScreen()),
        GetPage(
            name: RouteNames.productScreen, page: () => const ProductScreen()),
        GetPage(
            name: RouteNames.collectionScreen,
            page: () => const CollectionScreen()),
      ];
}
