// This is a basic Flutter widget test for CareerLens.
import 'package:flutter_test/flutter_test.dart';
import 'package:careerlens/main.dart';

void main() {
  testWidgets('CareerLens app basic load test', (WidgetTester tester) async {
    // ১. অ্যাপটি বিল্ড করবে এবং ফ্রেম ট্রিগার করবে।
    // আপনার main.dart-এ যদি মেইন ক্লাস 'CareerLens' হয়ে থাকে তবে এটি কাজ করবে।
    await tester.pumpWidget(const CareerLens());

    // ২. যেহেতু এটি একটি AI Analyzer অ্যাপ, ডিফল্ট কাউন্টার টেস্ট এখানে কাজ করবে না।
    // আমরা শুধু চেক করছি অ্যাপটি সফলভাবে রান হয়েছে কি না।
    expect(find.byType(CareerLens), findsOneWidget);
  });
}