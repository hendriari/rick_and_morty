import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rick_and_morty/models/character/character_model.dart';
import 'package:rick_and_morty/utils/constants.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';
import 'package:rick_and_morty/views/widgets/shimmer_loading_widget.dart';

class CardCharacterWidget extends StatelessWidget {
  final CharacterModel? character;

  const CardCharacterWidget({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: character?.image != null && character!.image!.isNotEmpty
              ? NetworkImage(character!.image!)
              : AssetImage(Constants.imagePlaceholder) as ImageProvider,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaY: 15, sigmaX: 15),
          child: Container(
            padding: EdgeInsets.only(bottom: 5.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: Colors.white.withValues(alpha: .3),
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
                        image: DecorationImage(
                          image: imgProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) =>
                            ShimmerLoadingWidget(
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
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: CustomColors.darkMossGreenColor,
                    ),
                  ),
                ),

                /// STATUS, GENDER, SPECIES
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Wrap(
                    children: List.generate(
                      3,
                      (i) => Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 2.w,
                          vertical: 2.h,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              CustomColors.mossGreenColor,
                              CustomColors.darkMossGreenColor,
                            ],
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                          ),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          i == 0
                              ? (character?.species ?? '-')
                              : i == 1
                              ? (character?.gender ?? '-')
                              : (character?.status ?? '-'),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
