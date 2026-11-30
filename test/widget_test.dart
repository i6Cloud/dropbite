
import 'package:flutter_test/flutter_test.dart';
import 'package:dropbite/main.dart';

void main() {
  testWidgets('DropBite app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DropBiteApp());

    expect(find.text('DropBite'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Popular Near You'), findsOneWidget);
  });
}
