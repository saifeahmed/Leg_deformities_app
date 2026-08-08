import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user.dart';

/// Wraps the `users` Firestore collection.
class UserRepository {
  UserRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Future<void> saveUserData({
    required String uid,
    required Map<String, dynamic> data,
  }) {
    return _users.doc(uid).set(data, SetOptions(merge: true));
  }

  Future<AppUser> fetchUser(String uid) async {
    final doc = await _users.doc(uid).get();
    return AppUser.fromMap(uid, doc.data());
  }

  Future<void> deleteUser(String uid) {
    return _users.doc(uid).delete();
  }
}
