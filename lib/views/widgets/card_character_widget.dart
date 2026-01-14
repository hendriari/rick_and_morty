import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rick_and_morty/models/character/character_model.dart';
import 'package:rick_and_morty/utils/constants.dart';
import 'package:shimmer/shimmer.dart';

class CardCharacterWidget extends StatelessWidget {
  final CharacterModel? character;

  const CardCharacterWidget({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.only(bottom: 5.h),
      margin: EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: color.secondary,
            blurRadius: 3,
            blurStyle: BlurStyle.solid,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE
          Hero(
            tag: character?.id ?? '',
            child: CachedNetworkImage(
              height: 200.h,
              width: double.infinity,
              imageUrl: character?.image ?? Constants.imagePlaceholder,
              imageBuilder: (context, imgProvider) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                  image: DecorationImage(image: imgProvider, fit: BoxFit.cover),
                ),
              ),
              progressIndicatorBuilder: (context, url, downloadProgress) =>
                  Shimmer.fromColors(
                    baseColor: color.secondary,
                    highlightColor: Colors.grey,
                    child: Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16.r),
                          topLeft: Radius.circular(16.r),
                        ),
                        color: Colors.white,
                      ),
                    ),
                  ),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),

          /// CHARACTER NAME
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Text(
              character?.name ?? '-',
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),

          /// STATUS, GENDER, SPECIES
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Wrap(
              children: List.generate(
                3,
                (i) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: i == 0
                        ? color.primary
                        : i == 1
                        ? color.outline
                        : color.tertiary,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    i == 0
                        ? (character?.species ?? '-')
                        : i == 1
                        ? (character?.gender ?? '-')
                        : (character?.status ?? '-'),
                    style: textTheme.bodyMedium?.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
