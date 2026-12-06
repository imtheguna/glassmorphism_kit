import 'package:flutter/widgets.dart';

import 'glass_core.dart';

/// A tappable frosted-glass surface that brightens while pressed.
///
/// Built only on `package:flutter/widgets.dart`, so it needs no `Material`
/// ancestor and works in Material, Cupertino or plain `WidgetsApp` apps. It
/// supports mouse hover cursors and keyboard activation (Enter / Space).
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
class GlassButton extends StatefulWidget {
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
    this.color = kGlassTransparent,
    this.semanticLabel,
    this.focusNode,
    this.autofocus = false,
  });

  /// Widget shown on top of the glass, typically a [Text] or [Icon].
  final Widget child;

  /// Called on tap, and on Enter / Space when focused. When this,
  /// [onDoubleTap] and [onLongPress] are all null the button is disabled.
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

  /// Tint colour. `Colors.transparent` gives a pure blur with no tint.
  final Color color;

  /// Optional gradient painted on top of the tint.
  final Gradient? gradient;

  /// Corner radius. Defaults to square corners.
  final BorderRadius? borderRadius;

  /// Optional border, e.g. `Border.all(color: Colors.white54)`.
  final BoxBorder? border;

  /// Overlay colour while pressed, used when [highlightColor] is null.
  final Color? splashColor;

  /// Overlay colour while pressed. Defaults to translucent white.
  final Color? highlightColor;

  /// Label announced by screen readers, if [child] has no text of its own.
  final String? semanticLabel;

  /// Optional focus node, for controlling keyboard focus.
  final FocusNode? focusNode;

  /// Whether the button requests focus when first built.
  final bool autofocus;

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton> {
  static const _defaultPressed = Color(0x33FFFFFF);

  bool _pressed = false;
  bool _focused = false;

  bool get _enabled =>
      widget.onTap != null ||
      widget.onDoubleTap != null ||
      widget.onLongPress != null;

  void _setPressed(bool value) {
    if (_pressed != value && mounted) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final radius = w.borderRadius ?? BorderRadius.zero;
    final overlay = w.highlightColor ?? w.splashColor ?? _defaultPressed;
    final showOverlay = _enabled && (_pressed || _focused);

    return Semantics(
      button: true,
      enabled: _enabled,
      label: w.semanticLabel,
      child: FocusableActionDetector(
        enabled: _enabled,
        focusNode: w.focusNode,
        autofocus: w.autofocus,
        mouseCursor: _enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          // Space/Enter on most platforms; on web Enter sends
          // ButtonActivateIntent instead.
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => w.onTap?.call(),
          ),
          ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
            onInvoke: (_) => w.onTap?.call(),
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: w.onTap,
          onDoubleTap: w.onDoubleTap,
          onLongPress: w.onLongPress,
          onTapDown: _enabled ? (_) => _setPressed(true) : null,
          onTapUp: _enabled ? (_) => _setPressed(false) : null,
          onTapCancel: _enabled ? () => _setPressed(false) : null,
          child: ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: glassFilter(w.blurStrengthX, w.blurStrengthY),
              child: Container(
                height: w.height,
                width: w.width,
                decoration: BoxDecoration(
                  color: glassTint(w.color, w.colorOpacity),
                  gradient: w.gradient,
                  borderRadius: radius,
                  border: w.border,
                ),
                foregroundDecoration: BoxDecoration(
                  borderRadius: radius,
                  color: showOverlay ? overlay : null,
                ),
                alignment: w.alignment,
                padding: w.padding,
                child: w.child,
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
