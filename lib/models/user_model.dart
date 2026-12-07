import 'package:study_library/core/utils/firestore_parse.dart';

enum UserRole { admin, student }

class UserModel {
  final String id;
  final String email;
  final String name;
  final String photoUrl;
  final UserRole role;
  final String? libraryId;
  final String? studentId;
  final bool biometricEnabled;
  final String? pinHash;
  final List<String> fcmTokens;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.photoUrl,
    required this.role,
    this.libraryId,
    this.studentId,
    required this.biometricEnabled,
    this.pinHash,
    required this.fcmTokens,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: FirestoreParse.str(json['id']),
      email: FirestoreParse.str(json['email']),
      name: FirestoreParse.str(json['name']),
      photoUrl: FirestoreParse.str(json['photoUrl']),
      role: _parseUserRole(FirestoreParse.nullableStr(json['role'])),
      libraryId: FirestoreParse.nullableStr(json['libraryId']),
      studentId: FirestoreParse.nullableStr(json['studentId']),
      biometricEnabled: FirestoreParse.boolVal(json['biometricEnabled']),
      pinHash: FirestoreParse.nullableStr(json['pinHash']),
      fcmTokens: FirestoreParse.stringList(json['fcmTokens']),
      createdAt: FirestoreParse.date(json['createdAt']) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'role': role.name,
      if (libraryId != null) 'libraryId': libraryId,
      if (studentId != null) 'studentId': studentId,
      'biometricEnabled': biometricEnabled,
      if (pinHash != null) 'pinHash': pinHash,
      'fcmTokens': fcmTokens,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? photoUrl,
    UserRole? role,
    String? libraryId,
    String? studentId,
    bool? biometricEnabled,
    String? pinHash,
    List<String>? fcmTokens,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      libraryId: libraryId ?? this.libraryId,
      studentId: studentId ?? this.studentId,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      pinHash: pinHash ?? this.pinHash,
      fcmTokens: fcmTokens ?? this.fcmTokens,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // SEC-H3 FIX: Default to student (least privilege) instead of admin.
  // Only explicitly set 'admin' role maps to admin — unknown/null = student.
  static UserRole _parseUserRole(String? r) {
    switch (r) {
      case 'admin':
        return UserRole.admin;
      case 'student':
      default:
        return UserRole.student;
    }
  }

}
