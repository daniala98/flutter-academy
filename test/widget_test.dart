import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_academy/app/app.dart';

void main() {
  testWidgets('shows the academy home screen', (tester) async {
    await tester.pumpWidget(const FlutterAcademyApp());
    expect(find.text('Flutter Academy'), findsOneWidget);
    expect(find.text('مسیرهای یادگیری'), findsOneWidget);
  });
}
