import 'dart:developer' as dev;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:rick_and_morty/utils/enums.dart';

class TapToFlipWidget extends HookWidget {
  final Widget child;
  final Function()? onTap;
  final FlipMode initialMode;

  const TapToFlipWidget({
    super.key,
    required this.child,
    this.onTap,
    this.initialMode = FlipMode.flip360,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController();

    final activeMode = useState(initialMode);

    useListenable(animationController);

    double rotationAngle;
    if (activeMode.value == FlipMode.flip360) {
      rotationAngle =
          Curves.easeOutCubic.transform(animationController.value) *
          2 *
          math.pi;
    } else {
      rotationAngle =
          Curves.easeInOut.transform(animationController.value) * math.pi;
    }

    Future<void> triggerAnimation(FlipMode targetMode) async {
      try {
        activeMode.value = targetMode;
        animationController.duration = targetMode == FlipMode.flip360
            ? const Duration(milliseconds: 800)
            : const Duration(milliseconds: 500);

        if (targetMode == FlipMode.flip360) {
          animationController.reset();
          await animationController.forward();
        } else {
          animationController.reset();
          await animationController.forward();
          await Future.delayed(const Duration(milliseconds: 100));
          if (context.mounted) {
            await animationController.reverse();
          }
        }
      } catch (e) {
        dev.log(e.toString(), name: "TapToFlipWidget");
      }
    }

    useEffect(() {
      triggerAnimation(initialMode);
      return null;
    }, []);

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.002)
        ..rotateY(rotationAngle),
      child: Bounceable(
        onTap: () async {
          triggerAnimation(FlipMode.flipRebound);

          await Future.delayed(const Duration(milliseconds: 220), () {
            onTap?.call();
          });
        },
        child: child,
      ),
    );
  }
}
