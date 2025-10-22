import 'dart:ui';

import 'package:base_project_flutter_getx/common/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/utils/dimens.dart';
import '../../../common/utils/string_path.dart';
import '../../../common/utils/string_resources.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              StringPath.pathWelcomeBackground,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.5),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimens.d16, vertical: Dimens.d16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  _WelcomeContent(onGetStarted: _handleGetStarted),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleGetStarted() {
    Get.toNamed(RouteNames.homeScreen);
  }
}

class _WelcomeContent extends StatelessWidget {
  const _WelcomeContent({required this.onGetStarted});

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: Dimens.d64),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              StringsResource.strWelcomeToGemStore,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: Dimens.d25,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: Dimens.d13),
            Text(
              StringsResource.strHomeForFashionista,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: Dimens.d16,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            const SizedBox(height: Dimens.d33),
            _GlassButton(
              label: StringsResource.strGetStarted,
              onTap: onGetStarted,
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  const _GlassButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimens.d30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: Dimens.d5, sigmaY: Dimens.d5),
          child: Container(
            width: Dimens.d200,
            padding: const EdgeInsets.symmetric(vertical: Dimens.d15),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(Dimens.d30),
              border: Border.all(color: Colors.white, width: Dimens.d1),
            ),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: Dimens.d16,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
