import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';

class FloatingBlobWidget extends HookWidget {
  const FloatingBlobWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final toggle = useState(false);

    useEffect(() {
      final timer = Timer.periodic(const Duration(seconds: 3), (_) {
        toggle.value = !toggle.value;
      });

      return timer.cancel;
    }, []);

    return AnimatedPositioned(
      duration: const Duration(seconds: 5),
      curve: Curves.easeInOut,
      top: toggle.value ? -50 : 1,
      right: toggle.value ? -80 : 1,
      child: RepaintBoundary(
        child: Opacity(
          opacity: .35,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
            child: Container(
              width: .25.sh,
              height: .25.sh,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CustomColors.portalGreenColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
