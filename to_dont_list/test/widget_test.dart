// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:to_dont_list/main.dart';
import 'package:to_dont_list/objects/item.dart';
import 'package:to_dont_list/widgets/to_do_items.dart';
import 'package:shared_preferences/shared_preferences.dart';
import "dart:convert";

void main() {
  test('GroceryItem calculates estimated cost', () {
    final item = GroceryItem(
      name: 'Milk',
      quantity: 3,
      cost: 2.50,
    );

    expect(item.estimatedCost, 7.50);

    item.increment();
    expect(item.estimatedCost, 10.00);

    item.decrement();
    expect(item.estimatedCost, 7.50);
  });

  testWidgets('Grocery item displays estimated cost', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GroceryListItem(
            item: GroceryItem(
              name: 'Milk',
              quantity: 3,
              cost: 2.50,
            ),
            completed: false,
            onListChanged: (item, completed) {},
            onDeleteItem: (item) {},
            onEditItem: (item) {},
          ),
        ),
      ),
    );

    expect(find.text('Estimated cost: \$7.50'), findsOneWidget);
  });
}
