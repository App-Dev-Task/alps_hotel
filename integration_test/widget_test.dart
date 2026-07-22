import 'package:alps_hotel_poc_1/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() async {
  int index = 0;

  Future section(Future Function() action, WidgetTester tester) async {
    index++;
    print(index);
    await tester.pumpAndSettle();
    await action();
    await tester.pumpAndSettle();
    await Future.delayed(Duration(milliseconds: 200));
  }

  testWidgets('app', (tester) async {
    await section(() async {
      app.main();
    }, tester);
    await section(() async {
      await tester.dragUntilVisible(
        find.byKey(Key('aaa')),
        find.byType(SingleChildScrollView).first,
        .new(0, 10),
      );
    }, tester);
    await section(() async {
      await tester.enterText(find.byType(TextField).first, 'Méribel');
      await tester.testTextInput.receiveAction(.search);
    }, tester);
    await section(() async {
      await tester.tap(find.byType(FilledButton).first);
    }, tester);
    await section(() async {
      final finder = find.text('Guest reviews').first;
      await tester.tap(finder);
    }, tester);
    await section(() async {
      await tester.dragUntilVisible(
        find.byType(ListTile).at(3),
        find.byType(SingleChildScrollView).first,
        .new(10, 0),
      );
    }, tester);
    await section(() async {
      final finder = find.text('Room selection').first;

      await tester.ensureVisible(finder);

      await tester.tap(finder);
    }, tester);
    await section(() async {
      await tester.dragUntilVisible(
        find.text('Great family Room').first,
        find.byType(SingleChildScrollView).first,
        .new(0, 10),
      );
    }, tester);
    await section(() async {
      await tester.tap(find.text('Great family Room').first);
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).first;
      await tester.enterText(finder, 'Taylor');
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).at(1);
      await tester.enterText(finder, 'Hutchinson');
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).at(2);
      await tester.enterText(finder, 'Oct 15 2027');
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).at(3);
      await tester.enterText(finder, '2027-02-10');
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).at(4);
      await tester.enterText(finder, '4');
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).at(5);
      await tester.enterText(finder, '3');
    }, tester);
    await section(() async {
      final finder = find.text('E-Pay').first;
      await tester.ensureVisible(finder);
      await tester.tap(finder);
    }, tester);
    await section(() async {
      final finder = find.text('Book now').first;
      await tester.ensureVisible(finder);
      await tester.tap(finder);
    }, tester);
    await section(() async {
      final finder = find.byType(TextField).at(2);
      await tester.tap(find.text('Yes').first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(finder);
      await tester.enterText(finder, '10-19-2024');
    }, tester);
    await section(() async {
      final finder = find.text('Book now').first;
      await tester.ensureVisible(finder);
      await tester.tap(finder);
    }, tester);
    await section(() async {
      final finder = find.text('Yes').first;
      await tester.tap(finder);
    }, tester);
  });
}
