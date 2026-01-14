import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:rick_and_morty/veiwmodels/character_state.dart';
import 'package:rick_and_morty/veiwmodels/character_viewmodel.dart';
import 'package:rick_and_morty/views/widgets/card_character_widget.dart';
import 'package:rick_and_morty/views/widgets/common_loading_widget.dart';
import 'package:rick_and_morty/views/widgets/filter_species_character_widget.dart';
import 'package:rick_and_morty/views/widgets/sliver_header_persistent_widget.dart';
import 'package:rick_and_morty/views/widgets/tap_to_flip_widget.dart';
import 'package:shimmer/shimmer.dart';
import 'package:waterfall_flow/waterfall_flow.dart';

class CharacterPage extends HookConsumerWidget {
  const CharacterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme;
    final charState = ref.watch(characterViewmodelProvider);

    Future<void> refreshCharacter() async {
      await ref.read(characterViewmodelProvider.notifier).getCharacters();
    }

    final scrollController = useScrollController();

    final isScrollingHideAppbarNotifier = useMemoized(
      () => ValueNotifier<bool>(false),
    );

    useEffect(() => isScrollingHideAppbarNotifier.dispose, [
      isScrollingHideAppbarNotifier,
    ]);

    useEffect(() {
      void onScroller() {
        if (!scrollController.hasClients) return;

        final position = scrollController.position;
        final isScrolled = position.pixels >= 50;

        if (isScrollingHideAppbarNotifier.value != isScrolled) {
          isScrollingHideAppbarNotifier.value = isScrolled;
        }
      }

      scrollController.addListener(onScroller);
      return () => scrollController.removeListener(onScroller);
    }, [scrollController, isScrollingHideAppbarNotifier]);

    return ValueListenableBuilder(
      valueListenable: isScrollingHideAppbarNotifier,
      builder: (context, isHide, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: isHide ? Colors.white : Colors.transparent,
          ),
          child: child!,
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: refreshCharacter,
            child: NestedScrollView(
              controller: scrollController,
              headerSliverBuilder: (context, _) {
                return [
                  /// HEADER CONTENT
                  SliverOverlapAbsorber(
                    handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                      context,
                    ),
                    sliver: SliverPersistentHeader(
                      pinned: false,
                      delegate: HeaderPersistent(
                        maxHeight: 42.h,
                        minHeight: 40.h,
                        child: _buildHeaderWidget(color: color),
                      ),
                    ),
                  ),
                ];
              },
              body: Builder(
                builder: (context) {
                  return NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification.metrics.pixels >=
                          notification.metrics.maxScrollExtent - 200) {
                        ref
                            .read(characterViewmodelProvider.notifier)
                            .getNextCharacter();
                      }
                      return false;
                    },
                    child: CustomScrollView(
                      slivers: [
                        SliverOverlapInjector(
                          handle:
                              NestedScrollView.sliverOverlapAbsorberHandleFor(
                                context,
                              ),
                        ),

                        /// FILTER CONTENT
                        SliverPersistentHeader(
                          pinned: true,
                          delegate: HeaderPersistent(
                            maxHeight: 35.h,
                            minHeight: 35.h,
                            child: ValueListenableBuilder<bool>(
                              valueListenable: isScrollingHideAppbarNotifier,
                              builder: (context, isHide, child) {
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  decoration: BoxDecoration(
                                    color: isHide ? Colors.white : null,
                                  ),
                                  child: child,
                                );
                              },
                              child: FilterSpeciesCharacterWidget(),
                            ),
                          ),
                        ),

                        /// CONTENT STATE
                        charState.maybeWhen(
                          init: (_, _, _) => const SliverFillRemaining(
                            child: CommonLoadingWidget(),
                          ),
                          loadingGetCharacter: (_, _, _) =>
                              const SliverFillRemaining(
                                child: CommonLoadingWidget(),
                              ),
                          failedGetCharacter: (_, _, _, message) =>
                              SliverFillRemaining(
                                child: _buildCommonRefreshWidget(
                                  onRefresh: refreshCharacter,
                                  child: Center(
                                    child: Text(
                                      message,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                          orElse: () => _buildCharacterSliverList(
                            charState,
                            textTheme,
                            color,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// HEADER WIDGET
  Widget _buildHeaderWidget({required ColorScheme color}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Characters",
            style: TextStyle(
              color: color.primary,
              fontWeight: FontWeight.bold,
              fontFamily: 'Schwifty',
              fontSize: 25.sp,
            ),
          ),
          Transform.flip(
            flipX: true,
            child: Lottie.asset("assets/animation/rick.json", height: 40.h),
          ),
        ],
      ),
    );
  }

  /// COMMON REFRESH WIDGET
  Widget _buildCommonRefreshWidget({
    required Future<void> Function() onRefresh,
    required Widget child,
  }) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [SizedBox(height: 40.sh, child: child)],
      ),
    );
  }

  /// CHARACTER LIST (SLIVER VERSION)
  SliverPadding _buildCharacterSliverList(
    CharacterState state,
    TextTheme textTheme,
    ColorScheme color,
  ) {
    final characters = state.characterData?.results ?? [];

    final showLoading = state.maybeWhen(
      loadingGetNextCharacter: (_, _, _) => true,
      orElse: () => false,
    );

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      sliver: SliverWaterfallFlow(
        delegate: SliverChildBuilderDelegate((context, index) {
          if (index >= characters.length) {
            return Shimmer.fromColors(
              baseColor: color.secondary,
              highlightColor: Colors.grey,
              child: CardCharacterWidget(character: null),
            );
          }

          final data = characters[index];

          return TapToFlipWidget(
            initialMode: FlipMode.flip360,
            onTap: () {
              if (data.name != null) {
                context.pushNamed('detail', extra: data);
              }
            },
            child: CardCharacterWidget(character: data),
          );
        }, childCount: characters.length + (showLoading ? 2 : 0)),
        gridDelegate: SliverWaterfallFlowDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
      ),
    );
  }
}
