import 'package:flutter_test/flutter_test.dart';
import 'package:lab11/model/task.dart';


void main() {
  group('Task Model Unit Tests', () {
    test('completed should be false by default', () {
      final task = Task(title: 'Learn Flutter Testing');
      expect(task.completed, false);
    });

    test('toggle() should switch completed from false to true', () {
      final task = Task(title: 'Learn Flutter Testing');
      task.toggle();
      expect(task.completed, true);
    });

    test('toggle() should switch completed from true back to false', () {
      final task = Task(title: 'Learn Flutter Testing');
      task.toggle();
      task.toggle();
      expect(task.completed, false);
    });
  });
}