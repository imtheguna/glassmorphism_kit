import 'package:flutter/widgets.dart';

import 'glass_core.dart';

/// A pill-shaped (stadium) frosted-glass surface.
///
/// ```dart
/// GlassCapsule(
///   width: 300,
///   color: Colors.white,
///   child: const Center(child: Text('Capsule')),
/// )
/// ```
class GlassCapsule extends StatelessWidget {
  /// Creates a frosted-glass capsule.
  const GlassCapsule({
    super.key,
    required this.child,
    this.colorOpacity,
    this.border,
    this.height,
    this.width,
    this.padding,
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

  /// Height. Defaults to a quarter of the screen's shortest side.
  final double? height;

  /// Width. Defaults to the screen's shortest side.
  final double? width;

  /// Inner padding around [child].
  final EdgeInsetsGeometry? padding;

  /// Optional border, e.g. `Border.all(color: Colors.white54)`.
  final BoxBorder? border;

  /// Duration used to animate changes in size and colour.
  final Duration duration;

  // Any radius at least half the shortest side yields a perfect stadium.
  static const _pill = BorderRadius.all(Radius.circular(10000));

  @override
  Widget build(BuildContext context) {
    final shortestSide = MediaQuery.sizeOf(context).shortestSide;
    return ClipRRect(
      borderRadius: _pill,
      child: BackdropFilter(
        filter: glassFilter(blurStrengthX, blurStrengthY),
        child: AnimatedContainer(
          duration: duration,
          height: height ?? shortestSide / 4,
          width: width ?? shortestSide,
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: _pill,
            border: border,
            color: glassTint(color, colorOpacity),
            gradient: gradient,
          ),
          child: child,
        ),
      ),
    );
  }
}
