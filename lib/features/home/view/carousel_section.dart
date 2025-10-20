import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:base_project_flutter_getx/features/home/view/carousel_indicator.dart';
import 'package:flutter/material.dart';

class CarouselSection extends StatelessWidget {
  const CarouselSection({
    super.key,
    required this.images,
    required this.controller,
    required this.currentIndex,
    required this.onPageChanged,
  });

  final List<String> images;
  final PageController controller;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Dimens.d168,
      child: Stack(
        children: <Widget>[
          PageView.builder(
            controller: controller,
            physics: const BouncingScrollPhysics(),
            itemCount: images.length,
            onPageChanged: onPageChanged,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index == images.length - 1 ? Dimens.d0 : Dimens.d12,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Dimens.d24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      Image.asset(
                        images[index],
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: <Color>[
                              Colors.black.withValues(alpha: 0.05),
                              Colors.black.withValues(alpha: 0.15),
                            ],
                          ),
                        ),
                      ),
                      const Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.only(
                              right: Dimens.d16, top: Dimens.d16),
                          child: Text(
                            StringsResource.strAutumnCollectionTitle,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: Dimens.d24,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: Dimens.d12,
            child: CarouselIndicator(
              length: images.length,
              currentIndex: currentIndex,
            ),
          ),
        ],
      ),
    );
  }
}
