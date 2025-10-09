import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Logo
            AnimatedBuilder(
              animation: controller.animation,
              builder: (context, child) {
                return Opacity(
                  opacity: controller.animation.value,
                  child: Transform.scale(
                    scale: controller.animation.value,
                    child: Image.network(
                      'https://play-lh.googleusercontent.com/IabxtfLk2_206weNOQpWYcT0UBfV3lNbEgLXyqy6KC3qgSAwRpSzPZ4hng5easJ4Dg',
                      height: 160,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 160,
                          width: 160,
                          decoration: BoxDecoration(
                            color: AppColors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.balance,
                            size: 80,
                            color: AppColors.primaryGold,
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // App Name
            const Text(
              'NyaySetu',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),

            const SizedBox(height: 10),

            // Tagline
            const Text(
              'Search. Understand. Act.',
              style: TextStyle(fontSize: 16, color: AppColors.white70),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // Loading Bar
            const _LoadingBar(),
          ],
        ),
      ),
    );
  }
}

class _LoadingBar extends StatefulWidget {
  const _LoadingBar({Key? key}) : super(key: key);

  @override
  State<_LoadingBar> createState() => _LoadingBarState();
}

class _LoadingBarState extends State<_LoadingBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: 200,
          height: 6,
          decoration: BoxDecoration(
            color: AppColors.white24,
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: _animation.value,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.lightBlueAccent,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
