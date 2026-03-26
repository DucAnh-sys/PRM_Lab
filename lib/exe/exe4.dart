import 'package:flutter/material.dart';

class Exe4 extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const Exe4({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 4 - App Structure"),
        actions: [
          Row(
            children: [
              const Text("Dark"),
              Switch(
                value: isDark,
                onChanged: onThemeChanged,
              ),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: const Center(
        child: Text("This is a simple screen with theme toggle."),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("FAB pressed!")),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
