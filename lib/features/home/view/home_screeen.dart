import 'package:base_project_flutter_getx/common/routes/route_names.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:base_project_flutter_getx/common/widgets/section_header.dart';
import 'package:base_project_flutter_getx/features/home/controller/home_controller.dart';
import 'package:base_project_flutter_getx/features/home/models/feature_product_data.dart';
import 'package:base_project_flutter_getx/features/home/models/recommended_product_data.dart';
import 'package:base_project_flutter_getx/features/home/view/carousel_section.dart';
import 'package:base_project_flutter_getx/features/home/view/categories_section.dart';
import 'package:base_project_flutter_getx/features/home/view/feature_product_card.dart';
import 'package:base_project_flutter_getx/features/home/view/new_collection_banner.dart';
import 'package:base_project_flutter_getx/features/home/view/recommended_product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (HomeController controller) {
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
                    categories: controller.categories,
                    selectedIndex: controller.selectedCategoryIndex,
                    onCategoryTap: controller.updateSelectedCategory,
                  ),
                  const SizedBox(height: Dimens.d24),
                  CarouselSection(
                    images: controller.carouselImages,
                    controller: controller.carouselController,
                    currentIndex: controller.currentCarouselIndex,
                    onPageChanged: controller.updateCarouselIndex,
                  ),
                  const SizedBox(height: Dimens.d24),
                  SectionHeader(
                    title: StringsResource.strFeatureProducts,
                    actionLabel: StringsResource.strShowAll,
                    onActionTap: () => Get.toNamed(RouteNames.productScreen),
                  ),
                  const SizedBox(height: Dimens.d16),
                  SizedBox(
                    height: Dimens.d228,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      primary: false,
                      itemCount: controller.featureProducts.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: Dimens.d20),
                      itemBuilder: (BuildContext context, int index) {
                        final FeatureProductData product =
                            controller.featureProducts[index];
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
                      itemCount: controller.recommendedProducts.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: Dimens.d16),
                      itemBuilder: (BuildContext context, int index) {
                        final RecommendedProductData product =
                            controller.recommendedProducts[index];
                        return RecommendedProductCard(product: product);
                      },
                    ),
                  ),
                  const SizedBox(height: Dimens.d24),
                  SectionHeader(
                    title: StringsResource.strTopCollection,
                    actionLabel: StringsResource.strShowAll,
                    onActionTap: () => Get.toNamed(RouteNames.collectionScreen),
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
      },
    );
  }
}
