import 'package:flutter/material.dart';

/// CoralX brand palette — premium dark ocean, coral and turquoise.
/// Source of truth: coralx/config/coralx-brand.json and
/// coralx/docs/brand-guidelines.md
abstract final class BrandColors {
  static const abyss = Color(0xFF030E17);
  static const deepOcean = Color(0xFF06202F);
  static const ocean = Color(0xFF0A3550);
  static const oceanLight = Color(0xFF11547A);
  static const turquoise = Color(0xFF16D8C3);
  static const aqua = Color(0xFF2FE8D4);
  static const aquaLight = Color(0xFF8FF7E9);
  static const coral = Color(0xFFFF6A55);
  static const coralLight = Color(0xFFFF9078);
  static const coralDeep = Color(0xFFF4432E);
  static const coralMid = Color(0xFFFFA07E);
  static const sand = Color(0xFFF4EAD9);
  static const mist = Color(0xFF9FC4D4);
  static const white = Color(0xFFFFFFFF);

  /// Reef Gradient — #FF6A55 → #FFA07E → #2FE8D4 (brand moments, the "X").
  static const reefGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [coral, coralMid, aqua],
  );

  /// Ocean Gradient — #11547A → #083049 → #030E17 (screen backgrounds).
  static const oceanGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [oceanLight, Color(0xFF083049), abyss],
  );

  /// Wave Gradient — #12C9B4 → #2FE8D4 → #8FF7E9 (wave accents).
  static const waveGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF12C9B4), aqua, aquaLight],
  );

  static const oceanRadial = RadialGradient(
    center: Alignment(0, -0.35),
    radius: 1.25,
    colors: [oceanLight, Color(0xFF083049), abyss],
    stops: [0.0, 0.55, 1.0],
  );
}
