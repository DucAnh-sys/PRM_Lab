import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab11/repository/task_repository.dart';
import 'package:lab11/screen/task_list_screen.dart';


void main() {
  group('TaskListScreen Widget Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    Widget buildTestableWidget() {
      return MaterialApp(
        home: TaskListScreen(repository: repository),
      );
    }

    testWidgets('should show empty state when there are no tasks',
            (WidgetTester tester) async {
          await tester.pumpWidget(buildTestableWidget());

          expect(find.text('No tasks yet. Add one!'), findsOneWidget);
        });

    testWidgets('should add a task and update UI', (WidgetTester tester) async {
      await tester.pumpWidget(buildTestableWidget());

      final textFieldFinder = find.byType(TextField).first;
      final addButtonFinder = find.byIcon(Icons.add);

      await tester.enterText(textFieldFinder, 'Buy milk');
      await tester.tap(addButtonFinder);
      await tester.pump();

      expect(find.text('Buy milk'), findsOneWidget);
      expect(find.text('No tasks yet. Add one!'), findsNothing);
    });

    testWidgets('should display multiple tasks after adding two tasks',
            (WidgetTester tester) async {
          await tester.pumpWidget(buildTestableWidget());

          final textFieldFinder = find.byType(TextField).first;
          final addButtonFinder = find.byIcon(Icons.add);

          await tester.enterText(textFieldFinder, 'Task A');
          await tester.tap(addButtonFinder);
          await tester.pump();

          await tester.enterText(textFieldFinder, 'Task B');
          await tester.tap(addButtonFinder);
          await tester.pump();

          expect(find.text('Task A'), findsOneWidget);
          expect(find.text('Task B'), findsOneWidget);
        });
  });
}