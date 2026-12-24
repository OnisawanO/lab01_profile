import 'package:flutter/material.dart';
import '../models/task.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add · 67115980')),
      body: TextField(
        onSubmitted: (text) {
          final title = text.trim();
          if (title.isEmpty) return;
          Navigator.pop(context, Task(title));
        },
      ),
    );
  }
}
