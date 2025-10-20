import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/features/home/models/feature_product_data.dart';
import 'package:flutter/material.dart';

class FeatureProductCard extends StatelessWidget {
  const FeatureProductCard({
    super.key,
    required this.product,
  });

  final FeatureProductData product;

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
