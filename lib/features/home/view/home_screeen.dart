import 'package:base_project_flutter_getx/common/utils/dimens.dart';
import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/common/utils/string_resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(Dimens.d60),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimens.d16),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: Dimens.d26,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SvgPicture.asset(
                      StringPath.preMenuIcon,
                      height: Dimens.d17,
                      width: Dimens.d20,
                    ),
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      StringsResource.strGemStore,
                      style: TextStyle(
                        fontSize: Dimens.d20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: Dimens.d26,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SvgPicture.asset(
                      StringPath.preBellIcon,
                      height: Dimens.d26,
                      width: Dimens.d26,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: const SizedBox.shrink(),
    );
  }
}
