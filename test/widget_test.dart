import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('Portfolio app renders v2 brand header',
      (WidgetTester tester) async {
    await tester.pumpWidget(const KhurramPortfolioApp());
    await tester.pump();

    expect(find.text('KHURRAM.DEV'), findsOneWidget);
  });
}
