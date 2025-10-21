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
      tagFontSize: Dimens.d12,
      tagLetterSpacing: 0.2,
      tagIndicatorWidth: Dimens.d1,
      tagIndicatorHeight: Dimens.d12,
      tagIndicatorColor: CustomColors.newCollectionSubTitle,
      title: StringsResource.strNewCollectionTitle,
      titleColor: CustomColors.newCollectionTitle,
      titleFontSize: Dimens.d20,
      titleLetterSpacing: 0,
      titleTextAlign: TextAlign.left,
      contentCrossAxisAlignment: CrossAxisAlignment.start,
      tagRowMainAxisAlignment: MainAxisAlignment.start,
      outerCircleColor: CustomColors.newCollectionCircle,
      innerCircleColor: CustomColors.newCollectionCircle,
      outerCircleOpacity: 0.5,
      innerCircleOpacity: 1,
      outerCircleSize: Dimens.d132,
      innerCircleSize: Dimens.d100,
      borderRadius: Dimens.d24,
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
      showOuterCircle: true,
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
      tagFontSize: Dimens.d12,
      tagLetterSpacing: 0.2,
      tagIndicatorWidth: Dimens.d1,
      tagIndicatorHeight: Dimens.d12,
      tagIndicatorColor: CustomColors.newCollectionSubTitle,
      title: StringsResource.strForSlimBeauty,
      titleColor: CustomColors.newCollectionSubTitle,
      titleFontWeight: FontWeight.w300,
      titleFontSize: Dimens.d20,
      titleLetterSpacing: 0,
      titleHeight: 1.3,
      titleTextAlign: TextAlign.left,
      contentCrossAxisAlignment: CrossAxisAlignment.start,
      tagRowMainAxisAlignment: MainAxisAlignment.start,
      outerCircleColor: CustomColors.newCollectionCircle,
      innerCircleColor: CustomColors.newCollectionCircle,
      outerCircleOpacity: 0.35,
      innerCircleOpacity: 0.8,
      outerCircleSize: Dimens.d132,
      innerCircleSize: Dimens.d100,
      outerCircleTop: Dimens.d16,
      outerCircleRight: Dimens.d24,
      borderRadius: Dimens.d24,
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
      showOuterCircle: true,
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
      tagFontSize: Dimens.d12,
      tagLetterSpacing: 0.2,
      tagIndicatorWidth: Dimens.d1,
      tagIndicatorHeight: Dimens.d12,
      tagIndicatorColor: CustomColors.newCollectionSubTitle,
      title: StringsResource.strMostSexyFabulousDesign,
      titleColor: CustomColors.newCollectionTitle,
      titleFontWeight: FontWeight.w500,
      titleFontSize: Dimens.d20,
      titleLetterSpacing: 0,
      titleHeight: 1.48,
      titleTextAlign: TextAlign.left,
      contentCrossAxisAlignment: CrossAxisAlignment.start,
      tagRowMainAxisAlignment: MainAxisAlignment.start,
      outerCircleColor: CustomColors.newCollectionCircle,
      innerCircleColor: CustomColors.newCollectionCircle,
      outerCircleOpacity: 0.4,
      innerCircleOpacity: 0.8,
      outerCircleSize: Dimens.d132,
      innerCircleSize: Dimens.d100,
      outerCircleTop: Dimens.d16,
      outerCircleRight: Dimens.d24,
      borderRadius: Dimens.d24,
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
      showOuterCircle: true,
    );
  }
}

class SmallPromotionalBannersRow extends StatelessWidget {
  const SmallPromotionalBannersRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: <Widget>[
        Flexible(
          flex: 148,
          child: OfficeLifeBanner(),
        ),
        SizedBox(width: Dimens.d16),
        Flexible(
          flex: 151,
          child: ElegantDesignBanner(),
        ),
      ],
    );
  }
}

class OfficeLifeBanner extends StatelessWidget {
  const OfficeLifeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SmallPromotionalBanner(
      tag: StringsResource.strBannerCategoryTShirts,
      title: StringsResource.strTheOfficeLife,
      imagePath: StringPath.preBannerOfficeLife,
      isContentRightAligned: false,
    );
  }
}

class ElegantDesignBanner extends StatelessWidget {
  const ElegantDesignBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SmallPromotionalBanner(
      tag: StringsResource.strBannerCategoryDresses,
      title: StringsResource.strElegantDesign,
      imagePath: StringPath.preBannerElegantDesign,
      isContentRightAligned: true,
    );
  }
}

class _SmallPromotionalBanner extends StatelessWidget {
  const _SmallPromotionalBanner({
    required this.tag,
    required this.title,
    required this.imagePath,
    required this.isContentRightAligned,
  });

  final String tag;
  final String title;
  final String imagePath;
  final bool isContentRightAligned;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double leftPadding =
            isContentRightAligned ? width * 0.08 : width * 0.53;
        final double rightPadding =
            isContentRightAligned ? width * 0.38 : width * 0.08;
        final EdgeInsetsGeometry contentPadding = EdgeInsets.only(
          left: leftPadding,
          right: rightPadding,
          top: Dimens.d24,
          bottom: Dimens.d24,
        );
        final EdgeInsetsGeometry imagePadding = isContentRightAligned
            ? const EdgeInsets.only(right: Dimens.d12, top: Dimens.d12)
            : const EdgeInsets.only(left: Dimens.d12, top: Dimens.d12);
        final double titleFontSize =
            isContentRightAligned ? Dimens.d18 : Dimens.d17;

