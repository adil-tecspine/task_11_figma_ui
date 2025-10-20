import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategoryIcon extends StatelessWidget {
  const CategoryIcon({
    super.key,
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
