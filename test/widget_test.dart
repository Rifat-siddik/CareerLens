import 'package:flutter_test/flutter_test.dart';
import 'package:careerlens/main.dart';

void main() {
  testWidgets('CareerLens app basic load test', (WidgetTester tester) async {
    // const CareerLens() এর বদলে শুধু CareerLens() দিন যদি মেইন ফাইল থেকে const সরিয়ে দেন
    await tester.pumpWidget(CareerLens());

    expect(find.byType(CareerLens), findsOneWidget);
  });
}