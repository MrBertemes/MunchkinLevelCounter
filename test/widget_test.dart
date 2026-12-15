import 'package:counter/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('level is capped at 10 and survives scrolling', (tester) async {
    await tester.pumpWidget(const MunchkinApp());
    await tester.tap(find.text('6'));
    await tester.pumpAndSettle();

    final plus = find.byTooltip('Increase Level').first;
    for (var i = 0; i < 12; i++) {
      await tester.tap(plus);
      await tester.pump();
    }
    expect(find.text('10'), findsOneWidget);
    expect(find.byIcon(Icons.emoji_events), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -3000));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 3000));
    await tester.pumpAndSettle();
    expect(find.text('10'), findsOneWidget);
  });
}
