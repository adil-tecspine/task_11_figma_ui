import 'dart:math' as math;

import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:base_project_flutter_getx/features/product/view/add_to_cart_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final PageController _pageController;
  int _currentImageIndex = 0;
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 2;

  static const List<String> _productImages = <String>[
    StringPath.pathProductSportwearHero,
    StringPath.pathProductSportwearHero,
    StringPath.pathProductSportwearHero,
    StringPath.pathProductSportwearHero, // Added 4th to match indicator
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

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double safeTop = MediaQuery.of(context).padding.top;
    final double safeBottom = MediaQuery.of(context).padding.bottom;
    final double availableHeight =
        math.max(size.height - safeTop - safeBottom, 0);
    final double heroHeight = safeTop + (availableHeight * .6);
    const double overlap = Dimens.d112;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomSheet: const AddToCartBottomSheet(),
      body: Stack(
        children: <Widget>[
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: heroHeight,
            child: _buildHeroSection(safeTop, overlap),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: heroHeight - overlap,
            bottom: 0, // <-- CHANGED
            child: _buildProductDetails(safeBottom), // <-- Pass safeBottom
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(double safeTop, double overlap) {
    return SizedBox(
      height: double.infinity,
      child: Stack(
        children: <Widget>[
          Container(color: CustomColors.productHeroBackground),
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(top: safeTop + Dimens.d30),
              child: SizedBox(
                height: Dimens.d234,
                width: Dimens.d234,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(251, 241, 235, 1),
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            top: safeTop + Dimens.d30,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _productImages.length,
                    onPageChanged: (int index) {
                      if (_currentImageIndex == index) {
                        return;
                      }
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimens.d16,
                        ),
                        child: Image.asset(
                          _productImages[index],
                          fit: BoxFit.contain,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: overlap + Dimens.d16,
            left: 0,
            right: 0,
            child: Center(child: _buildImageIndicator()),
          ),
          Positioned(
            top: safeTop + Dimens.d16,
            left: Dimens.d16,
            child: _buildBackButton(),
          ),
          Positioned(
            top: safeTop + Dimens.d16,
            right: Dimens.d16,
            child: _buildFavoriteButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton() {
    // Use Material for the circular shape, color, and shadow
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2.0, // This provides the subtle shadow
      shadowColor: Colors.black.withOpacity(0.15),
      child: InkWell(
        // InkWell provides the tap ripple effect
        customBorder: const CircleBorder(),
        onTap: () {},
        child: Container(
          // This container just sets the size
          height: 36.0, // Based on your original Dimens.d36
          width: 36.0, // Based on your original Dimens.d36
          alignment: Alignment.center,
          child: const Icon(
            Icons.arrow_back_ios_new, // A standard icon that matches the image
            color: Color(0xFF3A4B6F), // Approximated dark blue from your image
            size: 20.0, // Sized to fit nicely inside the 36.0 circle
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2.0, // This creates the subtle shadow
      shadowColor: Colors.black.withOpacity(0.15),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {
          // Add your favorite button tap logic here
        },
        child: Container(
          height: 38.0, // Based on your original Dimens.d38
          width: 38.0, // Based on your original Dimens.d38
          alignment: Alignment.center,
          child: const Icon(
            Icons.favorite, // A standard heart icon
            color: Color(0xFFFF706B), // Approximated red color from your image
            size: 24.0, // Sized to fit nicely inside the 38.0 circle
          ),
        ),
      ),
    );
  }

  Widget _buildImageIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(_productImages.length, (int index) {
        final bool isActive = _currentImageIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: Dimens.d3),
          width: isActive ? Dimens.d8 : Dimens.d6,
          height: Dimens.d6,
          decoration: BoxDecoration(
            color: isActive
                ? CustomColors.productIndicatorActive
                : CustomColors.productIndicatorInactive,
            borderRadius: BorderRadius.circular(Dimens.d3),
          ),
        );
      }),
    );
  }

  Widget _buildProductDetails(double safeBottom) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(Dimens.d24),
          topRight: Radius.circular(Dimens.d24),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: Dimens.d16,
            offset: const Offset(0, -Dimens.d4),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                Dimens.d24,
                0,
                Dimens.d24,
                safeBottom + Dimens.d150,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _buildTitleRow(),
                  const SizedBox(height: Dimens.d12),
                  _buildRatingRow(),
                  const SizedBox(height: Dimens.d16),
                  _buildDivider(),
                  const SizedBox(height: Dimens.d20),
                  _buildColorAndSizeSelectors(),
                  const SizedBox(height: Dimens.d24),
                  _buildDivider(),
                  const SizedBox(height: Dimens.d16),
                  _buildExpandableRow(StringsResource.strProductDescription),
                  const SizedBox(height: Dimens.d16),
                  _buildExpandableRow(StringsResource.strReviews),
                  const SizedBox(height: Dimens.d16),
                  // _buildExpandableRow(StringsResource.strSimilarProduct),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleRow() {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Text(
            StringsResource.strProductSportwearSet,
            style: TextStyle(
              fontSize: Dimens.d18,
              fontWeight: FontWeight.w700,
              color: CustomColors.featureTitle,
            ),
          ),
        ),
        Text(
          StringsResource.strPriceSportwearSet,
          style: TextStyle(
            fontSize: Dimens.d26,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildRatingRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        SvgPicture.asset(
          StringPath.pathProductRatingStars,
          width: 119,
          height: Dimens.d16,
        ),
        const SizedBox(width: Dimens.d8),
        Text(
          StringsResource.strProductReviewCount,
          style: TextStyle(
            fontSize: Dimens.d12,
            fontWeight: FontWeight.w400,
            color: CustomColors.featureTitle.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: Dimens.d1,
      thickness: Dimens.d1,
      color: CustomColors.productDivider,
    );
  }

  Widget _buildColorAndSizeSelectors() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(child: _buildColorSelector()),
        const SizedBox(width: Dimens.d24),
        Expanded(child: _buildSizeSelector()),
      ],
    );
  }

  Widget _buildColorSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          StringsResource.strLabelColor,
          style: TextStyle(
            fontSize: Dimens.d14,
            fontWeight: FontWeight.w600,
            color: CustomColors.newCollectionSubTitle,
          ),
        ),
        const SizedBox(height: Dimens.d16),
        Wrap(
          spacing: Dimens.d12,
          runSpacing: Dimens.d0,
          children: List<Widget>.generate(_colorOptions.length, (int index) {
            final bool isSelected = _selectedColorIndex == index;
            // Removed the Padding widget that was causing overflow issues
            return _ColorChip(
              color: _colorOptions[index],
              isSelected: isSelected,
              onTap: () {
                if (_selectedColorIndex == index) {
                  return;
                }
                setState(() {
                  _selectedColorIndex = index;
                });
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          StringsResource.strLabelSize,
          style: TextStyle(
            fontSize: Dimens.d14,
            fontWeight: FontWeight.w600,
            color: CustomColors.newCollectionSubTitle,
          ),
        ),
        const SizedBox(height: Dimens.d16),
        Row(
          children: List<Widget>.generate(_sizeOptions.length, (int index) {
            final bool isSelected = _selectedSizeIndex == index;
            return Padding(
              padding: EdgeInsets.only(
                right: index == _sizeOptions.length - 1 ? 0 : Dimens.d8,
              ),
              child: _SizeChip(
                label: _sizeOptions[index],
                isSelected: isSelected,
                onTap: () {
                  if (_selectedSizeIndex == index) {
                    return;
                  }
                  setState(() {
                    _selectedSizeIndex = index;
                  });
                },
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildExpandableRow(String label) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: Dimens.d16,
              fontWeight: FontWeight.w700,
              color: CustomColors.featureTitle,
            ),
          ),
        ),
        const Icon(
          Icons.chevron_right,
          size: Dimens.d18,
          color: CustomColors.featureTitle,
        ),
      ],
    );
  }

  // --- NEW WIDGET for the "Add To Cart" button ---
  // --- _buildBottomBar is no longer needed ---
  // Widget _buildBottomBar(double safeBottom) { ... }
}

// --- _ColorChip and _SizeChip are unchanged ---

class _ColorChip extends StatelessWidget {
  const _ColorChip({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: Dimens.d33,
        height: Dimens.d33,
        padding: EdgeInsets.all(isSelected ? Dimens.d2 : Dimens.d0),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withOpacity(isSelected ? 0.18 : 0.08),
              blurRadius: Dimens.d12,
              offset: const Offset(0, Dimens.d4),
            ),
          ],
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _SizeChip extends StatelessWidget {
  const _SizeChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color background = isSelected
        ? CustomColors.productSizeChipSelectedBackground
        : CustomColors.productSizeChipBackground;
    final Color textColor = isSelected
        ? CustomColors.productSizeChipSelectedText
        : CustomColors.productSizeChipUnselectedText;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: Dimens.d33,
        height: Dimens.d33,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          boxShadow: isSelected
              ? <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: Dimens.d10,
                    offset: const Offset(0, Dimens.d4),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: Dimens.d12,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
