import 'package:study_library/core/utils/firestore_parse.dart';

enum RequestType { newRegistration, renewal, seatChange }
enum RequestStatus { pending, approved, rejected }

class RequestModel {
  final String id;
  final String libraryId;
  final RequestType type;
  final Map<String, dynamic> studentData;
  final String? seatId;
  final String? planId;
  final RequestStatus status;
  final String? rejectionReason;
  final DateTime? createdAt;
  final DateTime? processedAt;

  RequestModel({
    required this.id,
    required this.libraryId,
    required this.type,
    required this.studentData,
    this.seatId,
    this.planId,
    required this.status,
    this.rejectionReason,
    this.createdAt,
    this.processedAt,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      type: _parseRequestType(FirestoreParse.nullableStr(json['type'])),
      studentData: FirestoreParse.map(json['studentData']),
      seatId: FirestoreParse.nullableStr(json['seatId']),
      planId: FirestoreParse.nullableStr(json['planId']),
      status: _parseRequestStatus(FirestoreParse.nullableStr(json['status'])),
      rejectionReason: FirestoreParse.nullableStr(json['rejectionReason']),
      createdAt: FirestoreParse.date(json['createdAt']),
      processedAt: FirestoreParse.date(json['processedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'type': type.name,
      'studentData': studentData,
      if (seatId != null) 'seatId': seatId,
      if (planId != null) 'planId': planId,
      'status': status.name,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (processedAt != null) 'processedAt': processedAt!.toIso8601String(),
    };
  }

  RequestModel copyWith({
    String? id,
    String? libraryId,
    RequestType? type,
    Map<String, dynamic>? studentData,
    String? seatId,
    String? planId,
    RequestStatus? status,
    String? rejectionReason,
    DateTime? createdAt,
    DateTime? processedAt,
  }) {
    return RequestModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      type: type ?? this.type,
      studentData: studentData ?? this.studentData,
      seatId: seatId ?? this.seatId,
      planId: planId ?? this.planId,
      status: status ?? this.status,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      createdAt: createdAt ?? this.createdAt,
      processedAt: processedAt ?? this.processedAt,
    );
  }

  static RequestType _parseRequestType(String? t) {
    switch (t) {
      case 'renewal':
        return RequestType.renewal;
      case 'seatChange':
        return RequestType.seatChange;
      case 'newRegistration':
      default:
        return RequestType.newRegistration;
    }
  }

  static RequestStatus _parseRequestStatus(String? s) {
    switch (s) {
      case 'approved':
        return RequestStatus.approved;
      case 'rejected':
        return RequestStatus.rejected;
      case 'pending':
      default:
        return RequestStatus.pending;
    }
  }
}
