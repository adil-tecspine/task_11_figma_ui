import 'package:flutter/material.dart';

import '../../../common/utils/CustomColors.dart';
import '../../../common/utils/dimens.dart';
import '../../../common/utils/string_path.dart';
import '../../../common/utils/string_resources.dart';
import '../../../common/widgets/circular_icon_button.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  static const double _heroHeight = Dimens.d210;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final double topPadding = mediaQuery.padding.top;
    const double horizontalPadding = Dimens.d24;
    const double cardSpacing = Dimens.d16;
    final double cardWidth =
        (mediaQuery.size.width - (horizontalPadding * 2) - cardSpacing) / 2;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: _heroHeight + topPadding,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      StringPath.pathCollectionHero,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: topPadding + Dimens.d16,
                    left: horizontalPadding,
                    child: CircularIconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.black,
                        size: Dimens.d18,
                      ),
                      elevation: Dimens.d2,
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: Dimens.d32,
                      ),
                      child: Text(
                        StringsResource.strAutumnCollectionTitle,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: Dimens.d22,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -Dimens.d30),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Dimens.d30),
                    topRight: Radius.circular(Dimens.d30),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    Dimens.d32,
                    horizontalPadding,
                    Dimens.d32 + mediaQuery.padding.bottom,
                  ),
                  child: Wrap(
                    spacing: cardSpacing,
                    runSpacing: Dimens.d24,
                    children: _collectionProducts
                        .map(
                          (product) => _CollectionProductCard(
                            product: product,
                            width: cardWidth,
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CollectionProductCard extends StatelessWidget {
  const _CollectionProductCard({
    required this.product,
    required this.width,
  });

  final _CollectionProduct product;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: width,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(Dimens.d20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(Dimens.d20),
                  child: Image.asset(
                    product.imagePath,
                    height: Dimens.d212,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: Dimens.d12,
                  right: Dimens.d12,
                  child: CircularIconButton(
                    size: Dimens.d36,
                    elevation: Dimens.d2,
                    shadowColor: Colors.black.withOpacity(0.08),
                    backgroundColor: Colors.white,
                    icon: Icon(
                      Icons.favorite,
                      color: product.isFavorite
                          ? CustomColors.collectionFavoriteActive
                          : CustomColors.collectionFavoriteInactive,
                    ),
                    onTap: () {},
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Dimens.d12,
                Dimens.d16,
                Dimens.d12,
                Dimens.d16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: Dimens.d12,
                          fontWeight: FontWeight.w500,
                          color: CustomColors.featureTitle,
                        ) ??
                        const TextStyle(
                          fontSize: Dimens.d14,
                          fontWeight: FontWeight.w500,
                          color: CustomColors.featureTitle,
                        ),
                  ),
                  const SizedBox(height: Dimens.d8),
                  Text(
                    product.price,
                    style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: Dimens.d16,
                          fontWeight: FontWeight.w700,
                          color: CustomColors.featureTitle,
                        ) ??
                        const TextStyle(
                          fontSize: Dimens.d16,
                          fontWeight: FontWeight.w700,
                          color: CustomColors.featureTitle,
                        ),
                  ),
                  const SizedBox(height: Dimens.d8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _RatingStars(rating: product.rating),
                      const SizedBox(width: Dimens.d6),
                      Text(
                        product.reviewCount,
                        style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: Dimens.d10,
                              fontWeight: FontWeight.w400,
                              color: CustomColors.featureTitle,
                            ) ??
                            const TextStyle(
                              fontSize: Dimens.d10,
                              fontWeight: FontWeight.w400,
                              color: CustomColors.featureTitle,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingStars extends StatelessWidget {
  const _RatingStars({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starPosition = index + 1;
        IconData icon;
        if (rating >= starPosition) {
          icon = Icons.star;
        } else if (rating >= starPosition - 0.5) {
          icon = Icons.star_half;
        } else {
          icon = Icons.star_border;
        }

        final Color color = icon == Icons.star_border
            ? CustomColors.collectionRatingInactive
            : CustomColors.productRatingStar;

        return Padding(
          padding: EdgeInsets.only(right: index == 4 ? 0 : Dimens.d2),
          child: Icon(
            icon,
            size: Dimens.d12,
            color: color,
          ),
        );
      }),
    );
  }
}

class _CollectionProduct {
  const _CollectionProduct({
    required this.title,
    required this.price,
    required this.reviewCount,
    required this.imagePath,
    required this.rating,
    required this.isFavorite,
  });

  final String title;
  final String price;
  final String reviewCount;
  final String imagePath;
  final double rating;
  final bool isFavorite;
}

const List<_CollectionProduct> _collectionProducts = [
  _CollectionProduct(
    title: StringsResource.strCollectionKnittedVestDress,
    price: StringsResource.strPriceKnittedVestDress,
    reviewCount: StringsResource.strReviewCountFifty,
    imagePath: StringPath.pathCollectionKnittedVestDress,
    rating: 5.0,
    isFavorite: true,
  ),
  _CollectionProduct(
    title: StringsResource.strCollectionKnittedDress,
    price: StringsResource.strPriceKnittedDress,
    reviewCount: StringsResource.strReviewCountThirtyNine,
    imagePath: StringPath.pathCollectionKnittedDress,
    rating: 5.0,
    isFavorite: false,
  ),
  _CollectionProduct(
    title: StringsResource.strCollectionRibbedTop,
    price: StringsResource.strPriceRibbedTop,
    reviewCount: StringsResource.strReviewCountThirtySeven,
    imagePath: StringPath.pathCollectionRibbedTop,
    rating: 4.0,
    isFavorite: false,
  ),
  _CollectionProduct(
    title: StringsResource.strCollectionCropTopBeige,
    price: StringsResource.strPriceCropTopBeige,
    reviewCount: StringsResource.strReviewCountThirtyNine,
    imagePath: StringPath.pathCollectionCropTopBeige,
    rating: 5.0,
    isFavorite: true,
  ),
];
