import 'package:flutter/material.dart';
import 'package:tasks_app/models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> tasks = [];

  addTask({required String taskName}) {
    tasks.add(TaskModel(taksname: taskName));
    notifyListeners();
  }

  deleteTask({required int index}) {
    tasks.removeAt(index);
    notifyListeners();
  }
}
