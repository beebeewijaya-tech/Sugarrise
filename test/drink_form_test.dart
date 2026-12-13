// Widget test for the drink form, using Arrange - Act - Assert.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sugarise/views/drink_form_page.dart';

void main() {
  testWidgets('shows a message when saving an empty form', (tester) async {
    // Arrange: open an empty Add Drink form
    await tester.pumpWidget(const MaterialApp(home: DrinkFormPage()));

    // Act: tap Save without filling anything
    await tester.tap(find.text('Save'));
    await tester.pump();

    // Assert: the warning message is shown
    expect(find.text('Please fill all field'), findsOneWidget);
  });
}
