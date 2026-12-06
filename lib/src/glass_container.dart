import 'package:flutter/widgets.dart';

import 'glass_core.dart';

/// A rectangular frosted-glass surface.
///
/// Blurs whatever is painted behind it and tints it with [color] at
/// [colorOpacity]. Place it over an image or colourful background to see the
/// effect.
///
/// ```dart
/// GlassContainer(
///   width: 290,
///   height: 180,
///   color: Colors.white,
///   colorOpacity: 0.1,
///   borderRadius: BorderRadius.circular(15),
///   alignment: Alignment.center,
///   child: const Text('Container'),
/// )
/// ```
class GlassContainer extends StatelessWidget {
  /// Creates a frosted-glass rectangle.
  const GlassContainer({
    super.key,
    required this.child,
    this.alignment,
    this.height = 50,
    this.width = 50,
    this.colorOpacity,
    this.border,
    this.borderRadius,
    this.padding,
    this.margin,
    this.gradient,
    this.boxShadow,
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

  /// Height of the surface. Pass `null` to size to [child].
  final double? height;

  /// Width of the surface. Pass `null` to size to [child].
  final double? width;

  /// How [child] is aligned. Defaults to [Alignment.topLeft].
  final AlignmentGeometry? alignment;

  /// Opacity applied to [color], from 0 to 1. Defaults to 0.2.
  final double? colorOpacity;

  /// Inner padding around [child].
  final EdgeInsetsGeometry? padding;

  /// Outer margin around the surface.
  final EdgeInsetsGeometry? margin;

  /// Tint colour. `Colors.transparent` gives a pure blur with no tint.
  final Color color;

  /// Optional gradient painted on top of the tint, e.g. a white-to-clear
  /// sheen for a more realistic glass look.
  final Gradient? gradient;

  /// Corner radius. Defaults to square corners.
  final BorderRadius? borderRadius;

  /// Optional border, e.g. `Border.all(color: Colors.white54)`.
  final BoxBorder? border;

  /// Optional shadows drawn outside the glass.
  final List<BoxShadow>? boxShadow;

  /// Duration used to animate changes in size, colour and decoration.
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.zero;
    final glass = ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: glassFilter(blurStrengthX, blurStrengthY),
        child: AnimatedContainer(
          duration: duration,
          alignment: alignment ?? Alignment.topLeft,
          padding: padding,
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: glassTint(color, colorOpacity),
            gradient: gradient,
            borderRadius: radius,
            border: border,
          ),
          child: child,
        ),
      ),
    );

    if (boxShadow == null && margin == null) return glass;
    return Container(
      margin: margin,
      decoration: boxShadow == null
          ? null
          : BoxDecoration(borderRadius: radius, boxShadow: boxShadow),
      child: glass,
    );
  }
}
