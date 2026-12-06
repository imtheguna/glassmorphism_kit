import 'package:flutter/material.dart';

import 'glass_core.dart';

/// A frosted-glass drawer, for use as [Scaffold.drawer] or
/// [Scaffold.endDrawer].
///
/// ```dart
/// Scaffold(
///   drawer: GlassDrawer(
///     color: Colors.white,
///     colorOpacity: 0.1,
///     child: ListView(children: const [ListTile(title: Text('Home'))]),
///   ),
///   body: ...,
/// )
/// ```
class GlassDrawer extends StatelessWidget {
  /// Creates a frosted-glass drawer.
  const GlassDrawer({
    super.key,
    required this.child,
    this.alignment,
    this.colorOpacity,
    this.padding,
    this.width,
    this.gradient,
    this.border,
    this.blurStrengthX,
    this.blurStrengthY,
    this.color = Colors.transparent,
    this.semanticLabel,
  });

  /// Contents of the drawer.
  final Widget child;

  /// Horizontal blur sigma. Defaults to 10.
  final double? blurStrengthX;

  /// Vertical blur sigma. Defaults to 10.
  final double? blurStrengthY;

  /// How [child] is aligned. Defaults to [Alignment.topLeft].
  final AlignmentGeometry? alignment;

  /// Opacity applied to [color], from 0 to 1. Defaults to 0.2.
  final double? colorOpacity;

  /// Inner padding around [child].
  final EdgeInsetsGeometry? padding;

  /// Tint colour. [Colors.transparent] gives a pure blur with no tint.
  final Color color;

  /// Optional gradient painted on top of the tint.
  final Gradient? gradient;

  /// Optional border, e.g. a single right-hand edge highlight.
  final BoxBorder? border;

  /// Drawer width. Defaults to 74% of the screen width.
  final double? width;

  /// Label announced by screen readers. Defaults to the localized
  /// "Navigation menu" label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final label =
        semanticLabel ?? MaterialLocalizations.of(context).drawerLabel;
    return Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: label,
      child: ClipRect(
        child: BackdropFilter(
          filter: glassFilter(blurStrengthX, blurStrengthY),
          child: Container(
            alignment: alignment ?? Alignment.topLeft,
            padding: padding,
            height: double.infinity,
            width: width ?? MediaQuery.sizeOf(context).width / 1.35,
            decoration: BoxDecoration(
              color: glassTint(color, colorOpacity),
              gradient: gradient,
              border: border,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
