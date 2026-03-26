import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab11/repository/task_repository.dart';
import 'package:lab11/screen/task_list_screen.dart';


void main() {
  group('Task Integration Flow Test', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    Widget buildTestableWidget() {
      return MaterialApp(
        home: TaskListScreen(repository: repository),
      );
    }

    testWidgets(
      'full flow: add task -> open detail -> edit -> save -> verify updated title',
          (WidgetTester tester) async {
        await tester.pumpWidget(buildTestableWidget());

        final listTextField = find.byType(TextField).first;
        final addButton = find.byIcon(Icons.add);

        await tester.enterText(listTextField, 'Original title');
        await tester.tap(addButton);
        await tester.pumpAndSettle();

        expect(find.text('Original title'), findsOneWidget);

        await tester.tap(find.text('Original title'));
        await tester.pumpAndSettle();

        expect(find.text('Task Detail'), findsOneWidget);

        final detailField = find.byKey(const Key('detailTitleField'));
        expect(detailField, findsOneWidget);

        await tester.enterText(detailField, 'Updated title');
        await tester.pump();

        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();

        expect(find.text('Updated title'), findsOneWidget);
        expect(find.text('Original title'), findsNothing);
      },
    );
  });
}