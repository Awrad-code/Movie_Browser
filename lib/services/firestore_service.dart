import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class FirestoreService {
  final _users = FirebaseFirestore.instance.collection('users');

  Future<void> saveUser(String uid, UserModel user) =>
      _users.doc(uid).set(user.toMap());

  Future<UserModel?> getUser(String uid) async {
    final doc = await _users.doc(uid).get();
    final data = doc.data();
    return data == null ? null : UserModel.fromMap(data);
  }
}