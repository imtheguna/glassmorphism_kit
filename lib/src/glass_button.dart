import 'package:flutter/material.dart';

import 'glass_core.dart';

/// A tappable frosted-glass surface with an ink ripple.
///
/// ```dart
/// GlassButton(
///   width: 200,
///   height: 60,
///   color: Colors.white,
///   borderRadius: BorderRadius.circular(15),
///   onTap: () => print('tapped'),
///   child: const Text('Tap me'),
/// )
/// ```
class GlassButton extends StatelessWidget {
  /// Creates a frosted-glass button.
  const GlassButton({
    super.key,
    required this.child,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.alignment = Alignment.center,
    this.height = 50,
    this.width = 50,
    this.colorOpacity = kGlassOpacity,
    this.border,
    this.borderRadius,
    this.padding,
    this.gradient,
    this.splashColor,
    this.highlightColor,
    this.blurStrengthX = kGlassBlur,
    this.blurStrengthY = kGlassBlur,
    this.color = Colors.transparent,
  });

  /// Widget shown on top of the glass, typically a [Text] or [Icon].
  final Widget child;

  /// Called on tap. When this, [onDoubleTap] and [onLongPress] are all null
  /// the button is disabled and shows no ripple.
  final VoidCallback? onTap;

  /// Called on double tap.
  final VoidCallback? onDoubleTap;

  /// Called on long press.
  final VoidCallback? onLongPress;

  /// Horizontal blur sigma. Defaults to 10.
  final double blurStrengthX;

  /// Vertical blur sigma. Defaults to 10.
  final double blurStrengthY;

  /// Height of the button. Pass `null` to size to [child].
  final double? height;

  /// Width of the button. Pass `null` to size to [child].
  final double? width;

  /// How [child] is aligned. Defaults to [Alignment.center].
  final AlignmentGeometry alignment;

  /// Opacity applied to [color], from 0 to 1. Defaults to 0.2.
  final double colorOpacity;

  /// Inner padding around [child].
  final EdgeInsetsGeometry? padding;

  /// Tint colour. [Colors.transparent] gives a pure blur with no tint.
  final Color color;

  /// Optional gradient painted on top of the tint.
  final Gradient? gradient;

  /// Corner radius; also clips the ripple. Defaults to square corners.
  final BorderRadius? borderRadius;

  /// Optional border, e.g. `Border.all(color: Colors.white54)`.
  final BoxBorder? border;

  /// Ripple colour. Defaults to the theme's splash colour.
  final Color? splashColor;

  /// Pressed highlight colour. Defaults to the theme's highlight colour.
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.zero;
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: glassFilter(blurStrengthX, blurStrengthY),
        // A transparent Material lets the ripple paint above the tint
        // without requiring a Material ancestor from the caller.
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: glassTint(color, colorOpacity),
              gradient: gradient,
              borderRadius: radius,
              border: border,
            ),
            child: InkWell(
              onTap: onTap,
              onDoubleTap: onDoubleTap,
              onLongPress: onLongPress,
              borderRadius: radius,
              splashColor: splashColor,
              highlightColor: highlightColor,
              child: Container(
                alignment: alignment,
                padding: padding,
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Misspelled original name of [GlassButton], kept so existing code compiles.
@Deprecated('Use GlassButton instead. Will be removed in 2.0.0.')
typedef GlassBotton = GlassButton;
