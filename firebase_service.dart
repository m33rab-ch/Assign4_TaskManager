import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class FirebaseService {
  final CollectionReference tasks =
  FirebaseFirestore.instance.collection('tasks');

  Stream<List<Task>> getTasks() {
    return tasks.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Task.fromMap(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  Future<void> addTask(Task task) async {
    await tasks.add(task.toMap());
  }

  Future<void> updateTask(Task task) async {
    await tasks.doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String id) async {
    await tasks.doc(id).delete();
  }
}
