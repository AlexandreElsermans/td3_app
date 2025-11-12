import 'package:flutter/material.dart';

class Addtask extends StatelessWidget{
  const Addtask({super.key});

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
        onPressed: (){},
        child: const Text("Add Task"),
      ),));
  }
}