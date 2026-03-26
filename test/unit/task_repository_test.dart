import 'package:flutter_test/flutter_test.dart';
import 'package:lab11/model/task.dart';
import 'package:lab11/repository/task_repository.dart';


void main() {
  group('TaskRepository Unit Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    test('addTask() should add a new task to repository', () {
      final task = Task(title: 'Write unit test');

      repository.addTask(task);

      expect(repository.tasks.length, 1);
      expect(repository.tasks.first.title, 'Write unit test');
      expect(repository.tasks.first.completed, false);
    });

    test('deleteTask() should remove a task from repository', () {
      final task1 = Task(title: 'Task 1');
      final task2 = Task(title: 'Task 2');

      repository.addTask(task1);
      repository.addTask(task2);
      repository.deleteTask(task1);

      expect(repository.tasks.length, 1);
      expect(repository.tasks.first.title, 'Task 2');
    });

    test('updateTask() should replace task at given index', () {
      final originalTask = Task(title: 'Original title');
      repository.addTask(originalTask);

      final updatedTask = Task(title: 'Updated title', completed: true);
      repository.updateTask(0, updatedTask);

      expect(repository.tasks.length, 1);
      expect(repository.tasks[0].title, 'Updated title');
      expect(repository.tasks[0].completed, true);
    });
  });
}