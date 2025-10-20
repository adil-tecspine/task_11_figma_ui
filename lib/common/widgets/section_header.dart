import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final String actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: Dimens.d20,
              fontWeight: FontWeight.w700,
              color: CustomColors.featureTitle,
            ),
          ),
        ),
        GestureDetector(
          onTap: onActionTap,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimens.d4),
            child: Text(
              actionLabel,
              style: const TextStyle(
                fontSize: Dimens.d13,
                fontWeight: FontWeight.w500,
                color: CustomColors.featureShowAll,
                letterSpacing: -0.13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
