import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab11/model/task.dart';
import 'package:lab11/repository/task_repository.dart';
import 'package:lab11/screen/task_list_screen.dart';

void main() {
  group('Task Navigation Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
      repository.addTask(Task(title: 'Seeded Task'));
    });

    Widget buildTestableWidget() {
      return MaterialApp(
        home: TaskListScreen(repository: repository),
      );
    }

    testWidgets('tap task should navigate to Task Detail screen',
            (WidgetTester tester) async {
          await tester.pumpWidget(buildTestableWidget());

          await tester.tap(find.text('Seeded Task'));
          await tester.pumpAndSettle();

          expect(find.text('Task Detail'), findsOneWidget);
          expect(find.byKey(const Key('detailTitleField')), findsOneWidget);
        });
  });
}