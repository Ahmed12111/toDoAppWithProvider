import 'package:flutter/material.dart';
import 'package:tasks_app/providers/task_provider.dart';
import 'package:tasks_app/screens/details_screen.dart';
import 'package:provider/provider.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("To-Do-List"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: textEditingController,
                    decoration: InputDecoration(
                      hintText: "Enter a new task",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () async{
                    if (textEditingController.text.isNotEmpty) {
                      await Provider.of<TaskProvider>(
                        context,
                        listen: false,
                      ).addTask(taskName: textEditingController.text);
                      textEditingController.clear();
                    }
                  },
                  child: Text("Add"),
                ),
              ],
            ),
            SizedBox(height: 12),
            Expanded(
              child: Consumer<TaskProvider>(
                builder: (context, taskProvider, child) {
                  return ListView.builder(
                    itemCount: taskProvider.tasks.length,
                    itemBuilder: (context, index) {
                      return Card(
                        color: Colors.grey.shade200,
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(horizontal: 16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return DetailsScreen(
                                    index: index,
                                    taskModel: taskProvider.tasks.elementAt(index),
                                  );
                                },
                              ),
                            );
                          },
                          leading: Text(
                            taskProvider.tasks.elementAt(index).taksname.toString(), 
                            style: TextStyle(
                              fontSize: 18,
                            ),
                          ),
                          trailing: Icon(
                            Icons.arrow_forward_ios_rounded,
                          ),
                        ),
                      );
                    },
                  );
                }
              ),
            ),
          ],
        ),
      ),
    );
  }
}
