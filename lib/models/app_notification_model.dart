import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/utils/firestore_parse.dart';

class AppNotificationModel {
  final String id;
  final String title;
  final String body;
  final String type; // 'payment', 'admission', 'seat', 'expiry', 'announcement', 'general'
  final bool read;
  bool get isRead => read;
  final DateTime createdAt;
  final String targetRole; // 'admin', 'student', 'all'
  final String? targetUserId;
  final String? actionRoute;
  final Map<String, dynamic> metadata;

  const AppNotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.read,
    required this.createdAt,
    required this.targetRole,
    this.targetUserId,
    this.actionRoute,
    this.metadata = const {},
  });

  factory AppNotificationModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    return AppNotificationModel(
      id: doc.id,
      title: FirestoreParse.str(data['title'], 'Notice'),
      body: FirestoreParse.str(data['body']),
      type: FirestoreParse.str(data['type'], 'general'),
      read: FirestoreParse.boolVal(data['read']),
      createdAt: FirestoreParse.date(data['createdAt']) ?? DateTime.now(),
      targetRole: FirestoreParse.str(data['targetRole'], 'all'),
      targetUserId: FirestoreParse.nullableStr(data['targetUserId']),
      actionRoute: FirestoreParse.nullableStr(data['actionRoute']),
      metadata: FirestoreParse.map(data['metadata']),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'body': body,
      'type': type,
      'read': read,
      'createdAt': Timestamp.fromDate(createdAt),
      'targetRole': targetRole,
      'targetUserId': targetUserId,
      'actionRoute': actionRoute,
      'metadata': metadata,
    };
  }

  AppNotificationModel copyWith({
    String? id,
    String? title,
    String? body,
    String? type,
    bool? read,
    DateTime? createdAt,
    String? targetRole,
    String? targetUserId,
    String? actionRoute,
    Map<String, dynamic>? metadata,
  }) {
    return AppNotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      read: read ?? this.read,
      createdAt: createdAt ?? this.createdAt,
      targetRole: targetRole ?? this.targetRole,
      targetUserId: targetUserId ?? this.targetUserId,
      actionRoute: actionRoute ?? this.actionRoute,
      metadata: metadata ?? this.metadata,
    );
  }
}
