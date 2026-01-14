import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rick_and_morty/models/character/character_model.dart';
import 'package:rick_and_morty/utils/constants.dart';
import 'package:shimmer/shimmer.dart';

class DetailCharacterPage extends HookWidget {
  final CharacterModel? character;

  const DetailCharacterPage({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    // final scrollController = useScrollController();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: Column(
          children: [
            /// IMAGE CHARACTER
            Hero(
              tag: character?.id ?? '',
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                height: 300.h,
                width: double.infinity,
                child: InteractiveViewer(
                  child: CachedNetworkImage(
                    imageUrl: character?.image ?? Constants.imagePlaceholder,
                    imageBuilder: (context, imgProvider) => Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: imgProvider,
                        ),
                      ),
                    ),
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) => Shimmer.fromColors(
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
