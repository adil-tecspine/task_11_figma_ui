import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  late final PageController pageController;

  int currentImageIndex = 0;
  int selectedColorIndex = 0;
  int selectedSizeIndex = 2;

  static const List<String> _productImages = <String>[
    StringPath.pathProductSportwearHero,
    StringPath.pathProductSportwearHero,
    StringPath.pathProductSportwearHero,
    StringPath.pathProductSportwearHero,
  ];

  static const List<Color> _colorOptions = <Color>[
    CustomColors.productColorPeach,
    CustomColors.productColorBlack,
    CustomColors.productColorCoral,
  ];

  static const List<String> _sizeOptions = <String>[
    StringsResource.strSizeSmall,
    StringsResource.strSizeMedium,
    StringsResource.strSizeLarge,
  ];

  List<String> get productImages => _productImages;
  List<Color> get colorOptions => _colorOptions;
  List<String> get sizeOptions => _sizeOptions;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onImageChanged(int index) {
    if (currentImageIndex == index) {
      return;
    }
    currentImageIndex = index;
    update();
  }

  void selectColor(int index) {
    if (selectedColorIndex == index) {
      return;
    }
    selectedColorIndex = index;
    update();
  }

  void selectSize(int index) {
    if (selectedSizeIndex == index) {
      return;
    }
    selectedSizeIndex = index;
    update();
  }
}
