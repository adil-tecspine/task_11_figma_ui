import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:flutter/material.dart';

class NewCollectionBanner extends StatelessWidget {
  const NewCollectionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Dimens.d24),
      child: Container(
        height: Dimens.d172,
        width: double.infinity,
        color: CustomColors.newCollectionBackground,
        child: Stack(
          children: <Widget>[
            Positioned(
              right: Dimens.d24,
              top: Dimens.d10,
              child: Container(
                height: Dimens.d132,
                width: Dimens.d132,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      CustomColors.newCollectionCircle.withValues(alpha: 0.5),
                ),
                alignment: Alignment.center,
                child: Container(
                  height: Dimens.d100,
                  width: Dimens.d100,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: CustomColors.newCollectionCircle,
                  ),
                ),
              ),
            ),
            Positioned(
              right: Dimens.d30,
              bottom: 0,
              top: Dimens.d14,
              child: Image.asset(
                StringPath.pathNewCollectionModel,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: Dimens.d24,
                top: Dimens.d24,
                bottom: Dimens.d24,
                right: Dimens.d150,
              ),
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
                        color: CustomColors.newCollectionSubTitle,
                      ),
                      const SizedBox(width: Dimens.d8),
                      const Text(
                        StringsResource.strNewCollectionTag,
                        style: TextStyle(
                          fontSize: Dimens.d12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.2,
                          color: CustomColors.newCollectionSubTitle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Dimens.d23),
                  const Text(
                    StringsResource.strNewCollectionTitleLineOne,
                    style: TextStyle(
                      fontSize: Dimens.d20,
                      fontWeight: FontWeight.w400,
                      color: CustomColors.newCollectionTitle,
                    ),
                  ),
                  const Text(
                    StringsResource.strNewCollectionTitleLineTwo,
                    style: TextStyle(
                      fontSize: Dimens.d20,
                      fontWeight: FontWeight.w400,
                      color: CustomColors.newCollectionTitle,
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
