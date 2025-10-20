import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/features/home/models/category_item_data.dart';
import 'package:base_project_flutter_getx/features/home/view/category_icon.dart';
import 'package:flutter/material.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategoryTap,
  });

  final List<CategoryItemData> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List<Widget>.generate(categories.length, (int index) {
        final bool isSelected = selectedIndex == index;
        final CategoryItemData category = categories[index];

        return Expanded(
          child: GestureDetector(
            onTap: () => onCategoryTap(index),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimens.d6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  CategoryIcon(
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
