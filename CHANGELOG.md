## 1.0.1

* The library now imports only `package:flutter/widgets.dart`. This removes the `material.dart` deprecation warnings (Flutter 3.47+) that cost 10 pub points. It still works on Flutter 3.27+, and in Material, Cupertino or plain `WidgetsApp` apps.
* `GlassButton` no longer uses Material ink. Its tap feedback is now a pressed highlight. `highlightColor` sets the highlight colour, with `splashColor` as a fallback.
* `GlassButton` gets a click cursor on hover, keyboard activation (Enter / Space, including on web), and new `focusNode`, `autofocus` and `semanticLabel` options.
* `GlassDrawer` no longer reads `MaterialLocalizations`. To have screen readers announce it, set `semanticLabel`.

## 1.0.0

**Dart 3 / modern Flutter support.** Requires Dart 3.6+ and Flutter 3.27+.

### Fixes
* Package now installs on Dart 3. The old `<3.0.0` SDK bound made it unresolvable.
* `GlassButton`: `onTap`, `onDoubleTap` and `onLongPress` were never called. They now work.
* `GlassButton` no longer needs a `Material` ancestor, and its ripple now shows above the tint.
* `GlassBar` no longer wraps itself in `Positioned`, so it works outside a `Stack`.
* `GlassBar` now pads itself below the status bar.
* Replaced deprecated `Color.withOpacity` with `Color.withValues`.

### New
* `GlassBar` implements `PreferredSizeWidget`, so you can use it as `Scaffold.appBar`. New `border`, `gradient`, `centerTitle` and `primary` options.
* `gradient` option on every widget, for a glass sheen.
* `GlassContainer`: `margin`, `boxShadow` and `duration`. Pass `null` as `width`/`height` to size the container to its child.
* `GlassButton`: `splashColor`, `highlightColor` and `gradient`.
* `GlassCapsule`: `padding`.
* `GlassDrawer`: `width`, `border` and `semanticLabel`.
* Every widget now has a `const` constructor and a `key` parameter.
* Full API docs and a widget test suite.

### Breaking / deprecated
* `GlassBotton` is renamed to `GlassButton`. The old name is a deprecated alias.
* `GlassButton` now centers its child by default.
* `GlassButton.onTap` is now an optional `VoidCallback?`. If no callback is set, the button is disabled.
* Source files are renamed to snake_case. This only matters if you imported `src/` files directly.

## [0.2.0] - Release

* Migrated to Null Safety.

## [0.1.3] - Release

* Bug fixes.

## [0.1.2] - Release

* Bug fixes.

## [0.1.1] - Release

* Added GlassButton.

## [0.1.0] - Release

* Added GlassBar(AppBar).
* Added GlassContainer.
* Added GlassCircle.
* Added GlassCapsule.
* Added GlassDrawer.

## [0.0.1] - Release

* Added GlassBar(AppBar).
* Added GlassContainer.
* Added GlassCircle.
* Added GlassCapsule.
* Added GlassDrawer.
* initial release.

