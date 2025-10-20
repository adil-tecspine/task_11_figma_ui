import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/features/home/models/recommended_product_data.dart';
import 'package:flutter/material.dart';

class RecommendedProductCard extends StatelessWidget {
  const RecommendedProductCard({
    super.key,
    required this.product,
  });

  final RecommendedProductData product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Dimens.d203,
      child: Container(
        height: Dimens.d66,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(Dimens.d8),
          border: Border.all(color: CustomColors.recommendedCardBorder),
        ),
        child: Row(
          children: <Widget>[
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(Dimens.d8),
              ),
              child: Image.asset(
                product.imagePath,
                height: Dimens.d66,
                width: Dimens.d66,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: Dimens.d12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: Dimens.d12,
                      fontWeight: FontWeight.w500,
                      color: CustomColors.featureTitle,
                      letterSpacing: -0.12,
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
            ),
            const SizedBox(width: Dimens.d12),
          ],
        ),
      ),
    );
  }
}
