import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../models/task_model.dart';
import '../services/firestore_task_sevice.dart';

class TaskController extends GetxController{
  final FirestoreTaskService _taskService = FirestoreTaskService();
  final RxList<TaskModel> _tasks = <TaskModel>[].obs;

  List<TaskModel> get tasks => _tasks;

  @override
  void onInit() {
    _tasks.bindStream(_taskService.getTasks());
    super.onInit();
  }
  void addTask(String title){
    if (title.trim().isEmpty) {
      return;
    }
    _taskService.addTask(TaskModel(
      id: ' ',
      uid: FirebaseAuth.instance.currentUser!.uid,
      title: title,
      isCompleted: false,
      date: DateTime.now().toString().split(' ')[0],
      status:'Pending',
    ));

  }
  void toggleStatus(TaskModel task) {

    final updatedTask = TaskModel(
      uid: FirebaseAuth.instance.currentUser!.uid,
      id: task.id,
      title: task.title,
      isCompleted: !task.isCompleted,
      date: task.date,
      status: !task.isCompleted?'Completed':'Pending',
    );
    _taskService.toggleStatus(updatedTask);
  }
  void editTask(TaskModel task,String newTitle ){
    if (newTitle.trim().isEmpty) {
      return;
    }
    final editedTask = TaskModel(
    uid: FirebaseAuth.instance.currentUser!.uid,
    id: task.id,
    title: newTitle,
    isCompleted: task.isCompleted,
    date: task.date,
      status: task.status,
    );
    _taskService.editTask(editedTask);
  }
  void deleteTask(TaskModel task) {
    _taskService.deleteTask(task);
  }
}
