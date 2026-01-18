import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty/models/character/character_model.dart';
import 'package:rick_and_morty/views/pages/character_page.dart';
import 'package:rick_and_morty/views/pages/detail_character_page.dart';
import 'package:rick_and_morty/views/pages/search_character_page.dart';

class AppRoute {
  static final route = GoRouter(
    initialLocation: '/',
    routes: [
      // CHARACTER PAGE
      GoRoute(
        path: '/',
        pageBuilder: (context, state) {
          return _customTransition(child: CharacterPage());
        },
        routes: [
          /// DETAIL CHARACTER
          GoRoute(
            name: 'detail',
            path: 'detail',
            pageBuilder: (context, state) {
              final character = state.extra as CharacterModel?;
              return _customTransition(
                barrierLabel: "Detail Character",
                maintainState: false,
                child: DetailCharacterPage(character: character),
              );
            },
          ),

          /// SEARCH CHARACTER
          GoRoute(
            name: 'search-character',
            path: 'search-character',
            pageBuilder: (context, state) {
              return _customTransition(
                barrierLabel: "Search Character",
                transitionBuilder:
                    (context, animation, secondAnimation, child) {
                      return SlideTransition(
                        position:
                            TweenSequence<Offset>([
                              TweenSequenceItem(
                                tween: Tween(
                                  begin: Offset(1.0, 0),
                                  end: Offset(-0.05, 0.0),
                                ),
                                weight: 80,
                              ),

                              TweenSequenceItem(
                                tween: Tween(
                                  begin: Offset(-0.05, 0),
                                  end: Offset.zero,
                                ),
                                weight: 20,
                              ),
                            ]).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeInOut,
                              ),
                            ),
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
                maintainState: false,
                child: SearchCharacterPage(),
              );
            },
          ),
        ],
      ),
    ],
  );

  static CustomTransitionPage _customTransition({
    required Widget child,
    Widget Function(
      BuildContext,
      Animation<double>,
      Animation<double>,
      Widget child,
    )?
    transitionBuilder,
    Duration transitionDuration = const Duration(milliseconds: 300),
    Duration reverseTransitionDuration = const Duration(milliseconds: 300),
    bool maintainState = true,
    bool fullscreenDialog = false,
    bool opaque = true,
    bool barrierDismissible = false,
    Color? barrierColor,
    String? barrierLabel,
    LocalKey? key,
    String? name,
    Object? arguments,
    String? restorationId,
  }) {
    return CustomTransitionPage(
      transitionsBuilder:
          transitionBuilder ??
          (context, animation, secondAnimation, child) => SlideTransition(
            position: Tween(
              begin: Offset(0, 1),
              end: Offset.zero,
            ).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          ),
      child: child,
      transitionDuration: transitionDuration,
      reverseTransitionDuration: reverseTransitionDuration,
      maintainState: maintainState,
      fullscreenDialog: fullscreenDialog,
      opaque: opaque,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel: barrierLabel,
      key: key,
      name: name,
      arguments: arguments,
      restorationId: restorationId,
    );
  }
}
