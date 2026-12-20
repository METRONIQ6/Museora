import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/museora_widgets.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    Future.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      final onboardingDone = ref.read(settingsProvider).onboardingDone;
      context.go(onboardingDone ? '/home' : '/onboarding');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MuseoraColors.ivoryCream,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MuseoraLogo(size: 108),
                const SizedBox(height: 24),
                Text(
                  'MUSEORA',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: MuseoraColors.heritageBrown,
                        letterSpacing: 3.5,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Cultural Museum Activity Book',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: MuseoraColors.terracotta,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 28),
                const SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: MuseoraColors.antiqueGold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
