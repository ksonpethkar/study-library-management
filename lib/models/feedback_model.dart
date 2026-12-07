import 'package:study_library/core/utils/firestore_parse.dart';

class FeedbackModel {
  final String id;
  final String libraryId;
  final String studentId;
  final String? studentName;
  final String? studentPhone;
  final String? seatNumber;
  final String message;
  final String? category;
  final String? feedbackType; // 'feedback', 'suggestion', 'issue'
  final int? rating;
  final String? adminReply;
  final String status; // 'unread', 'pending', 'resolved'
  final DateTime? createdAt;
  final DateTime? repliedAt;

  FeedbackModel({
    required this.id,
    required this.libraryId,
    required this.studentId,
    this.studentName,
    this.studentPhone,
    this.seatNumber,
    required this.message,
    this.category,
    this.feedbackType,
    this.rating,
    this.adminReply,
    this.status = 'pending',
    this.createdAt,
    this.repliedAt,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      studentId: FirestoreParse.str(json['studentId']),
      studentName: FirestoreParse.nullableStr(json['studentName']),
      studentPhone: FirestoreParse.nullableStr(json['studentPhone']),
      seatNumber: FirestoreParse.nullableStr(json['seatNumber']),
      message: FirestoreParse.str(json['message']),
      category: FirestoreParse.nullableStr(json['category']),
      feedbackType: FirestoreParse.nullableStr(json['feedbackType']),
      rating: FirestoreParse.nullableInt(json['rating']),
      adminReply: FirestoreParse.nullableStr(json['adminReply']) ?? FirestoreParse.nullableStr(json['reply']),
      status: FirestoreParse.str(json['status'], 'pending'),
      createdAt: FirestoreParse.date(json['createdAt']),
      repliedAt: FirestoreParse.date(json['repliedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'studentId': studentId,
      if (studentName != null) 'studentName': studentName,
      if (studentPhone != null) 'studentPhone': studentPhone,
      if (seatNumber != null) 'seatNumber': seatNumber,
      'message': message,
      if (category != null) 'category': category,
      if (feedbackType != null) 'feedbackType': feedbackType,
      if (rating != null) 'rating': rating,
      if (adminReply != null) 'adminReply': adminReply,
      'status': status,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (repliedAt != null) 'repliedAt': repliedAt!.toIso8601String(),
    };
  }

  FeedbackModel copyWith({
    String? id,
    String? libraryId,
    String? studentId,
    String? studentName,
    String? studentPhone,
    String? seatNumber,
    String? message,
    String? category,
    int? rating,
    String? adminReply,
    String? status,
    DateTime? createdAt,
    DateTime? repliedAt,
  }) {
    return FeedbackModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      studentPhone: studentPhone ?? this.studentPhone,
      seatNumber: seatNumber ?? this.seatNumber,
      message: message ?? this.message,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      adminReply: adminReply ?? this.adminReply,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      repliedAt: repliedAt ?? this.repliedAt,
    );
  }

}
