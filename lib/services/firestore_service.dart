import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final FirebaseAuth auth = FirebaseAuth.instance;

  // TASK COLLECTION
  CollectionReference get tasks => firestore.collection('tasks');

  // CURRENT USER ID
  String get userId => auth.currentUser!.uid;

  // ADD TASK
  Future addTask(Map<String, dynamic> data) async {
    data['userId'] = userId;

    await tasks.add(data);
  }

  // GET CURRENT USER TASKS
  Stream<QuerySnapshot> getTasks() {
    return tasks.where('userId', isEqualTo: userId).snapshots();
  }

  // UPDATE TASK
  Future updateTask(
    String id,
    Map<String, dynamic> data,
  ) async {
    await tasks.doc(id).update(data);
  }

  // DELETE TASK
  Future deleteTask(String id) async {
    await tasks.doc(id).delete();
  }
}
