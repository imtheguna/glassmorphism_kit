import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('demo renders and the glass button counts taps', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Tapped 0×'), findsOneWidget);
    await tester.tap(find.text('Tapped 0×'));
    await tester.pump();
    expect(find.text('Tapped 1×'), findsOneWidget);
  });
}
