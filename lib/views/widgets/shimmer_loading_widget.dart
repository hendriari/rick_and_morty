import 'package:flutter/material.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoadingWidget extends StatelessWidget {
  final Widget child;

  const ShimmerLoadingWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: CustomColors.darkMossGreenColor,
      highlightColor: CustomColors.mossGreenColor,
      child: child,
    );
  }
}
