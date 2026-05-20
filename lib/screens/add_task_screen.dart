import 'package:flutter/material.dart';

class AddScreenTask extends StatelessWidget {
  const AddScreenTask({super.key});

  @override
  Widget build(BuildContext context) {
    String? newTaskTitle;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Add Task',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.cyan,
            ),
          ),
          TextField(
            autofocus: true,
            cursorColor: Colors.cyan,
            textAlign: TextAlign.center,
            decoration: InputDecoration(),
            onChanged: (newText) {
              newTaskTitle = newText;
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan),
            onPressed: () {

            },
            child: Text('Add', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
