import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_color.dart';

class PlaceHolderWidget extends StatelessWidget {
  const PlaceHolderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Lottie.asset(AppAssets.animatiom_empty),
          Text(
            "There is No Contacts Added Here",
            style: TextStyle(
              color: AppColor.goldColor,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
