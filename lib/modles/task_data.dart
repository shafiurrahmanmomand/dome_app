import 'package:flutter/foundation.dart';
import 'package:dome/modles/task.dart';

class TaskData extends ChangeNotifier{
  List<Task> tasks = [
    Task(name: 'buy milk'),
    Task(name: 'buy milk'),
    Task(name: 'buy milk'),
    Task(name: 'buy milk'),
  ];
  int get taskCount{
    return tasks.length;
  }

  void addTask(String newTaskTitle){
    final task = Task(name: newTaskTitle);
    tasks.add(task);
    notifyListeners();
  }
  void updateTask(Task task){
    task.toggleDone();
    notifyListeners();
  }
  void removeTask( Task task){
    tasks.remove(task);
    notifyListeners();
  }

}