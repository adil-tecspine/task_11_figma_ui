import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:flutter/material.dart';

class NewCollectionBanner extends StatelessWidget {
  const NewCollectionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PromotionalBanner(
      height: Dimens.d172,
      backgroundColor: CustomColors.newCollectionBackground,
      tag: StringsResource.strNewCollectionTag,
      tagColor: CustomColors.newCollectionSubTitle,
      title: StringsResource.strNewCollectionTitle,
      titleColor: CustomColors.newCollectionTitle,
      outerCircleColor: CustomColors.newCollectionCircle,
      innerCircleColor: CustomColors.newCollectionCircle,
      outerCircleOpacity: 0.5,
      innerCircleOpacity: 1,
      outerCircleSize: Dimens.d132,
      innerCircleSize: Dimens.d100,
      contentPadding: EdgeInsets.only(
        left: Dimens.d24,
        top: Dimens.d24,
        bottom: Dimens.d24,
        right: Dimens.d150,
      ),
      imagePath: StringPath.pathNewCollectionModel,
      imageAlignment: Alignment.bottomRight,
      imagePadding: EdgeInsets.only(
        top: Dimens.d14,
        right: Dimens.d30,
      ),
      imageFit: BoxFit.cover,
    );
  }
}

class TopCollectionBanner extends StatelessWidget {
  const TopCollectionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PromotionalBanner(
      showSecondCircle: false,
      height: Dimens.d151,
      backgroundColor: CustomColors.newCollectionBackground,
      tag: StringsResource.strSaleUpTo40,
      tagColor: CustomColors.newCollectionSubTitle,
      tagFontWeight: FontWeight.w400,
      title: StringsResource.strForSlimBeauty,
      titleColor: CustomColors.newCollectionSubTitle,
      titleFontWeight: FontWeight.w300,
      titleHeight: 1.3,
      outerCircleColor: CustomColors.newCollectionCircle,
      innerCircleColor: CustomColors.newCollectionCircle,
      outerCircleOpacity: 0.35,
      innerCircleOpacity: 0.8,
      outerCircleSize: Dimens.d132,
      innerCircleSize: Dimens.d100,
      outerCircleTop: Dimens.d16,
      outerCircleRight: Dimens.d24,
      contentPadding: EdgeInsets.only(
        left: Dimens.d24,
        top: Dimens.d24,
        bottom: Dimens.d24,
        right: Dimens.d126,
      ),
      tagTitleSpacing: Dimens.d20,
      imagePath: StringPath.preTopCollectionModel,
      imageAlignment: Alignment.bottomRight,
      imagePadding: EdgeInsets.only(
        right: Dimens.d32,
        top: Dimens.d12,
        bottom: Dimens.d0,
      ),
      imageHeight: Dimens.d168,
      imageFit: BoxFit.contain,
    );
  }
}

class SummerCollectionBanner extends StatelessWidget {
  const SummerCollectionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PromotionalBanner(
      height: Dimens.d210,
      backgroundColor: CustomColors.newCollectionBackground,
      tag: StringsResource.strSummerCollectionTag,
      tagColor: CustomColors.newCollectionSubTitle,
      tagFontWeight: FontWeight.w300,
      title: StringsResource.strMostSexyFabulousDesign,
      titleColor: CustomColors.newCollectionTitle,
      titleFontWeight: FontWeight.w500,
      titleHeight: 1.48,
      outerCircleColor: CustomColors.newCollectionCircle,
      innerCircleColor: CustomColors.newCollectionCircle,
      outerCircleOpacity: 0.4,
      innerCircleOpacity: 0.8,
      outerCircleSize: Dimens.d132,
      innerCircleSize: Dimens.d100,
      outerCircleTop: Dimens.d16,
      outerCircleRight: Dimens.d24,
      contentPadding: EdgeInsets.only(
        left: Dimens.d24,
        top: Dimens.d32,
        bottom: Dimens.d32,
        right: Dimens.d0,
      ),
      tagTitleSpacing: Dimens.d20,
      imagePath: StringPath.preSummerCollectionModel,
      imageAlignment: Alignment.bottomRight,
      imagePadding: EdgeInsets.only(
        right: Dimens.d16,
        bottom: Dimens.d0,
      ),
      imageHeight: Dimens.d229,
      imageFit: BoxFit.cover,
      showSecondCircle: false,
    );
  }
}

class _PromotionalBanner extends StatelessWidget {
  const _PromotionalBanner({
    required this.height,
    required this.backgroundColor,
    required this.tag,
    required this.tagColor,
    required this.title,
    required this.titleColor,
    required this.outerCircleColor,
    required this.innerCircleColor,
    required this.outerCircleOpacity,
    required this.innerCircleOpacity,
    required this.contentPadding,
    required this.imagePath,
    required this.imageAlignment,
    required this.imagePadding,
    required this.outerCircleSize,
    required this.innerCircleSize,
    this.tagFontWeight = FontWeight.w400,
    this.tagTitleSpacing = Dimens.d23,
    this.titleFontWeight = FontWeight.w400,
    this.titleHeight = 1,
    this.outerCircleTop = Dimens.d10,
    this.outerCircleRight = Dimens.d24,
    this.imageHeight,
    this.imageFit = BoxFit.cover,
    this.showSecondCircle = true,
  });

  final double height;
  final Color backgroundColor;
  final String tag;
  final Color tagColor;
  final FontWeight tagFontWeight;
  final double tagTitleSpacing;
  final String title;
  final Color titleColor;
  final FontWeight titleFontWeight;
  final double titleHeight;
  final Color outerCircleColor;
  final Color innerCircleColor;
  final double outerCircleOpacity;
  final double innerCircleOpacity;
  final double outerCircleSize;
  final double innerCircleSize;
  final double outerCircleTop;
  final double outerCircleRight;
  final EdgeInsetsGeometry contentPadding;
  final String imagePath;
  final Alignment imageAlignment;
  final EdgeInsetsGeometry imagePadding;
  final double? imageHeight;
  final BoxFit imageFit;
  final bool showSecondCircle;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Dimens.d24),
      child: Container(
        height: height,
        width: double.infinity,
        color: backgroundColor,
        child: Stack(
          children: <Widget>[
            Positioned(
              right: outerCircleRight,
              top: outerCircleTop,
              child: Container(
                height: outerCircleSize,
                width: outerCircleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: outerCircleColor.withValues(alpha: outerCircleOpacity),
                ),
                alignment: showSecondCircle ? Alignment.center : null,
                child: showSecondCircle
                    ? Container(
                        height: innerCircleSize,
                        width: innerCircleSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: innerCircleColor.withValues(
                              alpha: innerCircleOpacity),
                        ),
                      )
                    : null,
              ),
            ),
            Align(
              alignment: imageAlignment,
              child: Padding(
                padding: imagePadding,
                child: Image.asset(
                  imagePath,
                  height: imageHeight,
                  fit: imageFit,
                ),
              ),
            ),
            Padding(
              padding: contentPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        height: Dimens.d12,
                        width: Dimens.d1,
                        color: tagColor,
                      ),
                      const SizedBox(width: Dimens.d8),
                      Text(
                        tag,
                        style: TextStyle(
                          fontSize: Dimens.d12,
                          fontWeight: tagFontWeight,
                          letterSpacing: 0.2,
                          color: tagColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: tagTitleSpacing),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: Dimens.d20,
                      fontWeight: titleFontWeight,
                      height: titleHeight,
                      color: titleColor,
                    ),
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
