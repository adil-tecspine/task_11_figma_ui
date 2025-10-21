import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:base_project_flutter_getx/common/widgets/section_header.dart';
import 'package:base_project_flutter_getx/features/home/models/category_item_data.dart';
import 'package:base_project_flutter_getx/features/home/models/feature_product_data.dart';
import 'package:base_project_flutter_getx/features/home/models/recommended_product_data.dart';
import 'package:base_project_flutter_getx/features/home/view/carousel_section.dart';
import 'package:base_project_flutter_getx/features/home/view/categories_section.dart';
import 'package:base_project_flutter_getx/features/home/view/feature_product_card.dart';
import 'package:base_project_flutter_getx/features/home/view/new_collection_banner.dart';
import 'package:base_project_flutter_getx/features/home/view/recommended_product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CategoryItemData> _categories = const <CategoryItemData>[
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

  final List<FeatureProductData> _featureProducts = const <FeatureProductData>[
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

  final List<RecommendedProductData> _recommendedProducts =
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

  final List<String> _carouselImages =
      List<String>.filled(3, StringPath.pathAutumnCollection);

  late final PageController _carouselController;
  int _selectedCategoryIndex = 0;
  int _currentCarouselIndex = 0;

  @override
  void initState() {
    super.initState();
    _carouselController = PageController();
  }

  @override
  void dispose() {
    _carouselController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(Dimens.d60),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimens.d16),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: Dimens.d26,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SvgPicture.asset(
                      StringPath.pathMenuIcon,
                      height: Dimens.d17,
                      width: Dimens.d20,
                    ),
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      StringsResource.strGemStore,
                      style: TextStyle(
                        fontSize: Dimens.d20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: Dimens.d26,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SvgPicture.asset(
                      StringPath.pathBellIcon,
                      height: Dimens.d26,
                      width: Dimens.d26,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.d16,
            vertical: Dimens.d24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              CategoriesSection(
                categories: _categories,
                selectedIndex: _selectedCategoryIndex,
                onCategoryTap: (int index) {
                  if (_selectedCategoryIndex == index) {
                    return;
                  }
                  setState(() {
                    _selectedCategoryIndex = index;
                  });
                },
              ),
              const SizedBox(height: Dimens.d24),
              CarouselSection(
                images: _carouselImages,
                controller: _carouselController,
                currentIndex: _currentCarouselIndex,
                onPageChanged: (int index) {
                  if (_currentCarouselIndex == index) {
                    return;
                  }
                  setState(() {
                    _currentCarouselIndex = index;
                  });
                },
              ),
              const SizedBox(height: Dimens.d24),
              const SectionHeader(
                title: StringsResource.strFeatureProducts,
                actionLabel: StringsResource.strShowAll,
              ),
              const SizedBox(height: Dimens.d16),
              SizedBox(
                height: Dimens.d228,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  primary: false,
                  itemCount: _featureProducts.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: Dimens.d20),
                  itemBuilder: (BuildContext context, int index) {
                    final FeatureProductData product = _featureProducts[index];
                    return FeatureProductCard(product: product);
                  },
                ),
              ),
              const SizedBox(height: Dimens.d24),
              const NewCollectionBanner(),
              const SizedBox(height: Dimens.d24),
              const SectionHeader(
                title: StringsResource.strRecommended,
                actionLabel: StringsResource.strShowAll,
              ),
              const SizedBox(height: Dimens.d16),
              SizedBox(
                height: Dimens.d66,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  primary: false,
                  itemCount: _recommendedProducts.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: Dimens.d16),
                  itemBuilder: (BuildContext context, int index) {
                    final RecommendedProductData product =
                        _recommendedProducts[index];
                    return RecommendedProductCard(product: product);
                  },
                ),
              ),
              const SizedBox(height: Dimens.d24),
              const SectionHeader(
                title: StringsResource.strTopCollection,
                actionLabel: StringsResource.strShowAll,
              ),
              const SizedBox(height: Dimens.d16),
              const TopCollectionBanner(),
              const SizedBox(height: Dimens.d16),
              const SummerCollectionBanner(),
              const SizedBox(height: Dimens.d16),
              const SmallPromotionalBannersRow(),
              const SizedBox(height: Dimens.d24),
            ],
          ),
        ),
      ),
    );
  }
}
