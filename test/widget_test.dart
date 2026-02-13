import 'package:flutter_test/flutter_test.dart';
import 'package:screen_recorder_mobile/main.dart';

void main() {
  testWidgets('App renders HomeScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const ScreenRecorderApp());
    expect(find.text('ScreenRec'), findsOneWidget);
  });
}
