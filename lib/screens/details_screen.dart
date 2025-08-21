import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasks_app/models/task_model.dart';
import 'package:tasks_app/providers/task_provider.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.taskModel, required this.index});
  final TaskModel taskModel;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task Details"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Task: ${taskModel.taksname}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Provider.of<TaskProvider>(
                  context, 
                  listen: false,
                ).deleteTask(index: index);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
