import 'package:flutter/material.dart';

import '../core/brand_colors.dart';

/// Paints the CoralX ocean backdrop: radial deep-ocean light with faint
/// turquoise wave lines along the bottom edge.
class OceanBackdrop extends StatelessWidget {
  const OceanBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: BrandColors.oceanRadial),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _WavePainter()),
          ),
          child,
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = BrandColors.turquoise.withValues(alpha: 0.16);
    for (var i = 0; i < 4; i++) {
      final yBase = size.height - 36 - i * 26;
      final path = Path()..moveTo(-20, yBase);
      path.cubicTo(
        size.width * 0.3,
        yBase - 26,
        size.width * 0.45,
        yBase + 26,
        size.width * 0.7,
        yBase,
      );
      path.cubicTo(
        size.width * 0.85,
        yBase - 20,
        size.width * 0.95,
        yBase + 14,
        size.width + 20,
        yBase - 6,
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// CoralX wordmark: "Coral" in sand, "X" in coral, with optional tagline.
class CoralXWordmark extends StatelessWidget {
  const CoralXWordmark({
    super.key,
    this.fontSize = 30,
    this.showTagline = false,
    this.alignment = CrossAxisAlignment.start,
  });

  final double fontSize;
  final bool showTagline;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: fontSize,
              color: BrandColors.sand,
            ),
            children: const [
              TextSpan(text: 'Coral'),
              TextSpan(
                text: 'X',
                style: TextStyle(color: BrandColors.coral),
              ),
            ],
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 10),
          Container(
            width: 44,
            height: 3,
            decoration: BoxDecoration(
              gradient: BrandColors.reefGradient,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'ONE OCEAN. TEN ISLANDS. ONE MARKETPLACE.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              letterSpacing: 2.4,
              color: BrandColors.turquoise,
            ),
          ),
        ],
      ],
    );
  }
}

/// Emblem + wordmark lockup used in the app bar and splash.
class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.emblemSize = 40, this.fontSize = 24});

  final double emblemSize;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(emblemSize * 0.26),
          child: Image.asset(
            'assets/branding/mark.png',
            width: emblemSize,
            height: emblemSize,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        CoralXWordmark(fontSize: fontSize),
      ],
    );
  }
}

/// Pill button with the Reef Gradient — reserved for hero brand moments.
class ReefButton extends StatelessWidget {
  const ReefButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: BrandColors.reefGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: BrandColors.abyss,
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
