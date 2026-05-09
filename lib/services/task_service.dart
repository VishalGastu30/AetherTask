import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String userId;

  TaskService({required this.userId});

  CollectionReference get _tasksRef => _db.collection('users').doc(userId).collection('tasks');

  Stream<List<Task>> getTasksStream() {
    return _tasksRef.orderBy('createdAt', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Task.fromFirestore(doc)).toList();
    });
  }

  Stream<List<Task>> getTasksByStatus(String status) {
    return _tasksRef
        .where('status', isEqualTo: status)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Task.fromFirestore(doc)).toList();
    });
  }

  Future<void> addTask(Task task) async {
    final docRef = _tasksRef.doc();
    final newTask = task.copyWith(id: docRef.id);
    await docRef.set(newTask.toFirestore());
  }

  Future<void> updateTask(Task task) async {
    final data = task.toFirestore();
    data['updatedAt'] = FieldValue.serverTimestamp();
    await _tasksRef.doc(task.id).update(data);
  }

  Future<void> deleteTask(String taskId) async {
    await _tasksRef.doc(taskId).delete();
  }

  Future<void> markComplete(String taskId) async {
    await _tasksRef.doc(taskId).update({
      'status': 'Completed',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> markPending(String taskId) async {
    await _tasksRef.doc(taskId).update({
      'status': 'Pending',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
