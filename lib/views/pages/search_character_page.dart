import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';
import 'package:rick_and_morty/veiwmodels/character_state.dart';
import 'package:rick_and_morty/veiwmodels/character_viewmodel.dart';
import 'package:rick_and_morty/views/widgets/card_character_widget.dart';
import 'package:rick_and_morty/views/widgets/common_loading_widget.dart';
import 'package:rick_and_morty/views/widgets/tap_to_flip_widget.dart';
import 'package:shimmer/shimmer.dart';
import 'package:waterfall_flow/waterfall_flow.dart';

class SearchCharacterPage extends HookConsumerWidget {
  const SearchCharacterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(characterViewmodelProvider);

    final textTheme = Theme.of(context).textTheme;

    final color = Theme.of(context).colorScheme;

    final searchController = useTextEditingController();
    final scrollController = useScrollController();

    useEffect(() {
      void onScrolled() {
        final position = scrollController.position;

        if (position.pixels >= position.maxScrollExtent - 200) {
          ref
              .read(characterViewmodelProvider.notifier)
              .getNextSearchCharacter(name: searchController.text);
        }
      }

      scrollController.addListener(onScrolled);
      return () => scrollController.removeListener(onScrolled);
    }, [scrollController]);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref.read(characterViewmodelProvider.notifier).resetSearchCharacter();
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            /// HEADER WIDGET
            _buildHeaderWidget(
              context: context,
              onChanged: (value) {
                ref
                    .read(characterViewmodelProvider.notifier)
                    .searchCharacterByName(value);
              },
              controller: searchController,
              textTheme: textTheme,
              color: color,
            ),

            /// CONTENT
            Expanded(
              child: state.maybeWhen(
                loadingSearchCharacter: (_, _, _) => CommonLoadingWidget(),
                orElse: () {
                  final characters = state.searchedCharacter?.results;
                  final showLoading = state.maybeWhen(
                    loadingNextSearchCharacter: (_, _, _) => true,
                    orElse: () => false,
                  );
                  return RefreshIndicator(
                    onRefresh: () async {},
                    child: characters != null && characters.isNotEmpty
                        ? CupertinoScrollbar(
                            controller: scrollController,
                            child: WaterfallFlow.builder(
                              controller: scrollController,
                              physics: const AlwaysScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverWaterfallFlowDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 8,
                                    crossAxisSpacing: 8,
                                  ),
                              padding: EdgeInsets.symmetric(
                                vertical: 8.h,
                                horizontal: 8.w,
                              ),
                              itemCount:
                                  characters.length + (showLoading ? 2 : 0),
                              itemBuilder: (BuildContext context, int index) {
                                if (index >= characters.length) {
                                  return Shimmer.fromColors(
                                    baseColor: color.secondary,
                                    highlightColor: Colors.grey,
                                    child: CardCharacterWidget(character: null),
                                  );
                                }

                                final data = characters[index];

                                return TapToFlipWidget(
                                  onTap: () {
                                    if (data.name != null) {
                                      context.pushNamed('detail', extra: data);
                                    }
                                  },
                                  child: CardCharacterWidget(character: data),
                                );
                              },
                            ),
                          )
                        : Center(
                            child: Text(
                              "Can't find the character you're looking for?\nYou can search by Character Name",
                              style: textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// APPBAR
  Widget _buildHeaderWidget({
    required BuildContext context,
    required Function(String) onChanged,
    required TextEditingController controller,
    required TextTheme textTheme,
    required ColorScheme color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            CustomColors.lightGreenColor,
            CustomColors.darkTealGreen,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              onPressed: () => context.pop(),
              icon: Icon(Icons.arrow_back, color: Colors.white),
            ),

            /// FORM SEARCH
            Expanded(
              child: TextFormField(
                controller: controller,
                autofocus: true,
                maxLines: 1,
                cursorColor: Colors.white,
                style: textTheme.bodyMedium,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 5.h,
                    horizontal: 10.w,
                  ),
                  hint: Text(
                    "Search character name",
                    style: textTheme.bodyMedium?.copyWith(color: Colors.white),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(color: Colors.white, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(color: Colors.white, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(color: Colors.white, width: 2),
                  ),
                  suffixIcon: Icon(Icons.search, color: Colors.white),
                ),
                onChanged: onChanged,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