        return _PromotionalBanner(
          height: Dimens.d194,
          backgroundColor: CustomColors.newCollectionBackground,
          tag: tag,
          tagColor: CustomColors.smallBannerCategory,
          tagFontWeight: FontWeight.w500,
          tagFontSize: Dimens.d10,
          tagLetterSpacing: 0.2,
          tagIndicatorWidth: Dimens.d2,
          tagIndicatorHeight: Dimens.d16,
          tagIndicatorColor: CustomColors.smallBannerCategory,
          tagTitleSpacing: Dimens.d10,
          title: title,
          titleColor: CustomColors.newCollectionTitle,
          titleFontSize: titleFontSize,
          titleFontWeight: FontWeight.w600,
          titleHeight: 1.2,
          titleTextAlign: TextAlign.left,
          outerCircleColor: CustomColors.newCollectionCircle,
          innerCircleColor: CustomColors.newCollectionCircle,
          outerCircleOpacity: 0,
          innerCircleOpacity: 0,
          contentPadding: contentPadding,
          borderRadius: Dimens.d18,
          imagePath: imagePath,
          imageAlignment: isContentRightAligned
              ? Alignment.centerRight
              : Alignment.centerLeft,
          imagePadding: imagePadding,
          imageHeight: Dimens.d114,
          imageFit: BoxFit.contain,
          contentCrossAxisAlignment: CrossAxisAlignment.start,
          tagRowMainAxisAlignment: MainAxisAlignment.start,
          showOuterCircle: false,
          showSecondCircle: false,
        );
      },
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
    this.outerCircleSize,
    this.innerCircleSize,
    this.tagFontWeight = FontWeight.w400,
    this.tagFontSize = Dimens.d12,
    this.tagLetterSpacing = 0.2,
    this.tagIndicatorWidth = Dimens.d1,
    this.tagIndicatorHeight = Dimens.d12,
    this.tagIndicatorColor,
    this.tagTitleSpacing = Dimens.d23,
    this.titleFontSize = Dimens.d20,
    this.titleFontWeight = FontWeight.w400,
    this.titleLetterSpacing,
    this.titleHeight = 1,
    this.titleTextAlign = TextAlign.start,
    this.outerCircleTop = Dimens.d10,
    this.outerCircleRight = Dimens.d24,
    this.borderRadius = Dimens.d24,
    this.imageHeight,
    this.imageFit = BoxFit.cover,
    this.showSecondCircle = true,
    this.showOuterCircle = true,
    this.contentCrossAxisAlignment = CrossAxisAlignment.start,
    this.tagRowMainAxisAlignment = MainAxisAlignment.start,
  });

  final double height;
  final Color backgroundColor;
  final String tag;
  final Color tagColor;
  final FontWeight tagFontWeight;
  final double tagFontSize;
  final double tagLetterSpacing;
  final double tagIndicatorWidth;
  final double tagIndicatorHeight;
  final Color? tagIndicatorColor;
  final double tagTitleSpacing;
  final String title;
  final Color titleColor;
  final double titleFontSize;
  final FontWeight titleFontWeight;
  final double? titleLetterSpacing;
  final double titleHeight;
  final TextAlign titleTextAlign;
  final Color outerCircleColor;
  final Color innerCircleColor;
  final double outerCircleOpacity;
  final double innerCircleOpacity;
  final double? outerCircleSize;
  final double? innerCircleSize;
  final double outerCircleTop;
  final double outerCircleRight;
  final double borderRadius;
  final EdgeInsetsGeometry contentPadding;
  final String imagePath;
  final Alignment imageAlignment;
  final EdgeInsetsGeometry imagePadding;
  final double? imageHeight;
  final BoxFit imageFit;
  final bool showSecondCircle;
  final bool showOuterCircle;
  final CrossAxisAlignment contentCrossAxisAlignment;
  final MainAxisAlignment tagRowMainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final double resolvedOuterCircleSize = outerCircleSize ?? Dimens.d132;
    final double resolvedInnerCircleSize = innerCircleSize ?? Dimens.d100;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        height: height,
        width: double.infinity,
        color: backgroundColor,
        child: Stack(
          children: <Widget>[
            if (showOuterCircle)
              Positioned(
                right: outerCircleRight,
                top: outerCircleTop,
                child: Container(
                  height: resolvedOuterCircleSize,
                  width: resolvedOuterCircleSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        outerCircleColor.withValues(alpha: outerCircleOpacity),
                  ),
                  alignment: showSecondCircle ? Alignment.center : null,
                  child: showSecondCircle
                      ? Container(
                          height: resolvedInnerCircleSize,
                          width: resolvedInnerCircleSize,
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
                crossAxisAlignment: contentCrossAxisAlignment,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: tagRowMainAxisAlignment,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        height: tagIndicatorHeight,
                        width: tagIndicatorWidth,
                        color: tagIndicatorColor ?? tagColor,
                      ),
                      const SizedBox(width: Dimens.d8),
                      Text(
                        tag,
                        style: TextStyle(
                          fontSize: tagFontSize,
                          fontWeight: tagFontWeight,
                          letterSpacing: tagLetterSpacing,
                          color: tagColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: tagTitleSpacing),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: titleFontSize,
                      fontWeight: titleFontWeight,
                      letterSpacing: titleLetterSpacing,
                      height: titleHeight,
                      color: titleColor,
                    ),
                    textAlign: titleTextAlign,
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
