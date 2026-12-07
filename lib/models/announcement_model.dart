import 'package:flutter/material.dart';
import 'package:study_library/core/utils/firestore_parse.dart';

enum AnnouncementType { broadcast, banner }

enum AnnouncementPriority {
  urgent,
  maintenance,
  holiday,
  general;

  String get label => switch (this) {
    AnnouncementPriority.urgent => 'Urgent',
    AnnouncementPriority.maintenance => 'Maintenance',
    AnnouncementPriority.holiday => 'Holiday',
    AnnouncementPriority.general => 'General',
  };

  IconData get icon => switch (this) {
    AnnouncementPriority.urgent => Icons.warning_amber_rounded,
    AnnouncementPriority.maintenance => Icons.build_circle_outlined,
    AnnouncementPriority.holiday => Icons.celebration_rounded,
    AnnouncementPriority.general => Icons.campaign_rounded,
  };

  Color get color => switch (this) {
    AnnouncementPriority.urgent => const Color(0xFFDC2626), // Crimson
    AnnouncementPriority.maintenance => const Color(0xFFD97706), // Amber
    AnnouncementPriority.holiday => const Color(0xFF059669), // Emerald
    AnnouncementPriority.general => const Color(0xFF2563EB), // Blue
  };

  Color get containerColor => switch (this) {
    AnnouncementPriority.urgent => const Color(0xFFFEE2E2),
    AnnouncementPriority.maintenance => const Color(0xFFFEF3C7),
    AnnouncementPriority.holiday => const Color(0xFFD1FAE5),
    AnnouncementPriority.general => const Color(0xFFDBEAFE),
  };

  Color get onContainerColor => switch (this) {
    AnnouncementPriority.urgent => const Color(0xFF991B1B),
    AnnouncementPriority.maintenance => const Color(0xFF92400E),
    AnnouncementPriority.holiday => const Color(0xFF065F46),
    AnnouncementPriority.general => const Color(0xFF1E40AF),
  };
}

class AnnouncementModel {
  final String id;
  final String libraryId;
  final String title;
  final String message;
  final AnnouncementType type;
  final AnnouncementPriority priority;
  final String targetAudience;
  final bool isActive;
  final bool isPinned;
  final List<String> readBy;
  final List<String> acknowledgedBy;
  final DateTime? createdAt;
  final DateTime? expiresAt;

  AnnouncementModel({
    required this.id,
    required this.libraryId,
    required this.title,
    required this.message,
    required this.type,
    this.priority = AnnouncementPriority.general,
    this.targetAudience = 'all',
    required this.isActive,
    this.isPinned = false,
    this.readBy = const [],
    this.acknowledgedBy = const [],
    this.createdAt,
    this.expiresAt,
  });

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);

  bool isReadBy(String studentId) => readBy.contains(studentId);

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      title: FirestoreParse.str(json['title']),
      message: FirestoreParse.str(json['message']),
      type: _parseType(FirestoreParse.nullableStr(json['type'])),
      priority: _parsePriority(FirestoreParse.nullableStr(json['priority'])),
      targetAudience: FirestoreParse.str(json['targetAudience'], 'all'),
      isActive: FirestoreParse.boolVal(json['isActive'], true),
      isPinned: FirestoreParse.boolVal(json['isPinned']),
      readBy: FirestoreParse.stringList(json['readBy']),
      acknowledgedBy: FirestoreParse.stringList(json['acknowledgedBy']),
      createdAt: FirestoreParse.date(json['createdAt']),
      expiresAt: FirestoreParse.date(json['expiresAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'title': title,
      'message': message,
      'type': type.name,
      'priority': priority.name,
      'targetAudience': targetAudience,
      'isActive': isActive,
      'isPinned': isPinned,
      'readBy': readBy,
      'acknowledgedBy': acknowledgedBy,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (expiresAt != null) 'expiresAt': expiresAt!.toIso8601String(),
    };
  }

  AnnouncementModel copyWith({
    String? id,
    String? libraryId,
    String? title,
    String? message,
    AnnouncementType? type,
    AnnouncementPriority? priority,
    String? targetAudience,
    bool? isActive,
    bool? isPinned,
    List<String>? readBy,
    List<String>? acknowledgedBy,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return AnnouncementModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      priority: priority ?? this.priority,
      targetAudience: targetAudience ?? this.targetAudience,
      isActive: isActive ?? this.isActive,
      isPinned: isPinned ?? this.isPinned,
      readBy: readBy ?? this.readBy,
      acknowledgedBy: acknowledgedBy ?? this.acknowledgedBy,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }

  static AnnouncementType _parseType(String? t) {
    switch (t) {
      case 'banner':
        return AnnouncementType.banner;
      case 'broadcast':
      default:
        return AnnouncementType.broadcast;
    }
  }

  static AnnouncementPriority _parsePriority(String? p) {
    switch (p) {
      case 'urgent':
        return AnnouncementPriority.urgent;
      case 'maintenance':
        return AnnouncementPriority.maintenance;
      case 'holiday':
        return AnnouncementPriority.holiday;
      case 'general':
      default:
        return AnnouncementPriority.general;
    }
  }

}
