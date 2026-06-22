import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String profileImage;
  final String role;
  final Timestamp createdAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.profileImage,
    required this.role,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "name": name,
      "email": email,
      "profileImage": profileImage,
      "role": role,
      "createdAt": createdAt,
    };
  }

  UserModel copyWith({String? name, String? profileImage, String? role}) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      createdAt: createdAt,
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map["uid"] ?? "",

      name: map["name"] ?? "",

      email: map["email"] ?? "",

      profileImage: map["profileImage"] ?? "",

      role: map["role"] ?? "user",

      createdAt: map["createdAt"] ?? Timestamp.now(),
    );
  }
}
