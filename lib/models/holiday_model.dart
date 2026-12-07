import 'package:study_library/core/utils/firestore_parse.dart';

class HolidayModel {
  final String id;
  final String libraryId;
  final DateTime date;
  final String reason;
  final bool isFullDay;
  final DateTime createdAt;
  final bool membershipExtended;
  final int extensionDays;

  HolidayModel({
    required this.id,
    required this.libraryId,
    required this.date,
    required this.reason,
    required this.isFullDay,
    required this.createdAt,
    this.membershipExtended = false,
    this.extensionDays = 0,
  });

  factory HolidayModel.fromJson(Map<String, dynamic> json) {
    return HolidayModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      date: FirestoreParse.date(json['date']) ?? DateTime.now(),
      reason: FirestoreParse.str(json['reason']),
      isFullDay: FirestoreParse.boolVal(json['isFullDay'], true),
      createdAt: FirestoreParse.date(json['createdAt']) ?? DateTime.now(),
      membershipExtended: FirestoreParse.boolVal(json['membershipExtended']),
      extensionDays: FirestoreParse.intVal(json['extensionDays']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'date': date.toIso8601String(),
      'reason': reason,
      'isFullDay': isFullDay,
      'createdAt': createdAt.toIso8601String(),
      'membershipExtended': membershipExtended,
      'extensionDays': extensionDays,
    };
  }

  HolidayModel copyWith({
    String? id,
    String? libraryId,
    DateTime? date,
    String? reason,
    bool? isFullDay,
    DateTime? createdAt,
    bool? membershipExtended,
    int? extensionDays,
  }) {
    return HolidayModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      date: date ?? this.date,
      reason: reason ?? this.reason,
      isFullDay: isFullDay ?? this.isFullDay,
      createdAt: createdAt ?? this.createdAt,
      membershipExtended: membershipExtended ?? this.membershipExtended,
      extensionDays: extensionDays ?? this.extensionDays,
    );
  }
}
