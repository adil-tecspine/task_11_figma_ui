import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:flutter/material.dart';

class CarouselIndicator extends StatelessWidget {
  const CarouselIndicator({
    super.key,
    required this.length,
    required this.currentIndex,
  });

  final int length;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(length, (int index) {
        final bool isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: Dimens.d3),
          width: isActive ? Dimens.d10 : Dimens.d6,
          height: Dimens.d6,
          decoration: BoxDecoration(
            color: isActive
                ? CustomColors.carouselIndicatorActive
                : CustomColors.carouselIndicatorInactive,
            borderRadius: BorderRadius.circular(Dimens.d6),
          ),
        );
      }),
    );
  }
}
