import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:td2_app/models/tasks.dart';
import 'package:td2_app/models/viewmodel.dart';

class AddTask extends StatelessWidget{
  const AddTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Task'),
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
          foregroundColor: Colors.redAccent,
          backgroundColor: Colors.lightBlue,
        ),
        onPressed: (){
          context.read<TaskViewModel>().addTask(Task.newTask());
          Navigator.pop(context);
        },
        child: const Text("Add Task"),
      ),));
  }
}