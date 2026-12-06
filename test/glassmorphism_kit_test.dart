import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassmorphism_kit/glassmorphism_kit.dart';

Widget _app(Widget child) =>
    MaterialApp(home: Scaffold(body: Center(child: child)));

BoxDecoration _decorationOf(WidgetTester tester) {
  final container = tester.widget<AnimatedContainer>(
    find.byType(AnimatedContainer),
  );
  return container.decoration! as BoxDecoration;
}

void main() {
  group('GlassContainer', () {
    testWidgets('renders child with blur and given size', (tester) async {
      await tester.pumpWidget(_app(const GlassContainer(
        width: 120,
        height: 80,
        child: Text('hi'),
      )));

      expect(find.text('hi'), findsOneWidget);
      expect(find.byType(BackdropFilter), findsOneWidget);
      expect(
          tester.getSize(find.byType(AnimatedContainer)), const Size(120, 80));
    });

    testWidgets('applies colorOpacity to color', (tester) async {
      await tester.pumpWidget(_app(const GlassContainer(
        color: Colors.white,
        colorOpacity: 0.3,
        child: SizedBox(),
      )));

      expect(_decorationOf(tester).color!.a, closeTo(0.3, 0.01));
    });

    testWidgets('transparent color means no tint', (tester) async {
      await tester.pumpWidget(_app(const GlassContainer(child: SizedBox())));
      expect(_decorationOf(tester).color, isNull);
    });

    testWidgets('adds margin and shadow wrapper only when asked',
        (tester) async {
      await tester.pumpWidget(_app(const GlassContainer(
        margin: EdgeInsets.all(8),
        boxShadow: [BoxShadow(blurRadius: 4)],
        child: SizedBox(),
      )));
      expect(find.byType(Container), findsWidgets);
      expect(tester.getSize(find.byType(GlassContainer)), const Size(66, 66));
    });
  });

  group('GlassButton', () {
    testWidgets('calls onTap', (tester) async {
      var taps = 0;
      await tester.pumpWidget(_app(GlassButton(
        width: 100,
        onTap: () => taps++,
        child: const Text('tap'),
      )));

      await tester.tap(find.text('tap'));
      expect(taps, 1);
    });

    testWidgets('calls onLongPress', (tester) async {
      var presses = 0;
      await tester.pumpWidget(_app(GlassButton(
        width: 100,
        onLongPress: () => presses++,
        child: const Text('hold'),
      )));

      await tester.longPress(find.text('hold'));
      expect(presses, 1);
    });

    testWidgets('works without a Material ancestor', (tester) async {
      var taps = 0;
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: GlassButton(
            width: 100,
            onTap: () => taps++,
            child: const Text('tap'),
          ),
        ),
      ));

      await tester.tap(find.text('tap'));
      expect(taps, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('deprecated GlassBotton alias still works', (tester) async {
      var taps = 0;
      // ignore: deprecated_member_use_from_same_package
      await tester.pumpWidget(_app(GlassBotton(
        width: 100,
        onTap: () => taps++,
        child: const Text('old'),
      )));

      await tester.tap(find.text('old'));
      expect(taps, 1);
    });
  });

  group('GlassButton (keyboard & state)', () {
    testWidgets('Enter and Space activate a focused button', (tester) async {
      var taps = 0;
      await tester.pumpWidget(_app(GlassButton(
        width: 100,
        autofocus: true,
        onTap: () => taps++,
        child: const Text('kb'),
      )));
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(taps, 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(taps, 2);
    });

    testWidgets('disabled button ignores taps and reports disabled',
        (tester) async {
      await tester.pumpWidget(_app(const GlassButton(
        width: 100,
        child: Text('off'),
      )));

      await tester.tap(find.text('off'));
      expect(
        tester.getSemantics(find.byType(GlassButton)),
        isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
      );
    });

    testWidgets('shows pressed overlay while held', (tester) async {
      await tester.pumpWidget(_app(GlassButton(
        width: 100,
        highlightColor: const Color(0x55FF0000),
        onTap: () {},
        child: const Text('hold'),
      )));

      BoxDecoration? fg() => tester
          .widget<Container>(find.descendant(
              of: find.byType(GlassButton), matching: find.byType(Container)))
          .foregroundDecoration as BoxDecoration?;

      expect(fg()!.color, isNull);
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('hold')));
      await tester.pump();
      expect(fg()!.color, const Color(0x55FF0000));
      await gesture.up();
      await tester.pump();
      expect(fg()!.color, isNull);
    });
  });

  group('GlassCircle', () {
    testWidgets('radius sets diameter and clips to an oval', (tester) async {
      await tester.pumpWidget(_app(const GlassCircle(
        radius: 90,
        child: SizedBox(),
      )));

      expect(find.byType(ClipOval), findsOneWidget);
      expect(tester.getSize(find.byType(GlassCircle)), const Size(90, 90));
    });
  });

  group('GlassCapsule', () {
    testWidgets('uses the given size', (tester) async {
      await tester.pumpWidget(_app(const GlassCapsule(
        width: 200,
        height: 60,
        child: SizedBox(),
      )));

      expect(tester.getSize(find.byType(GlassCapsule)), const Size(200, 60));
    });
  });

  group('GlassBar', () {
    testWidgets('works as Scaffold.appBar', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: GlassBar(
            height: 60,
            title: Text('Home'),
            actions: [Icon(Icons.settings)],
          ),
          body: SizedBox.expand(),
        ),
      ));

      expect(tester.takeException(), isNull);
      expect(find.text('Home'), findsOneWidget);
      expect(find.byIcon(Icons.settings), findsOneWidget);
      expect(tester.getSize(find.byType(GlassBar)).height, 60);
    });

    testWidgets('pads below the status bar', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(
            size: Size(400, 800),
            padding: EdgeInsets.only(top: 24),
          ),
          child: Scaffold(
            appBar: GlassBar(height: 60, title: Text('Home')),
          ),
        ),
      ));

      expect(tester.getSize(find.byType(GlassBar)).height, 84);
      expect(tester.getTopLeft(find.text('Home')).dy, greaterThan(24));
    });

    testWidgets('still works inside a Stack', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: Stack(children: [GlassBar(title: Text('Stacked'))]),
        ),
      ));

      expect(tester.takeException(), isNull);
      expect(find.text('Stacked'), findsOneWidget);
    });

    test('preferredSize matches height', () {
      expect(const GlassBar(height: 72, title: SizedBox()).preferredSize,
          const Size.fromHeight(72));
    });
  });

  group('GlassDrawer', () {
    testWidgets('opens from a Scaffold', (tester) async {
      final key = GlobalKey<ScaffoldState>();
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          key: key,
          drawer: const GlassDrawer(width: 250, child: Text('menu')),
          body: const SizedBox.expand(),
        ),
      ));

      key.currentState!.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('menu'), findsOneWidget);
      expect(tester.getSize(find.byType(GlassDrawer)).width, 250);
    });
  });
}
