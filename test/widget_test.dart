import 'package:flutter_test/flutter_test.dart';
import 'package:ui_ecommerce/main.dart';

void main() {
  testWidgets('login page renders', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
  });
}
