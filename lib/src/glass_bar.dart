import 'package:flutter/material.dart';

import 'glass_core.dart';

/// A frosted-glass app bar.
///
/// Implements [PreferredSizeWidget], so it can be passed straight to
/// [Scaffold.appBar]. Set `extendBodyBehindAppBar: true` on the scaffold so the
/// body scrolls behind the bar and the blur has something to show:
///
/// ```dart
/// Scaffold(
///   extendBodyBehindAppBar: true,
///   appBar: GlassBar(
///     color: Colors.white,
///     title: const Text('Home'),
///   ),
///   body: ...,
/// )
/// ```
///
/// It also still works as the first child of a [Stack].
///
/// The bar pads itself below the status bar; [height] is the height of the
/// toolbar area, not counting that padding.
class GlassBar extends StatelessWidget implements PreferredSizeWidget {
  /// Creates a frosted-glass app bar.
  const GlassBar({
    super.key,
    required this.title,
    this.height = 60,
    this.leading,
    this.actions,
    this.color,
    this.colorOpacity,
    this.blurStrengthX,
    this.blurStrengthY,
    this.border,
    this.gradient,
    this.centerTitle = false,
    this.primary = true,
  });

  /// Toolbar height, excluding the status bar. Defaults to 60.
  final double height;

  /// Primary content, typically a [Text].
  final Widget title;

  /// Widget before the title, typically a menu or back [IconButton].
  final Widget? leading;

  /// Widgets after the title, typically [IconButton]s.
  final List<Widget>? actions;

  /// Tint colour. `null` gives a pure blur with no tint.
  final Color? color;

  /// Horizontal blur sigma. Defaults to 10.
  final double? blurStrengthX;

  /// Vertical blur sigma. Defaults to 10.
  final double? blurStrengthY;

  /// Opacity applied to [color], from 0 to 1. Defaults to 0.2.
  final double? colorOpacity;

  /// Optional border, e.g. a thin bottom edge highlight.
  final BoxBorder? border;

  /// Optional gradient painted on top of the tint.
  final Gradient? gradient;

  /// Whether to center [title] between [leading] and [actions].
  final bool centerTitle;

  /// Whether the bar sits at the top of the screen and should pad itself
  /// below the system status bar.
  final bool primary;

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final topPadding = primary ? MediaQuery.paddingOf(context).top : 0.0;
    Widget titleWidget = title;
    if (centerTitle) titleWidget = Center(child: titleWidget);

    return Semantics(
      container: true,
      child: ClipRect(
        child: BackdropFilter(
          filter: glassFilter(blurStrengthX, blurStrengthY),
          child: Container(
            width: double.infinity,
            height: height + topPadding,
            padding: EdgeInsets.only(top: topPadding),
            decoration: BoxDecoration(
              color: glassTint(color, colorOpacity),
              gradient: gradient,
              border: border,
            ),
            child: NavigationToolbar(
              leading: leading == null
                  ? null
                  : SizedBox(width: kToolbarHeight, child: leading),
              middle: titleWidget,
              trailing: actions == null || actions!.isEmpty
                  ? null
                  : Row(mainAxisSize: MainAxisSize.min, children: actions!),
              centerMiddle: centerTitle,
              middleSpacing: NavigationToolbar.kMiddleSpacing,
            ),
          ),
        ),
      ),
    );
  }
}
