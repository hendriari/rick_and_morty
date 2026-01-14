import 'dart:developer' as dev;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

enum FlipMode {
  flipRebound, // Flip 180 derajat lalu kembali (bounce effect)
  flip360, // Flip 360 derajat putaran penuh (cepat -> lambat)
}

class TapToFlipWidget extends HookWidget {
  final Widget child;
  final Function()? onTap;
  final FlipMode initialMode; // Mode animasi awal saat widget muncul

  const TapToFlipWidget({
    super.key,
    required this.child,
    this.onTap,
    this.initialMode = FlipMode.flip360, // Default awal 360 biar keren
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController();

    // State untuk melacak mode apa yang sedang dipakai (360 atau Rebound)
    final activeMode = useState(initialMode);

    useListenable(animationController);

    // Hitung sudut putaran secara dinamis berdasarkan activeMode
    double rotationAngle;
    if (activeMode.value == FlipMode.flip360) {
      // 360 derajat (2 * pi) dengan curve easeOutCubic
      rotationAngle = Curves.easeOutCubic.transform(animationController.value) * 2 * math.pi;
    } else {
      // 180 derajat (pi) dengan curve easeInOut
      rotationAngle = Curves.easeInOut.transform(animationController.value) * math.pi;
    }

    // Fungsi trigger yang fleksibel
    Future<void> triggerAnimation(FlipMode targetMode) async {
      try {
        // 1. Set mode & durasi yang sesuai
        activeMode.value = targetMode;
        animationController.duration = targetMode == FlipMode.flip360
            ? const Duration(milliseconds: 800)
            : const Duration(milliseconds: 500);

        // 2. Jalankan animasi
        if (targetMode == FlipMode.flip360) {
          animationController.reset();
          await animationController.forward();
        } else {
          // Rebound: Reset -> Maju -> Tunggu -> Mundur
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

    // Jalankan animasi awal saat widget pertama kali dibuat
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
          // Saat di-tap, paksa menggunakan mode rebound
          triggerAnimation(FlipMode.flipRebound);

          await Future.delayed(const Duration(milliseconds: 220), () {
            onTap?.call();
          });


          /// ===
          ///
          // // Logika baru: Flip ke 90 derajat, navigasi, lalu balik ke 0
          // try {
          //   // 1. Pastikan mode Rebound (agar 0..180 derajat)
          //   if (activeMode.value != FlipMode.flipRebound) {
          //     activeMode.value = FlipMode.flipRebound;
          //     animationController.value = 0; // Reset ke posisi awal
          //   }
          //
          //   // 2. Animate ke 90 derajat (value 0.5)
          //   // Menggunakan durasi lebih cepat agar responsif saat diklik
          //   animationController.duration = const Duration(milliseconds: 300);
          //   await animationController.animateTo(0.5);
          //
          //   // 3. Panggil aksi navigasi (tunggu sampai user kembali)
          //   await onTap?.call();
          //
          //   // 4. Jika user kembali (Back), kembalikan animasi ke 0
          //   if (context.mounted) {
          //     await animationController.reverse(from: 0.5);
          //
          //     // Opsional: Jika ingin kembali ke efek 360 setelah ini, uncomment baris bawah
          //     // triggerAnimation(FlipMode.flip360);
          //   }
          // } catch (e) {
          //   dev.log("Animation error: $e");
          // }
        },
        child: child,
      ),
    );
  }
}
