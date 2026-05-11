import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/task_model.dart';

class FirestoreTaskService {
  final CollectionReference _tasks = FirebaseFirestore.instance.collection('tasks');

  Stream<List<TaskModel>> getTasks() {
    final user = FirebaseAuth.instance.currentUser;
    if (user==null) {
      return const Stream.empty();
    }  
    return FirebaseFirestore.instance.collection('tasks')
        .where('uid',
      isEqualTo: user.uid,
    ).snapshots().map((snapshots)=>
    snapshots.docs.map((doc)=>
        TaskModel.fromSnapshot(doc.data(),
        doc.id,)
    ).toList(),
    );
       
  }

  void addTask(TaskModel task)  {
     _tasks.add(task.toMap());
  }

  void toggleStatus(TaskModel task)  {
     _tasks.doc(task.id).update(task.toMap());
  }
  void editTask(TaskModel task)  {
    _tasks.doc(task.id).update(task.toMap());
  }

  void deleteTask(TaskModel task)  {
    _tasks.doc(task.id).delete();
  }
}