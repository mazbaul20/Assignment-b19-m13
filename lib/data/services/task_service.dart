import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _tasksRef =>
      _firestore.collection('tasks');

  Future<void> addTask(TaskModel task) async {
    await _tasksRef.add(task.toMap());
  } //end method

  Stream<List<TaskModel>> getTasksStream() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('tasks')
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snapshot) {
          final tasks = snapshot.docs
              .map((doc) => TaskModel.fromMap(doc.id, doc.data()))
              .toList();

          tasks.sort((a, b) {
            if (a.createdAt == null && b.createdAt == null) return 0;
            if (a.createdAt == null) return 1;
            if (b.createdAt == null) return -1;
            return b.createdAt!.compareTo(a.createdAt!);
          });

          return tasks;
        });
  } //end method

  Future<void> toggleTaskCompleted(String taskId, bool isCompleted) async {
    await _firestore.collection('tasks').doc(taskId).update({
      'isCompleted': isCompleted,
    });
  } //end method

  Stream<TaskModel?> watchTaskById(String taskId) {
    return _tasksRef.doc(taskId).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      return TaskModel.fromMap(doc.id, doc.data()!);
    });
  } //end method

  Future<void> updateTask(TaskModel task) async {
    await _tasksRef.doc(task.id).update(task.toMap());
  } //end method

  Future<void> deleteTask(String taskId) async {
    await _tasksRef.doc(taskId).delete();
  } //end method
}
