import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:base_project_flutter_getx/features/home/models/category_item_data.dart';
import 'package:base_project_flutter_getx/features/home/models/feature_product_data.dart';
import 'package:base_project_flutter_getx/features/home/models/recommended_product_data.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  HomeController();

  final List<CategoryItemData> categories = const <CategoryItemData>[
    CategoryItemData(
      name: StringsResource.strCategoryWomen,
      assetPath: StringPath.pathFemaleIcon,
    ),
    CategoryItemData(
      name: StringsResource.strCategoryMen,
      assetPath: StringPath.pathMaleIcon,
    ),
    CategoryItemData(
      name: StringsResource.strCategoryAccessories,
      assetPath: StringPath.pathAccessoriesIcon,
    ),
    CategoryItemData(
      name: StringsResource.strCategoryBeauty,
      assetPath: StringPath.pathBeautyIcon,
    ),
  ];

  final List<FeatureProductData> featureProducts = const <FeatureProductData>[
    FeatureProductData(
      name: StringsResource.strProductTurtleneckSweater,
      price: StringsResource.strPriceTurtleneckSweater,
      imagePath: StringPath.pathFeatureTurtleneck,
      backgroundColor: CustomColors.featureCardBackgroundPrimary,
    ),
    FeatureProductData(
      name: StringsResource.strProductLongSleeveDress,
      price: StringsResource.strPriceLongSleeveDress,
      imagePath: StringPath.pathFeatureLongSleeve,
      backgroundColor: CustomColors.featureCardBackgroundPrimary,
    ),
    FeatureProductData(
      name: StringsResource.strProductSportwearSet,
      price: StringsResource.strPriceSportwearSet,
      imagePath: StringPath.pathFeatureSportwear,
      backgroundColor: CustomColors.featureCardBackgroundSecondary,
    ),
    FeatureProductData(
      name: StringsResource.strProductElegantDress,
      price: StringsResource.strPriceElegantDress,
      imagePath: StringPath.pathFeatureElegantDress,
      backgroundColor: CustomColors.featureCardBackgroundTertiary,
    ),
  ];

  final List<RecommendedProductData> recommendedProducts =
      const <RecommendedProductData>[
    RecommendedProductData(
      name: StringsResource.strProductWhiteFashionHoodie,
      price: StringsResource.strPriceWhiteFashionHoodie,
      imagePath: StringPath.preRecommendedWhiteFashionHoodie,
    ),
    RecommendedProductData(
      name: StringsResource.strProductWhiteFashionHoodie,
      price: StringsResource.strPriceWhiteFashionHoodie,
      imagePath: StringPath.preRecommendedWhiteFashionHoodie,
    ),
    RecommendedProductData(
      name: StringsResource.strProductWhiteFashionHoodie,
      price: StringsResource.strPriceWhiteFashionHoodie,
      imagePath: StringPath.preRecommendedWhiteFashionHoodie,
    ),
  ];

  final List<String> carouselImages =
      List<String>.filled(3, StringPath.pathAutumnCollection);

  late final PageController carouselController;

  int selectedCategoryIndex = 0;
  int currentCarouselIndex = 0;

  @override
  void onInit() {
    super.onInit();
    carouselController = PageController();
  }

  void updateSelectedCategory(int index) {
    if (selectedCategoryIndex == index) {
      return;
    }
    selectedCategoryIndex = index;
    update();
  }

  void updateCarouselIndex(int index) {
    if (currentCarouselIndex == index) {
      return;
    }
    currentCarouselIndex = index;
    update();
  }

  @override
  void onClose() {
    carouselController.dispose();
    super.onClose();
  }
}
