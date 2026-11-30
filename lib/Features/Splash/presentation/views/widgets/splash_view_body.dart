import 'dart:async';

import 'package:bookly_app/Features/Splash/presentation/views/widgets/sliding_text.dart';
import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/core/utils/assets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slidenAnimation;
  Timer? navigationTimer;

  @override
  void initState() {
    super.initState();
    initSlidingAnimation();

    navigatToHome();
  }

  @override
  void dispose() {
    navigationTimer?.cancel();
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(
          AssetsDate.logo,
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 5),
        SlidingText(slidenAnimation: slidenAnimation),
      ],
    );
  }

  void initSlidingAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    );
    slidenAnimation = Tween(
      begin: Offset(0, 3),
      end: Offset.zero,
    ).animate(animationController);
    animationController.forward();
  }

  void navigatToHome() {
    navigationTimer = Timer(const Duration(seconds: 6), () {
      if (!mounted) return;
      context.pushNamed(AppRouter.kHomeView);
    });
  }
}
