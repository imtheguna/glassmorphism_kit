# glassmorphism_kit

[![pub package](https://img.shields.io/pub/v/glassmorphism_kit.svg)](https://pub.dev/packages/glassmorphism_kit)

Frosted-glass (glassmorphism) widgets for Flutter. The package has no dependencies and uses only `package:flutter/widgets.dart`, so it works in Material, Cupertino or plain `WidgetsApp` apps on iOS, Android, web and desktop.

GlassWidget             |  GlassCard Demo
:-------------------------:|:-------------------------:
<img src="https://user-images.githubusercontent.com/58139175/108697570-0a30a080-7529-11eb-9977-b5d7390e535b.jpg?raw=true" width="250">  |  <img src="https://user-images.githubusercontent.com/58139175/108697593-13217200-7529-11eb-8883-6ebcb690f2c2.jpg?raw=true" width="250">

GlassBar             |  GlassDrawer
:-------------------------:|:-------------------------:
<img src="https://user-images.githubusercontent.com/58139175/108697583-0ef55480-7529-11eb-8606-2a52ceec36db.jpg?raw=true" width="250">  |  <img src="https://user-images.githubusercontent.com/58139175/108697586-1157ae80-7529-11eb-9f53-7ef44007e67f.jpg?raw=true" width="250">

## Widgets

| Widget | What it is |
| --- | --- |
| `GlassContainer` | Rectangle with optional rounded corners, border, gradient and shadow |
| `GlassCircle` | Circle |
| `GlassCapsule` | Pill / stadium shape |
| `GlassButton` | Tappable glass with pressed highlight, hover cursor and keyboard support |
| `GlassBar` | App bar. Pass it to `Scaffold.appBar` |
| `GlassDrawer` | Drawer. Pass it to `Scaffold.drawer` |

Every widget accepts these options:

* `color` and `colorOpacity` set the tint. The default `Colors.transparent` gives a pure blur.
* `blurStrengthX` and `blurStrengthY` set the blur sigma. The default is `10`.
* `gradient` adds a sheen on top of the tint.

> The blur only shows when something colourful is painted **behind** the widget, such as an image or gradient. Over a plain colour it looks flat.

## Install

```yaml
dependencies:
  glassmorphism_kit: ^1.0.1
```

```dart
import 'package:glassmorphism_kit/glassmorphism_kit.dart';
```

## GlassContainer

```dart
GlassContainer(
  width: 320,
  height: 190,
  padding: const EdgeInsets.all(20),
  color: Colors.white,
  colorOpacity: 0.15,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: Colors.white54),
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.white.withValues(alpha: 0.25), Colors.transparent],
  ),
  child: const Text('Container'),
)
```

To make the container size itself to its child, pass `width: null` and `height: null`.

## GlassCircle

```dart
const GlassCircle(
  radius: 140, // diameter in logical pixels
  color: Colors.white,
  child: Center(child: Text('Circle')),
)
```

## GlassCapsule

```dart
const GlassCapsule(
  width: 300,
  height: 80,
  color: Colors.white,
  child: Center(child: Text('Capsule')),
)
```

## GlassButton

```dart
GlassButton(
  width: 220,
  height: 64,
  color: Colors.white,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: Colors.white54),
  onTap: () => print('tap'),
  onLongPress: () => print('long press'),
  child: const Text('Tap me'),
)
```

The button is disabled when `onTap`, `onDoubleTap` and `onLongPress` are all null. `highlightColor` sets the pressed highlight colour.

## GlassBar and GlassDrawer

```dart
Scaffold(
  extendBodyBehindAppBar: true, // let content scroll behind the glass bar
  appBar: GlassBar(
    color: Colors.white,
    title: const Text('Home'),
    leading: Builder(
      builder: (context) => IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () => Scaffold.of(context).openDrawer(),
      ),
    ),
    actions: [IconButton(icon: const Icon(Icons.settings), onPressed: () {})],
  ),
  drawer: GlassDrawer(
    color: Colors.white,
    colorOpacity: 0.1,
    child: ListView(children: const [ListTile(title: Text('Home'))]),
  ),
  body: ...,
)
```

`GlassBar` pads itself below the status bar. You can also still place it as the first child of a `Stack`.

## Performance tips

`BackdropFilter` is one of the more expensive effects in Flutter. To keep scrolling smooth:

* Avoid a large number of glass widgets visible at the same time, especially inside long lists.
* A lower blur sigma, such as `5`, costs less to render.

## Upgrading from 0.x

* `GlassBotton` → `GlassButton`. The old name still works but is deprecated.
* `GlassBar` can now be passed to `Scaffold.appBar` directly.
* Requires Dart 3.6+ and Flutter 3.27+.

See the [CHANGELOG](CHANGELOG.md) for details, and [`example/`](example/lib/main.dart) for a full demo app.
