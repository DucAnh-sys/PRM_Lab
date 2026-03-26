import 'package:flutter/material.dart';
import 'package:lab11/repository/task_repository.dart';
import 'package:lab11/screen/task_list_screen.dart';


void main() {
  runApp(const TasklyApp());
}

class TasklyApp extends StatelessWidget {
  const TasklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taskly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: TaskListScreen(
        repository: TaskRepository(),
      ),
    );
  }
}