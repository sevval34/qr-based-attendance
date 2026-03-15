import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/app/app.dart';

void main() {
  testWidgets('App opens login page', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('QR Yoklama Sistemi'), findsOneWidget);
    expect(find.text('Giriş Yap'), findsOneWidget);
  });
}