import 'package:study_library/core/utils/firestore_parse.dart';

enum StaffRole { owner, admin, manager, operator, viewer }

class StaffModel {
  final String id;
  final String libraryId;
  final String userId;
  final String email;
  final String name;
  final StaffRole role;
  final bool canManageSeats;
  final bool canRecordPayments;
  final bool canManageStudents;
  final bool canDeleteStudents;
  final bool canViewRevenue;
  final bool canManageSettings;
  final bool canManagePlans;
  final bool canExportData;
  final bool canManageRequests;
  final bool canViewAuditLog;
  final bool canVoidReceipts;
  final bool canEditAdmissionDates;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  StaffModel({
    required this.id,
    required this.libraryId,
    required this.userId,
    required this.email,
    required this.name,
    required this.role,
    required this.canManageSeats,
    required this.canRecordPayments,
    required this.canManageStudents,
    required this.canDeleteStudents,
    required this.canViewRevenue,
    required this.canManageSettings,
    this.canManagePlans = true,
    this.canExportData = false,
    this.canManageRequests = true,
    this.canViewAuditLog = false,
    this.canVoidReceipts = false,
    this.canEditAdmissionDates = false,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  factory StaffModel.defaultForRole({
    required String id,
    required String libraryId,
    required String userId,
    required String email,
    required String name,
    required StaffRole role,
  }) {
    switch (role) {
      case StaffRole.owner:
      case StaffRole.admin:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: true,
          canRecordPayments: true,
          canManageStudents: true,
          canDeleteStudents: true,
          canViewRevenue: true,
          canManageSettings: true,
          canManagePlans: true,
          canExportData: true,
          canManageRequests: true,
          canViewAuditLog: true,
          canVoidReceipts: true,
          canEditAdmissionDates: true,
          createdAt: DateTime.now(),
        );
      case StaffRole.manager:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: true,
          canRecordPayments: true,
          canManageStudents: true,
          canDeleteStudents: false,
          canViewRevenue: true,
          canManageSettings: false,
          canManagePlans: true,
          canExportData: false,
          canManageRequests: true,
          canViewAuditLog: true,
          canVoidReceipts: false,
          canEditAdmissionDates: true,
          createdAt: DateTime.now(),
        );
      case StaffRole.operator:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: true,
          canRecordPayments: true,
          canManageStudents: false,
          canDeleteStudents: false,
          canViewRevenue: false,
          canManageSettings: false,
          canManagePlans: false,
          canExportData: false,
          canManageRequests: false,
          canViewAuditLog: false,
          canVoidReceipts: false,
          canEditAdmissionDates: false,
          createdAt: DateTime.now(),
        );
      case StaffRole.viewer:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: false,
          canRecordPayments: false,
          canManageStudents: false,
          canDeleteStudents: false,
          canViewRevenue: true,
          canManageSettings: false,
          canManagePlans: false,
          canExportData: false,
          canManageRequests: false,
          canViewAuditLog: true,
          canVoidReceipts: false,
          canEditAdmissionDates: false,
          createdAt: DateTime.now(),
        );
    }
  }

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    final role = _parseRole(FirestoreParse.nullableStr(json['role']));
    return StaffModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      userId: FirestoreParse.str(json['userId']),
      email: FirestoreParse.str(json['email']),
      name: FirestoreParse.str(json['name']),
      role: role,
      canManageSeats: FirestoreParse.boolVal(json['canManageSeats'], true),
      canRecordPayments: FirestoreParse.boolVal(json['canRecordPayments'], true),
      canManageStudents: FirestoreParse.boolVal(json['canManageStudents'], true),
      canDeleteStudents: FirestoreParse.boolVal(json['canDeleteStudents']),
      canViewRevenue: FirestoreParse.boolVal(json['canViewRevenue']),
      canManageSettings: FirestoreParse.boolVal(json['canManageSettings']),
      canManagePlans: FirestoreParse.boolVal(
        json['canManagePlans'],
        role == StaffRole.owner || role == StaffRole.admin || role == StaffRole.manager,
      ),
      canExportData: FirestoreParse.boolVal(
        json['canExportData'],
        role == StaffRole.owner || role == StaffRole.admin,
      ),
      canManageRequests: FirestoreParse.boolVal(
        json['canManageRequests'],
        role != StaffRole.operator,
      ),
      canViewAuditLog: FirestoreParse.boolVal(
        json['canViewAuditLog'],
        role == StaffRole.owner || role == StaffRole.admin || role == StaffRole.manager || role == StaffRole.viewer,
      ),
      canVoidReceipts: FirestoreParse.boolVal(
        json['canVoidReceipts'],
        role == StaffRole.owner || role == StaffRole.admin,
      ),
      canEditAdmissionDates: FirestoreParse.boolVal(
        json['canEditAdmissionDates'],
        role == StaffRole.owner || role == StaffRole.admin || role == StaffRole.manager,
      ),
      isActive: FirestoreParse.boolVal(json['isActive'], true),
      createdAt: FirestoreParse.date(json['createdAt']) ?? DateTime.now(),
      updatedAt: FirestoreParse.date(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'userId': userId,
      'email': email,
      'name': name,
      'role': role.name,
      'canManageSeats': canManageSeats,
      'canRecordPayments': canRecordPayments,
      'canManageStudents': canManageStudents,
      'canDeleteStudents': canDeleteStudents,
      'canViewRevenue': canViewRevenue,
      'canManageSettings': canManageSettings,
      'canManagePlans': canManagePlans,
      'canExportData': canExportData,
      'canManageRequests': canManageRequests,
      'canViewAuditLog': canViewAuditLog,
      'canVoidReceipts': canVoidReceipts,
      'canEditAdmissionDates': canEditAdmissionDates,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  StaffModel copyWith({
    String? id,
    String? libraryId,
    String? userId,
    String? email,
    String? name,
    StaffRole? role,
    bool? canManageSeats,
    bool? canRecordPayments,
    bool? canManageStudents,
    bool? canDeleteStudents,
    bool? canViewRevenue,
    bool? canManageSettings,
    bool? canManagePlans,
    bool? canExportData,
    bool? canManageRequests,
    bool? canViewAuditLog,
    bool? canVoidReceipts,
    bool? canEditAdmissionDates,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StaffModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      userId: userId ?? this.userId,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      canManageSeats: canManageSeats ?? this.canManageSeats,
      canRecordPayments: canRecordPayments ?? this.canRecordPayments,
      canManageStudents: canManageStudents ?? this.canManageStudents,
      canDeleteStudents: canDeleteStudents ?? this.canDeleteStudents,
      canViewRevenue: canViewRevenue ?? this.canViewRevenue,
      canManageSettings: canManageSettings ?? this.canManageSettings,
      canManagePlans: canManagePlans ?? this.canManagePlans,
      canExportData: canExportData ?? this.canExportData,
      canManageRequests: canManageRequests ?? this.canManageRequests,
      canViewAuditLog: canViewAuditLog ?? this.canViewAuditLog,
      canVoidReceipts: canVoidReceipts ?? this.canVoidReceipts,
      canEditAdmissionDates: canEditAdmissionDates ?? this.canEditAdmissionDates,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static StaffRole _parseRole(String? val) {
    switch (val) {
      case 'owner':
        return StaffRole.owner;
      case 'admin':
        return StaffRole.admin;
      case 'manager':
        return StaffRole.manager;
      case 'viewer':
        return StaffRole.viewer;
      case 'operator':
      default:
        return StaffRole.operator;
    }
  }

}
