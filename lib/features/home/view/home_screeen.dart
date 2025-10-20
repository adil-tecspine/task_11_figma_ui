import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:base_project_flutter_getx/common/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_CategoryItemData> _categories = const <_CategoryItemData>[
    _CategoryItemData(
      name: StringsResource.strCategoryWomen,
      assetPath: StringPath.pathFemaleIcon,
    ),
    _CategoryItemData(
      name: StringsResource.strCategoryMen,
      assetPath: StringPath.pathMaleIcon,
    ),
    _CategoryItemData(
      name: StringsResource.strCategoryAccessories,
      assetPath: StringPath.pathAccessoriesIcon,
    ),
    _CategoryItemData(
      name: StringsResource.strCategoryBeauty,
      assetPath: StringPath.pathBeautyIcon,
    ),
  ];

  int _selectedCategoryIndex = 0;

  late final PageController _carouselController;
  final List<String> _carouselImages =
      List<String>.filled(3, StringPath.pathAutumnCollection);
  int _currentCarouselIndex = 0;
  final List<_FeatureProductData> _featureProducts =
      const <_FeatureProductData>[
    _FeatureProductData(
      name: StringsResource.strProductTurtleneckSweater,
      price: StringsResource.strPriceTurtleneckSweater,
      imagePath: StringPath.pathFeatureTurtleneck,
      backgroundColor: CustomColors.featureCardBackgroundPrimary,
    ),
    _FeatureProductData(
      name: StringsResource.strProductLongSleeveDress,
      price: StringsResource.strPriceLongSleeveDress,
      imagePath: StringPath.pathFeatureLongSleeve,
      backgroundColor: CustomColors.featureCardBackgroundPrimary,
    ),
    _FeatureProductData(
      name: StringsResource.strProductSportwearSet,
      price: StringsResource.strPriceSportwearSet,
      imagePath: StringPath.pathFeatureSportwear,
      backgroundColor: CustomColors.featureCardBackgroundSecondary,
    ),
    _FeatureProductData(
      name: StringsResource.strProductElegantDress,
      price: StringsResource.strPriceElegantDress,
      imagePath: StringPath.pathFeatureElegantDress,
      backgroundColor: CustomColors.featureCardBackgroundTertiary,
    ),
  ];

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
              _CategoriesSection(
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
              _CarouselSection(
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
                height: Dimens.d227,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  primary: false,
                  itemCount: _featureProducts.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: Dimens.d20),
                  itemBuilder: (BuildContext context, int index) {
                    final _FeatureProductData product = _featureProducts[index];
                    return _FeatureProductCard(product: product);
                  },
                ),
              ),
              const SizedBox(height: Dimens.d24),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoriesSection extends StatelessWidget {
  const _CategoriesSection({
    required this.categories,
    required this.selectedIndex,
    required this.onCategoryTap,
  });

  final List<_CategoryItemData> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List<Widget>.generate(categories.length, (int index) {
        final bool isSelected = selectedIndex == index;
        final _CategoryItemData category = categories[index];

        return Expanded(
          child: GestureDetector(
            onTap: () => onCategoryTap(index),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimens.d6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _CategoryIcon(
                    assetPath: category.assetPath,
                    isSelected: isSelected,
                  ),
                  const SizedBox(height: Dimens.d8),
                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Dimens.d10,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? CustomColors.categorySelectedText
                          : CustomColors.categoryUnselectedText,
                      letterSpacing: 0.06,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({
    required this.assetPath,
    required this.isSelected,
  });

  final String assetPath;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    if (isSelected) {
      return Container(
        padding: const EdgeInsets.all(Dimens.d4),
        decoration: BoxDecoration(
          color: CustomColors.categorySelectedBorder,
          shape: BoxShape.circle,
          border: Border.all(
            color: CustomColors.categorySelectedPrimary,
            width: Dimens.d1,
          ),
        ),
        child: Container(
          height: Dimens.d50,
          width: Dimens.d50,
          decoration: const BoxDecoration(
            color: CustomColors.categorySelectedInner,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: SvgPicture.asset(
              assetPath,
              height: Dimens.d24,
              width: Dimens.d24,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(Dimens.d5),
      child: Container(
        height: Dimens.d50,
        width: Dimens.d50,
        decoration: const BoxDecoration(
          color: CustomColors.categoryUnselectedBackground,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            assetPath,
            height: Dimens.d24,
            width: Dimens.d24,
            colorFilter: const ColorFilter.mode(
              CustomColors.categoryUnselectedIcon,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryItemData {
  const _CategoryItemData({
    required this.name,
    required this.assetPath,
  });

  final String name;
  final String assetPath;
}

class _FeatureProductCard extends StatelessWidget {
  const _FeatureProductCard({
    required this.product,
  });

  final _FeatureProductData product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Dimens.d126,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(Dimens.d10),
            child: Container(
              height: Dimens.d172,
              width: double.infinity,
              color: product.backgroundColor,
              child: Image.asset(
                product.imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: Dimens.d12),
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: Dimens.d12,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.12,
              color: CustomColors.featureTitle,
            ),
          ),
          const SizedBox(height: Dimens.d2),
          Text(
            product.price,
            style: const TextStyle(
              fontSize: Dimens.d16,
              fontWeight: FontWeight.w700,
              color: CustomColors.featureTitle,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureProductData {
  const _FeatureProductData({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.backgroundColor,
  });

  final String name;
  final String price;
  final String imagePath;
  final Color backgroundColor;
}

class _CarouselSection extends StatelessWidget {
  const _CarouselSection({
    required this.images,
    required this.controller,
    required this.currentIndex,
    required this.onPageChanged,
  });

  final List<String> images;
  final PageController controller;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Dimens.d168,
      child: Stack(
        children: <Widget>[
          PageView.builder(
            controller: controller,
            physics: const BouncingScrollPhysics(),
            itemCount: images.length,
            onPageChanged: onPageChanged,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index == images.length - 1 ? Dimens.d0 : Dimens.d12,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Dimens.d24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      Image.asset(
                        images[index],
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: <Color>[
                              Colors.black.withValues(alpha: 0.05),
                              Colors.black.withValues(alpha: 0.15),
                            ],
                          ),
                        ),
                      ),
                      const Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.only(
                              right: Dimens.d16, top: Dimens.d16),
                          child: Text(
                            StringsResource.strAutumnCollectionTitle,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: Dimens.d24,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: Dimens.d12,
            child: _CarouselIndicator(
              length: images.length,
              currentIndex: currentIndex,
            ),
          ),
        ],
      ),
    );
  }
}

class _CarouselIndicator extends StatelessWidget {
  const _CarouselIndicator({
    required this.length,
    required this.currentIndex,
  });

  final int length;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(length, (int index) {
        final bool isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: Dimens.d3),
          width: isActive ? Dimens.d10 : Dimens.d6,
          height: Dimens.d6,
          decoration: BoxDecoration(
            color: isActive
                ? CustomColors.carouselIndicatorActive
                : CustomColors.carouselIndicatorInactive,
            borderRadius: BorderRadius.circular(Dimens.d6),
          ),
        );
      }),
    );
  }
}
