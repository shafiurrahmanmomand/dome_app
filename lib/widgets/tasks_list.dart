import 'package:dome/modles/task_data.dart';
import 'package:dome/widgets/task_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TasksList extends StatelessWidget {
  const TasksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, taskData, child) {
        return ListView.builder(
          itemCount: taskData.taskCount,
          itemBuilder: (context, index) {
            final task = taskData.tasks[index];
            return TaskTile(

              isChecked: task.isDone,
              taskTitle: task.name,
              checkboxCallback: (checkBoxState) {
                taskData.updateTask(task);
              }, longPressCallBack: (){
              taskData.removeTask(task);
            },
            );
          },
        );
      },
    );
  }
}
