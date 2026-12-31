import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/brand_colors.dart';
import '../../widgets/brand_widgets.dart';

/// Branded launch screen: CoralX emblem and wordmark over the ocean
/// gradient, then hands over to the marketplace shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.onReady});

  final VoidCallback onReady;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _rise;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _rise = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _timer = Timer(const Duration(milliseconds: 2400), widget.onReady);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _timer?.cancel();
        widget.onReady();
      },
      child: OceanBackdrop(
        child: Center(
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _rise,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(36),
                    child: Image.asset(
                      'assets/branding/app-icon.png',
                      width: 132,
                      height: 132,
                    ),
                  ),
                  const SizedBox(height: 28),
                  const CoralXWordmark(
                    fontSize: 44,
                    showTagline: true,
                    alignment: CrossAxisAlignment.center,
                  ),
                  const SizedBox(height: 36),
                  const SizedBox(
                    width: 26,
                    height: 26,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      valueColor:
                          AlwaysStoppedAnimation(BrandColors.turquoise),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
