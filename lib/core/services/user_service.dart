import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/user_model.dart';

class UserService {
  final _db = FirebaseFirestore.instance;

  Future<void> createUser({required String uid, required String email}) async {
    await _db
        .collection("users")
        .doc(uid)
        .set(
          UserModel(
            uid: uid,
            email: email,
            name: "",
            profileImage: "",
            role: "buyer",
            createdAt: Timestamp.now(),
          ).toMap(),
        );
  }

  Future<UserModel> getUser(String uid) async {
    final doc = await _db.collection("users").doc(uid).get();

    return UserModel.fromMap(doc.data()!);
  }

  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    await _db.collection("users").doc(uid).update(data);
  }

  Future<void> deleteUser(String uid) async {
    await _db.collection("users").doc(uid).delete();
  }
}
