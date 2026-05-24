import 'package:flutter_test/flutter_test.dart';
import 'package:playing_number/main.dart';
import 'package:playing_number/views/widgets/number_grid_tile.dart';
import 'package:playing_number/views/widgets/rule_card.dart';

void main() {
  testWidgets('PlayNumbers smoke and reactive state validation test', (WidgetTester tester) async {
    // 1. Build the PlayNumbers application and trigger a frame.
    await tester.pumpWidget(const PlayNumbersApp());

    // 2. Assert that the Header title and active default rule "Clear Grid" are displayed
    expect(find.text('PLAY NUMBERS'), findsOneWidget);
    expect(find.text('Clear Grid'), findsNWidgets(2));

    // 3. Find the Even Numbers rule card and tap it
    final evenRuleCardFinder = find.widgetWithText(RuleCard, 'Even Numbers');
    expect(evenRuleCardFinder, findsOneWidget);
    await tester.tap(evenRuleCardFinder);
    await tester.pumpAndSettle(); // Wait for visual transitions and updates

    // 4. Assert that "Even Numbers" is now the active title
    expect(find.text('Even Numbers'), findsNWidgets(2));

    // 5. Verify that number grid tiles are rendered (e.g., number '2' and '3')
    final tile2Finder = find.widgetWithText(NumberGridTile, '2');
    final tile3Finder = find.widgetWithText(NumberGridTile, '3');
    expect(tile2Finder, findsOneWidget);
    expect(tile3Finder, findsOneWidget);

    // Retrieve the actual properties of these grid tiles to assert highlighting states
    final NumberGridTile tile2 = tester.widget(tile2Finder);
    final NumberGridTile tile3 = tester.widget(tile3Finder);
    
    // Assert that '2' is highlighted (Even) and '3' is not highlighted (Odd)
    expect(tile2.isHighlighted, isTrue);
    expect(tile3.isHighlighted, isFalse);

    // 6. Tap number '6' to open its mathematical detail sheet
    final tile6Finder = find.widgetWithText(NumberGridTile, '6');
    expect(tile6Finder, findsOneWidget);
    await tester.tap(tile6Finder);
    await tester.pumpAndSettle(); // Wait for sheet animation

    // Assert that the sheet displays properties of '6'
    expect(find.text('Properties of 6'), findsOneWidget);
    expect(find.text('Divisors (4)'), findsOneWidget);
    expect(find.text('1, 2, 3, 6'), findsOneWidget);
    expect(find.text('0x6'), findsOneWidget);
  });
}
