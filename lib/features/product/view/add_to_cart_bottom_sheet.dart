import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddToCartBottomSheet extends StatelessWidget {
  const AddToCartBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: CustomColors.productAddToCartBackground,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(Dimens.d24),
                topRight: Radius.circular(Dimens.d24),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: Dimens.d12,
                  offset: const Offset(0, Dimens.d4),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: Dimens.d24,
              vertical: Dimens.d24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      height: Dimens.d24,
                      width: Dimens.d24,
                      child: SvgPicture.asset(
                        StringPath.pathProductBag,
                        height: Dimens.d24,
                        width: Dimens.d24,
                      ),
                    ),
                    const SizedBox(width: Dimens.d13),
                    const Text(
                      StringsResource.strAddToCart,
                      style: TextStyle(
                        fontSize: Dimens.d18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Dimens.d16),
                Container(
                  width: Dimens.d85,
                  height: Dimens.d3,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(Dimens.d4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
