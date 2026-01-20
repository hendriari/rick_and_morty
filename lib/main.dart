import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:rick_and_morty/rick_morty_observers.dart';
import 'package:rick_and_morty/routing/app_route.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';
import 'package:rive/rive.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initHiveForFlutter();
  await RiveNative.init();
  runApp(
    ProviderScope(
      observers: [RickMortyObservers()],
      child: const RickAndMorty(),
    ),
  );
}

class RickAndMorty extends StatelessWidget {
  const RickAndMorty({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          showPerformanceOverlay: true,
          theme: ThemeData(
            useMaterial3: true,
            textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Rubik'),
            colorScheme: ColorScheme.fromSeed(
              seedColor: CustomColors.lightGreenColor,
            ),
            scaffoldBackgroundColor: CustomColors.charcoalBlackColor,
          ),
          themeMode: ThemeMode.dark,
          routerConfig: AppRoute.route,
        );
      },
    );
  }
}
