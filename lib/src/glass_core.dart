import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';

/// Default blur sigma used by every glass widget when none is given.
const double kGlassBlur = 10;

/// Default tint opacity used by every glass widget when none is given.
const double kGlassOpacity = 0.2;

/// Builds the blur filter shared by all glass widgets.
ImageFilter glassFilter(double? sigmaX, double? sigmaY) => ImageFilter.blur(
      sigmaX: sigmaX ?? kGlassBlur,
      sigmaY: sigmaY ?? kGlassBlur,
    );

/// Resolves the tint colour of a glass surface.
///
/// Returns `null` (no fill) when [color] is null or fully transparent, so the
/// surface stays a pure blur.
Color? glassTint(Color? color, double? opacity) {
  if (color == null || color.a == 0) return null;
  return color.withValues(alpha: (opacity ?? kGlassOpacity).clamp(0.0, 1.0));
}

/// Fully transparent colour: the "no tint" default of the glass widgets.
const Color kGlassTransparent = Color(0x00000000);

/// Default duration for animated changes of size, colour and decoration.
const Duration kGlassAnimationDuration = Duration(milliseconds: 200);
