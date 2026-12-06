import 'package:flutter/widgets.dart';

import 'glass_core.dart';

/// A circular frosted-glass surface.
///
/// ```dart
/// GlassCircle(
///   radius: 120,
///   color: Colors.white,
///   child: const Center(child: Text('Circle')),
/// )
/// ```
class GlassCircle extends StatelessWidget {
  /// Creates a frosted-glass circle.
  const GlassCircle({
    super.key,
    required this.child,
    this.colorOpacity,
    this.border,
    this.radius,
    this.gradient,
    this.blurStrengthX,
    this.blurStrengthY,
    this.color = kGlassTransparent,
    this.duration = kGlassAnimationDuration,
  });

  /// Widget shown on top of the glass.
  final Widget child;

  /// Horizontal blur sigma. Defaults to 10.
  final double? blurStrengthX;

  /// Vertical blur sigma. Defaults to 10.
  final double? blurStrengthY;

  /// Opacity applied to [color], from 0 to 1. Defaults to 0.2.
  final double? colorOpacity;

  /// Tint colour. `Colors.transparent` gives a pure blur with no tint.
  final Color color;

  /// Optional gradient painted on top of the tint.
  final Gradient? gradient;

  /// The circle's **diameter** (width and height), in logical pixels.
  ///
  /// The name is kept for backwards compatibility. Defaults to half of the
  /// screen's shortest side.
  final double? radius;

  /// Optional border, e.g. `Border.all(color: Colors.white54)`.
  final BoxBorder? border;

  /// Duration used to animate changes in size and colour.
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final size = radius ?? MediaQuery.sizeOf(context).shortestSide / 2;
    return ClipOval(
      child: BackdropFilter(
        filter: glassFilter(blurStrengthX, blurStrengthY),
        child: AnimatedContainer(
          duration: duration,
          height: size,
          width: size,
          decoration: BoxDecoration(
            border: border,
            color: glassTint(color, colorOpacity),
            gradient: gradient,
            shape: BoxShape.circle,
          ),
          child: child,
        ),
      ),
    );
  }
}
