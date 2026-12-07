import 'package:flutter_test/flutter_test.dart';
import 'package:pawleaf/main.dart';

void main() {
  testWidgets('PawLeaf app displays reminders screen', (tester) async {
    await tester.pumpWidget(const PawLeafApp());

    expect(find.text('Reminders'), findsOneWidget);
    expect(find.text('Upcoming'), findsOneWidget);
  });
}